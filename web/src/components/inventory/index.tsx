import React, { useState } from 'react';
import useNuiEvent from '../../hooks/useNuiEvent';
import { HealthData } from './HealthPanel';
import InventoryHotbar from './InventoryHotbar';
import { useAppDispatch } from '../../store';
import { refreshSlots, setAdditionalMetadata, setupInventory } from '../../store/inventory';
import { useExitListener } from '../../hooks/useExitListener';
import type { Inventory as InventoryProps } from '../../typings';
import RightInventory from './RightInventory';
import LeftInventory from './LeftInventory';
import Tooltip from '../utils/Tooltip';
import { closeTooltip } from '../../store/tooltip';
import InventoryContext from './InventoryContext';
import { closeContextMenu } from '../../store/contextMenu';
import Fade from '../utils/transitions/Fade';
import CharacterPanel, { BackpackData, CharacterData } from './CharacterPanel';

const Inventory: React.FC = () => {
  const [inventoryVisible, setInventoryVisible] = useState(false);
  const dispatch = useAppDispatch();

  useNuiEvent<boolean>('setInventoryVisible', setInventoryVisible);
  useNuiEvent<false>('closeInventory', () => {
    setInventoryVisible(false);
    dispatch(closeContextMenu());
    dispatch(closeTooltip());
  });
  useExitListener(setInventoryVisible);

  const [character, setCharacter] = useState<CharacterData>({});

  useNuiEvent<{
    leftInventory?: InventoryProps;
    rightInventory?: InventoryProps;
    character?: CharacterData;
  }>('setupInventory', (data) => {
    if (data.character) setCharacter(data.character);
    dispatch(setupInventory(data));
    !inventoryVisible && setInventoryVisible(true);
  });

  useNuiEvent<HealthData>('updateHealth', (health) => setCharacter((prev) => ({ ...prev, health })));
  useNuiEvent<BackpackData | false>('updateBackpack', (backpack) =>
    setCharacter((prev) => (prev.other ? prev : { ...prev, backpack }))
  );

  useNuiEvent('refreshSlots', (data) => dispatch(refreshSlots(data)));

  useNuiEvent('displayMetadata', (data: Array<{ metadata: string; value: string }>) => {
    dispatch(setAdditionalMetadata(data));
  });

  return (
    <>
      <Fade in={inventoryVisible}>
        <div className="inventory-wrapper">
          <div className="inventory-columns">
            <LeftInventory />
            <CharacterPanel
              character={character}
              onClothing={(clothing) => setCharacter((prev) => ({ ...prev, clothing }))}
            />
            <RightInventory />
          </div>
          <Tooltip />
          <InventoryContext />
        </div>
      </Fade>
      <InventoryHotbar />
    </>
  );
};

export default Inventory;
