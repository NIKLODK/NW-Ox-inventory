import React from 'react';

const Svg: React.FC<{ children: React.ReactNode }> = ({ children }) => (
  <svg
    viewBox="0 0 24 24"
    fill="none"
    stroke="currentColor"
    strokeWidth="1.6"
    strokeLinecap="round"
    strokeLinejoin="round"
  >
    {children}
  </svg>
);

export const ClothingIcons: Record<string, React.ReactNode> = {
  hat: (
    <Svg>
      <path d="M5 15c0-4.4 3.1-8 7-8s7 3.6 7 8" />
      <path d="M3 15h18c0 1.7-3 3-9 3s-9-1.3-9-3Z" />
    </Svg>
  ),
  ears: (
    <Svg>
      <path d="M8 9a4 4 0 1 1 8 0c0 2.5-2 3.5-2.6 5-.6 1.6-1.2 4-3.4 4a2.5 2.5 0 0 1-2.5-2.5" />
      <path d="M10.5 9.5a1.5 1.5 0 1 1 3 0c0 1-1 1.4-1 2.4" />
    </Svg>
  ),
  shirt: (
    <Svg>
      <path d="M8 4 4 6.5 5.5 10 7 9.3V20h10V9.3l1.5.7L20 6.5 16 4a4 4 0 0 1-8 0Z" />
    </Svg>
  ),
  jacket: (
    <Svg>
      <path d="M8 4 4 7v13h4V10M16 4l4 3v13h-4V10" />
      <path d="M8 4l4 5 4-5M12 9v11M8 20h8" />
    </Svg>
  ),
  bag: (
    <Svg>
      <rect x="4" y="8" width="16" height="12" rx="2" />
      <path d="M9 8V6a3 3 0 0 1 6 0v2" />
    </Svg>
  ),
  pants: (
    <Svg>
      <path d="M6 3h12l1 18h-5l-2-11-2 11H5L6 3Z" />
      <path d="M6 7h12" />
    </Svg>
  ),
  shoes: (
    <Svg>
      <path d="M3 17v-6l4-1 3 3 6 1c2.5.4 5 1.4 5 3v1H3Z" />
      <path d="M3 17h18v2H3z" />
    </Svg>
  ),
  mask: (
    <Svg>
      <path d="M3 9c3-1 6-1.5 9-1.5S18 8 21 9c0 5-4 8-9 8s-9-3-9-8Z" />
      <path d="M7 11h3M14 11h3" />
    </Svg>
  ),
  glasses: (
    <Svg>
      <circle cx="7" cy="14" r="3.5" />
      <circle cx="17" cy="14" r="3.5" />
      <path d="M10.5 14h3M3.5 14 2 9M20.5 14 22 9" />
    </Svg>
  ),
  vest: (
    <Svg>
      <path d="M8 3 5 6v14h14V6l-3-3-4 4-4-4Z" />
      <path d="M8 12h8M8 16h8" />
    </Svg>
  ),
  backpack: (
    <Svg>
      <path d="M6 10a6 6 0 0 1 12 0v10a1 1 0 0 1-1 1H7a1 1 0 0 1-1-1V10Z" />
      <path d="M9 4.5V3h6v1.5M9 14h6v4H9z" />
    </Svg>
  ),
  watch: (
    <Svg>
      <circle cx="12" cy="12" r="5" />
      <path d="M12 10v2l1.5 1M9 7.5 9.5 3h5l.5 4.5M9 16.5l.5 4.5h5l.5-4.5" />
    </Svg>
  ),
  bracelet: (
    <Svg>
      <ellipse cx="12" cy="12" rx="8" ry="5" />
      <ellipse cx="12" cy="12" rx="5" ry="2.5" />
    </Svg>
  ),
  chain: (
    <Svg>
      <path d="M5 4c0 6 3 10 7 10s7-4 7-10" />
      <path d="M12 14v2" />
      <path d="m12 16 2.5 2.5L12 21l-2.5-2.5L12 16Z" />
    </Svg>
  ),
};
