import React, { useState } from 'react';
import { useDrop } from 'react-dnd';
import { DragSource } from '../../typings';
import { onUse } from '../../dnd/onUse';
import { onGive } from '../../dnd/onGive';
import { fetchNui } from '../../utils/fetchNui';
import { Locale } from '../../store/locale';
import UsefulControls from './UsefulControls';

/** Knapper i midten under karakteren: Brug / Giv / Luk / Info (antal-vælgeren er fjernet) */
const InventoryControl: React.FC = () => {
  const [infoVisible, setInfoVisible] = useState(false);

  const [{ overUse }, use] = useDrop<DragSource, void, { overUse: boolean }>(() => ({
    accept: 'SLOT',
    collect: (m) => ({ overUse: m.isOver() }),
    drop: (source) => {
      source.inventory === 'player' && onUse(source.item);
    },
  }));

  const [{ overGive }, give] = useDrop<DragSource, void, { overGive: boolean }>(() => ({
    accept: 'SLOT',
    collect: (m) => ({ overGive: m.isOver() }),
    drop: (source) => {
      source.inventory === 'player' && onGive(source.item);
    },
  }));

  return (
    <>
      <UsefulControls infoVisible={infoVisible} setInfoVisible={setInfoVisible} />
      <div className="inventory-control">
        <div className="inventory-control-wrapper">
          <button
            className={`inventory-control-button ${overUse ? 'is-over' : ''}`}
            ref={(el) => {
              use(el);
            }}
          >
            <svg viewBox="0 0 24 24" className="filled">
              <path d="M11 3h2v9.6l3.3-3.3 1.4 1.4L12 16.4l-5.7-5.7 1.4-1.4 3.3 3.3V3Zm-7 14h3.5l2 2h5l2-2H20v3H4v-3Z" />
            </svg>
            <span>{Locale.ui_use || 'Use'}</span>
          </button>
          <button
            className={`inventory-control-button ${overGive ? 'is-over' : ''}`}
            ref={(el) => {
              give(el);
            }}
          >
            <svg viewBox="0 0 24 24" className="filled">
              <path d="M2 14h4l5.5 2H15a1.5 1.5 0 0 1 0 3H10v1h6l5-3.5a1.6 1.6 0 0 0-2-2.5L15.5 16H12l-5-3H2v1Zm8-6a3 3 0 1 1 6 0 3 3 0 0 1-6 0Z" />
            </svg>
            <span>{Locale.ui_give || 'Give'}</span>
          </button>
          <button className="inventory-control-button" onClick={() => fetchNui('exit')}>
            <svg viewBox="0 0 24 24">
              <path d="M6 6l12 12M18 6 6 18" />
            </svg>
            <span>{Locale.ui_close || 'Close'}</span>
          </button>
          <button className="inventory-control-button icon-only" title="Info" onClick={() => setInfoVisible(true)}>
            <svg viewBox="0 0 24 24">
              <circle cx="12" cy="12" r="9" />
              <path d="M12 11v6M12 7.5v.5" />
            </svg>
          </button>
        </div>
      </div>
    </>
  );
};

export default InventoryControl;
