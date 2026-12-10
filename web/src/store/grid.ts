// Sættes fra Lua ved 'init' (data/itemgrid.lua + convars).
export const GridConfig = {
  columns: 5,
  baseSlots: 50,
  baseWeight: 30000,
};

export const setGridConfig = (data?: Partial<typeof GridConfig>) => {
  if (!data) return;
  Object.assign(GridConfig, data);
};
