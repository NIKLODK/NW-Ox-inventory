import React, { useMemo, useState } from 'react';
import { useDrop } from 'react-dnd';
import { useAppSelector } from '../../store';
import { selectLeftInventory } from '../../store/inventory';
import { Items } from '../../store/items';
import { Locale } from '../../store/locale';
import { DragSource, SlotWithItem } from '../../typings';
import { getItemUrl, isSlotWithItem } from '../../helpers';
import { formatWeight, getItemMeta, rarityLabel, rarityStyle } from '../../helpers/grid';
import { fetchNui } from '../../utils/fetchNui';
import { imagepath } from '../../store/imagepath';
import { ClothingIcons } from '../utils/icons/ClothingIcons';
import HealthOverlay, { HealthData } from './HealthPanel';
import InventoryControl from './InventoryControl';

type ClothingEntry = {
  state: 'worn' | 'removed' | 'none';
  kind?: 'comp' | 'prop';
  id?: number;
  drawable?: number;
  texture?: number;
  images?: string[];
};

export type ClothingState =
  | { gender?: 'male' | 'female'; asItem?: boolean; readOnly?: boolean; slots: Record<string, ClothingEntry> }
  | false;

/** Rygsækken man har på (ligger IKKE i inventory'et) */
export type BackpackData = {
  name: string;
  label?: string;
  metadata?: Record<string, any>;
  slots?: number;
  weight?: number;
};

export type CharacterData = {
  camera?: boolean;
  serverId?: number;
  /** true = vi visiterer en anden spiller; tøj/rygsæk er deres og kun til visning */
  other?: boolean;
  clothing?: ClothingState;
  health?: HealthData;
  backpack?: BackpackData | false;
};

const LEFT = ['hat', 'ears', 'shirt', 'jacket', 'bag', 'pants', 'shoes'];
const RIGHT = ['mask', 'glasses', 'vest', 'backpack', 'watch', 'bracelet', 'chain'];

export const clothingFallback = (name: string) => `${imagepath}/clothing/${name}.png`;

/** Prøver billederne fra op-clothing/lb-appearance i rækkefølge, til sidst det faste rainmad-billede */
const ClothingImage: React.FC<{ name: string; images?: string[]; alt: string }> = ({ name, images, alt }) => {
  const sources = useMemo(() => [...(images || []), clothingFallback(name)], [images, name]);
  const [index, setIndex] = useState(0);
  const key = sources.join('|');
  const [lastKey, setLastKey] = useState(key);

  if (key !== lastKey) {
    setLastKey(key);
    setIndex(0);
  }

  return (
    <img
      className="clothing-image"
      src={sources[Math.min(index, sources.length - 1)]}
      alt={alt}
      onError={() => index < sources.length - 1 && setIndex(index + 1)}
    />
  );
};

