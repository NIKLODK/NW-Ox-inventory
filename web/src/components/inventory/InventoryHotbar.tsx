import React, { useState } from 'react';
import { getItemUrl, isSlotWithItem } from '../../helpers';
import { getItemMeta, rarityStyle } from '../../helpers/grid';
import useNuiEvent from '../../hooks/useNuiEvent';
import { Items } from '../../store/items';
import WeightBar from '../utils/WeightBar';
import { useAppSelector } from '../../store';
import { selectLeftInventory } from '../../store/inventory';
import { SlotWithItem } from '../../typings';
import SlideUp from '../utils/transitions/SlideUp';

const InventoryHotbar: React.FC = () => {
  const [hotbarVisible, setHotbarVisible] = useState(false);
  const items = useAppSelector(selectLeftInventory).items.slice(0, 5);

  //stupid fix for timeout
  const [handle, setHandle] = useState<ReturnType<typeof setTimeout>>();
  useNuiEvent('toggleHotbar', () => {
    if (hotbarVisible) {
      setHotbarVisible(false);
    } else {
      if (handle) clearTimeout(handle);
      setHotbarVisible(true);
      setHandle(setTimeout(() => setHotbarVisible(false), 3000));
    }
  });

  return (
    <SlideUp in={hotbarVisible}>
      <div className="hotbar-container">
        {items.map((item) => {
          const meta = getItemMeta(item.name);
          const hasItem = isSlotWithItem(item);

          return (
            <div
              className={`hotbar-item-slot inventory-slot ${hasItem ? `has-item rarity-${meta.rarity}` : ''}`}
              style={(hasItem ? rarityStyle(item.name) : {}) as React.CSSProperties}
              key={`hotbar-${item.slot}`}
            >
              <div className="inventory-slot-number">{item.slot}</div>
              {hasItem && (
                <div className="item-slot-wrapper">
                  <div
                    className="item-slot-image"
                    style={{ backgroundImage: `url(${getItemUrl(item as SlotWithItem)})` }}
                  />
                  <div className="item-slot-header-wrapper">
                    <div className="item-slot-info-wrapper">
                      {item.count > 1 && <p className="item-slot-count">{item.count.toLocaleString('en-us')}</p>}
                    </div>
                  </div>
                  <div className="item-slot-footer">
                    {item?.durability !== undefined && <WeightBar percent={item.durability} durability />}
                    <div className="inventory-slot-label-text">
                      {item.metadata?.label ? item.metadata.label : Items[item.name]?.label || item.name}
                    </div>
                  </div>
                </div>
              )}
            </div>
          );
        })}
      </div>
    </SlideUp>
  );
};

export default InventoryHotbar;
