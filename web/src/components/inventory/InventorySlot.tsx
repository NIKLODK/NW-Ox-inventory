import React, { useCallback, useRef } from 'react';
import { DragSource, Inventory, InventoryType, Slot, SlotWithItem } from '../../typings';
import { useDrag, useDragDropManager, useDrop } from 'react-dnd';
import { store, useAppDispatch } from '../../store';
import WeightBar from '../utils/WeightBar';
import { onDrop } from '../../dnd/onDrop';
import { onBuy } from '../../dnd/onBuy';
import { Items } from '../../store/items';
import { canCraftItem, canPurchaseItem, getItemUrl, isSlotWithItem } from '../../helpers';
import { canGridMove, formatWeight, getItemMeta, gridApplies, rarityStyle } from '../../helpers/grid';
import { onUse } from '../../dnd/onUse';
import { Locale } from '../../store/locale';
import { onCraft } from '../../dnd/onCraft';
import useNuiEvent from '../../hooks/useNuiEvent';
import { ItemsPayload } from '../../reducers/refreshSlots';
import { closeTooltip, openTooltip } from '../../store/tooltip';
import { openContextMenu } from '../../store/contextMenu';
import { useMergeRefs } from '@floating-ui/react';

interface SlotProps {
  inventoryId: Inventory['id'];
  inventoryType: Inventory['type'];
  inventoryGroups: Inventory['groups'];
  item: Slot;
  span?: number;
}

