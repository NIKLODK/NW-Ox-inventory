import InventoryGrid from './InventoryGrid';
import { useAppSelector } from '../../store';
import { selectRightInventory } from '../../store/inventory';
import { GroundIcon, ShopIcon } from '../utils/icons/SectionIcons';

const RightInventory: React.FC = () => {
  const rightInventory = useAppSelector(selectRightInventory);
  const isShop = rightInventory.type === 'shop' || rightInventory.type === 'crafting';

  return (
    <div className="inventory-column inventory-column-right">
      <InventoryGrid inventory={rightInventory} icon={isShop ? <ShopIcon /> : <GroundIcon />} rows={8} className="inventory-other-section" />
    </div>
  );
};

export default RightInventory;
