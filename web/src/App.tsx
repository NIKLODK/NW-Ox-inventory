import InventoryComponent from './components/inventory';
import useNuiEvent from './hooks/useNuiEvent';
import { Items } from './store/items';
import { Locale } from './store/locale';
import { setImagePath } from './store/imagepath';
import { setupInventory } from './store/inventory';
import { Inventory } from './typings';
import { useAppDispatch } from './store';
import { debugData } from './utils/debugData';
import DragPreview from './components/utils/DragPreview';
import { fetchNui } from './utils/fetchNui';
import { useDragDropManager } from 'react-dnd';
import KeyPress from './components/utils/KeyPress';
import { GridConfig, setGridConfig } from './store/grid';

if (import.meta.env.DEV) setGridConfig({ baseSlots: 15, baseWeight: 30000 });

debugData([
  {
    action: 'setupInventory',
    data: {
      character: {
        camera: false,
        serverId: 1,
        backpack: { name: 'backpack_medium', label: 'Rygsæk', slots: 15, weight: 20000 },
        clothing: {
          gender: 'male',
          asItem: true,
          slots: Object.fromEntries(
            Object.entries({
              hat: 'worn', ears: 'worn', shirt: 'worn', jacket: 'none', bag: 'none', pants: 'worn', shoes: 'worn',
              mask: 'worn', glasses: 'worn', vest: 'none', watch: 'worn', bracelet: 'worn', chain: 'worn',
            }).map(([k, state]) => [k, { state, drawable: 1, texture: 0, images: k === 'hat' ? ['https://example.invalid/missing.png'] : [] }])
          ),
        },
        health: {
          source: 'p_ambulancejob',
          health: 64,
          armour: 20,
          bleeding: 2,
          pulse: 92,
          criticalPulse: false,
          stage: 'none',
          zones: {
            head: { level: 0 },
            torso: { level: 2, type: 'bullet' },
            larm: { level: 1, type: 'melee' },
            rarm: { level: 0 },
            lleg: { level: 0 },
            rleg: { level: 3, type: 'fall' },
          },
        },
      },
      leftInventory: {
        id: 'test',
        type: 'player',
        slots: 30,
        label: 'Cody Walker',
        weight: 3000,
        maxWeight: 50000,
        items: [
          { slot: 1, name: 'WEAPON_ASSAULTRIFLE', weight: 4500, count: 1, metadata: { durability: 82, ammo: 30, serial: 'AB12CD' } },
          { slot: 4, name: 'WEAPON_PISTOL', weight: 1130, count: 1, metadata: { durability: 100, ammo: 12 } },
          { slot: 5, name: 'money', weight: 0, count: 7920 },
          { slot: 6, name: 'WEAPON_PUMPSHOTGUN', weight: 3400, count: 1, metadata: { durability: 40 } },
          { slot: 8, name: 'water', weight: 500, count: 3, metadata: { description: 'Frisk vand' } },
          { slot: 9, name: 'phone', weight: 190, count: 1 },
          { slot: 13, name: 'lockpick', weight: 160, count: 4 },
          { slot: 14, name: 'bandage', weight: 115, count: 6 },
          { slot: 15, name: 'clothing', weight: 250, count: 1, metadata: { clothing: 'jacket', label: 'Jakke #4', drawable: 4, texture: 0 } },
          { slot: 26, name: 'armour', weight: 3000, count: 1 },
          { slot: 28, name: 'ammo-9', weight: 60, count: 48 },
        ],
      },
      rightInventory: {
        id: 'drop-1',
        type: 'drop',
        slots: 30,
        label: 'Ground',
        weight: 0,
        maxWeight: 100000,
        items: [
          { slot: 1, name: 'radio', weight: 500, count: 1 },
          { slot: 2, name: 'burger', weight: 220, count: 1 },
          { slot: 6, name: 'backpack_school', weight: 400, count: 1 },
          { slot: 7, name: 'backpack_small', weight: 500, count: 1 },
          { slot: 8, name: 'backpack_duffel', weight: 1100, count: 1 },
          { slot: 11, name: 'backpack_large', weight: 1500, count: 1 },
          { slot: 13, name: 'backpack_tactical', weight: 1800, count: 1 },
          { slot: 16, name: 'backpack_hiking', weight: 2200, count: 1 },
        ],
      },
    },
  },
]);

const App: React.FC = () => {
  const dispatch = useAppDispatch();
  const manager = useDragDropManager();

  useNuiEvent<{
    locale: { [key: string]: string };
    items: typeof Items;
    leftInventory: Inventory;
    imagepath: string;
    grid?: Partial<typeof GridConfig>;
  }>('init', ({ locale, items, leftInventory, imagepath, grid }) => {
    for (const name in locale) Locale[name] = locale[name];
    for (const name in items) Items[name] = items[name];

    setGridConfig(grid);
    setImagePath(imagepath);
    dispatch(setupInventory({ leftInventory }));
  });

  fetchNui('uiLoaded', {});

  useNuiEvent('closeInventory', () => {
    manager.dispatch({ type: 'dnd-core/END_DRAG' });
  });

  return (
    <div className="app-wrapper">
      <InventoryComponent />
      <DragPreview />
      <KeyPress />
    </div>
  );
};

addEventListener('dragstart', function (event) {
  event.preventDefault();
});

export default App;
