import { Inventory, InventoryType, Slot, SlotWithItem, State } from '../typings';
import { Items } from '../store/items';
import { GridConfig } from '../store/grid';
import { Locale } from '../store/locale';
import { isEqual } from 'lodash-es';

export const RARITY_COLORS: Record<string, string> = {
  common: '#9aa4b2',
  uncommon: '#3ddc84',
  rare: '#3b9dff',
  epic: '#b25cff',
  legendary: '#ffb627',
  mythic: '#ff3b4e',
};

export const RARITY_ORDER = ['common', 'uncommon', 'rare', 'epic', 'legendary', 'mythic'];

const IGNORE_TYPES: string[] = [InventoryType.SHOP, InventoryType.CRAFTING];

export const gridApplies = (type: Inventory['type']) => !IGNORE_TYPES.includes(type);

export const getItemMeta = (name?: string) => {
  const data = name ? Items[name] : undefined;
  const rarity = (data?.rarity as string) || 'common';
  const size = Math.max(1, Math.min(GridConfig.columns, Math.floor(data?.size || 1)));

  const color = RARITY_COLORS[rarity] || RARITY_COLORS.common;

  return { rarity, size, color };
};

const hexToRgb = (hex: string) => {
  const h = hex.replace('#', '');
  const n = parseInt(h.length === 3 ? h.replace(/(.)/g, '$1$1') : h, 16);
  return `${(n >> 16) & 255}, ${(n >> 8) & 255}, ${n & 255}`;
};

/** CSS-variabler til rarity-styling (--rarity og --rarity-rgb). */
export const rarityStyle = (name?: string): Record<string, string> => {
  if (!name) return {};
  const { color } = getItemMeta(name);
  return { '--rarity': color, '--rarity-rgb': hexToRgb(color) };
};

export const rarityLabel = (rarity: string) =>
  Locale[`ui_rarity_${rarity}`] || rarity.charAt(0).toUpperCase() + rarity.slice(1);

export type LayoutCell = { item: Slot; span: number };

/**
 * Bygger layoutet for en sektion af et inventory (fra index `start` til `end`, 0-baseret).
 * Store items får `span` > 1 og de slots de dækker bliver ikke renderet.
 * Hvis et stort item ikke kan ligge pænt (fx overlap) vises det som 1 slot.
 */
/** Spillerens første række (slot 1-5) = lommer/hotbar: items fylder altid 1 slot der (farven bevares) */
export const isHotbarSlot = (type: Inventory['type'], slot: number) =>
  type === InventoryType.PLAYER && slot <= GridConfig.columns;

export const computeLayout = (
  items: Slot[],
  start: number,
  end: number,
  applies: boolean,
  type?: Inventory['type']
): LayoutCell[] => {
  const cols = GridConfig.columns;
  const cells: LayoutCell[] = [];
  let i = start;

  while (i < end && i < items.length) {
    const item = items[i];
    let span = 1;

    if (applies && item?.name && !(type && isHotbarSlot(type, item.slot))) {
      const { size } = getItemMeta(item.name);
      const col = (item.slot - 1) % cols;

      if (size > 1 && col + size <= cols && i + size <= end) {
        let free = true;

        for (let k = 1; k < size; k++) {
          if (items[i + k]?.name) {
            free = false;
            break;
          }
        }

        if (free) span = size;
      }
    }

    cells.push({ item, span });
    i += span;
  }

  return cells;
};

type SimItems = Map<number, Slot | null>;

const simGet = (inv: Inventory, sim: SimItems, slot: number) =>
  sim.has(slot) ? sim.get(slot) : inv.items[slot - 1]?.name ? inv.items[slot - 1] : null;

const fits = (inv: Inventory, sim: SimItems, slot: number, size: number) => {
  const cols = GridConfig.columns;
  if (isHotbarSlot(inv.type, slot)) return true;
  const col = (slot - 1) % cols;

  if (col + size > cols) return false;
  if (slot + size - 1 > inv.slots) return false;

  for (let i = slot + 1; i < slot + size; i++) if (simGet(inv, sim, i)) return false;

  for (let j = slot - col; j < slot; j++) {
    const other = simGet(inv, sim, j);
    if (!other?.name) continue;
    const s = getItemMeta(other.name).size;
    if (s > 1 && j + s - 1 >= slot) return false;
  }

  return true;
};

/** Spejler server-valideringen (modules/grid/server.lua) så UI'en kan vise rød/grøn ved drop. */
export const canGridMove = (
  state: State,
  sourceType: Inventory['type'],
  sourceSlot: number,
  targetType: Inventory['type'],
  targetSlot: number
) => {
  const sourceInv = sourceType === InventoryType.PLAYER ? state.leftInventory : state.rightInventory;
  const targetInv = targetType === InventoryType.PLAYER ? state.leftInventory : state.rightInventory;
  const fromData = sourceInv.items[sourceSlot - 1] as SlotWithItem | undefined;
  const toData = targetInv.items[targetSlot - 1];

  if (!fromData?.name) return true;

  // Rygsæk der er på kan ikke forlade spilleren
  if (sourceInv !== targetInv && (fromData.metadata?.equipped || toData?.metadata?.equipped)) return false;

  if (toData?.name === fromData.name && Items[fromData.name]?.stack && isEqual(toData.metadata, fromData.metadata))
    return true;

  const same = sourceInv === targetInv;
  const simTo: SimItems = new Map();
  const simFrom: SimItems = same ? simTo : new Map();
  const count =
    state.shiftPressed && fromData.count > 1 && sourceType !== InventoryType.SHOP
      ? Math.floor(fromData.count / 2)
      : state.itemAmount === 0 || state.itemAmount > fromData.count
        ? fromData.count
        : state.itemAmount;

  if (toData?.name) simFrom.set(sourceSlot, toData);
  else if (count >= fromData.count) simFrom.set(sourceSlot, null);

  simTo.set(targetSlot, fromData);

  if (gridApplies(targetInv.type) && !fits(targetInv, simTo, targetSlot, getItemMeta(fromData.name).size)) return false;

  if (toData?.name && gridApplies(sourceInv.type) && !fits(sourceInv, simFrom, sourceSlot, getItemMeta(toData.name).size))
    return false;

  return true;
};

export const formatWeight = (grams: number) =>
  grams >= 1000
    ? `${(grams / 1000).toLocaleString('en-us', { maximumFractionDigits: 2 })}kg`
    : `${grams.toLocaleString('en-us')}g`;
