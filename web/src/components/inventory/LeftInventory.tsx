import InventoryGrid from './InventoryGrid';
import { useAppSelector } from '../../store';
import { selectLeftInventory } from '../../store/inventory';
import { GridConfig } from '../../store/grid';
import { Locale } from '../../store/locale';
import { BackpackIcon, PocketIcon, UserIcon } from '../utils/icons/SectionIcons';

const POCKETS = 5;

const LeftInventory: React.FC = () => {
  const leftInventory = useAppSelector(selectLeftInventory);
  const base = Math.min(GridConfig.baseSlots, leftInventory.slots);
  const extra = leftInventory.slots - base;

  return (
    <div className="inventory-column inventory-column-player">
      <InventoryGrid
        className="inventory-pockets-section"
        inventory={leftInventory}
        title={Locale.ui_pockets || 'Your Pockets'}
        icon={<PocketIcon />}
        start={0}
        end={POCKETS}
        rows={1}
      />
      <InventoryGrid
        inventory={leftInventory}
        title={leftInventory.label || Locale.ui_inventory || 'Your Inventory'}
        subtitle={Locale.ui_inventory || 'Your Inventory'}
        icon={<UserIcon />}
        start={POCKETS}
        end={base}
        rows={extra > 0 ? 3 : 6}
        showWeight={false}
      />
      {extra > 0 && (
        <InventoryGrid
          className="inventory-backpack-section"
          inventory={leftInventory}
          title={Locale.ui_backpack || 'Backpack'}
          subtitle={`+${extra} slots`}
          icon={<BackpackIcon />}
          start={base}
          end={leftInventory.slots}
          rows={3}
          showWeight={false}
        />
      )}
    </div>
  );
};

export default LeftInventory;