const ClothingSlot: React.FC<{
  name: string;
  clothing: ClothingState;
  readOnly?: boolean;
  onToggle: (name: string) => void;
  onWear: (slot: number) => void;
}> = ({ name, clothing, readOnly, onToggle, onWear }) => {
  const entry = clothing ? clothing.slots?.[name] : undefined;
  const state = entry?.state || 'none';
  const label = Locale[`ui_cloth_${name}`] || name;
  const asItem = clothing && clothing.asItem;
  const inventory = useAppSelector(selectLeftInventory);

  const [{ isOver, canDrop }, drop] = useDrop<DragSource, void, { isOver: boolean; canDrop: boolean }>(
    () => ({
      accept: 'SLOT',
      collect: (monitor) => ({ isOver: monitor.isOver(), canDrop: monitor.canDrop() }),
      canDrop: (source) => {
        if (readOnly || source.inventory !== 'player' || source.item.name !== 'clothing') return false;
        const target = inventory.items.find((i) => i.slot === source.item.slot)?.metadata?.clothing;
        return !target || target === name;
      },
      drop: (source) => onWear(source.item.slot),
    }),
    [name, onWear, inventory.items, readOnly]
  );

  const hint = readOnly
    ? ''
    : state === 'worn'
      ? asItem
        ? Locale.ui_cloth_take_off_item || 'Klik: tag af (læg i inventory)'
        : Locale.ui_take_off || 'Take off'
      : state === 'removed'
        ? Locale.ui_cloth_put_on || 'Klik: tag på'
        : Locale.ui_cloth_drag_here || 'Træk tøj hertil';

  return (
    <button
      ref={(el) => {
        drop(el);
      }}
      className={`clothing-slot is-${state} ${isOver ? (canDrop ? 'drop-ok' : 'drop-bad') : ''} ${readOnly ? 'is-readonly' : ''}`}
      title={`${label}${entry && state !== 'none' ? ` #${entry.drawable}` : ''}\n${hint}`}
      onClick={() => !readOnly && state !== 'none' && onToggle(name)}
    >
      {state === 'none' ? (
        <span className="clothing-icon">{ClothingIcons[name]}</span>
      ) : (
        <ClothingImage name={name} images={entry?.images} alt={label} />
      )}
      <span className="clothing-label">{label}</span>
    </button>
  );
};

const BackpackSlot: React.FC<{ backpack?: BackpackData | false; readOnly?: boolean }> = ({ backpack, readOnly }) => {
  const [{ isOver, canDrop }, drop] = useDrop<DragSource, void, { isOver: boolean; canDrop: boolean }>(
    () => ({
      accept: 'SLOT',
      collect: (monitor) => ({ isOver: monitor.isOver(), canDrop: monitor.canDrop() }),
      canDrop: (source) => !readOnly && source.inventory === 'player' && !!Items[source.item.name]?.backpack && !backpack,
      drop: (source) => {
        fetchNui('equipBackpack', source.item.slot);
      },
    }),
    [backpack, readOnly]
  );

  const meta = getItemMeta(backpack ? backpack.name : undefined);
  const title = backpack
    ? `${backpack.metadata?.label || backpack.label || Items[backpack.name]?.label || backpack.name} (${rarityLabel(
        meta.rarity
      )})${backpack.slots ? ` · +${backpack.slots} slots` : ''}${
        backpack.weight ? ` · +${formatWeight(backpack.weight)}` : ''
      }${readOnly ? '' : `\n${Locale.ui_take_off || 'Take off'}: klik`}`
    : readOnly
      ? Locale.ui_backpack || 'Backpack'
      : Locale.ui_drag_backpack || 'Drag a backpack here';

  const unequip = () => !readOnly && backpack && fetchNui('unequipBackpack');

  return (
    <div
      ref={(el) => {
        drop(el);
      }}
      title={title}
      className={`clothing-slot backpack-slot ${backpack ? `is-worn has-item rarity-${meta.rarity}` : 'is-empty'} ${
        isOver ? (canDrop ? 'drop-ok' : 'drop-bad') : ''
      } ${readOnly ? 'is-readonly' : ''}`}
      style={(backpack ? rarityStyle(backpack.name) : {}) as React.CSSProperties}
      onClick={unequip}
      onContextMenu={(e) => {
        e.preventDefault();
        unequip();
      }}
    >
      {backpack ? (
        <div
          className="item-slot-image"
          style={{ backgroundImage: `url(${getItemUrl({ name: backpack.name, slot: 0, metadata: backpack.metadata } as SlotWithItem)})` }}
        />
      ) : (
        <span className="clothing-icon">{ClothingIcons.backpack}</span>
      )}
      <span className="clothing-label">{Locale.ui_backpack || 'Backpack'}</span>
    </div>
  );
};
const CharacterPanel: React.FC<{
  character: CharacterData;
  onClothing: (state: ClothingState) => void;
}> = ({ character, onClothing }) => {
  const clothing: ClothingState = character.clothing || false;

  const toggle = async (name: string) => {
    const state = await fetchNui<ClothingState>('toggleClothing', name).catch(() => undefined);
    if (state) onClothing(state);
  };

  const wear = async (slot: number) => {
    const state = await fetchNui<ClothingState>('wearClothing', slot).catch(() => undefined);
    if (state) onClothing(state);
  };

  const renderSlot = (name: string) =>
    name === 'backpack' ? (
      <BackpackSlot key={name} backpack={character.backpack} readOnly={character.other} />
    ) : (
      <ClothingSlot key={name} name={name} clothing={clothing} readOnly={character.other} onToggle={toggle} onWear={wear} />
    );

  return (
    <div className={`center-panel ${character.camera ? 'has-camera' : ''}`}>
      <div className="character-area">
        <div className="clothing-column">{LEFT.map(renderSlot)}</div>
        <div className="character-stage">
          {character.camera && !character.other && <HealthOverlay data={character.health} />}
        </div>
        <div className="clothing-column">{RIGHT.map(renderSlot)}</div>
      </div>
      <InventoryControl />
    </div>
  );
};

export default CharacterPanel;
