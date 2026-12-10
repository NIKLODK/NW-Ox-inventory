import React from 'react';
import { Locale } from '../../store/locale';

export type ZoneKey = 'head' | 'torso' | 'larm' | 'rarm' | 'lleg' | 'rleg';

export type HealthData = {
  source?: string;
  health: number;
  armour: number;
  bleeding: number;
  pulse?: number;
  criticalPulse?: boolean;
  stage: 'none' | 'bleeding' | 'death' | 'recovering' | string;
  zones: Record<ZoneKey, { level: number; type?: string; x?: number | null; y?: number | null }>;
};

const LEVEL_COLORS = ['transparent', '#e8c14a', '#e5832f', '#e5383b'];
const ZONES: ZoneKey[] = ['head', 'torso', 'larm', 'rarm', 'lleg', 'rleg'];

const t = (key: string, fallback: string) => Locale[key] || fallback;

/** Skade-markører direkte på karakteren (skærm-position fra knoglerne i spillet) */
const HealthOverlay: React.FC<{ data?: HealthData }> = ({ data }) => (
  <>
    {ZONES.map((zone) => {
      const w = data?.zones?.[zone];
      if (!w || !w.level || w.x === undefined || w.x === null || w.y === undefined || w.y === null) return null;

      return (
        <div
          key={zone}
          className={`injury-marker level-${w.level}`}
          style={
            {
              position: 'fixed',
              left: `${w.x * 100}vw`,
              top: `${w.y * 100}vh`,
              '--injury': LEVEL_COLORS[w.level],
            } as React.CSSProperties
          }
        >
          <span className="injury-dot" />
          <span className="injury-label">
            {t(`ui_zone_${zone}`, zone)}
            <em>
              {t(`ui_wound_${w.level}`, '')}
              {w.type ? ` · ${t(`ui_wound_${w.type}`, w.type)}` : ''}
            </em>
          </span>
        </div>
      );
    })}
  </>
);

export default HealthOverlay;
