import React, { useEffect, useMemo, useState } from 'react';
import { Inventory } from '../../typings';
import WeightBar from '../utils/WeightBar';
import InventorySlot from './InventorySlot';
import { getTotalWeight } from '../../helpers';
import { computeLayout, gridApplies } from '../../helpers/grid';
import { useAppSelector } from '../../store';
import { useIntersection } from '../../hooks/useIntersection';

const PAGE_SIZE = 30;

interface Props {
  inventory: Inventory;
  title?: string;
  subtitle?: React.ReactNode;
  icon?: React.ReactNode;
  /** 0-baseret start-index (inklusiv) */
  start?: number;
  /** 0-baseret slut-index (eksklusiv) */
  end?: number;
  /** Antal synlige rækker før der scrolles */
  rows?: number;
  showWeight?: boolean;
  className?: string;
}

const InventoryGrid: React.FC<Props> = ({
  inventory,
  title,
  subtitle,
  icon,
  start = 0,
  end,
  rows = 5,
  showWeight = true,
  className,
}) => {
  const weight = useMemo(
    () => (inventory.maxWeight !== undefined ? Math.floor(getTotalWeight(inventory.items) * 1000) / 1000 : 0),
    [inventory.maxWeight, inventory.items]
  );
  const [page, setPage] = useState(0);
  const { ref, entry } = useIntersection({ threshold: 0.5 });
  const isBusy = useAppSelector((state) => state.inventory.isBusy);
  const last = Math.min(end ?? inventory.items.length, inventory.items.length);

  const cells = useMemo(
    () => computeLayout(inventory.items, start, last, gridApplies(inventory.type), inventory.type),
    [inventory.items, inventory.type, start, last]
  );

  useEffect(() => {
    if (entry && entry.isIntersecting) {
      setPage((prev) => ++prev);
    }
  }, [entry]);

  const visible = cells.slice(0, (page + 1) * PAGE_SIZE);
  const percent = inventory.maxWeight ? Math.min(100, (weight / inventory.maxWeight) * 100) : 0;

  return (
    <div
      className={`inventory-grid-wrapper ${className || ''}`}
      style={{ pointerEvents: isBusy ? 'none' : 'auto', '--rows': rows } as React.CSSProperties}
    >
      <div className="inventory-grid-header-wrapper">
        <div className="section-icon">{icon}</div>
        <div className="section-title">
          <p className="section-title-text">{title ?? inventory.label}</p>
          <p className="section-subtitle">
            {subtitle ??
              (showWeight && inventory.maxWeight
                ? `${(weight / 1000).toLocaleString('en-us', { maximumFractionDigits: 2 })}kg / ${(
                    inventory.maxWeight / 1000
                  ).toLocaleString('en-us')}kg`
                : '')}
          </p>
        </div>
      </div>
      {showWeight && inventory.maxWeight ? <WeightBar percent={percent} /> : null}
      <div className="inventory-grid-container">
        {visible.map((cell, index) => (
          <InventorySlot
            key={`${inventory.type}-${inventory.id}-${cell.item.slot}`}
            item={cell.item}
            span={cell.span}
            ref={index === visible.length - 1 && visible.length < cells.length ? ref : null}
            inventoryType={inventory.type}
            inventoryGroups={inventory.groups}
            inventoryId={inventory.id}
          />
        ))}
      </div>
    </div>
  );
};

export default InventoryGrid;