const InventorySlot: React.ForwardRefRenderFunction<HTMLDivElement, SlotProps> = (
  { item, inventoryId, inventoryType, inventoryGroups, span = 1 },
  ref
) => {
  const manager = useDragDropManager();
  const dispatch = useAppDispatch();
  const timerRef = useRef<number | null>(null);

  const canDrag = useCallback(() => {
    return canPurchaseItem(item, { type: inventoryType, groups: inventoryGroups }) && canCraftItem(item, inventoryType);
  }, [item, inventoryType, inventoryGroups]);

  const [{ isDragging }, drag] = useDrag<DragSource, void, { isDragging: boolean }>(
    () => ({
      type: 'SLOT',
      collect: (monitor) => ({
        isDragging: monitor.isDragging(),
      }),
      item: () =>
        isSlotWithItem(item, inventoryType !== InventoryType.SHOP)
          ? {
              inventory: inventoryType,
              item: {
                name: item.name,
                slot: item.slot,
              },
              image: item?.name && `url(${getItemUrl(item)})`,
            }
          : null,
      canDrag,
    }),
    [inventoryType, item]
  );

  const [{ isOver, canDropHere }, drop] = useDrop<DragSource, void, { isOver: boolean; canDropHere: boolean }>(
    () => ({
      accept: 'SLOT',
      collect: (monitor) => ({
        isOver: monitor.isOver(),
        canDropHere: monitor.canDrop(),
      }),
      drop: (source) => {
        dispatch(closeTooltip());
        switch (source.inventory) {
          case InventoryType.SHOP:
            onBuy(source, { inventory: inventoryType, item: { slot: item.slot } });
            break;
          case InventoryType.CRAFTING:
            onCraft(source, { inventory: inventoryType, item: { slot: item.slot } });
            break;
          default:
            onDrop(source, { inventory: inventoryType, item: { slot: item.slot } });
            break;
        }
      },
      canDrop: (source) => {
        if (source.item.slot === item.slot && source.inventory === inventoryType) return false;
        if (inventoryType === InventoryType.SHOP || inventoryType === InventoryType.CRAFTING) return false;
        if (source.inventory === InventoryType.SHOP || source.inventory === InventoryType.CRAFTING) {
          // køb/craft: der skal være plads til itemets størrelse
          if (!gridApplies(inventoryType)) return true;
          const size = getItemMeta(source.item.name).size;
          if (size === 1) return true;
          return canGridMoveFromOutside(inventoryType, item.slot, source.item.name);
        }
        return canGridMove(store.getState().inventory, source.inventory, source.item.slot, inventoryType, item.slot);
      },
    }),
    [inventoryType, item]
  );

  useNuiEvent('refreshSlots', (data: { items?: ItemsPayload | ItemsPayload[] }) => {
    if (!isDragging && !data.items) return;
    if (!Array.isArray(data.items)) return;

    const itemSlot = data.items.find(
      (dataItem) => dataItem.item.slot === item.slot && dataItem.inventory === inventoryId
    );

    if (!itemSlot) return;

    manager.dispatch({ type: 'dnd-core/END_DRAG' });
  });

  const connectRef = (element: HTMLDivElement | null) => {
    if (!element) return;
    drag(drop(element));
  };

  const handleContext = (event: React.MouseEvent<HTMLDivElement>) => {
    event.preventDefault();
    if (inventoryType !== 'player' || !isSlotWithItem(item)) return;

    dispatch(openContextMenu({ item, coords: { x: event.clientX, y: event.clientY } }));
  };

  const handleClick = (event: React.MouseEvent<HTMLDivElement>) => {
    dispatch(closeTooltip());
    if (timerRef.current) clearTimeout(timerRef.current);
    if (event.ctrlKey && isSlotWithItem(item) && inventoryType !== 'shop' && inventoryType !== 'crafting') {
      onDrop({ item: item, inventory: inventoryType });
    } else if (event.altKey && isSlotWithItem(item) && inventoryType === 'player') {
      onUse(item);
    }
  };

  const refs = useMergeRefs([connectRef, ref]);
  const hasItem = isSlotWithItem(item);
  const meta = getItemMeta(item.name);
  const disabled =
    !canPurchaseItem(item, { type: inventoryType, groups: inventoryGroups }) || !canCraftItem(item, inventoryType);
  const isHotslot = inventoryType === 'player' && item.slot <= 5;
  const equipped = hasItem && item.metadata?.equipped && Items[item.name]?.backpack;

  const classes = ['inventory-slot'];
  if (hasItem) classes.push('has-item', `rarity-${meta.rarity}`);
  if (span > 1) classes.push('is-wide');
  if (isOver) classes.push(canDropHere ? 'drop-ok' : 'drop-bad');

  return (
    <div
      ref={refs}
      onContextMenu={handleContext}
      onClick={handleClick}
      className={classes.join(' ')}
      style={
        {
          gridColumn: span > 1 ? `span ${span}` : undefined,
          ...(hasItem ? rarityStyle(item.name) : {}),
          filter: disabled ? 'brightness(80%) grayscale(100%)' : undefined,
          opacity: isDragging ? 0.35 : 1.0,
        } as React.CSSProperties
      }
    >
      {isHotslot && <div className="inventory-slot-number">{item.slot}</div>}
      {hasItem && (
        <div
          className="item-slot-wrapper"
          onMouseEnter={() => {
            timerRef.current = window.setTimeout(() => {
              dispatch(openTooltip({ item, inventoryType }));
            }, 500) as unknown as number;
          }}
          onMouseLeave={() => {
            dispatch(closeTooltip());
            if (timerRef.current) {
              clearTimeout(timerRef.current);
              timerRef.current = null;
            }
          }}
        >
          <div className="item-slot-image" style={{ backgroundImage: `url(${getItemUrl(item as SlotWithItem)})` }} />
          <div className="item-slot-header-wrapper">
            <div className="item-slot-info-wrapper">
              {item.count > 1 && <p className="item-slot-count">{item.count.toLocaleString('en-us')}</p>}
              {item.weight > 0 && <p className="item-slot-weight">{formatWeight(item.weight)}</p>}
            </div>
          </div>
          {equipped && <div className="item-slot-equipped">{Locale.ui_equipped || 'Equipped'}</div>}
          <div className="item-slot-footer">
            {inventoryType !== 'shop' && item?.durability !== undefined && (
              <WeightBar percent={item.durability} durability />
            )}
            {inventoryType === 'shop' && item?.price !== undefined && (
              <>
                {item?.currency !== 'money' && item.currency !== 'black_money' && item.price > 0 && item.currency ? (
                  <div className="item-slot-currency-wrapper">
                    <img src={getItemUrl(item.currency)} alt="item-image" />
                    <p>{item.price.toLocaleString('en-us')}</p>
                  </div>
                ) : (
                  <>
                    {item.price > 0 && (
                      <div
                        className="item-slot-price-wrapper"
                        style={{ color: item.currency === 'money' || !item.currency ? '#3ddc84' : '#ff3b4e' }}
                      >
                        <p>
                          {Locale.$ || '$'}
                          {item.price.toLocaleString('en-us')}
                        </p>
                      </div>
                    )}
                  </>
                )}
              </>
            )}
            <div className="inventory-slot-label-text">
              {item.metadata?.label ? item.metadata.label : Items[item.name]?.label || item.name}
            </div>
          </div>
        </div>
      )}
    </div>
  );
};

/** Køb/craft til en bestemt slot: tjek at der er plads til et stort item. */
const canGridMoveFromOutside = (targetType: string, targetSlot: number, name: string) => {
  const state = store.getState().inventory;
  const inv = targetType === InventoryType.PLAYER ? state.leftInventory : state.rightInventory;
  const target = inv.items[targetSlot - 1];

  if (target?.name) return target.name === name; // stacking
  const fake = { ...state, itemAmount: 0, shiftPressed: false };
  // Simulér som om itemet lå i en ledig slot uden for griddet
  const virtualSlot = inv.slots + 1000;
  const items = [...inv.items];
  items[virtualSlot - 1] = { slot: virtualSlot, name, count: 1, weight: 0 } as Slot;
  const virtualInv = { ...inv, items };

  return canGridMove(
    targetType === InventoryType.PLAYER ? { ...fake, leftInventory: virtualInv } : { ...fake, rightInventory: virtualInv },
    targetType,
    virtualSlot,
    targetType,
    targetSlot
  );
};

export default React.memo(React.forwardRef(InventorySlot));
