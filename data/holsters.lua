return {
    ["HolsterWeapons"] = {
        [`WEAPON_UNARMED`] = true,
        [`WEAPON_PISTOL`] = true,
        [`WEAPON_PISTOL_MK2`] = true,
        [`WEAPON_COMBATPISTOL`] = true,
        [`WEAPON_APPISTOL`] = true,
        [`WEAPON_PISTOL50`] = true,
        [`WEAPON_HEAVYPISTOL`] = true,
        [`WEAPON_VINTAGEPISTOL`] = true,
        [`WEAPON_STUNGUN`] = true,
        [`WEAPON_SNSPISTOL`] = true,
        [`WEAPON_SNSPISTOL_MK2`] = true,
        [`WEAPON_CERAMICPISTOL`] = true,
        [`WEAPON_REVOLVER`] = true,
        [`WEAPON_NAVYREVOLVER`] = true,
        [`WEAPON_GADGETPISTOL`] = true,
        -- Airsoft handled without holster restrictions
    },
    ["ValidPedHolsters"] = {
        [`mp_m_freemode_01`] = {
            [8] = {
                holsterAddWeapon = {
                    [175] = {
                        newVariation = 8,
                        newComponent = 175,
                    },
                    [210] = {
                        newVariation = 8,
                        newComponent = 209,
                    },
                    [212] = {
                        newVariation = 8,
                        newComponent = 211,
                    },
                    [214] = {
                        newVariation = 8,
                        newComponent = 213,
                    },   
                    [216] = {
                        newVariation = 8,
                        newComponent = 215,
                    },  
                    [218] = {
                        newVariation = 8,
                        newComponent = 217,
                    },  
                    [220] = {
                        newVariation = 8,
                        newComponent = 219,
                    },
                    [222] = {
                        newVariation = 8,
                        newComponent = 221,
                    },
                },
                holsterRemoveWeapon = {
                    [175] = {
                        newVariation = 8,
                        newComponent = 175,
                    },
                    [209] = {
                        newVariation = 8,
                        newComponent = 210,
                    },
                    [211] = {
                        newVariation = 8,
                        newComponent = 212,
                    },
                    [215] = {
                        newVariation = 8,
                        newComponent = 216,
                    },
                    [217] = {
                        newVariation = 8,
                        newComponent = 218,
                    },
                    [219] = {
                        newVariation = 8,
                        newComponent = 220,
                    },
                    [221] = {
                        newVariation = 8,
                        newComponent = 222,
                    },
                },
            },
            [10] = {
                holsterAddWeapon = {
                    [198] = {
                        newVariation = 10,
                        newComponent = 196,
                    },
                },
                holsterRemoveWeapon = {
                    [196] = {
                        newVariation = 10,
                        newComponent = 198,
                    },
                },
            },
        },
        [`mp_f_freemode_01`] = {  
            [7] = {
                holsterAddWeapon = {
                    [153] = {
                        newVariation = 7,
                        newComponent = 152,
                    },
                    [151] = {
                        newVariation = 7,
                        newComponent = 150,
                    },

                },
                holsterRemoveWeapon = {
                    [152] = {
                        newVariation = 7,
                        newComponent = 153,
                    },
                    [150] = {
                        newVariation = 7,
                        newComponent = 151,
                    },
                },
            },   
        },
        [`konrad_ped`] = { 
            [7] = { -- accessory slot i tøjmenuen
                holsterAddWeapon = {
                    [1] = {
                        newVariation = 7, -- accessory variation
                        newComponent = 1, -- hvor i accessory menuen hylsteret ligger
                    },
                },
                holsterRemoveWeapon = { -- kun  brugbart at ændre hvis man har et hylster uden pistolen i
                    [1] = {
                        newVariation = 7,
                        newComponent = 1,
                    },
                }
            }
        }
    }
}