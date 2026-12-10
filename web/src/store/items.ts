import { ItemData } from '../typings/item';

// Udfyldes fra Lua ved 'init'. Værdierne herunder bruges kun i browser-preview.
const dev = (name: string, label: string, extra: Partial<ItemData> = {}): ItemData => ({
  name,
  label,
  stack: true,
  usable: true,
  close: false,
  count: 0,
  ...extra,
});

export const Items: {
  [key: string]: ItemData | undefined;
} = import.meta.env.DEV
  ? {
      water: dev('water', 'Water'),
      burger: dev('burger', 'Burger', { stack: false }),
      money: dev('money', 'Money', { rarity: 'uncommon' }),
      lockpick: dev('lockpick', 'Lockpick', { rarity: 'uncommon' }),
      phone: dev('phone', 'Phone', { stack: false, rarity: 'rare' }),
      bandage: dev('bandage', 'Bandage'),
      clothing: dev('clothing', 'Tøj', { stack: false }),
      radio: dev('radio', 'Radio', { stack: false, rarity: 'rare' }),
      armour: dev('armour', 'Bulletproof Vest', { stack: false, rarity: 'rare', size: 2 }),
      'ammo-9': dev('ammo-9', '9mm'),
      WEAPON_PISTOL: dev('WEAPON_PISTOL', 'Pistol', { stack: false, rarity: 'epic', size: 1 }),
      WEAPON_PUMPSHOTGUN: dev('WEAPON_PUMPSHOTGUN', 'Pump Shotgun', { stack: false, rarity: 'legendary', size: 2 }),
      WEAPON_ASSAULTRIFLE: dev('WEAPON_ASSAULTRIFLE', 'Assault Rifle', { stack: false, rarity: 'mythic', size: 3 }),
      ...Object.fromEntries(
        (
          [
            ['backpack_school', 'Skoletaske', 'common', 1, 5000, 5],
            ['backpack_small', 'Lille rygsæk', 'uncommon', 1, 10000, 10],
            ['backpack_medium', 'Rygsæk', 'rare', 2, 20000, 15],
            ['backpack_duffel', 'Sportstaske', 'rare', 2, 25000, 15],
            ['backpack_large', 'Stor rygsæk', 'epic', 2, 35000, 20],
            ['backpack_tactical', 'Taktisk rygsæk', 'legendary', 2, 40000, 25],
            ['backpack_hiking', 'Vandrerygsæk', 'mythic', 3, 50000, 30],
          ] as const
        ).map(([name, label, rarity, size, weight, slots]) => [
          name,
          dev(name, label, { stack: false, rarity, size, image: `images/${name}.png`, backpack: { weight, slots } }),
        ])
      ),
    }
  : {};
