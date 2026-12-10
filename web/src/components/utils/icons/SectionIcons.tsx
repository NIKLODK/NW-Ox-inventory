import React from 'react';

const base = { width: '1.6vh', height: '1.6vh', viewBox: '0 0 24 24', fill: 'currentColor' };

export const UserIcon: React.FC = () => (
  <svg {...base}>
    <path d="M12 12a5 5 0 1 0 0-10 5 5 0 0 0 0 10Zm0 2c-4.42 0-8 2.24-8 5v1a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-1c0-2.76-3.58-5-8-5Z" />
  </svg>
);

export const PocketIcon: React.FC = () => (
  <svg {...base}>
    <path d="M4 4h16v7a8 8 0 0 1-16 0V4Zm3 3v4a5 5 0 0 0 10 0V7H7Z" />
  </svg>
);

export const BackpackIcon: React.FC = () => (
  <svg {...base}>
    <path d="M9 2h6a1 1 0 0 1 1 1v1.1A6 6 0 0 1 20 10v10a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V10a6 6 0 0 1 4-5.9V3a1 1 0 0 1 1-1Zm1 2v.02h4V4h-4Zm-2 10v2a1 1 0 0 0 1 1h6a1 1 0 0 0 1-1v-2H8Z" />
  </svg>
);

export const GroundIcon: React.FC = () => (
  <svg {...base}>
    <path d="M12 2 3 6.5v11L12 22l9-4.5v-11L12 2Zm0 2.24 6.2 3.1L12 10.44 5.8 7.34 12 4.24ZM5 9l6 3v7.5l-6-3V9Zm8 10.5V12l6-3v7.5l-6 3Z" />
  </svg>
);

export const BodyIcon: React.FC = () => (
  <svg {...base}>
    <path d="M12 2a2.5 2.5 0 1 1 0 5 2.5 2.5 0 0 1 0-5Zm-6 6h12a1 1 0 0 1 0 2h-4v4l2 7a1 1 0 0 1-1.92.56L12 16l-2.08 5.56A1 1 0 0 1 8 21l2-7v-4H6a1 1 0 0 1 0-2Z" />
  </svg>
);

export const ShopIcon: React.FC = () => (
  <svg {...base}>
    <path d="M4 4h16l1 5a3 3 0 0 1-5 2.24A3 3 0 0 1 12 12a3 3 0 0 1-4-.76A3 3 0 0 1 3 9l1-5Zm1 9.9V20a1 1 0 0 0 1 1h4v-5h4v5h4a1 1 0 0 0 1-1v-6.1a4.98 4.98 0 0 1-4-.7 5 5 0 0 1-4 .8 5 5 0 0 1-4-.8 4.98 4.98 0 0 1-2 .8Z" />
  </svg>
);

/** Silhuet der bruges når karakter-kameraet ikke er aktivt (fx i køretøj). */
export const Silhouette: React.FC = () => (
  <svg viewBox="0 0 120 300" className="character-silhouette">
    <defs>
      <linearGradient id="sil" x1="0" y1="0" x2="0" y2="1">
        <stop offset="0" stopColor="var(--accent)" stopOpacity="0.35" />
        <stop offset="1" stopColor="var(--accent)" stopOpacity="0.04" />
      </linearGradient>
    </defs>
    <path
      fill="url(#sil)"
      stroke="var(--accent)"
      strokeOpacity="0.35"
      strokeWidth="1"
      d="M60 8c11 0 19 9 19 21s-8 22-19 22-19-10-19-22S49 8 60 8Zm-14 48h28c14 0 22 7 24 20l8 62c1 6-3 10-8 10s-8-4-9-9l-7-50v62l4 120c0 7-5 11-11 11s-10-4-11-10l-4-96-4 96c-1 6-5 10-11 10s-11-4-11-11l4-120V89l-7 50c-1 5-4 9-9 9s-9-4-8-10l8-62c2-13 10-20 24-20Z"
    />
  </svg>
);
