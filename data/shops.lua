---wip types

---@class OxShop
---@field name string
---@field label? string
---@field blip? { id: number, colour: number, scale: number }
---@field inventory { name: string, price: number, count?: number, currency?: string }
---@field locations? vector3[]
---@field targets? { loc: vector3, length: number, width: number, heading: number, minZ: number, maxZ: number, distance: number, debug?: boolean, drawSprite?: boolean }[]
---@field groups? string | string[] | table<string, number>
---@field model? number[]

return {
	Liquor = {
		name = 'Spiritusbutik',
		blip = {
			id = 93, colour = 69, scale = 0.7
		}, inventory = {
			{ name = 'water', price = 10, count = 100 },
			{ name = 'cola', price = 10, count = 100 },
			{ name = 'beer', price = 15, count = 100 },
			{ name = 'ambeer', price = 15, count = 100 },
			{ name = 'corona', price = 15, count = 100 },
			{ name = 'housered', price = 15, count = 100 },
			{ name = 'jack_daniels', price = 15, count = 100 },
			{ name = 'pisswaser1', price = 15, count = 100 },
			{ name = 'pisswaser2', price = 15, count = 100 },
			{ name = 'pisswaser3', price = 15, count = 100 },
			{ name = 'schnapps', price = 15, count = 100 },
			{ name = 'stronzo_beer', price = 15, count = 100 },
			{ name = 'vodka', price = 15, count = 100 },
			{ name = 'cervenaflasa', price = 15, count = 100 },
			{ name = 'bielaflasa', price = 15, count = 100 },
			{ name = 'ruzovaflasa', price = 15, count = 100 },


		}, locations = {
			vec3(1135.808, -982.281, 46.415),
			vec3(-1222.915, -906.983, 12.326),
			vec3(-1487.553, -379.107, 40.163),
			vec3(-2968.243, 390.910, 15.043),
			vec3(1166.024, 2708.930, 38.157),
			vec3(1392.562, 3604.684, 34.980),
			vec3(-1393.409, -606.624, 30.319)
		}, targets = {
			{ loc = vec3(1134.9, -982.34, 46.41), length = 0.5, width = 0.5, heading = 96.0, minZ = 46.4, maxZ = 46.8, distance = 1.5, },
			{ loc = vec3(-1222.33, -907.82, 12.43), length = 0.6, width = 0.5, heading = 32.7, minZ = 12.3, maxZ = 12.7, distance = 1.5 },
			{ loc = vec3(-1486.67, -378.46, 40.26), length = 0.6, width = 0.5, heading = 133.77, minZ = 40.1, maxZ = 40.5, distance = 1.5 },
			{ loc = vec3(-2967.0, 390.9, 15.14), length = 0.7, width = 0.5, heading = 85.23, minZ = 15.0, maxZ = 15.4, distance = 1.5 },
			{ loc = vec3(1165.95, 2710.20, 38.26), length = 0.6, width = 0.5, heading = 178.84, minZ = 38.1, maxZ = 38.5, distance = 1.5 },
			{ loc = vec3(1393.0, 3605.95, 35.11), length = 0.6, width = 0.6, heading = 200.0, minZ = 35.0, maxZ = 35.4, distance = 1.5 }
		}
	},


	PoliceArmoury = {
		name = 'våbenskab',
		groups = shared.police,
		inventory = {
			{ name = 'dashcam', price = 0},
            { name = 'bodycam', price = 0},
            { name = 'fingerprint_scanner', price = 0},
            { name = 'megaphone', price = 0},
            { name = 'wheel_clamp', price = 0},
            { name = 'breathalyzer', price = 0},
            { name = 'police_shield' , price = 0},
            { name = 'WEAPON_RADAR', price = 0},
            { name = 'spike_strip', price = 0},
            { name = 'police_diving_suit', price = 0},
            { name = 'tracking_band', price = 0},
            { name = 'body_cam', price = 0},
			{ name = 'phone', price = 0},
            { name = 'radio', price = 0},
			{ name = 'prison_tablet', price = 0},
            { name = 'handcuffs', price = 0},
			{ name = 'cable_ties', price = 0},
			{ name = 'mouthtape', price = 0},
			{ name = 'police-ammo9', price = 0},
			{ name = 'police-rifle2', price = 0},
			{ name = 'police-rifle', price = 0},
			{ name = 'ammo-taser', price = 0},
--			{ name = 'ammo-airsoft', price = 0},
--			{ name = 'WEAPON_AIRSOFTPISTOL', price = 0},
--			{ name = 'WEAPON_AIRSOFTSMG', price = 0},
--			{ name = 'WEAPON_AIRSOFTCARBINE', price = 0},
			{ name = 'policeplate', price = 0},
			{ name = 'policearmor', price = 0},
			{ name = 'WEAPON_PEPPERSPRAY', price = 0},	
			{ name = 'WEAPON_FLASHLIGHT', price = 0},
            { name = 'WEAPON_NIGHTSTICK', price = 0},
			{name = 'WEAPON_COMBATPISTOL', price = 0},
			{name = 'weapon_heavypistol', price = 0},
			{name = 'WEAPON_STUNGUN', price = 0},
			{name = 'weapon_smg', price = 0},
			{name = 'weapon_pumpshotgun', price = 25},
			{name = 'weapon_carbinerifle', price = 0},
			{ name = 'scope', price = 0},
			{ name = 'silencer', price = 0},
			{ name = 'grip', price = 0},
			{ name = 'clip', price = 0},
			{ name = 'flashlight', price = 0},
			{ name = 'bandage', price = 0},
			{ name = 'burger', price = 0},
			{ name = 'water', price = 0},
		}, targets = {
			-- Våbenmester-NPC. Samme steder som binder-tablet logger udlevering fra (ARMOURY_SPOTS).
			-- Ped-z er fødderne, altså spillerens z - 1.0. Spillerposition MRPD: vec3(458.2785, -998.2581, 30.7107)
			{ ped = `s_m_y_cop_01`, scenario = 'WORLD_HUMAN_GUARD_STAND', loc = vec3(458.2785, -998.2581, 29.7107), length = 1.0, width = 1.0, heading = 92.6899, minZ = 29.7, maxZ = 31.7, distance = 2.5 }, --MRPD
			{ ped = `s_m_y_cop_01`, scenario = 'WORLD_HUMAN_GUARD_STAND', loc = vec3(1844.24, 3693.92, 34.25), length = 1.0, width = 1.0, heading = 9.94, minZ = 34.2, maxZ = 36.2, distance = 2.5 }, --Sandy PD
--			{ loc = vec3(-1035.1886, -822.6870, 10.9516), length = 1.0, width = 3.0, heading = 37.2899, minZ = 4.0, maxZ = 8.0, distance = 6.0 } --VPD ( Vespucci)
		}
	},


	Koleskab= {
		name = 'Køleskab',
		inventory = {
			{ name = 'water', price = 0 },
			{ name = 'burger', price = 0 },
			{ name = 'citroncake', price = 0 }, 
		},
		model = {
			`v_res_tre_fridge`, `prop_fridge_03`
		}
	},

	CoffeeMachine = {
		name = 'Coffee Machine',
		inventory = {
			{ name = 'coffee', price = 10, count = 100 },
		},
		model = {
			`prop_vend_coffe_01`
		}
	},

	VendingMachineDrinks = {
		name = 'Vending Machine',
		inventory = {
			{ name = 'cola', price = 10, count = 100 },
			{ name = 'ecola_light', price = 10, count = 100 },
			{ name = 'cocainecan', price = 10, count = 100 },
			{ name = 'sprunk', price = 10, count = 100 },
			{ name = 'sprunklight', price = 10, count = 100 },
		},
		model = {
			`prop_vend_soda_02`, `prop_vend_water_01`, `prop_vend_soda_01`
		}
	}
}
