return {
	['blue_keycard'] = {
    label = 'Blue Keycard', description = 'Et blåt nøglekort til sikrede områder.',
    weight = 100,
    stack = false
},

	['purple_keycard'] = {
    label = 'Purple Keycard', description = 'Et lilla nøglekort til sikrede områder.',
    weight = 100,
    stack = false
},

["courier_tablet"] = {
    label = "Post Tablet",
    weight = 1000,
    client = {
      event = "op-courier:openCourierTablet",
    }
},
['pawn_tablet'] = {
    label = 'Tablet',
    weight = 1000,
    stack = false,
    close = true,

    client = {
        image = 'tablet.png',
        event = 'pawnshop:useTablet'
    }
},

['warehouse_key'] = {
	label = 'Warehouse Key',
	weight = 25,
},

--nyt script

['downpipe'] = {
    label = 'Downpipe', weight = 
	3500, stack = true, close = true,
    description = 'Verbesserter Abgaskrümmer für mehr Durchsatz (+4%)'
},
['straightpipe'] = {
    label = 'Straight Pipe', 
	weight = 3000, stack = true, close = true,
    description = 'Gerades Abgasrohr (+1%) — Teil für den Flammenwerfer'
},
['endschalldaempfer'] = {
    label = 'Endschalldämpfer', 
	weight = 4000, stack = true, close = true,
    description = 'Sport-Endtopf — schaltet die Mega Flammen frei'
},
['ladeluftkuehler'] = {
    label = 'Ladeluftkühler', 
	weight = 5000, stack = true, close = true,
    description = 'Kühlere Ansaugluft für mehr Leistung (+2%)'
},
['airfilter'] = {
    label = 'Air Filter', 
	weight = 1000, stack = true, close = true,
    description = 'Sport-Luftfilter mit höherem Durchsatz (+2%)'
},
['turbo'] = {
    label = 'Turbo Upgrade', 
	weight = 8000, stack = true, close = true,
    description = 'Größerer Lader für deutlich mehr Druck (+9%)'
},

-- ── ECU Software ──────────────────────────
['ecustage1'] = {
    label = 'ECU Stage 1', 
	weight = 200, stack = true, close = true,
    description = 'Software-Optimierung (+3%) — schaltet Pop & Bang frei'
},
['ecustage2'] = {
    label = 'ECU Stage 2', 
	weight = 200, stack = true, close = true,
    description = 'Aggressive Map (+5%) — ersetzt Stage 1'
},
['ecustage3'] = {
    label = 'ECU Stage 3', 
	weight = 200, stack = true, close = true,
    description = 'Race-Map (+6%) — Teil für den Flammenwerfer, ersetzt Stage 2'
},
['getriebeflash'] = {
    label = 'Getriebe-Flash', 
	weight = 200, stack = true, close = true,
    description = 'Getriebe-Software — schaltet den Schalt-Pop frei'
},
['driftflash'] = {
    label = 'Differential-Flash', 
	weight = 200, stack = true, close = true,
    description = 'Differential-Software — schaltet den Drift-Modus frei'
},
['antilagflash'] = {
    label = 'Anti-Lag-Flash', 
	weight = 200, stack = true, close = true,
    description = 'Anti-Lag / Launch Control Software'
},

-- ── Werkzeug ──────────────────────────────
['obdadapter'] = {
    label = 'OBD Adapter', 
	weight = 500, stack = true, close = true,
    description = 'Nødvendigt for at åbne ECU Tune-menuen'
},
['ecurepair'] = {
    label = 'ECU Reparatur-Kit', 
	weight = 1500, stack = true, close = true,
    description = 'Reparerer en ødelagt styreenhed'
},

['casinochips'] = {
    label = 'Casino Chips',
    weight = 0,
    stack = true,
    close = true,
    description = 'Casino chips for table games',
},

['antilag'] = {
    label = 'AntiLag',
    weight = 0,
    stack = true,
    close = true,
    description = 'Antilag',
},

-- Optional: only if you use cashier item exchange / marked chips
['marked_casino_chips'] = {
    label = 'Marked Casino Chips',
    weight = 0,
    stack = true,
    close = true,
    description = 'Marked casino chips from item exchange',
},
    ['houston_mdt'] = {
        label = 'Houston Tablet',
        weight = 500,
        stack = false,
        close = true,
        description = 'Houston MDT-tablet',
        client = {
            export = 'Houston.useMDT',
        },
    },

    -- Physical printed paper – use from inventory to read contents
-- ["low_printer"] = {
--   label = "lille printer",
--   weight = 500,
--   stack = true,
--   close = true,
--   client = {
--     export = 'mt_printers.usePrinter'
--   }
-- },
-- ["print_document"] = {
--   label = "Printed document",
--   weight = 0,
--   stack = true,
--   close = true,
--   client = {
--     export = 'mt_printers.useDocument'
--   }
-- },
-- ["printer_paper"] = {
--   label = "Blank paper",
--   weight = 0,
--   stack = true,
--   close = true,
-- },

	['nitrous'] = {
        label = 'Lattergas',
        weight = 2000,
        stack = true,
        close = true,
        description = 'Beholder med lattergas til hastighedsboost.'
    },

	['harness'] = {
        label = 'Sikkerhedssele',
        weight = 200,
        stack = true,
        close = true,
        description = 'En højtydende racerkurv til at holde dig fast i sædet under stød.'
    },

	['spark_plugs'] = {
        label = 'Tændrør',
        weight = 100,
        stack = true,
        close = true,
        description = 'Standard tændrør til motorvedligeholdelse.'
    },

	['engine_oil'] = {
        label = 'Motorolie',
        weight = 500,
        stack = true,
        close = true,
        description = 'Beholder med høj kvalitet motorolie.'
    },

	['oil_filter'] = {
        label = 'Oliefilter',
        weight = 200,
        stack = true,
        close = true,
        description = 'Udskiftningsoljefilter til køretøjsmotorer.'
    },

	['air_filter'] = {
        label = 'Luftfilter',
        weight = 300,
        stack = true,
        close = true,
        description = 'Højstrømningsluftfilter for bedre motorydelse.'
    },

	['tires'] = {
        label = 'Dæk',
        weight = 5000,
        stack = true,
        close = true,
        description = 'Sæt med udskiftningsdæk til køretøjer.'
    },

	['brakeparts'] = {
        label = 'Bremsedele',
        weight = 1500,
        stack = true,
        close = true,
        description = 'Væsentlige komponenter til reparation af bremsesystemet.'
    },

	['suspension_parts'] = {
        label = 'Affjedringsdele',
        weight = 2500,
        stack = true,
        close = true,
        description = 'Tungt belastede affjedringskomponenter.'
    },

	['clutch'] = {
        label = 'Kobling',
        weight = 3000,
        stack = true,
        close = true,
        description = 'Tungt belastet koblingsenhed.'
    },

	['engine_pistons'] = {
        label = 'Motorstempler',
        weight = 2000,
        stack = true,
        close = true,
        description = 'Smedet aluminiums motorstempler.'
    },

	['radiator'] = {
        label = 'Køler',
        weight = 4000,
        stack = true,
        close = true,
        description = 'Ydelsesorienteret motorradiator.'
    },

	['fuel_pump'] = {
        label = 'Brændstofpumpe',
        weight = 1000,
        stack = true,
        close = true,
        description = 'Højt tryks brændstofpumpe.'
    },

	['alternator_battery'] = {
        label = 'Generator / Batteri',
        weight = 5000,
        stack = true,
        close = true,
        description = 'Køretøjets generator- og batterisystem.'
    },

	['piston_repair_kit'] = {
        label = 'Stempelreparationssæt',
        weight = 500,
        stack = true,
        close = true,
        description = 'Værktøj og dele til reparation af motorstempler.'
    },

	['radiator_repair_kit'] = {
        label = 'Kølerreparationssæt',
        weight = 500,
        stack = true,
        close = true,
        description = 'Værktøj og dele til reparation af køretøjsradiatorer.'
    },

	['fuel_pump_repair_kit'] = {
        label = 'Brændstofpumpereparationssæt',
        weight = 500,
        stack = true,
        close = true,
        description = 'Værktøj og dele til reparation af brændstofpumper.'
    },

	['alternator_repair_kit'] = {
        label = 'Generatorreparationssæt',
        weight = 500,
        stack = true,
        close = true,
        description = 'Værktøj og dele til reparation af generatorer.'
    },

	['body_repair_kit'] = {
        label = 'Karrosserireparationssæt',
        weight = 1000,
        stack = true,
        close = true,
        description = 'Værktøj og materialer til karrosserireparation.'
    },

	['brake_pads_repair'] = {
        label = 'Bremseklodsreparation',
        weight = 400,
        stack = true,
        close = true,
        description = 'Sæt til udskiftning af slidte bremseklodser.'
    },

	['suspension_repair'] = {
        label = 'Affjedringsreparation',
        weight = 800,
        stack = true,
        close = true,
        description = 'Værktøj og dele til vedligeholdelse af affjedringen.'
    },

	['clutch_repair'] = {
        label = 'Koblingsreparation',
        weight = 800,
        stack = true,
        close = true,
        description = 'Værktøj og dele til vedligeholdelse af koblingen.'
    },

	['engine_box_tier1'] = {
        label = 'Motorboks (Tier 1)',
        weight = 10000,
        stack = true,
        close = true,
        description = 'Indeholder motorkomponenter i tier 1.',
        client = {
            image = "parts_box.png",
        }
    },

	['engine_box_tier2'] = {
        label = 'Motorboks (Tier 2)',
        weight = 12000,
        stack = true,
        close = true,
        description = 'Indeholder motorkomponenter i tier 2.',
        client = {
            image = "parts_box.png",
        }
    },

	['engine_box_tier3'] = {
        label = 'Motorboks (Tier 3)',
        weight = 15000,
        stack = true,
        close = true,
        description = 'Indeholder motorkomponenter i tier 3.',
        client = {
            image = "parts_box.png",
        }
    },

	['engine_box_tier4'] = {
        label = 'Motorboks (Tier 4)',
        weight = 20000,
        stack = true,
        close = true,
        description = 'Indeholder motorkomponenter i tier 4.',
        client = {
            image = "parts_box.png",
        }
    },

	['piston_s1'] = {
        label = 'Stempel (S1)',
        weight = 2000,
        stack = true,
        close = true,
        description = 'Ydelsestempler i trin 1.',
        client = {
            image = 'engine_pistons.png',
        }
    },

	['piston_s2'] = {
        label = 'Stempel (S2)',
        weight = 2100,
        stack = true,
        close = true,
        description = 'Ydelsestempler i trin 2.',
        client = {
            image = 'engine_pistons.png',
        }
    },

	['piston_s3'] = {
        label = 'Stempel (S3)',
        weight = 2200,
        stack = true,
        close = true,
        description = 'Ydelsestempler i trin 3.',
        client = {
            image = 'engine_pistons.png',
        }
    },

	['piston_s4'] = {
        label = 'Stempel (S4)',
        weight = 2300,
        stack = true,
        close = true,
        description = 'Ydelsestempler i trin 4.',
        client = {
            image = 'engine_pistons.png',
        }
    },

	['crankshaft_s1'] = {
        label = 'Krumtapaksel (S1)',
        weight = 5000,
        stack = true,
        close = true,
        description = 'Letvægts krumtapaksel i trin 1.',
        client = {
            image = 'engine_crankshaft.png',
        }
    },

	['crankshaft_s2'] = {
        label = 'Krumtapaksel (S2)',
        weight = 5100,
        stack = true,
        close = true,
        description = 'Letvægts krumtapaksel i trin 2.',
        client = {
            image = 'engine_crankshaft.png',
        }
    },

	['crankshaft_s3'] = {
        label = 'Krumtapaksel (S3)',
        weight = 5200,
        stack = true,
        close = true,
        description = 'Letvægts krumtapaksel i trin 3.',
        client = {
            image = 'engine_crankshaft.png',
        }
    },

	['crankshaft_s4'] = {
        label = 'Krumtapaksel (S4)',
        weight = 5300,
        stack = true,
        close = true,
        description = 'Letvægts krumtapaksel i trin 4.',
        client = {
            image = 'engine_crankshaft.png',
        }
    },

	['valves_s1'] = {
        label = 'Ventiler (S1)',
        weight = 100,
        stack = true,
        close = true,
        description = 'Højtydende motorventiler trin 1.',
        client = {
            image = 'engine_valves.png',
        }
    },

	['valves_s2'] = {
        label = 'Ventiler (S2)',
        weight = 110,
        stack = true,
        close = true,
        description = 'Højtydende motorventiler trin 2.',
        client = {
            image = 'engine_valves.png',
        }
    },

	['valves_s3'] = {
        label = 'Ventiler (S3)',
        weight = 120,
        stack = true,
        close = true,
        description = 'Højtydende motorventiler trin 3.',
        client = {
            image = 'engine_valves.png',
        }
    },

	['valves_s4'] = {
        label = 'Ventiler (S4)',
        weight = 130,
        stack = true,
        close = true,
        description = 'Højtydende motorventiler trin 4.',
        client = {
            image = 'engine_valves.png',
        }
    },

	['supercharger_s3'] = {
        label = 'Kompressor (S3)',
        weight = 5000,
        stack = true,
        close = true,
        description = 'Topmoderne kompressor trin 3.'
    },

	['supercharger_s4'] = {
        label = 'Kompressor (S4)',
        weight = 5500,
        stack = true,
        close = true,
        description = 'Ekstrem turbo-kompressor trin 4.'
    },

	['engine_stage1'] = {
        label = 'Motor (trin 1)',
        weight = 50000,
        stack = true,
        close = true,
        description = 'Færdig motor i trin 1.'
    },

	['engine_stage2'] = {
        label = 'Motor (trin 2)',
        weight = 55000,
        stack = true,
        close = true,
        description = 'Færdig motor i trin 2.'
    },

	['engine_stage3'] = {
        label = 'Motor (trin 3)',
        weight = 60000,
        stack = true,
        close = true,
        description = 'Færdig motor i trin 3.'
    },

	['engine_stage4'] = {
        label = 'Motor (trin 4)',
        weight = 65000,
        stack = true,
        close = true,
        description = 'Færdig motor i trin 4.'
    },

	['trans_manual'] = {
        label = 'Manuel gearkasse',
        weight = 15000,
        stack = true,
        close = true,
        description = 'Tunglastet manuel gearkasse.'
    },

	['trans_auto_race'] = {
        label = 'Race-automatisk gearkasse',
        weight = 16000,
        stack = true,
        close = true,
        description = 'Højhastigheds race-automatisk gearkasse.'
    },

	['gearbox_parts'] = {
        label = 'Gearkassedele',
        weight = 1000,
        stack = true,
        close = true,
        description = 'Indvendige komponenter til reparation af gearkasse.'
    },

	['gearbox_repair_kit'] = {
        label = 'Gearkassereparationssæt',
        weight = 500,
        stack = true,
        close = true,
        description = 'Værktøj og dele til vedligeholdelse af gearkassen.'
    },

	['wheel_weights'] = {
        label = 'Hjulvægte',
        weight = 50,
        stack = true,
        close = true,
        description = 'Vægte til afbalancering af køretøjets hjul.'
    },

	['turbo_27mm'] = {
        label = 'Turbo (27 mm)',
        weight = 2000,
        stack = true,
        close = true,
        description = 'Lille ydelsesturbolader på 27 mm.',
        client = {
            image = 'turbo.png',
        }
    },

	['turbo_35mm'] = {
        label = 'Turbo (35 mm)',
        weight = 2500,
        stack = true,
        close = true,
        description = 'Mellemstor ydelsesturbolader på 35 mm.',
        client = {
            image = 'turbo.png',
        }
    },

	['turbo_42mm'] = {
        label = 'Turbo (42 mm)',
        weight = 3000,
        stack = true,
        close = true,
        description = 'Stor ydelsesturbolader på 42 mm.',
        client = {
            image = 'turbo.png',
        }
    },

	['turbo_52mm'] = {
        label = 'Turbo (52 mm)',
        weight = 3500,
        stack = true,
        close = true,
        description = 'Ekstra stor ydelsesturbolader på 52 mm.',
        client = {
            image = 'turbo.png',
        }
    },

	['turbo_100mm'] = {
        label = 'Turbo (100 mm)',
        weight = 5000,
        stack = true,
        close = true,
        description = 'Ekstrem ydelsesturbolader på 100 mm.',
        client = {
            image = 'turbo.png',
        }
    },

	['mechanical_receipt'] = {
        label = 'Mekanisk kvittering',
        weight = 10,
        stack = true,
        close = true,
        description = 'Udskrevet kvittering for udførte tjenester.'
    },

	['turbo_repair_kit'] = {
        label = 'Turboreparationssæt',
        weight = 500,
        stack = true,
        close = true,
        description = 'Værktøj og dele til vedligeholdelse af turboladeren.'
    },

	['mod_report'] = {
        label = 'Modifikationsrapport',
        weight = 10,
        stack = true,
        close = true,
        description = 'Officiel rapport med detaljer om køretøjsmodifikationer.'
    },

	['tuning_chip'] = {
        label = 'Tuningchip',
        weight = 50,
        stack = true,
        close = true,
        description = 'Elektronisk chip til motor-ECU-indstilling.'
    },

	['tuning_tablet'] = {
        label = 'Tuningtablet',
        weight = 500,
        stack = false,
        close = true,
        description = 'Bærbar tablet til adgang til køretøjets ECU.'
    },

	['management_tablet'] = {
        label = 'Ledelsestablet',
        weight = 500,
        stack = false,
        close = true,
        description = 'Professionel tablet til buteejere til at styre virksomheden.'
    },

	['turbo'] = {
        label = 'Turbo',
        weight = 2000,
        stack = true,
        close = true,
        description = 'Lille ydelsesturbolader på 27 mm.'
    },

	['advanced_repair_kit'] = { 
        label = 'Avanceret reparationssæt', description = 'Avanceret reparationssæt.', 
        weight = 2000,
        client = {
            image = 'advancedrepairkit.png',
        }
    },

	['repair_kit'] = { 
        label = 'Grundlæggende reparationssæt', description = 'Grundlæggende reparationssæt.', 
        weight = 1000,
        client = {
            image = 'repairkit.png',
        }
    },

	['heli_repair_kit'] = { 
        label = 'Helikopterreparationssæt', description = 'Helikopterreparationssæt.',
        weight = 2500,
        client = {
            image = 'heli_repair_kit.png',
        }
    },

	['cleaning_kit'] = {
		label = 'Cleaning Kit', description = 'Rengøringssæt til køretøjer.',
		weight = 500,
		stack = true,
		close = true,
	},

	['carpolish_low'] = { 
        label = 'Basis poleringssæt', description = 'Basis poleringssæt.', 
        weight = 500 
    },

	['carpolish_medium'] = { 
        label = 'Avanceret poleringssæt', description = 'Avanceret poleringssæt.', 
        weight = 500 
    },

	['carpolish_high'] = { 
        label = 'Premium poleringssæt', description = 'Premium poleringssæt.',
        weight = 500 
    },

	['tire_street'] = {
        label = 'Bydæk',
        weight = 2000,
        stack = true,
        close = true,
        description = 'Dækprofil til street-performance.'
    },

	['tire_sport'] = {
        label = 'Sportdæk',
        weight = 2000,
        stack = true,
        close = true,
        description = 'Højtydende sportdækprofil.'
    },

	['tire_race'] = {
        label = 'Racerdæk',
        weight = 2000,
        stack = true,
        close = true,
        description = 'Professionel racerdækprofil.'
    },

	['tire_semislick'] = {
        label = 'Semi-slick dæk',
        weight = 2000,
        stack = true,
        close = true,
        description = 'Semi-slick dækprofil til banebrug.'
    },

	['tire_slick'] = {
        label = 'Slick dæk',
        weight = 2000,
        stack = true,
        close = true,
        description = 'Full-slick dækprofil til maksimal greb på banen.'
    },

	['tire_drift'] = {
        label = 'Driftsdæk',
        weight = 2000,
        stack = true,
        close = true,
        description = 'Lavgrebende drift-dækprofil.'
    },

	['trans_semi_dct'] = { label = 'Semi-DCT gearkasse', weight = 16000, stack = true, close = true, description = 'Semi-automatisk dobbeltkoblingsgearkasse.' },

	['gear_sound_german'] = { label = 'Tysk gearlyd', description = 'Tysk gearlyd.', weight = 10, stack = true, close = true },

	['gear_sound_italian'] = { label = 'Italiensk gearlyd', description = 'Italiensk gearlyd.', weight = 10, stack = true, close = true },

	['gear_sound_race'] = { label = 'Race gearlyd', description = 'Race gearlyd.', weight = 10, stack = true, close = true },

	['gear_sound_muscle'] = { label = 'Muskel gearlyd', description = 'Muskel gearlyd.', weight = 10, stack = true, close = true },

	['gear_sound_vintage'] = { label = 'Vintage gearlyd', description = 'Vintage gearlyd.', weight = 10, stack = true, close = true },

	['gear_sound_race_seq'] = { label = 'Sekventiel race lyd', description = 'Sekventiel race lyd.', weight = 10, stack = true, close = true },

	['dyno_paper'] = { label = 'Dynorunpapir', weight = 5, stack = true, close = true, description = 'Officielle dynoresultater.' },

	['spoiler_part'] = { label = 'Spoileropgradering', description = 'Spoileropgradering.', weight = 1500, stack = true, close = true },

	['front_bumper_part'] = { label = 'Forreste stødtangopgradering', description = 'Forreste stødtangopgradering.', weight = 3000, stack = true, close = true },

	['rear_bumper_part'] = { label = 'Bagerste stødtangopgradering', description = 'Bagerste stødtangopgradering.', weight = 3000, stack = true, close = true },

	['side_skirt_part'] = { label = 'Sideskørtopgradering', description = 'Sideskørtopgradering.', weight = 2000, stack = true, close = true },

	['exhaust_part'] = { label = 'Udstødningsopgradering', description = 'Udstødningsopgradering.', weight = 1500, stack = true, close = true },

	['frame_part'] = { label = 'Rollcage & rammeopgradering', description = 'Rollcage & rammeopgradering.', weight = 4000, stack = true, close = true },

	['grille_part'] = { label = 'Grillopgradering', description = 'Grillopgradering.', weight = 1000, stack = true, close = true },

	['hood_part'] = { label = 'Motorhjelmopgradering', description = 'Motorhjelmopgradering.', weight = 2500, stack = true, close = true },

	['fender_part'] = { label = 'Skærmopgradering', description = 'Skærmopgradering.', weight = 2000, stack = true, close = true },

	['roof_part'] = { label = 'Tagopgradering', description = 'Tagopgradering.', weight = 2000, stack = true, close = true },

	['horn_part'] = { label = 'Hornopgradering', description = 'Hornopgradering.', weight = 500, stack = true, close = true },

	['plate_holder'] = { label = 'Nummerpladeholderopgradering', description = 'Nummerpladeholderopgradering.', weight = 500, stack = true, close = true },

	['trim_part'] = { label = 'Trimopgradering', description = 'Trimopgradering.', weight = 1000, stack = true, close = true },

	['ornament_part'] = { label = 'Ornamentopgradering', description = 'Ornamentopgradering.', weight = 500, stack = true, close = true },

	['dial_design_part'] = { label = 'Urdesignopgradering', description = 'Urdesignopgradering.', weight = 500, stack = true, close = true },

	['steering_wheel_part'] = { label = 'Ratopgradering', description = 'Ratopgradering.', weight = 1000, stack = true, close = true },

	['shifter_part'] = { label = 'Gearknapopgradering', description = 'Gearknapopgradering.', weight = 800, stack = true, close = true },

	['plaque_part'] = { label = 'Plaketteopgradering', description = 'Plaketteopgradering.', weight = 200, stack = true, close = true },

	['hydraulic_kit'] = { label = 'Hydraulikkit', description = 'Hydraulikkit.', weight = 3500, stack = true, close = true },

	['livery_wrap'] = { label = 'Livery-wrap', description = 'Livery-wrap.', weight = 500, stack = true, close = true },

	['paint_can'] = { label = 'Malingdåse', description = 'Malingdåse.', weight = 1000, stack = true, close = true },

	['rim_set'] = { label = 'Eftermarkedsfælge-sæt', description = 'Eftermarkedsfælge-sæt.', weight = 2500, stack = true, close = true },

	['xenon_kit'] = { label = 'Xenonlyskit', description = 'Xenonlyskit.', weight = 1000, stack = true, close = true },

	['neon_kit'] = { label = 'Neonunderglowkit', description = 'Neonunderglowkit.', weight = 1500, stack = true, close = true },

	['armor_plate'] = { label = 'Panserplade', description = 'Panserplade.', weight = 5000, stack = true, close = true },

	['washer_machine'] = {
	label = 'Hvidvask-maskine',
	weight = 15000,
	stack = false,
	close = true,
	consume = 0,
	description = 'Vasker sorte penge til hvide. Hent pengene ved maskinen når den er færdig.',
},

	['vindrue'] = {
    label = 'Rød vindrue',
    weight = 50,
    stack = true,
    close = true,
    description = 'Friske røde vindruer fra vingården',
},

	['vindrue_hvid'] = {
    label = 'Hvid vindrue',
    weight = 50,
    stack = true,
    close = true,
    description = 'Friske hvide vindruer fra vingården',
},

	['sukker'] = {
    label = 'Sukker',
    weight = 40,
    stack = true,
    close = true,
    description = 'Bruges til søde vine og gæring',
},

	['gaer'] = {
    label = 'Gær',
    weight = 30,
    stack = true,
    close = true,
    description = 'Nødvendig til gæring af most',
},

	['honning'] = {
    label = 'Honning',
    weight = 40,
    stack = true,
    close = true,
    description = 'Til dessertvin, gløgg og portvin',
},

	['kork'] = {
    label = 'Korkprop',
    weight = 20,
    stack = true,
    close = true,
    description = 'Bruges når du tapper vin på flaske',
},

	['flaske_tom'] = {
    label = 'Tom flaske',
    weight = 100,
    stack = true,
    close = true,
    description = 'Tom vinflaske klar til tapning',
},

	['filter'] = {
		label = 'Filter',
		weight = 500,
		stack = true,
		close = true,
		description = 'Filter',
		client = {
			image = 'filter.png',
		},
	},

	['krydderi'] = {
    label = 'Vinkrydderi',
    weight = 25,
    stack = true,
    close = true,
    description = 'Krydderi til gløgg og kraftig vin',
},

	['vinsaks'] = {
    label = 'Vinsaks',
    weight = 300,
    stack = false,
    close = true,
    description = 'Giver flere vindruer når du plukker',
},

	['vin_boks'] = {
    label = 'Vinboks',
    weight = 300,
    stack = false,
    close = false,
    consume = 0,
    description = 'Åbn og læg op til 5 flasker vin',
},

	['vin_kasse'] = {
    label = 'Vinkasse',
    weight = 500,
    stack = false,
    close = false,
    consume = 0,
    description = 'Åbn og læg op til 10 flasker vin (2x5)',
},

	['papkasse'] = {
    label = 'Papkasse',
    weight = 200,
    stack = false,
    close = false,
    consume = 0,
    description = 'Åbn og læg 6 ens vinflasker i — forsegl ved Pakning i labbet',
},

	['kasse_vin_rod'] = {
    label = 'Vinkasse med rødvin',
    weight = 1400,
    stack = true,
    close = true,
    description = 'Forseglet kasse med 6 flasker rødvin',
},

	['kasse_vin_hvid'] = {
    label = 'Vinkasse med hvidvin',
    weight = 1400,
    stack = true,
    close = true,
    description = 'Forseglet kasse med 6 flasker hvidvin',
},

	['kasse_vin_rose'] = {
    label = 'Vinkasse med rosévin',
    weight = 1400,
    stack = true,
    close = true,
    description = 'Forseglet kasse med 6 flasker rosévin',
},

	['kasse_vin_mousserende'] = {
    label = 'Vinkasse med mousserende',
    weight = 1450,
    stack = true,
    close = true,
    description = 'Forseglet kasse med 6 flasker mousserende vin',
},

	['kasse_vin_dessert'] = {
    label = 'Vinkasse med dessertvin',
    weight = 1450,
    stack = true,
    close = true,
    description = 'Forseglet kasse med 6 flasker dessertvin',
},

	['kasse_vin_glogg'] = {
    label = 'Vinkasse med gløgg',
    weight = 1450,
    stack = true,
    close = true,
    description = 'Forseglet kasse med 6 flasker gløgg',
},

	['kasse_vin_reserve'] = {
    label = 'Vinkasse med reservevin',
    weight = 1500,
    stack = true,
    close = true,
    description = 'Forseglet kasse med 6 flasker reservevin',
},

	['kasse_vin_premium_rod'] = {
    label = 'Vinkasse med premium rødvin',
    weight = 1500,
    stack = true,
    close = true,
    description = 'Forseglet kasse med 6 flasker premium rødvin',
},

	['kasse_vin_premium_hvid'] = {
    label = 'Vinkasse med premium hvidvin',
    weight = 1500,
    stack = true,
    close = true,
    description = 'Forseglet kasse med 6 flasker premium hvidvin',
},

	['kasse_vin_portvin'] = {
    label = 'Vinkasse med portvin',
    weight = 1500,
    stack = true,
    close = true,
    description = 'Forseglet kasse med 6 flasker portvin',
},

	['kasse_vin_kraftig'] = {
    label = 'Vinkasse med kraftig rødvin',
    weight = 1450,
    stack = true,
    close = true,
    description = 'Forseglet kasse med 6 flasker kraftig rødvin',
},

	['druesaft'] = {
    label = 'Druesaft',
    weight = 120,
    stack = true,
    close = true,
    description = 'Presset druesaft',
},

	['druemost_rod'] = {
    label = 'Rød druemost',
    weight = 150,
    stack = true,
    close = true,
    description = 'Presset rød most — klar til gæring',
},

	['druemost_hvid'] = {
    label = 'Hvid druemost',
    weight = 150,
    stack = true,
    close = true,
    description = 'Presset hvid most — klar til gæring',
},

	['unge_vin_rod'] = {
    label = 'Ung rødvin',
    weight = 180,
    stack = true,
    close = true,
    description = 'Gæret rødvin — klar til tapning',
},

	['unge_vin_hvid'] = {
    label = 'Ung hvidvin',
    weight = 180,
    stack = true,
    close = true,
    description = 'Gæret hvidvin — klar til tapning',
},

	['vin_rod'] = {
    label = 'Rødvin',
    weight = 200,
    stack = true,
    close = true,
    description = 'Klassisk rødvin',
},

	['vin_hvid'] = {
    label = 'Hvidvin',
    weight = 200,
    stack = true,
    close = true,
    description = 'Frisk hvidvin',
},

	['vin_rose'] = {
    label = 'Rosévin',
    weight = 200,
    stack = true,
    close = true,
    description = 'Let rosévin',
},

	['vin_mousserende'] = {
    label = 'Mousserende vin',
    weight = 220,
    stack = true,
    close = true,
    description = 'Bobler og fest',
},

	['vin_dessert'] = {
    label = 'Dessertvin',
    weight = 220,
    stack = true,
    close = true,
    description = 'Sød dessertvin',
},

	['vin_glogg'] = {
    label = 'Gløgg',
    weight = 220,
    stack = true,
    close = true,
    description = 'Varm krydret gløgg',
},

	['vin_reserve'] = {
    label = 'Reservevin',
    weight = 240,
    stack = true,
    close = true,
    description = 'Fadlagret premium-vin',
},

	['vin_premium_rod'] = {
    label = 'Premium rødvin',
    weight = 240,
    stack = true,
    close = true,
    description = 'Dobbeltfiltreret premium rødvin',
},

	['vin_premium_hvid'] = {
    label = 'Premium hvidvin',
    weight = 240,
    stack = true,
    close = true,
    description = 'Dobbeltfiltreret premium hvidvin',
},

	['vin_portvin'] = {
    label = 'Portvin',
    weight = 240,
    stack = true,
    close = true,
    description = 'Kraftig sød portvin',
},

	['vin_kraftig'] = {
    label = 'Kraftig rødvin',
    weight = 230,
    stack = true,
    close = true,
    description = 'Fyldig og krydret rødvin',
},

['crime_tablet'] = {
label = 'Crime Tablet',
weight = 1,
type = 'item',
image = 'tablet.png', -- Optional, if you want an image for it
useable = true,
description = 'En tablet til forskellige opgaver i forbindelse med kriminalitetsbekæmpelse.',
client = { export = 'war_drugs.useGangTablet' }
},

	['rope'] = {
    label = "Reb", description = 'Reb.',
    weight = 250,
    client = {
      event = "op-crime:openHandcuffsMenu",
    }
},

	['spray_remover'] = {
    label = "Fjernelsesmiddel i sprayform", description = 'Fjernelsesmiddel i sprayform.',
    weight = 250,
    client = {
      event = "op-crime:useRemover",
    }
},

	['spray_can'] = {
    label = "Bande-spraydåse", description = 'Bande-spraydåse.',
    weight = 1500,
    client = {
      event = "op-crime:useSpray",
    }
},

	['drone'] = {
    label = "Drone", description = 'Drone.',
    weight = 1500,
    stack = false,
    close = true,
    client = {
      event = "bbv-drone:openmenu",
    }
},

	['spy_binoculars'] = {
	label = "Taktisk kikkert", description = 'Taktisk kikkert.',
	weight = 1500,
	client = {
		event = "op-crime:spybinoculars:client:toggle",
	}
},

	['spy_gps']= {
	label = "GPS Tracker", description = 'GPS tracker.',
	weight = 1500,
	client = {
		event = "op-crime:spy-gps:placeGps",
	}
},

	['spy_cam']= {
	label = "Skjult kamera", description = 'Skjult kamera.',
	weight = 1500,
	client = {
		event = "op-crime:addSpyItem:SpyCam",
	}
},

	['spy_motionsensor']= {
	label = "Motion Sensor", description = 'Bevægelsessensor.',
	weight = 1500,
	client = {
		event = "op-crime:addSpyItem:MotionSensor",
	}
},

	['spy_cam_terminal']= {
	label = "Kameraterminal", description = 'Kameraterminal.',
	weight = 1500,
	client = {
		event = "op-crime:openSpyCamTerminal",
	}
},

	['spy_detector']= {
	label = "Signal Detector", description = 'Signaldetektor.',
	weight = 1500,
	client = {
		event = "op-crime:detectorItem",
	}
},

	['cocaine'] = {
		label = 'Cocaine',
		weight = 1000,
		stack = true,
		close = true,
		description = 'Cocaine',
		client = {
			image = 'cocaine.png',
		},
	},

	['meth'] = {
    label = "Crystal Meth 1g", description = 'Crystal Meth 1g.',
    weight = 10,
},

	['weed'] = {
    label = "Weed 1g", description = 'Weed 1g.',
    weight = 1,
},

	["workbench"] = {
    label = "Workbench",
    weight = 10000,
    stack = false,
    close = true,
    description = "En arbejdsbænk til grundlæggende håndværk.",
    consume = 0,
    client = {
        image = "workbench.png",
    },
    server = {
        export = 'sd-crafting.useWorkbench',
    }
},

	["advanced_workbench"] = {
    label = "Advanced Workbench",
    weight = 15000,
    stack = false,
    close = true,
    description = "En højteknologisk arbejdsbænk med avancerede håndværksfunktioner.",
    consume = 0,
    client = {
        image = "advanced_workbench.png",
    },
    server = {
        export = 'sd-crafting.useAdvanced_workbench',
    }
},

	['hack_usb'] = {
    label = 'Phantom USB', description = 'Phantom USB.',
    weight = 100,
    stack = true
},

	['hack_card'] = {
    label = 'Spoofing Card', description = 'Spoofing Card.',
    weight = 100,
    stack = false
},

	['coins'] = {
    label = 'Coins', description = 'Coins.',
    weight = 10,
},

	['painting'] = {
    label = 'Painting', description = 'Painting.',
    weight = 100,
},

	['painting_1'] = {
		label = 'Maleri #1', description = 'Maleri #1.',
		weight = 500,
		stack = true,
		close = true,
	},

	['painting_2'] = {
		label = 'Maleri #2', description = 'Maleri #2.',
		weight = 500,
		stack = true,
		close = true,
	},

	['painting_3'] = {
		label = 'Maleri #3', description = 'Maleri #3.',
		weight = 500,
		stack = true,
		close = true,
	},

	['painting_4'] = {
		label = 'Maleri #4', description = 'Maleri #4.',
		weight = 500,
		stack = true,
		close = true,
	},

	['bomb_c4'] = {
    label = 'C4 Explosive', description = 'C4 Explosive.',
    weight = 3000,
},

	['angle_grinder'] = {
    label = 'Angle Grinder', description = 'Angle Grinder.',
    weight = 1500,
},

	['angle_grinder_ophugger'] = {
    label = 'Vinkelsliber', description = 'Vinkelsliber.',
    weight = 1500,
},

	['contracts_tablet'] = {
    label = 'Kontrakt Tablet', description = 'Kontrakt Tablet.',
    stack = false,
    weight = 400,
},

	['taske'] = {
        label = 'Outfit Bag',
        stack = false,
        weight = 500,
		description = 'En taske til opbevaring af sit tøj.',
	},

	['bullet_9mm'] = { 
        label = 'Kugle 9mm', description = 'Kugle 9mm.', 
        weight = 10, 
        stack = true, 
        close = true 
    },

	['gunpowder_high'] = { 
        label = 'Krudt (høj ladning)', description = 'Krudt (høj ladning).', 
        weight = 6, 
        stack = true, 
        close = true 
    },

	['bullet_45acp'] = { 
        label = 'Kugle .45 ACP', description = 'Kugle .45 ACP.', 
        weight = 11, 
        stack = true, 
        close = true 
    },

	['carbon_fiber_roll'] = { 
        label = 'Kulfiber Rulle', description = 'Kulfiber Rulle.', 
        weight = 200, 
        stack = true, 
        close = true 
    },

	['carbon_fiber'] = { 
        label = 'Kulfiber', description = 'Kulfiber.', 
        weight = 150, 
        stack = true, 
        close = true 
    },

	['battery_pack'] = { 
        label = 'Batteripakke', description = 'Batteripakke.', 
        weight = 200, 
        stack = true, 
        close = true 
    },

	['gunpowder'] = { 
        label = 'Krudt', description = 'Krudt.', 
        weight = 5, 
        stack = true, 
        close = true 
    },

	['ice'] = {
		label = 'Ice',
		description = 'Ice cubes.',
		weight = 10,
		stack = true,
		close = true,
		client = { export = 'apex_bahama.ice' },
	},

	['lemon'] = {
		label = 'Lemon',
		description = 'Lemon.',
		weight = 10,
		stack = true,
		close = true,
		client = { export = 'apex_bahama.lemon' },
	},

	['lime'] = {
		label = 'Lime',
		description = 'Lime.',
		weight = 10,
		stack = true,
		close = true,
		client = { export = 'apex_bahama.lime' },
	},

	['sugar'] = {
		label = 'Sugar',
		description = 'Sugar.',
		weight = 10,
		stack = true,
		close = true,
		client = { export = 'apex_bahama.sugar' },
	},

	['mint'] = {
		label = 'Mint',
		description = 'Mint.',
		weight = 10,
		stack = true,
		close = true,
		client = { export = 'apex_bahama.mint' },
	},

	['cocomilk'] = {
		label = 'Coco Milk',
		description = 'Coco Milk.',
		weight = 10,
		stack = true,
		close = true,
		client = { export = 'apex_bahama.cocomilk' },
	},

	['pineapplejuice'] = {
		label = 'Pineapple Juice',
		description = 'Pineapple Juice.',
		weight = 10,
		stack = true,
		close = true,
		client = { export = 'apex_bahama.pineapplejuice' },
	},

	['bluelagoon'] = {
		label = 'Blue Lagoon',
		description = 'Blue Lagoon.',
		weight = 30,
		stack = true,
		close = true,
		client = { export = 'apex_bahama.bluelagoon' },
	},

	['caipirinha'] = {
		label = 'Caipirinha',
		description = 'Caipirinha.',
		weight = 30,
		stack = true,
		close = true,
		client = { export = 'apex_bahama.caipirinha' },
	},

	['pinacolada'] = {
		label = 'Pina Colada',
		description = 'Pina Colada.',
		weight = 30,
		stack = true,
		close = true,
		client = { export = 'apex_bahama.pinacolada' },
	},

	['maitai'] = {
		label = 'Mai Tai',
		description = 'Mai Tai.',
		weight = 30,
		stack = true,
		close = true,
		client = { export = 'apex_bahama.maitai' },
	},

	['mojito'] = {
		label = 'Mojito',
		description = 'Mojito.',
		weight = 30,
		stack = true,
		close = true,
		client = { export = 'apex_bahama.mojito' },
	},

	['sanfrancisco'] = {
		label = 'San Francisco',
		description = 'San Francisco.',
		weight = 30,
		stack = true,
		close = true,
		client = { export = 'apex_bahama.sanfrancisco' },
	},

	['gin'] = {
		label = 'Gin',
		description = 'Gin.',
		weight = 30,
		stack = true,
		close = true,
		client = { export = 'apex_bahama.gin' },
	},

	['rum'] = {
		label = 'Rum',
		description = 'Rum.',
		weight = 30,
		stack = true,
		close = true,
		client = { export = 'apex_bahama.rum' },
	},

	['whiskey'] = {
		label = 'Whiskey',
		description = 'Whiskey.',
		weight = 30,
		stack = true,
		close = true,
		client = { export = 'apex_bahama.whiskey' },
	},

	['vodka'] = {
		label = 'Vodka',
		description = 'Vodka.',
		weight = 30,
		stack = true,
		close = true,
		client = { export = 'apex_bahama.vodka' },
	},

	['classified_docs'] = {
    label = 'Classified Documents', description = 'Classified Documents.',
    weight = 100,
},

	['diamond_necklace'] = {
    label = 'Diamanthalskæde', description = 'En diamanthalskæde.',
    weight = 100,
},

	['diamonds_box'] = {
    label = 'Diamonds Box', description = 'Diamonds Box.',
    weight = 200,
},

	['luxurious_watch'] = {
    label = 'Luksuriøst ur', description = 'Et luksuriøst ur.',
    weight = 200,
},

	['rare_coins'] = {
    label = 'Rare Coins', description = 'Rare Coins.',
    weight = 500,
},

	['diamond_ring'] = {
    label = 'Diamantring', description = 'Diamantring.',
    weight = 50,
},

	['thermite'] = {
    label = 'Thermite', description = 'Thermite.',
    weight = 350,
},

	['gold_bar'] = {
    label = 'Gold Bar', description = 'Gold Bar.',
    weight = 500,
},

	["large_drill"] = {
    label = "Large Drill", description = 'Large Drill.',
    weight = 12500,
    stack = false,
    close = true,
},

	['casino_keycard'] = {
    label = 'Casino Keycard', description = 'Casino Keycard.',
    weight = 100,
    stack = false
},

	["small_drill"] = {
    label = "Small Drill", description = 'Small Drill.',
    weight = 2000,
    stack = false,
    close = true,
},

	['explosives'] = {
    label = 'Explosives', description = 'Explosives.',
    weight = 3000,
},

	['tv'] = {
    label = 'Television', description = 'Television.',
    weight = 12500,
    stack = true,
},

	['microwave'] = {
    label = 'Microwave', description = 'Microwave.',
    weight = 7500,
    stack = true,
},

	['monitor'] = {
    label = 'Computer Monitor', description = 'Computer Monitor.',
    weight = 5000,
    stack = true,
},

	['printer'] = {
    label = 'Printer',
    description = 'Bærbar printer. Brug for at skrive og udskrive dokumenter.',
    weight = 10000,
    stack = false,
    close = true,
    client = {
        event = 'genetic-printer:client:usePortable',
    },
},

	['paper'] = {
	label = 'Paper', description = 'Paper.',
	weight = 1,
	stack = false,
	close = true,
	consume = 0,
	server = {
		export = 'pl_printer.paper'
	}
},

	['flat_tv'] = {
    label = 'Flat Screen TV', description = 'Flat Screen TV.',
    weight = 12500,
    stack = true,
},

	['old_tv'] = {
    label = 'Old TV', description = 'Old TV.',
    weight = 12500,
    stack = true,
},

	['dj_deck'] = {
    label = 'DJ Deck', description = 'DJ Deck.',
    weight = 7500,
    stack = true,
},

	['console'] = {
    label = 'Gaming Console', description = 'Gaming Console.',
    weight = 3000,
    stack = true,
},

	['keyboard'] = {
    label = 'Keyboard', description = 'Keyboard.',
    weight = 500,
    stack = true,
},

	['laptop'] = {
    label = 'Laptop', description = 'Laptop.',
    weight = 2500,
    stack = true,
    client = {
        export = 't-laptop.openFromItem',
    },
},

	['bong'] = {
    label = 'Bong', description = 'Bong.',
    weight = 1000,
    stack = true,
},

	['meth_bag'] = {
		label = 'Meth Bag',
		weight = 10,
		stack = true,
		close = true,
		description = 'Small bag of methamphetamine',
		client = {
			image = 'meth_bag.png',
		},
	},

	['coke_brick'] = {
    label = 'Coke Brick', description = 'Coke Brick.',
    weight = 200,
    stack = true,
},

	['weed_brick'] = {
    label = 'Weed Brick', description = 'Weed Brick.',
    weight = 500,
    stack = true,
},

	['pink_diamond'] = {
    label = 'Pink Diamond', description = 'Pink Diamond.',
    weight = 100,
},

	['rare_tequila'] = {
    label = 'Rare Tequila', description = 'Rare Tequila.',
    weight = 300,
},

	['plasma_cutter'] = {
    label = 'Plasma cutter', description = 'Plasma cutter.',
    weight = 1000,
    stack = false,
},

	['racing_gps'] = {
		label = 'Racing Tablet', description = 'Racing Tablet.',
		weight = 50,
		stack = true,
		close = true,
	},

	['racingtablet'] = {
		label = 'Racing tablet',
		weight = 500,
		description = 'Det virker som noget, der har med biler at gøre.',
		stack = false,
		client = {
			export = 'rahe-racing.racingtablet',
		}
	},

	['sludgie'] = {
    name = 'sludgie',
    label = 'Sludgie', description = 'Sludgie.',
    weight = 350,
    client = {
        status = { thirst = 450000 },
        anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
        prop = { model = 'prop_ld_can_01', pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
        usetime = 2500,
        notification = 'Du slukkede din tørst med en kop kaffe.'
    }
},

	['ecola_light'] = {
    name = 'ecola_light',
    label = 'Ecola light', description = 'Ecola light.',
    weight = 350,
    client = {
        status = { thirst = 450000 },
        anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
        prop = { model = 'prop_ld_can_01', pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
        usetime = 2500,
        notification = 'You quenched your thirst with a Coffee'
    }
},

	['ecola'] = {
    label = 'eCola',
    weight = 200,
    stack = true,
    close = true,
    description = 'Soda',
    client = { export = 'pizzajob.ecola' },
},

	['coffee'] = {
    name = 'coffee',
    label = 'Kaffe', description = 'Kaffe.',
    weight = 350,
    client = {
        status = { thirst = 450000 },
        anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
        prop = { model = 'prop_ld_can_01', pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
        usetime = 2500,
        notification = 'You quenched your thirst with a Coffee'
    }
},

	['fries'] = {
    name = 'fries',
    label = 'Pommes frites', description = 'Pommes frites.',
    weight = 350,
    client = {
        status = { hunger = 450000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger_fp' },
        prop = { model = 'prop_food_cb_chips', pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 0.0, 0.0) },
        usetime = 2500,
        notification = 'Du spiser pommes frites'
    }
},

	['pizza_ham'] = {
    name = 'pizza_ham',
    label = 'Pizza Ham', description = 'Pizza Ham.',
    weight = 350,
    client = {
        status = { hunger = 450000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger_fp' },
        prop = { model = 'prop_food_cb_chips', pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 0.0, 0.0) },
        usetime = 2500,
        notification = 'Du spiser pizza skinke'
    }
},

	['chips'] = {
    name = 'chips',
    label = 'Chips', description = 'Chips.',
    weight = 350,
    client = {
        status = { hunger = 450000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger_fp' },
        prop = { model = 'prop_food_cb_chips', pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 0.0, 0.0) },
        usetime = 2500,
        notification = 'Du spiser chips'
    }
},

	['donut'] = {
    name = 'donut',
    label = 'Donut', description = 'Donut.',
    weight = 350,
    client = {
        status = { hunger = 450000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger_fp' },
        prop = { model = 'prop_amb_donut', pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 0.0, 0.0) },
        usetime = 2500,
        notification = 'Du spiser donut'
    }
},

	['wire_cutter'] = {
    name = 'wire_cutter',
    label = 'Wiresaks', description = 'Wiresaks / cutter.',
    weight = 100,
    stack = true,
    consume = 0,
    close = true,
},

	['cigarrete'] = {
    name = 'cigarrete',
    label = 'Cigaret', description = 'Cigaret.',
    weight = 100,
    stack = true,
    consume = 0,
    close = true,
},

	['screwdriver'] = {
    name = 'screwdriver',
    label = 'Skruetrækker', description = 'En skruetrækker.',
    weight = 100,
    stack = true,
    consume = 0,
    close = true,
},

	['simcard'] = {
		label = 'Simkort', description = 'Simkort.',
		weight = 150,
		stack = false,
	},

	['drugphone'] = {
		label = 'Krypteret Mobil', description = 'Krypteret Mobil.',
		weight = 150,
		stack = false,
		degrade = 84320,
		client = {
			export = "fh_drugphone.UsePhoneItem",

		},
		buttons = {
			{
				label = 'Indsæt Simkort',
				action = function(slot)
					TriggerEvent("fh_drugphone:InsertSimcard", slot)
				end
			},
			{
				label = 'Fjern Simkort',
				action = function(slot)
					TriggerEvent("fh_drugphone:RemoveSimcard", slot)
				end
			},
		},
	},

	['chemical_box'] = {
		label = 'Kemikalier', description = 'Kemikalier.',
		stack = true,
		weight = 1400
	},

	['w_pi_pistolmk2'] = {
		label = 'w_pi_pistolmk2', description = 'w_pi_pistolmk2.',
		stack = true,
		weight = 140
	},

	['lighter'] = {
		label = 'Lighter',
		weight = 1,
		stack = false,
		durability = 1,
		close = true,
		description = 'En lighter til at tænde ting med.'
	},

	['firework_1'] = {
		label = 'Fyrværkeri lilla',
		weight = 140,
		stack = false,
		close = true,
		description = 'Lilla fyrværkeri.'
	},

	['firework_2'] = {
		label = 'Fyrværkeri Grå',
		weight = 140,
		stack = false,
		close = true,
		description = 'Gråt fyrværkeri.'
	},

	['firework_3'] = {
		label = 'Fyrværkeri blå',
		weight = 140,
		stack = false,
		close = true,
		description = 'Blåt fyrværkeri.'
	},

	['firework_4'] = {
		label = 'Fyrværkeri grøn',
		weight = 140,
		stack = false,
		close = true,
		description = 'Grønt fyrværkeri.'
	},

	['medicalbag'] = {
		label = 'Medical Bag',
		weight = 220,
		stack = true,
		description = 'Et komplet medicinsk sæt til behandling af skader og sygdomme.',
	},

	['bandage'] = {
		label = 'Bandage',
		weight = 20,
		stack = true,
		close = true,
		description = "En simpel bandage, der bruges til at dække og beskytte sår.",
	},

	['crutch'] = {
		label = 'Crutch', description = 'Krykke til støtte ved skader.',
		weight = 50,
		stack = false,
		close = true,
	},

	['stretcher'] = {
		label = 'Stretcher', description = 'Båre til transport af patienter.',
		weight = 100,
		stack = false,
		close = true,
	},

	['medical_kit'] = {
		label = 'Medical Kit',
		weight = 50,
		stack = false,
		close = false,
		description = 'Et grundlæggende førstehjælpskit med nødvendige forsyninger til behandling af mindre skader og sygdomme.',
	},

	['advanced_medical_kit'] = {
		label = 'Advanced Medical Kit',
		weight = 50,
		stack = false,
		close = false,
		description = 'Et mere avanceret førstehjælpskit med ekstra forsyninger og udstyr til behandling af skader og sygdomme.',
	},

	['blood_bag_250'] = {
		label = 'Blodpose 250ml',
		weight = 50,
		stack = true,
		close = false,
		description = 'En 250 ml universal blodpose.',
	},

	['blood_bag_500'] = {
		label = 'Blodpose 500ml',
		weight = 50,
		stack = true,
		close = false,
		description = 'En 500 ml universal blodpose.',
	},

	['painkillers'] = {
		label = 'Painkillers',
		weight = 10,
		stack = true,
		close = false,
		description = 'Et lægemiddel, der bruges til at lindre smerter og sænke feber.',
	},

	['adrenaline'] = {
		label = 'Adrenaline', description = 'Adrenaline.',
		weight = 10,
		stack = true,
		close = false,
	},

	['morphine'] = {
		label = 'Morphine',
		weight = 10,
		stack = true,
		close = false,
		description = 'Et lægemiddel, der bruges til at lindre smerter og sænke feber.',
	},

	['suture_kit'] = {
		label = 'Suture Kit',
		weight = 20,
		stack = true,
		close = false,
		description = 'Et medicinsk udstyr, der bruges til at lukke sår eller kirurgiske snit.',
	},

	['icepack'] = {
		label = 'Ispose',
		weight = 20,
		stack = true,
		close = false,
		description = 'En pose med is, der bruges til at mindske hævelser og bedøve smerter.',
	},

	['splint'] = {
		label = 'Splint',
		weight = 20,
		stack = true,
		close = false,
		description = 'Et apparat, der bruges til at udøve tryk på et lem.',
	},

	['defibrilator'] = {
		label = 'Defibrillator', description = 'Defibrillator.',
		weight = 100,
		stack = false,
		close = true,
	},

	['bodybag'] = {
		label = 'Ligpose', description = 'Ligpose.',
		weight = 100,
		stack = true,
		close = false,
	},

	['gauze'] = {
		label = 'Gauze',
		weight = 5,
		stack = true,
		close = true,
		description = 'Et tyndt, gennemsigtigt stof med en løs, åben vævning, der bruges til bandager, forbindinger og kirurgiske svampe.',
	},

	['ointment'] = {
		label = 'Ointment',
		weight = 10,
		stack = true,
		close = true,
		description = 'En medicinsk creme, der bruges til at fremme heling og forebygge infektioner i mindre snitsår, hudafskrabninger og forbrændinger.',
	},

	['disinfectant'] = {
		label = 'Disinfectant',
		weight = 10,
		stack = true,
		close = true,
		description = 'En væske, der dræber bakterier og andre mikroorganismer på overflader.',
	},

	['cyclonamine'] = {
		label = 'Cyclonamine', description = 'Cyclonamine.',
		weight = 10,
		stack = true,
		close = true,
	},

	['tourniquet'] = {
		label = 'Tourniquet',
		weight = 20,
		stack = true,
		close = true,
		description = 'Et apparat, der bruges til at udøve tryk på et lem.',
	},

	['medicbag'] = {
		label = 'Lægetaske',
		weight = 100,
		stack = false,
		close = true,
		description = 'En taske med medicinske forsyninger og udstyr.',
	},

	['antipyretics'] = {
		label = 'Febernedsættende midler',
		weight = 10,
		stack = true,
		close = true,
		description = 'Et lægemiddel, der sænker feber.',
	},

	['ambulance_gps'] = {
		label = 'Ambulance GPS', description = 'Ambulance GPS.',
		weight = 50,
		stack = false,
		close = true,
	},

	['metal_spring'] = {
	label = 'Fjeder', description = 'En metalfjeder til våbendele.',
	stack = true,
	weight = 150
},

	-- Våbendele (sd-crafting)
	['pistol_barrel'] = { label = 'Pistoløb', description = 'Våbendel til crafting.', weight = 300, stack = true },
	['pistol_grip'] = { label = 'Pistolgreb', description = 'Våbendel til crafting.', weight = 200, stack = true },
	['revolver_cylinder'] = { label = 'Tromle', description = 'Våbendel til crafting.', weight = 400, stack = true },
	['smg_barrel'] = { label = 'SMG-løb', description = 'Våbendel til crafting.', weight = 450, stack = true },
	['shotgun_barrel'] = { label = 'Haglgeværløb', description = 'Våbendel til crafting.', weight = 700, stack = true },
	['rifle_barrel'] = { label = 'Riffelløb', description = 'Våbendel til crafting.', weight = 700, stack = true },
	['rifle_receiver'] = { label = 'Låsekasse', description = 'Våbendel til crafting.', weight = 900, stack = true },
	['weapon_stock'] = { label = 'Kolbe', description = 'Våbendel til crafting.', weight = 600, stack = true },
	['sniper_barrel'] = { label = 'Snigskytteløb', description = 'Våbendel til crafting.', weight = 1000, stack = true },
	['weapon_scope'] = { label = 'Sigtekikkert', description = 'Våbendel til crafting.', weight = 500, stack = true },
	['mg_barrel'] = { label = 'Maskingeværløb', description = 'Våbendel til crafting.', weight = 1200, stack = true },
	['knife_blade'] = { label = 'Klinge', description = 'Våbendel til crafting.', weight = 250, stack = true },
	['weapon_handle'] = { label = 'Skaft', description = 'Våbendel til crafting.', weight = 150, stack = true },

	-- Blueprint-fragmenter (drop fra store røverier i lunar_heistcontracts)
	['basic_blueprint_fragment'] = { label = 'Basic Blueprint Fragment', description = 'Et stykke af en basic blueprint.', weight = 10, stack = true },
	['advanced_blueprint_fragment'] = { label = 'Advanced Blueprint Fragment', description = 'Et stykke af en avanceret blueprint.', weight = 10, stack = true },

	['barrel'] = {
	label = 'Våbenløb', description = 'Et våbenløb.',
	stack = true,
	weight = 150
},

	['trigger'] = {
	label = 'Våbenudløser', description = 'En våbenudløser.',
	stack = true,
	weight = 150
},

	['casino_beer'] = {
		label = 'Casino Beer', description = 'Casino Beer.',
		weight = 0,
		close = true,
		consume = 0,
	},

	['casino_burger'] = {
		label = 'casino burger', description = 'casino burger.',
		weight = 0,
		close = true,
		consume = 0,
	},

	['casino_chips'] = {
		label = 'Casino jetoner', description = 'Casino jetoner.',
		weight = 0,
		close = true,
		consume = 0,
		stack = true,
	},

	['casino_coffee'] = {
		label = 'casino coffee', description = 'casino coffee.',
		weight = 0,
		close = true,
		consume = 0,
	},

	['casino_coke'] = {
		label = 'casino coke', description = 'casino coke.',
		weight = 0,
		close = true,
		consume = 0,
	},

	['casino_donut'] = {
		label = 'casino donut', description = 'casino donut.',
		weight = 0,
		close = true,
		consume = 0,
	},

	['casino_ego_chaser'] = {
		label = 'casino ego chaser', description = 'casino ego chaser.',
		weight = 0,
		close = true,
		consume = 0,
	},

	['casino_luckypotion'] = {
		label = 'casino luckypotion', description = 'casino luckypotion.',
		weight = 0,
		close = true,
		consume = 0,
	},

	['casino_psqs'] = {
		label = 'Casino Ps & Qs', description = 'Casino Ps & Qs.',
		weight = 0,
		close = true,
		consume = 0,
	},

	['casino_sandwitch'] = {
		label = 'Casino sandwich', description = 'Casino sandwich.',
		weight = 0,
		close = true,
		consume = 0,
	},

	['casino_sprite'] = {
		label = 'casino sprite', description = 'casino sprite.',
		weight = 0,
		close = true,
		consume = 0,
	},

	['card_2070'] = {
		label = 'LSX 2070', description = 'LSX 2070.',
		weight = 750,
		stack = true
	},

	['card_2080'] = {
		label = 'LSX 2080', description = 'LSX 2080.',
		weight = 750,
		stack = true
	},

	['card_3080'] = {
		label = 'LSX 3080', description = 'LSX 3080.',
		weight = 1000,
		stack = true
	},

	['card_3090'] = {
		label = 'LSX 3090', description = 'LSX 3090.',
		weight = 1000,
		stack = true
	},

	['card_4080'] = {
		label = 'LSX 4080', description = 'LSX 4080.',
		weight = 1500,
		stack = true
	},

	['card_4090'] = {
		label = 'LSX 4090', description = 'LSX 4090.',
		weight = 1500,
		stack = true
	},

	['warehouse_locator'] = {
		label = 'Warehouse locator', description = 'Warehouse locator.',
		weight = 200,
		stack = true
	},

	['usb_drive'] = {
		label = 'USB drive', description = 'USB drive.',
		weight = 100,
		stack = true
	},

	['basic_rod'] = {
		label = 'Fishing rod', description = 'Fishing rod.',
		stack = false,
		weight = 315
	},

	['graphite_rod'] = {
		label = 'Graphite rod', description = 'Graphite rod.',
		stack = false,
		weight = 475
	},

	['titanium_rod'] = {
		label = 'Titanium rod', description = 'Titanium rod.',
		stack = false,
		weight = 750
	},

	['worms'] = {
		label = 'Worms', description = 'Worms.',
		weight = 10
	},

	['artificial_bait'] = {
		label = 'Artificial bait', description = 'Artificial bait.',
		weight = 35
	},

	['anchovy'] = {
		label = 'Anchovy', description = 'Anchovy.',
		weight = 100
	},

	['ls_pickaxe'] = {
		label = 'Pickaxe', description = 'Pickaxe.',
		weight = 100
	},

	['ls_copper_pickaxe'] = {
		label = 'Copper Pickaxe', description = 'Copper Pickaxe.',
		weight = 100
	},

	['ls_iron_pickaxe'] = {
		label = 'Iron Pickaxe', description = 'Iron Pickaxe.',
		weight = 100
	},

	['ls_silver_pickaxe'] = {
		label = 'Silver Pickaxe', description = 'Silver Pickaxe.',
		weight = 100
	},

	['ls_gold_pickaxe'] = {
		label = 'Gold Pickaxe', description = 'Gold Pickaxe.',
		weight = 100
	},

	['ls_copper_ore'] = {
		label = 'Copper Ore', description = 'Copper Ore.',
		weight = 100
	},

	['ls_coal_ore'] = {
		label = 'Coal Ore', description = 'Coal Ore.',
		weight = 100
	},

	['ls_iron_ore'] = {
		label = 'Iron Ore', description = 'Iron Ore.',
		weight = 100
	},

	['ls_silver_ore'] = {
		label = 'Silver Ore', description = 'Silver Ore.',
		weight = 100
	},

	['ls_gold_ore'] = {
		label = 'Gold Ore', description = 'Gold Ore.',
		weight = 100
	},

	['ls_copper_ingot'] = {
		label = 'Copper Ingot', description = 'Copper Ingot.',
		weight = 500
	},

	['ls_iron_ingot'] = {
		label = 'Iron Ingot', description = 'Iron Ingot.',
		weight = 500
	},

	['ls_silver_ingot'] = {
		label = 'Silver Ingot', description = 'Silver Ingot.',
		weight = 500
	},

	['ls_gold_ingot'] = {
		label = 'Gold Ingot', description = 'Gold Ingot.',
		weight = 500
	},

	['grouper'] = {
		label = 'Grouper', description = 'Grouper.',
		weight = 4250
	},

	['haddock'] = {
		label = 'Haddock', description = 'Haddock.',
		weight = 750
	},

	['mahi_mahi'] = {
		label = 'Mahi Mahi', description = 'Mahi Mahi.',
		weight = 3500
	},

	['piranha'] = {
		label = 'Piranha', description = 'Piranha.',
		weight = 1500
	},

	['red_snapper'] = {
		label = 'Red Snapper', description = 'Red Snapper.',
		weight = 2500
	},

	['salmon'] = {
		label = 'Salmon', description = 'Salmon.',
		weight = 1250
	},

	['shark'] = {
		label = 'Shark', description = 'Shark.',
		weight = 7000
	},

	['trout'] = {
		label = 'Trout', description = 'Trout.',
		weight = 900
	},

	['tuna'] = {
		label = 'Tuna', description = 'Tuna.',
		weight = 10000
	},

	['auto_parts'] = {
		label = 'Auto Parts', description = 'Auto Parts.',
		weight = 100,
	},

	['chop_lockpick'] = {
		label = 'Lockpick', description = 'Lockpick.',
		weight = 150,
	},

	['chop_torch'] = {
		label = 'Torch', description = 'Torch.',
		weight = 475,
	},

	['chop_lugwrench'] = {
		label = 'Lug Wrench', description = 'Lug Wrench.',
		weight = 200,
	},

	['panodiler'] = {
		label = 'Panodil', description = 'Panodil.',
		weight = 115,
		client = {
			anim = { dict = 'missheistdockssetup1clipboard@idle_a', clip = 'idle_a', flag = 49 },
			prop = { model = `prop_rolled_sock_02`, pos = vec3(-0.14, -0.14, -0.08), rot = vec3(-50.0, -50.0, 0.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
		}
	},

	["pantkvittering"] = {
        label = "Pant Kvittering", description = 'Pant Kvittering.',
        weight = 15,
        stack = false,
    },

	["panta_flaske"] = {
        label = "Pant A Flaske",
        weight = 35,
        stack = true,
        description = "Kan returneres for pant",
    },

	["pantb_flaske"] = {
        label = "Pant B Flaske",
        weight = 35,
        stack = true,
        description = "Kan returneres for pant",
    },

	["pantc_flaske"] = {
        label = "Pant C Flaske",
        weight = 35,
        stack = true,
        description = "Kan returneres for pant",
    },

	["flaske"] = {
        label = "Tom Flaske",
        weight = 35,
        stack = true,
        description = "Kan returneres for pant",
    },

	['black_money'] = {
		label = 'Black Money',
		weight = 0,
		stack = true,
		close = false,
		description = 'Dirty money that needs to be cleaned',
		client = {
			image = 'black_money.png',
		},
	},

	['prison_tablet'] = {
		label = 'Fængselstablet', description = 'En fængselstablet.',
		weight = 700,
	},

	['boostingtablet'] = {
		label = 'Boosting tablet',
		weight = 700,
		description = "Det ser ud til, at der er noget installeret på denne.",
		client = {
		export = 'rahe-boosting.boostingtablet',
		}
	},

	['hackingdevice'] = {
		label = 'Hacking device',
		weight = 200,
		description = 'Giver dig mulighed for at omgå køretøjets sikkerhedssystemer.',
		client = {
		export = 'rahe-boosting.hackingdevice',
		}
	},

	['gpshackingdevice'] = {
		label = 'GPS hacking device',
		weight = 100,
		description = 'Hvis du ønsker at deaktivere GPS-systemer i køretøjer.',
		client = {
		export = 'rahe-boosting.gpshackingdevice',
		}
	},

	["citroncake"] = {
        label = "Citronmåne", description = 'En citronmåne.',
        weight = 20,
        client = {
            status = {
                hunger = 450000,
            },
            anim = "eating",
            prop = "v_res_fa_bread03",
            usetime = 2500,
        },
    },

	["burger"] = {
        label = "Burger", description = 'burger.',
        weight = 20,
        client = {
            status = {
                hunger = 450000,
            },
            anim = "eating",
            prop = "burger",
            usetime = 2500,
            notification = "Du spiste en lækker burger",
        },
    },

	['pizza'] = { 
        label = 'Pizza', description = 'Pizza.',
        weight = 20,
        client = {
            status = { hunger = 450000 },
            anim = 'eating',
            prop = 'knjgh_pizzas', 
            usetime = 7500,
   notification = 'Spiser pizza slice'
        }
    },

	['acetone'] = {
		label = 'Acetone',
		weight = 500,
		stack = true,
		close = true,
		description = 'Acetone',
		client = {
			image = 'acetone.png',
		},
	},

	['lithium'] = {
	label = 'Lithium Batteries', description = 'Lithium Batteries.',
	weight = 1,
	stack = true,
	close = true,
},

	['sachet'] = {
	label = 'Sachet', description = 'Sachet.',
	weight = 1,
	stack = true,
	close = true,
},

	['meth_sachet'] = {
	label = 'Meth Poser', description = 'Meth Poser.',
	weight = 75,
	stack = true,
	close = true,
},

	['pressure_cooker'] = {
	label = 'Pressure Cooker', description = 'Pressure Cooker.',
	weight = 1,
	stack = true,
	close = true,
},

	['large_boiling_kettle'] = {
	label = 'Large Boiling Kettle', description = 'Large Boiling Kettle.',
	weight = 1,
	stack = true,
	close = true,
},

	['bigger_box'] = {
	label = 'Bigger Box', description = 'Bigger Box.',
	weight = 1,
	stack = true,
	close = true,
},

	['large_box'] = {
	label = 'Large Box', description = 'Large Box.',
	weight = 1,
	stack = true,
	close = true,
},

	['abus_lock'] = {
	label = 'Abus Lock', description = 'Abus Lock.',
	weight = 1,
	stack = true,
	close = true,
},

	['squire_lock'] = {
	label = 'Squire Lock', description = 'Squire Lock.',
	weight = 1,
	stack = true,
	close = true,
},

	['assaultrifle_case'] = {
	label = 'AK47 Kasse', description = 'AK47 Kasse.',
	weight = 5500,
	stack = true,
	close = true,
},

	['cermaicpistol_case'] = {
	label = 'Ceramic Pistol Kasse', description = 'Ceramic Pistol Kasse.',
	weight = 1000,
	stack = true,
	close = true,
},

	['compactrifle_case'] = {
	label = 'Kompakt Riffel Kasse', description = 'Kompakt Riffel Kasse.',
	weight = 3700,
	stack = true,
	close = true,
},

	['dbshotgun_case'] = {
	label = 'DB-Shotgun Kasse', description = 'DB-Shotgun Kasse.',
	weight = 2300,
	stack = true,
	close = true,
},

	['gusenberg_case'] = {
	label = 'Gusenberg Kasse', description = 'Gusenberg Kasse.',
	weight = 6000,
	stack = true,
	close = true,
},

	['machinepistol_case'] = {
	label = 'TEC-9 Kasse', description = 'TEC-9 Kasse.',
	weight = 1700,
	stack = true,
	close = true,
},

	['microsmg_case'] = {
	label = 'Micro SMG Kasse', description = 'Micro SMG Kasse.',
	weight = 5000,
	stack = true,
	close = true,
},

	['minismg_case'] = {
	label = 'Mini SMG Kasse', description = 'Mini SMG Kasse.',
	weight = 3700,
	stack = true,
	close = true,
},

	['navyrevolver_case'] = {
	label = 'Navy Revolver Kasse', description = 'Navy Revolver Kasse.',
	weight = 1300,
	stack = true,
	close = true,
},

	['pistol50_case'] = {
	label = 'Pistol 50 Kasse', description = 'Pistol 50 Kasse.',
	weight = 2000,
	stack = true,
	close = true,
},

	['pistol_case'] = {
	label = 'Pistol Kasse', description = 'Pistol Kasse.',
	weight = 1300,
	stack = true,
	close = true,
},

	['pumpshotgun_case'] = {
	label = 'Haglgevær Kasse', description = 'Haglgevær Kasse.',
	weight = 4500,
	stack = true,
	close = true,
},

	['revolver_case'] = {
	label = 'Revolver Kasse', description = 'Revolver Kasse.',
	weight = 2000,
	stack = true,
	close = true,
},

	['vintagepistol_case'] = {
	label = 'Vintage Pistol Kasse', description = 'Vintage Pistol Kasse.',
	weight = 1000,
	stack = true,
	close = true,
},

	['pickaxe'] = {
    label = 'Pickaxe', description = 'Pickaxe.',
    weight = 600,
    stack = true,
    degrade = 30, -- This is the time in minutes it takes for a pickaxe to degrade to 0
    decay = true -- This is a feature that deletes the item when durability reaches 0 (ox_inventory v2.31.0 or later)
},

	['scrap_metal'] = {
    label = 'Scrap Metal', description = 'Scrap Metal.',
    weight = 28,
    stack = true,
},

	['stone'] = {
    label = 'Stone', description = 'Stone.',
    weight = 26,
    stack = true,
},

	['raw_copper'] = {
    label = 'Raw Copper', description = 'Raw Copper.',
    weight = 80,
    stack = true,
},

	['raw_iron'] = {
    label = 'Raw Iron', description = 'Raw Iron.',
    weight = 22,
    stack = true,
},

	['raw_steel'] = {
    label = 'Raw steel', description = 'Raw steel.',
    weight = 22,
    stack = true,
},

	['plastic'] = {
    label = 'Plastik', description = 'Plastik.',
    weight = 21,
    stack = true,
},

	['id_card'] = { 
    label = 'ID-kort', description = 'ID-kort.', 
    weight = 50, 
    stack = false, 
    close = true 
},

	['driver_license'] = {
    label = 'Bilkørekort',
    weight = 0,
    stack = false,
    close = false,
    description = 'Fysisk kørekort. Hold musen over for at se ejer.',
    client = {
        image = 'driver_license.png',
    },
},

	['driver_license_bike'] = {
    label = 'Motorcykelkørekort',
    weight = 0,
    stack = false,
    close = false,
    description = 'Fysisk kørekort. Hold musen over for at se ejer.',
    client = {
        image = 'driver_license_bike.png',
    },
},

	['driver_license_truck'] = {
    label = 'Lastbilkørekort',
    weight = 0,
    stack = false,
    close = false,
    description = 'Fysisk kørekort. Hold musen over for at se ejer.',
    client = {
        image = 'driver_license_truck.png',
    },
},

	['rubber'] = {
    label = 'Gummi', description = 'Gummi.',
    weight = 21,
    stack = true,
},

	['tech_parts'] = {
    label = 'Tech-dele', description = 'Tekniske dele.',
    weight = 21,
    stack = true,
},

	['raw_gold'] = {
    label = 'Raw Gold', description = 'Raw Gold.',
    weight = 19,
    stack = true,
},

	['raw_diamond'] = {
    label = 'Raw Diamond', description = 'Raw Diamond.',
    weight = 16,
    stack = true,
},

	['raw_emerald'] = {
    label = 'Raw Emerald', description = 'Raw Emerald.',
    weight = 14,
    stack = true,
},

	['steel'] = {
    label = 'steel', description = 'steel.',
    weight = 19,
    stack = true,
},

	['silver'] = {
    label = 'Silver', description = 'Silver.',
    weight = 17,
    stack = true,
},

	["spray_cloth"] = {
	label = "Spray Remover Cloth", description = 'Spray Remover Cloth.',
	weight = 50,
	stack = true,
	close = true,
},

	['gold'] = {
    label = 'Gold', description = 'Rent guld.',
    weight = 15,
    stack = true,
},

	['diamond'] = {
    label = 'Diamond', description = 'Diamond.',
    weight = 14,
    stack = true,
},

	['emerald'] = {
    label = 'Emerald', description = 'Emerald.',
    weight = 12,
    stack = true,
},

	['bacon'] = {
	label = 'Bacon', description = 'Bacon.',
	weight = 150,
	stack = true
},

	['bacon_in_package'] = {
	label = 'Bacon in package', description = 'Bacon in package.',
	weight = 150,
	stack = true
},

	['burger_bread'] = {
	label = 'burger bread', description = 'burger bread.',
	weight = 150,
	stack = true
},

	['burger_salad'] = {
	label = 'burger salad', description = 'burger salad.',
	weight = 150,
	stack = true
},

	['classic_donut'] = {
	label = 'classic donut', description = 'classic donut.',
	weight = 150,
	stack = true
},

	['cooked_chicken_breasts'] = {
	label = 'cooked chicken breasts', description = 'cooked chicken breasts.',
	weight = 150,
	stack = true
},

	['cooked_patty'] = {
	label = 'cooked patty', description = 'cooked patty.',
	weight = 10,
	stack = true,
	close = true,
},

	['cucumber'] = {
	label = 'cucumber', description = 'cucumber.',
	weight = 10,
	stack = true,
	close = true,
},

	['cup'] = {
	label = 'cup', description = 'cup.',
	weight = 10,
	stack = true,
	close = true,
},

	['destroyed_cup'] = {
	label = 'destroyed cup', description = 'destroyed cup.',
	weight = 10,
	stack = true,
	close = true,
},

	['dirty_cup'] = {
	label = 'dirty cup', description = 'dirty cup.',
	weight = 10,
	stack = true,
	close = true,
},

	['drang_o_tang'] = {
	label = 'Drang O Tang',
	weight = 200,
	stack = true,
	close = true,
	description = 'Soda',
	client = { export = 'pizzajob.drang_o_tang' },
},

	['cocainecan'] = {
	label = 'Cocaine can', description = 'Cocaine can.',
	weight = 350,
	client = {
		status = { thirst = 450000 },
		anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
		prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
		usetime = 2500,
		notification = 'Du drak en Cocaine can'
	}
},

	['junk'] = {
	label = 'Junk', description = 'Junk.',
	weight = 350,
	client = {
		status = { thirst = 450000 },
		anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
		prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
		usetime = 2500,
		notification = 'Du drak en Junk'
	}
},

	['sprunk'] = {
	label = 'Sprunk', description = 'Sprunk.',
	weight = 350,
	client = {
		status = { thirst = 450000 },
		anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
		prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
		usetime = 2500,
		notification = 'Du drak en Sprunk'
	}
},

	['sprunklight'] = {
	label = 'Sprunklight', description = 'Sprunklight.',
	weight = 350,
	client = {
		status = { thirst = 450000 },
		anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
		prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
		usetime = 2500,
		notification = 'Du drak en Sprunklight'
	}
},

	['egg'] = {
	label = 'egg', description = 'egg.',
	weight = 10,
	stack = true,
	close = true,
},

	['empty_cup'] = {
	label = 'empty cup', description = 'empty cup.',
	weight = 10,
	stack = true,
	close = true,
},

	['empty_cup_for_slushie'] = {
	label = 'empty cup for slushie', description = 'Tom kop til slushie.',
	weight = 10,
	stack = true,
	close = true,
},

	['fingle_burger'] = {
	label = 'fingle burger', description = 'fingle burger.',
	weight = 10,
	stack = true,
	close = true,
},

	['fried_egg'] = {
	label = 'fried egg', description = 'fried egg.',
	weight = 10,
	stack = true,
	close = true,
},

	['fried_fries'] = {
	label = 'fried fries', description = 'fried fries.',
	weight = 10,
	stack = true,
	close = true,
},

	['fries_burgershot'] = {
	label = 'fries burgershot', description = 'fries burgershot.',
	weight = 10,
	stack = true,
	close = true,
},

	['heart_stopper_burger'] = {
	label = 'heart stopper burger', description = 'heart stopper burger.',
	weight = 10,
	stack = true,
	close = true,
},

	['cheese'] = {
	label = 'cheese', description = 'cheese.',
	weight = 10,
	stack = true,
	close = true,
},

	['cheese_package'] = {
	label = 'cheese package', description = 'cheese package.',
	weight = 10,
	stack = true,
	close = true,
},

	['chocolate_donut'] = {
	label = 'chocolate donut', description = 'chocolate donut.',
	weight = 10,
	stack = true,
	close = true,
},

	['chopped_pickle'] = {
	label = 'chopped pickle', description = 'chopped pickle.',
	weight = 10,
	stack = true,
	close = true,
},

	['ketchup'] = {
	label = 'ketchup', description = 'ketchup.',
	weight = 10,
	stack = true,
	close = true,
},

	['meat_free_burger'] = {
	label = 'meat free burger', description = 'meat free burger.',
	weight = 10,
	stack = true,
	close = true,
},

	['milk'] = {
	label = 'milk', description = 'milk.',
	weight = 10,
	stack = true,
	close = true,
},

	['money_shot_burger'] = {
	label = 'money shot burger', description = 'money shot burger.',
	weight = 10,
	stack = true,
	close = true,
},

	['onion'] = {
	label = 'onion', description = 'onion.',
	weight = 10,
	stack = true,
	close = true,
},

	['onion_slice'] = {
	label = 'onion slice', description = 'onion slice.',
	weight = 10,
	stack = true,
	close = true,
},

	['potatos'] = {
	label = 'Potatoes', description = 'Potatoes.',
	weight = 10,
	stack = true,
	close = true,
},

	['rag'] = {
	label = 'rag', description = 'rag.',
	weight = 10,
	stack = true,
	close = true,
},

	['rag_dirty'] = {
	label = 'rag dirty', description = 'rag dirty.',
	weight = 10,
	stack = true,
	close = true,
},

	['raw_fries'] = {
	label = 'raw fries', description = 'raw fries.',
	weight = 10,
	stack = true,
	close = true,
},

	['raw_chicken_breasts'] = {
	label = 'raw chicken breasts', description = 'raw chicken breasts.',
	weight = 10,
	stack = true,
	close = true,
},

	['raw_patty'] = {
	label = 'raw patty', description = 'raw patty.',
	weight = 10,
	stack = true,
	close = true,
},

	['salad'] = {
	label = 'salad', description = 'salad.',
	weight = 10,
	stack = true,
	close = true,
},

	['salt'] = {
	label = 'salt', description = 'salt.',
	weight = 10,
	stack = true,
	close = true,
},

	['sandwich_bread'] = {
	label = 'sandwich bread', description = 'sandwich bread.',
	weight = 10,
	stack = true,
	close = true,
},

	['sandwiches'] = {
	label = 'sandwiches', description = 'sandwiches.',
	weight = 10,
	stack = true,
	close = true,
},

	['sliced_burger_bread'] = {
	label = 'sliced burger bread', description = 'sliced burger bread.',
	weight = 10,
	stack = true,
	close = true,
},

	['sliced_burger_tomatos'] = {
	label = 'Sliced burger tomatoes', description = 'Sliced burger tomatoes.',
	weight = 10,
	stack = true,
	close = true,
},

	['sludgie_ice_blue'] = {
	label = 'sludgie ice blue', description = 'sludgie ice blue.',
	weight = 10,
	stack = true,
	close = true,
},

	['sludgie_ice_green'] = {
	label = 'sludgie ice green', description = 'sludgie ice green.',
	weight = 10,
	stack = true,
	close = true,
},

	['sponge'] = {
	label = 'Sponge', description = 'Sponge.',
	weight = 10,
	stack = true,
	close = true,
},

	['sponge_dirty'] = {
	label = 'Sponge Dirty', description = 'Sponge Dirty.',
	weight = 10,
	stack = true,
	close = true,
},

	['tartar'] = {
	label = 'Tartar', description = 'Tartar.',
	weight = 10,
	stack = true,
	close = true,
},

	['the_bleeder_burger'] = {
	label = 'The Bleeder Burger', description = 'The Bleeder-burger.',
	weight = 10,
	stack = true,
	close = true,
},

	['tomato'] = {
	label = 'Tomato', description = 'Tomato.',
	weight = 10,
	stack = true,
	close = true,
},

	['ls_plant_pot'] = {
        label = 'Plant Pot',
        description = 'En plastikpotte til at dyrke planter i.',
        weight = 25,
    },

	['ls_rolling_paper'] = {
        label = 'Rolling Paper',
        description = 'Tyndt papir til at rulle joints med.',
        weight = 1,
    },

	['ls_empty_baggy'] = {
        label = 'Empty Baggy',
        description = 'En lille tom pose til at pakke cannabis i.',
        weight = 1,
    },

	['ls_weed_table'] = {
        label = 'Weed Table',
        description = 'Et bærbart bord til at rulle og pakke cannabis.',
        weight = 1000,
    },

	['ls_watering_can'] = {
		label = 'Watering Can',
		description = 'En vandkande til at vande planter.',
		weight = 30
	},

	
	['ls_plant_revive'] = {
		label = 'Plant Revive',
		description = 'Giver plantens helbred tilbage.',
		weight = 30
	},

	['ls_basic_fertilizer'] = {
        label = 'Basic Fertilizer',
        description = 'Standardgødning til plantdyrkning.',
        weight = 30,
    },

	['ls_enhanced_fertilizer'] = {
        label = 'Enhanced Fertilizer',
        description = 'Hurtigtvirkende gødning til hurtig vækst.',
        weight = 40,
    },

	['ls_premium_fertilizer'] = {
        label = 'Premium Fertilizer',
        description = 'Højkvalitetsgødning til maksimalt udbytte.',
        weight = 50,
    },

	['ls_basic_soil'] = {
        label = 'Basic Soil',
        description = 'Standard jordblanding til plantdyrkning.',
        weight = 40,
    },

	['ls_enhanced_soil'] = {
        label = 'Enhanced Soil',
        description = 'Næringsrig jord til hurtigere vækst.',
        weight = 50,
    },

	['ls_premium_soil'] = {
        label = 'Premium Soil',
        description = 'Økologisk jord i høj kvalitet til større udbytte.',
        weight = 60,
    },

	['ls_og_kush_seed'] = {
        label = 'OG Kush Seed',
        description = 'En klassisk OG Kush cannabisfrø.',
        weight = 1
    },

	['ls_og_kush_bud'] = {
		label = 'OG Kush Bud',
		description = 'En klassisk OG Kush cannabis top.',
		weight = 5,
	},

	['ls_og_kush_bag'] = {
		label = 'OG Kush Bag',
		description = 'En klassisk OG Kush cannabispose.',
		weight = 10,
	},

	['ls_og_kush_joint'] = {
		label = 'OG Kush Joint',
		description = 'En klassisk OG Kush cannabis joint.',
		weight = 10,
	},

	['ls_banana_kush_seed'] = {
        label = 'Banana Kush Seed',
        description = 'En tropisk Banana Kush cannabisfrø.',
        weight = 1
    },

	['ls_banana_kush_bud'] = {
		label = 'Banana Kush Bud',
		description = 'En tropisk Banana Kush cannabis top.',
		weight = 5,
	},

	['ls_banana_kush_bag'] = {
		label = 'Banana Kush Bag',
		description = 'En tropisk Banana Kush cannabispose.',
		weight = 10,
	},

	['ls_banana_kush_joint'] = {
		label = 'Banana Kush Joint',
		description = 'En tropisk Banana Kush cannabis joint.',
		weight = 10,
	},

	['ls_blue_dream_seed'] = {
		label = 'Blue Dream Seed',
		description = 'En populær Blue Dream cannabisfrø.',
		weight = 1,
	},

	['ls_blue_dream_bud'] = {
		label = 'Blue Dream Bud',
		description = 'En populær Blue Dream cannabis top.',
		weight = 5,
	},

	['ls_blue_dream_bag'] = {
		label = 'Blue Dream Bag',
		description = 'En populær Blue Dream cannabispose.',
		weight = 10,
	},

	['ls_blue_dream_joint'] = {
		label = 'Blue Dream Joint',
		description = 'En populær Blue Dream cannabis joint.',
		weight = 10,
	},

	['ls_purple_haze_seed'] = {
		label = 'Purple Haze Seed',
		description = 'En farverig Purple Haze cannabisfrø.',
		weight = 1,
	},

	['ls_purple_haze_bud'] = {
		label = 'Purple Haze Bud',
		description = 'En farverig Purple Haze cannabis top.',
		weight = 5,
	},

	['ls_purple_haze_bag'] = {
		label = 'Purple Haze Bag',
		description = 'En farverig Purple Haze cannabispose.',
		weight = 10,
	},

	['ls_purple_haze_joint'] = {
		label = 'Purple Haze Joint',
		description = 'En farverig Purple Haze cannabis joint.',
		weight = 10,
	},

	['ls_orange_crush_seed'] = {
		label = 'Orange Crush Seed',
		description = 'En frisk Orange Crush cannabisfrø.',
		weight = 1,
	},

	['ls_orange_crush_bud'] = {
		label = 'Orange Crush Bud',
		description = 'En frisk Orange Crush cannabis top.',
		weight = 5,
	},

	['ls_orange_crush_bag'] = {
        label = 'Orange Crush Bag',
        description = 'En frisk Orange Crush cannabispose.',
        weight = 10,
    },

	['ls_orange_crush_joint'] = {
        label = 'Orange Crush Joint',
        description = 'En frisk Orange Crush cannabis joint.',
        weight = 10,
    },

	['ls_cosmic_kush_seed'] = {
		label = 'Cosmic Kush Seed',
		description = 'En mystisk Cosmic Kush cannabisfrø.',
		weight = 1,
	},

	['ls_cosmic_kush_bud'] = {
		label = 'Cosmic Kush Bud',
		description = 'En mystisk Cosmic Kush cannabis top.',
		weight = 5,
	},

	['ls_cosmic_kush_bag'] = {
        label = 'Cosmic Kush Bag',
        description = 'En mystisk Cosmic Kush cannabispose.',
        weight = 10,
    },

	['ls_cosmic_kush_joint'] = {
        label = 'Cosmic Kush Joint',
        description = 'En mystisk Cosmic Kush cannabis joint.',
        weight = 10,
    },

	['cola'] = {
		label = 'eCola', description = 'eCola.',
		weight = 350,
		client = {
			status = { thirst = 450000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			notification = 'Du drak en cola'
		}
	},

	['parachute'] = {
		label = 'Parachute', description = 'Faldskærm.',
		weight = 5000,
		stack = false,
		client = {
			anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
			usetime = 1500
		}
	},

	['garbage'] = {
		label = 'Garbage', description = 'Skrald.',
	},

	['oxygen_mask'] = {
		label = 'oxygen mask',
		weight = 1,
		stack = true,
		close = true,
		description = 'En iltmaske til dykning eller røg.'
	},

	['hammer'] = {
		label = 'hammer', description = 'Hammer.',
		weight = 200,
		stack = false,
		close = false,
		consume = 0
	},

	['paperbag'] = {
		label = 'Paper Bag', description = 'Papirpose.',
		weight = 10,
		stack = false,
		close = false,
		consume = 0
	},

	["repairkit"] = {
		label = "Repair kit", description = 'Reparationssæt.',
		weight = 2500,
		stack = true,
		close = true,
	},

	["tyrekit"] = {
		label = "Dækfiks", description = 'Et dækfiks.',
		weight = 1800,
		stack = true,
		close = true,
	},

	['identification'] = {
		label = 'Identification', description = 'Identitetspapirer.',
	},

	['panties'] = {
		label = 'Knickers', description = 'Undertøj.',
		weight = 10,
		consume = 0,
		client = {
			status = { thirst = -100000, stress = -25000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_cs_panties_02`, pos = vec3(0.03, 0.0, 0.02), rot = vec3(0.0, -13.5, -1.5) },
			usetime = 2500,
		}
	},

	['blueprint'] = {
		label = 'Blueprint', description = 'Blåkopi / byggeplan.',
		weight = 1,
		stack = false,
		close = false,
		consume = 0
	},

	['ring'] = {
		label = 'Ringe', description = 'Ringe.',
		weight = 200,
		stack = true,
		close = true,
	},

	['ring_deluxe'] = {
		label = 'Luksus Ringe', description = 'Luksus Ringe.',
		weight = 250,
		stack = true,
		close = true,
	},

	['circular_saw'] = {
		label = 'Rundsav', description = 'Rundsav.',
		weight = 500,
		stack = true,
		close = true,
	},

	['watch'] = {
		label = 'Ure', description = 'Ure.',
		weight = 150,
		stack = true,
		close = true,
	},

	['watch_deluxe'] = {
		label = 'Luksus Ure', description = 'Luksus Ure.',
		weight = 300,
		stack = true,
		close = true,
	},

	['goldbar'] = {
		label = 'Guldbar',
		weight = 450,
		stack = true,
		close = true,
		description = 'En solid guldbar.'
	},

	['goldnecklace'] = {
		label = 'Guldhalskæde',
		weight = 250,
		stack = true,
		close = true,
		description = 'En halskæde af guld.'
	},

	['goldwatch'] = {
		label = 'Guldur',
		weight = 550,
		stack = true,
		close = true,
		description = 'Et ur af guld.'
	},

	['hackerdevice'] = {
		label = 'HackerDevice',
		weight = 200,
		stack = true,
		close = true,
		description = 'En enhed til at hacke elektroniske systemer.'
	},

	['necklace'] = {
		label = 'Halskæde', description = 'En halskæde.',
		weight = 250,
		stack = true,
		close = true,
	},

	["tyre_replacement"] = {
    label = "Tyre Replacement", description = 'Dækudskiftning.',
    weight = 1000,
  },

	["clutch_replacement"] = {
    label = "Clutch Replacement", description = 'Koblingsudskiftning.',
    weight = 1000,
  },

	["spark_plug"] = {
    label = "Spark Plug", description = 'Spark Plug.',
    weight = 1000,
  },

	["brakepad_replacement"] = {
    label = "Brakepad Replacement", description = 'Brakepad udskiftning.',
    weight = 1000,
  },

	["i4_engine"] = {
    label = "I4 Engine", description = 'I4 Engine.',
    weight = 1000,
  },

	["v6_engine"] = {
    label = "V6 Engine", description = 'V6 Engine.',
    weight = 1000,
  },

	["v8_engine"] = {
    label = "V8 Engine", description = 'V8 Engine.',
    weight = 1000,
  },

	["v12_engine"] = {
    label = "V12 Engine", description = 'V12 Engine.',
    weight = 1000,
  },

	["turbocharger"] = {
    label = "Turbocharger", description = 'Turbocharger.',
    weight = 1000,
  },

	["ev_motor"] = {
    label = "EV Motor", description = 'En EV-motor.',
    weight = 1000,
  },

	["ev_battery"] = {
    label = "EV Battery", description = 'EV Battery.',
    weight = 1000,
  },

	["ev_coolant"] = {
    label = "EV Coolant", description = 'EV Coolant.',
    weight = 1000,
  },

	["awd_drivetrain"] = {
    label = "AWD Drivetrain", description = 'AWD Drivetrain.',
    weight = 1000,
  },

	["rwd_drivetrain"] = {
    label = "RWD Drivetrain", description = 'RWD Drivetrain.',
    weight = 1000,
  },

	["fwd_drivetrain"] = {
    label = "FWD Drivetrain", description = 'FWD Drivetrain.',
    weight = 1000,
  },

	["slick_tyres"] = {
    label = "Slick Tyres", description = 'Slick Tyres.',
    weight = 1000,
  },

	["semi_slick_tyres"] = {
    label = "Semi Slick Tyres", description = 'Semi Slick Tyres.',
    weight = 1000,
  },

	["offroad_tyres"] = {
    label = "Offroad Tyres", description = 'Offroad Tyres.',
    weight = 1000,
  },

	["drift_tuning_kit"] = {
    label = "Drift Tuning Kit", description = 'Drift Tuning sæt.',
    weight = 1000,
  },

	["ceramic_brakes"] = {
    label = "Ceramic Brakes", description = 'Ceramic Brakes.',
    weight = 1000,
  },

	["lighting_controller"] = {
    label = "Lighting Controller", description = 'Lighting Controller.',
    weight = 100,
    client = {
      event = "jg-mechanic:client:show-lighting-controller",
    }
  },

	["stancing_kit"] = {
    label = "Stancer Kit", description = 'Stancer sæt.',
    weight = 100,
    client = {
      event = "jg-mechanic:client:show-stancer-kit",
    }
  },

	["cosmetic_part"] = {
    label = "Cosmetic Parts", description = 'Cosmetic Parts.',
    weight = 100,
  },

	["respray_kit"] = {
    label = "Respray Kit", description = 'Respray sæt.',
    weight = 1000,
  },

	["vehicle_wheels"] = {
    label = "Vehicle Wheels Set", description = 'Vehicle Wheels Set.',
    weight = 1000,
  },

	["tyre_smoke_kit"] = {
    label = "Tyre Smoke Kit", description = 'Tyre Smoke sæt.',
    weight = 1000,
  },

	["bulletproof_tyres"] = {
    label = "Bulletproof Tyres", description = 'Bulletproof Tyres.',
    weight = 1000,
  },

	["extras_kit"] = {
    label = "Extras Kit", description = 'Extras sæt.',
    weight = 1000,
  },

	["nitrous_bottle"] = {
    label = "Nitrous Bottle", description = 'Nitrous Bottle.',
    weight = 1000,
    client = {
      event = "jg-mechanic:client:use-nitrous-bottle",
    }
  },

	["empty_nitrous_bottle"] = {
    label = "Empty Nitrous Bottle", description = 'Empty Nitrous Bottle.',
    weight = 1000,
  },

	["nitrous_install_kit"] = {
    label = "Nitrous Install Kit", description = 'Nitrous Install sæt.',
    weight = 1000,
  },

	["duct_tape"] = {
    label = "Duct Tape", description = 'Duct Tape.',
    weight = 1000,
    client = {
      event = "jg-mechanic:client:use-duct-tape",
    }
  },

	["performance_part"] = {
    label = "Performance Parts", description = 'Performance Parts.',
    weight = 1000,
  },

	["mechanic_tablet"] = {
    label = "Mechanic Tablet", description = 'Mechanic Tablet.',
    weight = 1000,
    client = {
      event = "jg-mechanic:client:use-tablet",
    }
  },

	["manual_gearbox"] = {
    label = "Manual Gearbox", description = 'Manual Gearbox.',
    weight = 1000,
  },

	['all_purpose_flour'] = {
		label = 'All Purpose Flour', description = 'All Purpose Flour.',
		weight = 10,
		stack = true,
		close = true,
	},

	['avocado'] = {
		label = 'Avocado', description = 'Avocado.',
		weight = 10,
		stack = true,
		close = true,
	},

	['baby_spinach'] = {
		label = 'Baby Spinach', description = 'Baby Spinach.',
		weight = 10,
		stack = true,
		close = true,
	},

	['bacon_bits'] = {
		label = 'Bacon Bits', description = 'Bacon Bits.',
		weight = 10,
		stack = true,
		close = true,
	},

	['bacon_roll'] = {
		label = 'Bacon Roll', description = 'Bacon Roll.',
		weight = 10,
		stack = true,
		close = true,
	},

	['bagel'] = {
		label = 'Bagel', description = 'Bagel.',
		weight = 10,
		stack = true,
		close = true,
	},

	['baguette'] = {
		label = 'Baguette', description = 'Baguette.',
		weight = 10,
		stack = true,
		close = true,
	},

	['baking_powder'] = {
		label = 'Baking Powder', description = 'Baking Powder.',
		weight = 10,
		stack = true,
		close = true,
	},

	['balsamic_vinegar'] = {
		label = 'Balsamic Vinegar', description = 'Balsamic Vinegar.',
		weight = 10,
		stack = true,
		close = true,
	},

	['beef_mince'] = {
		label = 'Beef Mince', description = 'Beef Mince.',
		weight = 10,
		stack = true,
		close = true,
	},

	['beef_stip_w_chilli'] = {
		label = 'Beef Stew with Chilli', description = 'Oksekødssuppe med chili.',
		weight = 10,
		stack = true,
		close = true,
	},

	['black_beans'] = {
		label = 'Black Beans', description = 'Black Beans.',
		weight = 10,
		stack = true,
		close = true,
	},

	['breakfast_enchiladas'] = {
		label = 'Breakfast Enchiladas', description = 'Breakfast Enchiladas.',
		weight = 10,
		stack = true,
		close = true,
	},

	['broom'] = {
		label = 'Broom', description = 'Broom.',
		weight = 1000,
		stack = true,
		close = true,
	},

	['bunuelos'] = {
		label = 'Bunuelos', description = 'Bunuelos.',
		weight = 10,
		stack = true,
		close = true,
	},

	['burritos'] = {
		label = 'Burritos', description = 'Burritos.',
		weight = 10,
		stack = true,
		close = true,
	},

	['butter'] = {
		label = 'Butter', description = 'Butter.',
		weight = 10,
		stack = true,
		close = true,
	},

	['cappuccino'] = {
		label = 'Cappuccino',
		weight = 200,
		stack = true,
		close = true,
		description = 'Coffee',
		client = { export = 'pizzajob.cappuccino' },
	},

	['caster_sugar'] = {
		label = 'Caster Sugar', description = 'Caster Sugar.',
		weight = 10,
		stack = true,
		close = true,
	},

	['celery'] = {
		label = 'Celery', description = 'Celery.',
		weight = 10,
		stack = true,
		close = true,
	},

	['cilantro'] = {
		label = 'Cilantro', description = 'Cilantro.',
		weight = 10,
		stack = true,
		close = true,
	},

	['coffee_beans'] = {
		label = 'Coffee Beans', description = 'Coffee Beans.',
		weight = 10,
		stack = true,
		close = true,
	},

	['coleslaw'] = {
		label = 'Coleslaw', description = 'Coleslaw.',
		weight = 10,
		stack = true,
		close = true,
	},

	['cooked_burger_patty'] = {
		label = 'Cooked Burger Patty', description = 'Cooked burger Patty.',
		weight = 10,
		stack = true,
		close = true,
	},

	['corn'] = {
		label = 'Corn', description = 'Corn.',
		weight = 10,
		stack = true,
		close = true,
	},

	['corn_starch'] = {
		label = 'Corn Starch', description = 'Corn Starch.',
		weight = 10,
		stack = true,
		close = true,
	},

	['crema'] = {
		label = 'Crema', description = 'Crema.',
		weight = 10,
		stack = true,
		close = true,
	},

	['dark_soy_sauce'] = {
		label = 'Dark Soy Sauce', description = 'Dark Soy Sauce.',
		weight = 10,
		stack = true,
		close = true,
	},

	['dijon_mustard'] = {
		label = 'Dijon Mustard', description = 'Dijon Mustard.',
		weight = 10,
		stack = true,
		close = true,
	},

	['dirty_latte_cup'] = {
		label = 'Dirty Latte Cup', description = 'Dirty Latte Cup.',
		weight = 10,
		stack = true,
		close = true,
	},

	['dried_rosemary'] = {
		label = 'Dried Rosemary', description = 'Dried Rosemary.',
		weight = 10,
		stack = true,
		close = true,
	},

	['dried_thyme'] = {
		label = 'Dried Thyme', description = 'Dried Thyme.',
		weight = 10,
		stack = true,
		close = true,
	},

	['ecola_drink'] = {
		label = 'Ecola Drink', description = 'eCola-drik.',
		weight = 10,
		stack = true,
		close = true,
	},

	['ecolalight_drink'] = {
		label = 'Ecola Light Drink', description = 'eCola Light-drik.',
		weight = 10,
		stack = true,
		close = true,
	},

	['eggs'] = {
		label = 'Eggs', description = 'Eggs.',
		weight = 10,
		stack = true,
		close = true,
	},

	['eggs_bagel'] = {
		label = 'Eggs Bagel', description = 'Eggs Bagel.',
		weight = 10,
		stack = true,
		close = true,
	},

	['eggs_benedict'] = {
		label = 'Eggs Benedict', description = 'Eggs Benedict.',
		weight = 10,
		stack = true,
		close = true,
	},

	['eggs_florentine'] = {
		label = 'Eggs Florentine', description = 'Eggs Florentine.',
		weight = 10,
		stack = true,
		close = true,
	},

	['eggs_toast_bacon'] = {
		label = 'Eggs Toast Bacon', description = 'Eggs Toast Bacon.',
		weight = 10,
		stack = true,
		close = true,
	},

	['espresso'] = {
		label = 'Espresso', description = 'Espresso.',
		weight = 10,
		stack = true,
		close = true,
	},

	['fish_burger'] = {
		label = 'Fish Burger', description = 'Fish burger.',
		weight = 10,
		stack = true,
		close = true,
	},

	['fish_fillets'] = {
		label = 'Fish Fillets', description = 'Fish Fillets.',
		weight = 10,
		stack = true,
		close = true,
	},

	['flour_tortillas'] = {
		label = 'Flour Tortillas', description = 'Flour Tortillas.',
		weight = 10,
		stack = true,
		close = true,
	},

	['french_toast'] = {
		label = 'French Toast', description = 'French Toast.',
		weight = 10,
		stack = true,
		close = true,
	},

	['french_toast_bacon'] = {
		label = 'French Toast Bacon', description = 'French Toast Bacon.',
		weight = 10,
		stack = true,
		close = true,
	},

	['fried_fish'] = {
		label = 'Fried Fish', description = 'Fried Fish.',
		weight = 10,
		stack = true,
		close = true,
	},

	['fries_package'] = {
		label = 'Fries Package', description = 'pommes frites Package.',
		weight = 10,
		stack = true,
		close = true,
	},

	['garlic'] = {
		label = 'Garlic', description = 'Garlic.',
		weight = 10,
		stack = true,
		close = true,
	},

	['garlic_powder'] = {
		label = 'Garlic Powder', description = 'Garlic Powder.',
		weight = 10,
		stack = true,
		close = true,
	},

	['gazpacho_soup'] = {
		label = 'Gazpacho Soup', description = 'Gazpacho Soup.',
		weight = 10,
		stack = true,
		close = true,
	},

	['golden_caster_sugar'] = {
		label = 'Golden Caster Sugar', description = 'Golden Caster Sugar.',
		weight = 10,
		stack = true,
		close = true,
	},

	['grilled_fish_sandwich'] = {
		label = 'Grilled Fish Sandwich', description = 'Grilled Fish Sandwich.',
		weight = 10,
		stack = true,
		close = true,
	},

	['grilled_chicken'] = {
		label = 'Grilled Chicken', description = 'Grilled Kylling.',
		weight = 10,
		stack = true,
		close = true,
	},

	['grilled_steak'] = {
		label = 'Grilled Steak', description = 'Grilled Steak.',
		weight = 10,
		stack = true,
		close = true,
	},

	['grilled_steak_slices'] = {
		label = 'Grilled Steak Slices', description = 'Grilled Steak Slices.',
		weight = 10,
		stack = true,
		close = true,
	},

	['ground_cinnamon'] = {
		label = 'Ground Cinnamon', description = 'Ground Cinnamon.',
		weight = 10,
		stack = true,
		close = true,
	},

	['ground_cumin'] = {
		label = 'Ground Cumin', description = 'Ground Cumin.',
		weight = 10,
		stack = true,
		close = true,
	},

	['half_and_half'] = {
		label = 'Half and Half', description = 'Half and Half-drik.',
		weight = 10,
		stack = true,
		close = true,
	},

	['ham'] = {
		label = 'Ham', description = 'Ham.',
		weight = 10,
		stack = true,
		close = true,
	},

	['hash_browns'] = {
		label = 'Hash Browns', description = 'Hash Browns.',
		weight = 10,
		stack = true,
		close = true,
	},

	['hercules_drink'] = {
		label = 'Hercules Drink', description = 'Hercules-drik.',
		weight = 10,
		stack = true,
		close = true,
	},

	['hollandaise_sauce'] = {
		label = 'Hollandaise Sauce', description = 'Hollandaise Sauce.',
		weight = 10,
		stack = true,
		close = true,
	},

	['honey'] = {
		label = 'Honey', description = 'Honey.',
		weight = 10,
		stack = true,
		close = true,
	},

	['horn_burger'] = {
		label = 'Horn Burger', description = 'Horn burger.',
		weight = 10,
		stack = true,
		close = true,
	},

	['horn_burger_bacon'] = {
		label = 'Horn Burger Bacon', description = 'Horn burger Bacon.',
		weight = 10,
		stack = true,
		close = true,
	},

	['horn_burger_pickle'] = {
		label = 'Horn Burger Pickle', description = 'Horn burger Pickle.',
		weight = 10,
		stack = true,
		close = true,
	},

	['horn_sandwich'] = {
		label = 'Horn Sandwich', description = 'Horn Sandwich.',
		weight = 10,
		stack = true,
		close = true,
	},

	['hot_chocolate'] = {
		label = 'Hot Chocolate', description = 'Hot Chocolate.',
		weight = 10,
		stack = true,
		close = true,
	},

	['cheddar'] = {
		label = 'Cheddar', description = 'Cheddar.',
		weight = 10,
		stack = true,
		close = true,
	},

	['cherrys'] = {
		label = 'Cherries', description = 'Cherries.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chicken_breast'] = {
		label = 'Chicken Breast', description = 'Kyllingebryst.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chicken_burger'] = {
		label = 'Chicken Burger', description = 'Kylling burger.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chicken_fajitas'] = {
		label = 'Chicken Fajitas', description = 'Kylling Fajitas.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chicken_fillets'] = {
		label = 'Chicken Fillets', description = 'Kylling Fillets.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chicken_hornstars'] = {
		label = 'Chicken Hornstars', description = 'Kylling Hornstars.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chicken_salad'] = {
		label = 'Chicken Salad', description = 'Kylling Salad.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chicken_sandwich'] = {
		label = 'Chicken Sandwich', description = 'Kylling Sandwich.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chicken_solo'] = {
		label = 'Chicken Solo', description = 'Kylling Solo.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chicken_taco'] = {
		label = 'Chicken Taco', description = 'Kylling Taco.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chicken_tortilla_soup'] = {
		label = 'Chicken Tortilla Soup', description = 'Kylling Tortilla Soup.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chicken_with_fries'] = {
		label = 'Chicken with Fries', description = 'Kylling med pommes frites.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chilli'] = {
		label = 'Chilli', description = 'Chilli.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chilli_beef_taco'] = {
		label = 'Chilli Beef Taco', description = 'Chilli Beef Taco.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chimichangas'] = {
		label = 'Chimichangas', description = 'Chimichangas.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chocolate'] = {
		label = 'Chocolate', description = 'Chocolate.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chocolate_rolled_cookie'] = {
		label = 'Chocolate Rolled Cookie', description = 'Chocolate Rolled Cookie.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chocolate_topping'] = {
		label = 'Chocolate Topping', description = 'Chocolate Topping.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chopped_chives'] = {
		label = 'Chopped Chives', description = 'Chopped Chives.',
		weight = 10,
		stack = true,
		close = true,
	},

	['chopped_tomatoes'] = {
		label = 'Chopped Tomatoes', description = 'Chopped Tomatoes.',
		weight = 10,
		stack = true,
		close = true,
	},

	['ice_cream_cone'] = {
		label = 'Ice Cream Cone', description = 'Ice Cream Cone.',
		weight = 10,
		stack = true,
		close = true,
	},

	['ice_cream_cherry'] = {
		label = 'Ice Cream Cherry', description = 'Ice Cream Cherry.',
		weight = 10,
		stack = true,
		close = true,
	},

	['ice_cream_cherry_box'] = {
		label = 'Ice Cream Cherry Box', description = 'Ice Cream Cherry Box.',
		weight = 10,
		stack = true,
		close = true,
	},

	['ice_cream_cherry_float'] = {
		label = 'Ice Cream Cherry Float', description = 'Ice Cream Cherry Float.',
		weight = 10,
		stack = true,
		close = true,
	},

	['ice_cream_vanilla_box'] = {
		label = 'Ice Cream Vanilla Box', description = 'Ice Cream Vanilla Box.',
		weight = 10,
		stack = true,
		close = true,
	},

	['knickerbocker_glory'] = {
		label = 'Knickerbocker Glory', description = 'Knickerbocker Glory.',
		weight = 10,
		stack = true,
		close = true,
	},

	['latte_cup'] = {
		label = 'Latte Cup', description = 'Latte Cup.',
		weight = 10,
		stack = true,
		close = true,
	},

	['latte_macchiato'] = {
		label = 'Latte Macchiato',
		weight = 200,
		stack = true,
		close = true,
		description = 'Coffee',
		client = { export = 'pizzajob.latte_macchiato' },
	},

	['lemon_juice'] = {
		label = 'Lemon Juice', description = 'Lemon Juice.',
		weight = 10,
		stack = true,
		close = true,
	},

	['lime_juice'] = {
		label = 'Lime Juice', description = 'Lime Juice.',
		weight = 10,
		stack = true,
		close = true,
	},

	['mayo'] = {
		label = 'Mayonnaise', description = 'Mayonnaise.',
		weight = 10,
		stack = true,
		close = true,
	},

	['monterey_jack'] = {
		label = 'Monterey Jack', description = 'Monterey Jack.',
		weight = 10,
		stack = true,
		close = true,
	},

	['obl_horn_burger'] = {
		label = 'Oblivion Horn Burger', description = 'Oblivion Horn burger.',
		weight = 10,
		stack = true,
		close = true,
	},

	['oil'] = {
		label = 'Oil', description = 'Oil.',
		weight = 10,
		stack = true,
		close = true,
	},

	['orangotang_drink'] = {
		label = 'Orangotang Drink', description = 'Orang-O-Tang-drik.',
		weight = 10,
		stack = true,
		close = true,
	},

	['oregano'] = {
		label = 'Oregano', description = 'Oregano.',
		weight = 10,
		stack = true,
		close = true,
	},

	['ox_eye_egg'] = {
		label = 'Ox Eye Egg', description = 'Ox Eye Egg.',
		weight = 10,
		stack = true,
		close = true,
	},

	['parmesan'] = {
		label = 'Parmesan', description = 'Parmesan.',
		weight = 10,
		stack = true,
		close = true,
	},

	['pepper'] = {
		label = 'Pepper', description = 'Pepper.',
		weight = 10,
		stack = true,
		close = true,
	},

	['pepper_green'] = {
		label = 'Green Pepper', description = 'Green Pepper.',
		weight = 10,
		stack = true,
		close = true,
	},

	['pickles'] = {
		label = 'Pickles', description = 'Pickles.',
		weight = 10,
		stack = true,
		close = true,
	},

	['pico_de_gallo'] = {
		label = 'Pico de Gallo', description = 'Pico de Gallo.',
		weight = 10,
		stack = true,
		close = true,
	},

	['poached_eggs'] = {
		label = 'Poached Eggs', description = 'Poached Eggs.',
		weight = 10,
		stack = true,
		close = true,
	},

	['potatoes'] = {
		label = 'Potatoes', description = 'Potatoes.',
		weight = 10,
		stack = true,
		close = true,
	},

	['pure_vanilla_extract'] = {
		label = 'Pure Vanilla Extract', description = 'Pure Vanilla Extract.',
		weight = 10,
		stack = true,
		close = true,
	},

	['red_wine_vinegar'] = {
		label = 'Red Wine Vinegar', description = 'Red Wine Vinegar.',
		weight = 10,
		stack = true,
		close = true,
	},

	['rice_vinegar'] = {
		label = 'Rice Vinegar', description = 'Rice Vinegar.',
		weight = 10,
		stack = true,
		close = true,
	},

	['ristretto'] = {
		label = 'Ristretto', description = 'Ristretto.',
		weight = 10,
		stack = true,
		close = true,
	},

	['salsa'] = {
		label = 'Salsa', description = 'Salsa.',
		weight = 10,
		stack = true,
		close = true,
	},

	['sausages'] = {
		label = 'Sausages', description = 'Sausages.',
		weight = 10,
		stack = true,
		close = true,
	},

	['scrambled_eggs'] = {
		label = 'Scrambled Eggs', description = 'Scrambled Eggs.',
		weight = 10,
		stack = true,
		close = true,
	},

	['sharp_cheddar'] = {
		label = 'Sharp Cheddar', description = 'Sharp Cheddar.',
		weight = 10,
		stack = true,
		close = true,
	},

	['shredded_lettuce'] = {
		label = 'Shredded Lettuce', description = 'Shredded Lettuce.',
		weight = 10,
		stack = true,
		close = true,
	},

	['shredded_potatoes'] = {
		label = 'Shredded Potatoes', description = 'Shredded Potatoes.',
		weight = 10,
		stack = true,
		close = true,
	},

	['sirloin_steak'] = {
		label = 'Sirloin Steak', description = 'Sirloin Steak.',
		weight = 10,
		stack = true,
		close = true,
	},

	['sousage_biscuits'] = {
		label = 'Sousage Biscuits', description = 'Sousage Biscuits.',
		weight = 10,
		stack = true,
		close = true,
	},

	['sprunk_drink'] = {
		label = 'Sprunk Drink', description = 'Sprunk-drik.',
		weight = 10,
		stack = true,
		close = true,
	},

	['sweet_chilli'] = {
		label = 'Sweet Chilli', description = 'Sweet Chilli.',
		weight = 10,
		stack = true,
		close = true,
	},

	['tabasco'] = {
		label = 'Tabasco', description = 'Tabasco.',
		weight = 10,
		stack = true,
		close = true,
	},

	['tacos_de_pollo'] = {
		label = 'Tacos de Pollo', description = 'Tacos de Pollo.',
		weight = 10,
		stack = true,
		close = true,
	},

	['tartar_sauce'] = {
		label = 'Tartar Sauce', description = 'Tartar Sauce.',
		weight = 10,
		stack = true,
		close = true,
	},

	['toast'] = {
		label = 'Toast', description = 'Toast.',
		weight = 10,
		stack = true,
		close = true,
	},

	['tomato_juice'] = {
		label = 'Tomato Juice', description = 'Tomato Juice.',
		weight = 10,
		stack = true,
		close = true,
	},

	['tomato_pure'] = {
		label = 'Tomato Puree', description = 'Tomato Puree.',
		weight = 10,
		stack = true,
		close = true,
	},

	['tortilla_chips'] = {
		label = 'Tortilla Chips', description = 'Tortilla Chips.',
		weight = 10,
		stack = true,
		close = true,
	},

	['turkish_coffee'] = {
		label = 'Turkish Coffee', description = 'Turkish Coffee.',
		weight = 10,
		stack = true,
		close = true,
	},

	['turkish_coffee_beans'] = {
		label = 'Turkish Coffee Beans', description = 'Turkish Coffee Beans.',
		weight = 10,
		stack = true,
		close = true,
	},

	['whipped_cream'] = {
		label = 'Whipped Cream', description = 'Whipped Cream.',
		weight = 10,
		stack = true,
		close = true,
	},

	['white_rice'] = {
		label = 'White Rice', description = 'White Rice.',
		weight = 10,
		stack = true,
		close = true,
	},

	['white_roll'] = {
		label = 'White Roll', description = 'White Roll.',
		weight = 10,
		stack = true,
		close = true,
	},

	['worcestershire_sauce'] = {
		label = 'Worcestershire Sauce', description = 'Worcestershire Sauce.',
		weight = 10,
		stack = true,
		close = true,
	},

	['zucchini'] = {
		label = 'Zucchini', description = 'Zucchini.',
		weight = 10,
		stack = true,
		close = true,
	},

	['zucchini_fried'] = {
		label = 'Fried Zucchini', description = 'Fried Zucchini.',
		weight = 10,
		stack = true,
		close = true,
	},

	['zucchini_fries'] = {
		label = 'Zucchini Fries', description = 'Zucchini pommes frites.',
		weight = 10,
		stack = true,
		close = true,
	},

	['cutter'] = {
		label = 'vinkelsliber', description = 'vinkelsliber.',
		weight = 1200,
		stack = true,
		close = true,
	},

	['bag'] = {
		label = 'Taske', description = 'Taske.',
		weight = 750,
		stack = true,
		close = true,
	},

	['transporter_c4'] = {
		label = 'C4', description = 'C4.',
		weight = 4000,
		stack = false,
		close = false,
	},

	['necklace_deluxe'] = {
		label = 'Luksus-halskæde', description = 'En luksus-halskæde.',
		weight = 300,
		stack = true,
		close = true,
	},

	['document_2'] = {
        label = 'Signatur tablet',
        weight = 100,
        stack = true,
        close = true,
        description = "Bruges til at skrive ansvarsfralæggelser, kontrakter og generelle skriftlige aftaler.",
    },

	['dia_box'] = {
		label = 'Diamond Box', description = 'Diamond Box.',
		weight = 1200,
		stack = true,
		close = true,
	},

	['blowtorch'] = {
		label = 'Skærebrænder', description = 'En skærebrænder.',
		weight = 3500,
		stack = true,
		close = true,
	},

	['usb_stick_2'] = {
        label = 'USB Stick', description = 'USB Stick.',
        weight = 100,
        stack = true,
        close = true,
    },

	['bigbomb'] = {
        label = 'Bombe', description = 'Bombe.',
        weight = 7000,
        stack = true,
        close = true,
    },

	['thermal'] = {
		label = 'Termisk Ladning', description = 'Termisk Ladning.',
		weight = 1100,
		stack = true,
		close = true,
	},

	['jail_keys'] = {
		label = 'Perico Mansion-nøgler', description = 'Perico Mansion-nøgler.',
		weight = 50,
		stack = true,
		close = true,
	},

	['hacking_card'] = {
		label = 'Hacking Card', description = 'Hacking Card.',
		weight = 50,
		stack = true,
		close = true,
	},

	['glass_cutter'] = {
		label = 'Glasskærer', description = 'En glasskærer.',
		weight = 500,
		stack = true,
		close = true,
	},

	['perico_artifacts_1'] = {
		label = 'Perico Panther', description = 'Perico Panther.',
		weight = 1000,
		stack = true,
		close = true,
	},

	['perico_artifacts_2'] = {
		label = 'Perico Diamant', description = 'Perico Diamant.',
		weight = 1000,
		stack = true,
		close = true,
	},

	['perico_artifacts_3'] = {
		label = 'Perico Halskæde', description = 'En perico Halskæde.',
		weight = 1000,
		stack = true,
		close = true,
	},

	['perico_artifacts_4'] = {
		label = 'Perico Flaske', description = 'Perico Flaske.',
		weight = 1000,
		stack = true,
		close = true,
	},

	['transporter_scheme'] = {
		label = 'Kørselsplan', description = 'En kørselsplan.',
		weight = 250,
		stack = false,
		close = false,
	},

	['lockpick'] = {
		label = 'Lockpick',
		weight = 160,
		stack = true,
		close = true,
		description = 'Bruges til at åbne låse uden nøgle.',
		-- Ingen client export: b-lockpick findes ikke.
		-- Dirkning styres af p_vehiclekeys (brug item / ox_target på bil).
	},

	['car_key'] = {
		label = 'Bilnøgle',
		weight = 50,
		stack = false,
		close = true,
		consume = 0,
		description = 'Nøgle til et køretøj. Nummerplade står på nøglen.',
		client = {
			export = 'p_vehiclekeys.useCarKey',
		},
	},

	['unlock_tool'] = {
		label = 'Oplåsningsværktøj', description = 'Et oplåsningsværktøj.',
		weight = 200,
		stack = false,
		close = true,
	},

	['crate_unlocker'] = {
		label = 'Kasseåbner',
		description = 'Nøgle fra en vagt. Bruges til at åbne missionskassen.',
		weight = 100,
		stack = false,
		close = true,
	},

	['security_chip_1'] = {
		label = 'Sikkerhedschip niveau 1', description = 'Sikkerhedschip niveau 1.',
		weight = 50,
		stack = false,
		close = true,
	},

	['security_chip_2'] = {
		label = 'Sikkerhedschip niveau 2', description = 'Sikkerhedschip niveau 2.',
		weight = 50,
		stack = false,
		close = true,
	},

	['security_chip_3'] = {
		label = 'Sikkerhedschip niveau 3', description = 'Sikkerhedschip niveau 3.',
		weight = 50,
		stack = false,
		close = true,
	},

	['signal_jammer'] = {
		label = 'Signaljammer', description = 'Signaljammer.',
		weight = 400,
		stack = false,
		close = false,
		consume = 0,
	},

	['electronickit'] = {
		label = 'Elektroniksæt',
		weight = 250,
		stack = true,
		close = true,
		description = 'Printplader, ledninger og moduler til elektronikprojekter.',
	},

	['cryptostick'] = {
		label = 'Krypto-stick',
		weight = 50,
		stack = true,
		close = true,
		description = 'Krypteret USB-stick med følsom data.',
	},

	['screwdriverset'] = {
		label = 'Skruetrækkersæt',
		weight = 500,
		stack = true,
		close = true,
		description = 'Professionelt værktøjssæt til mekanik og adgang.',
	},

	['binoculars'] = {
		label = 'Kikkert',
		weight = 800,
		stack = false,
		close = true,
		description = 'Optisk udstyr til overvågning på afstand.',
		client = {
			event = 'srp_animation:binoculars:Toggle',
		},
	},

	['evidence_marker'] = {
		label = 'Bevismarkør', description = 'En bevismarkør.',
		weight = 5,
		stack = true,
		close = true,
	},

	['evidence_rapport'] = {
		label = 'Bevisrapport', description = 'Bevisrapport.',
		weight = 5,
		stack = false,
		close = true,
        consume = 0,
        client = {
            export = 'jf_evidence.useItem',
        }
	},

	['evidence_bag'] = {
		label = 'Tom bevisprøve', description = 'En tom bevisprøve.',
		weight = 5,
		stack = true,
		close = true,
	},

	['evidence_pistolcasing'] = {
		label = 'Bevisprøve', description = 'En bevisprøve.',
		weight = 50,
		stack = false,
		close = true,
	},

	['evidence_blood'] = {
		label = 'Blood Sample', description = 'Blood Sample.',
		weight = 50,
		stack = false,
		close = true,
	},

	['evidence_fingerprint'] = {
		label = 'Fingerprint', description = 'Fingerprint.',
		weight = 10,
		stack = false,
		close = true,
	},

	['evidence_fingerprint_used'] = {
		label = 'Aftrykspapir', description = 'Aftrykspapir.',
		weight = 10,
		stack = false,
		close = true,
	},

	['phone'] = {
		label = 'Telefon',
		weight = 215,
		stack = false,
		consume = 0,
		close = true,
		description = 'Mobiltelefon til opkald og beskeder.',
		client = {
			add = function(total)
				if total > 0 then
					pcall(function() return exports.npwd:setPhoneDisabled(false) end)
				end
			end,

			remove = function(total)
				if total < 1 then
					pcall(function() return exports.npwd:setPhoneDisabled(true) end)
				end
			end
		}
	},

	['money'] = {
		label = 'Penge', description = 'Kontanter.',
	},

	['water'] = {
		label = 'Vand', description = 'Vand.',
		weight = 500, 
		client = {
			status = { thirst = 450000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ld_flow_bottle`, pos = vec3(0.03, 0.03, 0.02), rot = vec3(0.0, 0.0, -1.5) },
			usetime = 2500,
			cancel = true,
		}
	},

	["radio"] = {
        label = "Radio",
        weight = 400,
        stack = false,
        allowArmed = true,
        close = true,
        description = 'Håndholdt radio til kommunikation.',
        client = {
            export = "abe-radio.ToggleRadio",
        },
    },

	['tattoo_machine'] = {
    label = 'Tattoo Machine', description = 'Tattoo Machine.',
    weight = 1,
    stack = true
},

	['tattoo_laser'] = {
    label = 'Tattoo Laser', description = 'Tattoo Laser.',
    weight = 1,
    stack = true
},

	['tattoo_ink'] = {
    label = 'Tattoo Ink', description = 'Tattoo Ink.',
    weight = 1,
    stack = true
},

	['boombox'] = {
		label = 'boombox', description = 'boombox.',
		weight = 2500,
		stack = false,
		allowArmed = true
	},

	['landmine'] = {
		label = 'Landmine',
		weight = 2500,
		stack = false,
		close = true,
		description = 'En eksplosiv mine, jeg foreslår, at man bruger den på banklastbiler.',
	},

	['stolenworkerid'] = {
		label = 'Stolen Maze ID',
		weight = 100,
		stack = false,
		close = false,
		description = 'Stjålet Maze-ansættelses-ID... Gad vide, hvad det kan bruges til? ',
	},

	['drivingplan'] = {
		label = 'Banktruck Driving Plan',
		weight = 100,
		stack = false,
		close = false,
		description = 'Køreplan for bankbil-kuppet',
		client = {
            event = 'mani-banktruck:setupBanktruck', -- if you dont use ox_inventory, don't worry about this.
		}
	},

	['C4'] = {
		label = 'C4 Bomb',
		weight = 2000,
		stack = false,
		close = true,
		description = 'En eksplosiv bombe, jeg foreslår, at man bruger den på banklastbiler.',
	},

	['armor'] = {
		label = 'Light Armor',
		description = 'Lvl 1 Armor',
		weight = 2000,
		stack = true,
		close = true,
		client = {
			export = 'mani-armorsystem.equipPlateCarrier',
		},
		buttons = {
			{
				label = 'Fjern pladerne',
				action = function(slot)
					exports['mani-armorsystem']:removePlates(slot)
				end
			},
		}
	},

	['armor2'] = {
		label = 'Medium Armor',
		description = 'Lvl 2 Armor',
		weight = 3000,
		stack = false,
		close = true,
		client = {
			export = 'mani-armorsystem.equipPlateCarrier',
		},
		buttons = {
			{
				label = 'Fjern pladerne',
				action = function(slot)
					exports['mani-armorsystem']:removePlates(slot)
				end
			},
		}
	},

	['armor3'] = {
		label = 'Heavy Armor',
		description = 'Lvl 3 Armor',
		weight = 4000,
		stack = false,
		close = true,
		client = {
			export = 'mani-armorsystem.equipPlateCarrier',
		},
		buttons = {
			{
				label = 'Fjern pladerne',
				action = function(slot)
					exports['mani-armorsystem']:removePlates(slot)
				end
			},
		}
	},

	['policearmor'] = {
		label = 'Politivest',
		description = 'En politivest er en vest, som har til formål at beskytte dig mod skud.',
		weight = 3000,
		stack = false,
		close = true,
		client = {
			export = 'mani-armorsystem.equipPlateCarrier',
		},
		buttons = {
			{
				label = 'Fjern pladerne',
				action = function(slot)
					exports['mani-armorsystem']:removePlates(slot)
				end
			},
		}
	},

	['plate'] = {
		label = 'Lvl 1 plade', description = 'Lvl 1 plade.',
		weight = 500,
		stack = true,
		close = true,
		client = {
			export = 'mani-armorsystem.equipPlate',
		},
	},

	['plate2'] = {
		label = 'Lvl 2 plade', description = 'Lvl 2 plade.',
		weight = 750,
		stack = true,
		close = true,
		client = {
			export = 'mani-armorsystem.equipPlate',
		},
	},

	['plate3'] = {
		label = 'Lvl 3 plade', description = 'Lvl 3 plade.',
		weight = 1000,
		stack = true,
		close = true,
		client = {
			export = 'mani-armorsystem.equipPlate',
		},
	},

	['policeplate'] = {
		label = 'Politiplade', description = 'Politiplade.',
		weight = 750,
		stack = true,
		close = true,
		client = {
			export = 'mani-armorsystem.equipPlate',
		},
	},

	['clothing'] = {
		label = 'Tøj',
		description = 'Brug for at tage det på, eller træk det op på tøj-pladsen ved din karakter.',
		weight = 250,
		stack = false,
		close = false,
		consume = 0,
	},

	['mastercard'] = {
		label = 'Mastercard', description = 'Mastercard.',
		stack = false,
		weight = 10,
	},

	['scrapmetal'] = {
		label = 'Scrap Metal', description = 'Scrap Metal.',
		weight = 200,
	},

	['techscrap'] = {
		label = 'Scrap Metal', description = 'Scrap Metal.',
		weight = 1,
	},

	["alive_chicken"] = {
		label = "Living chicken", description = 'Living chicken.',
		weight = 1,
		stack = true,
		close = true,
	},

	['strips'] = {
    label = 'Strips',
    weight = 50,
    stack = true,
    close = true,
    description = 'Plastik strips til at binde nogen med hænderne bag ryggen',
    client = {
        image = 'strips.png',
    },
},

	['saks'] = {
    label = 'Saks',
    weight = 150,
    stack = false,
    close = true,
    durability = 100,
    description = 'Bruges til at klippe strips over. Bliver dårligere for hver brug.',
    client = {
        image = 'saks.png',
    },
},

	['firma_tablet'] = {
    label = 'Firma Tablet',
    weight = 450,
    stack = false,
    close = true,
    description = 'Tablet til at styre dit firma – bossmenu, økonomi, indstillinger og mere',
    client = {
        image = 'firma_tablet.png',
        export = 'Genetic-tablet.useTablet',
    },
},

	["blowpipe"] = {
		label = "Skærebrænder", description = 'En skærebrænder.',
		weight = 1200,
		stack = true,
		close = true,
	},

	["kikkert"] = {
		label = "Kikkert", description = 'Kikkert.',
		weight = 1000,
		stack = true,
		close = true,
		client = {
			event = 'srp_animation:binoculars:Toggle'
		},
	},

	["cannabis"] = {
		label = "Cannabis", description = 'Cannabis.',
		weight = 5,
		stack = true,
		close = true,
	},

	["skunk"] = {
        label = "Skunk", description = 'Skunk.',
        weight = 1,
        stack = true,
        close = true,
    },

	['kokain'] = {
		label = 'Kokaplante', description = 'Kokaplante.',
		weight = 5,
		stack = true,
		close = true,
	},

	['coke_packaged'] = {
		label = 'Pakket Kokain', description = 'Pakket Kokain.',
		weight = 100,
		stack = true,
		close = true,
	},

	['svampe'] = {
		label = 'Svampe', description = 'Svampe.',
		weight = 5,
		stack = true,
		close = true,
	},

	['pakketsvampe'] = {
		label = 'Pakket svampe', description = 'Pakket svampe.',
		weight = 5,
		stack = true,
		close = true,
	},

	['meth_packaged'] = {
		label = 'Pakket Amfetamin', description = 'Pakket Amfetamin.',
		weight = 150,
		stack = true,
		close = true,
	},

	['meth_product'] = {
		label = "Meth", description = 'Meth.',
		weight = 500,
		stack = true,
		close = true,
	},

	['meth_pooch'] = {
		label = 'Amfetamin Poser', description = 'Amfetamin Poser.',
		weight = 5,
		stack = true,
		close = true,
	},

	['coke_pooch'] = {
		label = 'Pose kokain', description = 'Pose kokain.',
		weight = 10,
		stack = true,
		close = true,
	},

	["pose"] = {
        label = "Pose", description = 'Pose.',
        weight = 1,
        stack = true,
        close = true,
    },

	['coke_pure'] = {
		label = 'Ren Kokain', description = 'Ren Kokain.',
		weight = 10,
		stack = true,
		close = true,
	},

	['stof'] = {
		label = 'Stof', description = 'Stof.',
		weight = 10,
		stack = true,
		close = true,
	},

	['kemikalier2'] = {
		label = 'kemikalier', description = 'kemikalier.',
		weight = 20,
		stack = true,
		close = true,
	},

	['solvpapir'] = {
		label = 'Sølvpapir',
		description = 'Sølvpapir til indpakning i coke-labbet.',
		weight = 10,
		stack = true,
		close = true,
		client = {
			image = 'solvpapir.png',
		},
	},

	['kemibox'] = {
		label = 'Kemiboks',
		weight = 500,
		stack = true,
		close = true,
		description = 'En kasse med kemikalier til produktion.',
	},

	['office_key'] = {
		label = 'Office-nøgle',
		weight = 50,
		stack = false,
		close = true,
		description = 'En nøgle til et kontor.',
	},

	['opium'] = {
		label = 'Opium', description = 'Opium.',
		weight = 5,
		stack = true,
		close = true,
	},

	['opium_packaged'] = {
		label = 'Pakket Heroin', description = 'Pakket Heroin.',
		weight = 50,
		stack = true,
		close = true,
	},

	['opium_pooch'] = {
		label = 'Heroin', description = 'Heroin.',
		weight = 5,
		stack = true,
		close = true,
	},

	['bags'] = {
		label = 'Poser', description = 'Poser.',
		weight = 2,
		stack = true,
		close = true,
	},

	["joint"] = {
        label = "Joint", description = 'Joint.',
        weight = 3,
        stack = true,
        close = true,
    },

	['weed_packaged'] = {
		label = 'Joint', description = 'Joint.',
		weight = 10,
		stack = true,
		close = true,
	},

	['weed_pooch'] = {
		label = 'Hash', description = 'Hash.',
		weight = 1.5,
		stack = true,
		close = true,
	},

	['tobak'] = {
		label = 'Tobak', description = 'Tobak.',
		weight = 5,
		stack = true,
		close = true,
	},

	["kanyleindhold"] = {
        label = "Kanyle med indhold", description = 'En kanyle med indhold.',
        weight = 2,
        stack = true,
        close = true,
    },

	["jointpapir"] = {
        label = "Jointpapir", description = 'Jointpapir.',
        weight = 1,
        stack = true,
        close = true,
    },

	['uvlight'] = {
		label = 'UV Flashlight', description = 'UV Flashlight.',
		weight = 1,
		stack = true,
		close = true,
	},

	['ethanol'] = {
		label = 'Ethanol', description = 'Ethanol.',
		weight = 50,
		stack = true,
		close = true,
	},

	['oxygen_tank'] = {
		label = 'Ilttank', description = 'Ilttank.',
		weight = 4500,
		stack = false,
		close = true,
		degrade = 0,
	},

	['diethylether'] = {
		label = 'Diethylether', description = 'Diethylether.',
		weight = 50,
		stack = true,
		close = true,
	},

	['visitkort'] = {
		label = 'Visitkort', description = 'Visitkort.',
		weight = 5,
		stack = true,
		close = true,
		consume = 0,
		client = {
            export = 'jf_card.useItem',
        }
	},

	['chloroform'] = {
		label = 'Chloroform', description = 'Chloroform.',
		weight = 50,
		stack = true,
		close = true,
	},

	['kalk'] = {
		label = 'Kalk', description = 'Kalk.',
		weight = 50,
		stack = true,
		close = true,
	},

	['saltsyre'] = {
		label = 'Saltsyre', description = 'Saltsyre.',
		weight = 50,
		stack = true,
		close = true,
	},

	['syringe'] = {
		label = 'Tom Kanyle', description = 'Tom Kanyle.',
		weight = 5,
		stack = true,
		close = true,
	},

	["kanyle"] = {
        label = "Kanyle", description = 'Kanyle.',
        weight = 1,
        stack = true,
        close = true,
    },

	["carokit"] = {
		label = "Body Kit", description = 'Body Kit.',
		weight = 10,
		stack = true,
		close = true,
	},

	["carotool"] = {
		label = "Tools", description = 'Tools.',
		weight = 2,
		stack = true,
		close = true,
	},

	["clothe"] = {
		label = "stof", description = 'stof.',
		weight = 1,
		stack = true,
		close = true,
	},

	-- Rygsække (ox_inventory redesign). Træk op på rygsæk-pladsen ved karakteren for at tage på.
	-- Ekstra slots/vægt: data/backpacks.lua · rarity/størrelse: data/itemgrid.lua · billeder: rainmad
	['backpack_school'] = {
		label = 'Skoletaske', description = 'Lille taske. +5 slots, +5 kg.',
		weight = 400, stack = false, close = false,
	},

	['backpack_small'] = {
		label = 'Lille rygsæk', description = 'Let rygsæk. +10 slots, +10 kg.',
		weight = 500, stack = false, close = false,
	},

	['backpack_medium'] = {
		label = 'Rygsæk', description = 'Almindelig rygsæk. +15 slots, +20 kg.',
		weight = 900, stack = false, close = false,
	},

	['backpack_duffel'] = {
		label = 'Sportstaske', description = 'Rummelig sportstaske. +15 slots, +25 kg.',
		weight = 1100, stack = false, close = false,
	},

	['backpack_large'] = {
		label = 'Stor rygsæk', description = 'Stor rygsæk. +20 slots, +35 kg.',
		weight = 1500, stack = false, close = false,
	},

	['backpack_tactical'] = {
		label = 'Taktisk rygsæk', description = 'Militær rygsæk. +25 slots, +40 kg.',
		weight = 1800, stack = false, close = false,
	},

	['backpack_hiking'] = {
		label = 'Vandrerygsæk', description = 'Kæmpe vandrerygsæk. +30 slots, +50 kg.',
		weight = 2200, stack = false, close = false,
	},

	['backpack'] = {
		label = 'Backpack', description = 'Backpack.',
		weight = 220,
		stack = false,
		consume = 0,
		client = {
			export = 'wasabi_backpack.openBackpack'
		}
	},

	["copper"] = {
		label = "Copper", description = 'Copper.',
		weight = 200,
		stack = true,
		close = true,
	},

	["cutted_wood"] = {
		label = "Skåret træ",
		weight = 200,
		stack = true,
		close = true,
		description = "Bearbejdet træ fra savværket.",
	},

	["lumber_axe"] = {
		label = "Skovhuggerøkse",
		weight = 2500,
		stack = false,
		close = true,
		description = "Professionel økse til træfældning.",
	},

	["wood_log"] = {
		label = "Træstamme",
		weight = 3500,
		stack = true,
		close = true,
		description = "Frisk fældet træstamme.",
	},

	["wood_plank"] = {
		label = "Træplanke",
		weight = 3500,
		stack = false,
		close = true,
		description = "Tung træplanke — du kan kun bære én ad gangen.",
	},

	["wood_chips"] = {
		label = "Træflis",
		weight = 500,
		stack = true,
		close = true,
		description = "Træflis fra savværket.",
	},

	["essence"] = {
		label = "Gas", description = 'Gas.',
		weight = 200,
		stack = true,
		close = true,
	},

	["fabric"] = {
		label = "Fabric", description = 'Fabric.',
		weight = 200,
		stack = true,
		close = true,
	},

	["fish"] = {
		label = "Fish", description = 'Fish.',
		weight = 250,
		stack = true,
		close = true,
	},

	["fixkit"] = {
		label = "Repair Kit", description = 'Repair Kit.',
		weight = 2500,
		stack = true,
		close = true,
	},

	["fixtool"] = {
		label = "Repair Tools", description = 'Repair Tools.',
		weight = 2,
		stack = true,
		close = true,
	},

	["gazbottle"] = {
		label = "Gas Bottle", description = 'Gas Bottle.',
		weight = 2,
		stack = true,
		close = true,
	},

	["gold2"] = {
		label = "Gold", description = 'Gold.',
		weight = 250,
		stack = true,
		close = true,
	},

	["iron"] = {
		label = "Iron", description = 'Iron.',
		weight = 200,
		stack = true,
		close = true,
	},

	["marijuana"] = {
		label = "Marijuana", description = 'Marijuana.',
		weight = 2,
		stack = true,
		close = true,
	},

	["medikit"] = {
		label = "Medikit", description = 'Medikit.',
		weight = 2,
		stack = true,
		close = true,
	},

	["packaged_chicken"] = {
		label = "Chicken fillet", description = 'Kyllingefilet.',
		weight = 1,
		stack = true,
		close = true,
	},

	["packaged_plank"] = {
		label = "Packaged wood", description = 'Packaged wood.',
		weight = 1,
		stack = true,
		close = true,
	},

	["petrol"] = {
		label = "Oil", description = 'Oil.',
		weight = 1,
		stack = true,
		close = true,
	},

	["petrol_raffin"] = {
		label = "Processed oil", description = 'Processed oil.',
		weight = 1,
		stack = true,
		close = true,
	},

	["slaughtered_chicken"] = {
		label = "Slaughtered chicken", description = 'Slaughtered chicken.',
		weight = 1,
		stack = true,
		close = true,
	},

	["washed_stone"] = {
		label = "Washed stone", description = 'Washed stone.',
		weight = 190,
		stack = true,
		close = true,
	},

	["wool"] = {
		label = "Wool", description = 'Wool.',
		weight = 1,
		stack = true,
		close = true,
	},

	["petroleum"] = {
		label = "Petroleum", description = 'Petroleum.',
		weight = 1,
		stack = true,
		close = true,
	},

	["natrium"] = {
		label = "Natriumhydroxid", description = 'Natriumhydroxid.',
		weight = 1,
		stack = true,
		close = true,
	},

	["lockpick_advanced"] = {
		label = "Avanceret Lockpick", description = 'Avanceret lockpick.',
		weight = 100,
		stack = true,
		close = true,
	},

	["excavator_op_tablet"] = { 
	label = "Excavator Tablet", description = 'Excavator Tablet.', 
	weight = 100, 
	stack = false 
},

	["c4_part_1"] = {
		label = "Eksplosivt materiale", description = 'Eksplosivt materiale.',
		weight = 100,
		stack = true,
		close = true,
	},

	['c4_part_3'] = {
		label = 'Circuit Board', description = 'Circuit Board.',
		weight = 400,
		stack = true,
		close = true,
	},

	["accesscard"] = {
		label = "Access Card", description = 'Access Card.',
		weight = 450,
		stack = true,
		close = true,
	},

	["hammerwirecutter"] = {
		label = "Hammer And Wire Cutter", description = 'Hammer og wiresaks.',
		weight = 1,
		stack = true,
		close = true,
	},

	["drill"] = {
		label = "Drill", description = 'Drill.',
		weight = 1250,
		stack = true,
		close = true,
	},

	["spray"] = {
		label = "Spray", description = 'Spray.',
		weight = 750,
		stack = true,
		close = true,
	},

	["LaundryCard"] = {
		label = "Laundry Card", description = 'Laundry Card.',
		weight = 1,
		stack = true,
		close = true,
	},

	["WorkPermit"] = {
		label = "Work Permit", description = 'Work Permit.',
		weight = 1,
		stack = true,
		close = true,
	},

	["washpan"] = {
		label = "Wash Pan", description = 'Wash Pan.',
		weight = 250,
		stack = true,
		close = true,
	},

	["iron_ore"] = {
		label = "Iron Ore", description = 'Iron Ore.',
		weight = 225,
		stack = true,
		close = true,
	},

	["uncut_diamond"] = {
		label = "Uncut Diamond", description = 'Uncut Diamond.',
		weight = 425,
		stack = true,
		close = true,
	},

	["uncut_rubbies"] = {
		label = "Uncut Rubies", description = 'Uncut Rubies.',
		weight = 425,
		stack = true,
		close = true,
	},

	['ammo-9-box'] = {
		label = '9mm Ammo Boks',
		weight = 350,
		stack = true,
		close = true,
		consume = 1,
		allowArmed = true,
		description = 'Indeholder 50 stk. pistol anition. Brug for at åbne.',
		client = {
			anim = { dict = 'pickup_object', clip = 'pickup_low', flag = 49 },
			usetime = 2000,
		},
		server = { export = 'Genetic-scripts.openAmmoBox' },
	},

	['ammo-rifle-box'] = {
		label = 'Riffel Ammo Boks',
		weight = 350,
		stack = true,
		close = true,
		consume = 1,
		allowArmed = true,
		description = 'Indeholder 30 stk. riffel ammunition. Brug for at åbne.',
		client = {
			anim = { dict = 'pickup_object', clip = 'pickup_low', flag = 49 },
			usetime = 2000,
		},
		server = { export = 'Genetic-scripts.openAmmoBox' },
	},

	['ammo-rifle2-box'] = {
		label = 'Automat Ammo Boks',
		weight = 350,
		stack = true,
		close = true,
		consume = 1,
		allowArmed = true,
		description = 'Indeholder 50 stk. automat ammunition. Brug for at åbne.',
		client = {
			anim = { dict = 'pickup_object', clip = 'pickup_low', flag = 49 },
			usetime = 2000,
		},
		server = { export = 'Genetic-scripts.openAmmoBox' },
	},

	['ammo-shotgun-box'] = {
		label = 'Shotgun Ammo Box',
		weight = 350,
		stack = true,
		close = true,
		consume = 1,
		allowArmed = true,
		description = 'Indeholder 24 stk. hagl. Brug for at åbne.',
		client = {
			anim = { dict = 'pickup_object', clip = 'pickup_low', flag = 49 },
			usetime = 2000,
		},
		server = { export = 'Genetic-scripts.openAmmoBox' },
	},

	["ziptieremover"] = {
		label = "Ziptie Remover", description = 'Ziptie Remover.',
		weight = 1,
		stack = true,
		close = true,
	},

	['grapes'] = {
    label = 'Vindruer', description = 'Vindruer.',
    weight = 100,
    stack = true,
    close = true,
    image = 'grapes.png',
},

	['grapejuice'] = {
    label = 'Vindruesaft', description = 'Vindruesaft.',
    weight = 200,
    stack = true,
    close = true,
    image = 'grapejuice.png',
},

	['wine_bottle'] = {
    label = 'Vinflaske', description = 'Vinflaske.',
    weight = 500,
    stack = true,
    close = true,
    image = 'wine_bottle.png',
},

	['wine_box'] = {
    label = 'Vinkasse', description = 'Vinkasse.',
    weight = 2000,
    stack = true,
    close = true,
    image = 'wine_box.png',
},

	["scissors"] = {
		label = "Scissors", description = 'Scissors.',
		weight = 1,
		stack = true,
		close = true,
	},

	["fishbait"] = {
		label = "Fish Bait", description = 'Fish Bait.',
		weight = 20,
		stack = true,
		close = true,
	},

	["fishingrod"] = {
		label = "Fishing Rod", description = 'Fishing Rod.',
		weight = 20,
		stack = true,
		close = true,
	},

	["skull_art"] = {
        label = "Kranium Kunst", description = 'Kranium Kunst.',
        weight = 200,
    },

    ['boombox_a'] = {
        label = 'Large Speaker',
        weight = 8000,
        stack = false,
        close = true,
        server = {
            export = 'wais-speaker.placeBoombox'
        }
    },

    ['boombox_f'] = {
        label = 'Floor Speaker',
        weight = 7500,
        stack = false,
        close = true,
        server = {
            export = 'wais-speaker.placeBoombox'
        }
    },

    -- Portable Boomboxes (can be attached to player)
    ['boombox_b'] = {
        label = 'Portable Boombox',
        weight = 2500,
        stack = false,
        close = true,
        server = {
            export = 'wais-speaker.placeBoombox'
        }
    },

    ['boombox_c'] = {
        label = 'Portable Speaker',
        weight = 2500,
        stack = false,
        close = true,
        server = {
            export = 'wais-speaker.placeBoombox'
        }
    },

    ['boombox_d'] = {
        label = 'Handheld Radio',
        weight = 1500,
        stack = false,
        close = true,
        server = {
            export = 'wais-speaker.placeBoombox'
        }
    },

    ['boombox_e'] = {
        label = 'Mini Speaker',
        weight = 1000,
        stack = false,
        close = true,
        server = {
            export = 'wais-speaker.placeBoombox'
        }
    },

	["blindfold"] = {
		label = "Blindfold", description = 'Blindfold.',
		weight = 1,
		stack = true,
		close = true,
	},

	['oxyboxes'] = {
		label = 'Oxy Kasse',
		weight = 1500,
		stack = false,
		close = true,
		description = 'En kasse med oxy, klar til levering.',
	},

	['oxy_package'] = {
		label = 'Oxy Package',
		weight = 500,
		stack = true,
		close = true,
		description = 'En pakke med oxy-piller.',		
	},

	['oxy'] = {
		label = 'Oxy Glas',
		weight = 15,
		stack = true,
		close = true,
		description = 'Oxy piller i en lille beholder.',
	},

	['contract'] = {
		label = 'Contract',
		weight = 1,
		stack = false,
		close = true,
		description = 'Bruges til at købe køretøjer til forhandleren'
		},

	['outfitbag'] = {
		label = 'Outfitbag',
		description = 'Outfittasken bruges til at gemme outfits i, og kan bruges til at dele outfits med andre.',
		weight = 1500,
		stack = false
	},

	["notepad"] = {
		label = "Notepad", description = 'Notepad.',
		weight = 1,
		stack = true,
		close = true,
	},

	["npc_phone"] = {
		label = "Phone", description = 'Phone.',
		weight = 1,
		stack = true,
		close = true,
	},

	["book"] = {
		label = "Book", description = 'Book.',
		weight = 1,
		stack = true,
		close = true,
	},

	["bracelet"] = {
		label = "Bracelet", description = 'Bracelet.',
		weight = 1,
		stack = true,
		close = true,
	},

	["pogo"] = {
		label = "Art Piece", description = 'Art Piece.',
		weight = 1,
		stack = true,
		close = true,
	},

	["powder"] = {
		label = "Bag with powder", description = 'Pose med pulver.',
		weight = 1,
		stack = true,
		close = true,
	},

	["romantic_book"] = {
		label = "Romantic book", description = 'Romantic book.',
		weight = 1,
		stack = true,
		close = true,
	},

	["sculpture"] = {
		label = "Sculpture", description = 'Sculpture.',
		weight = 1,
		stack = true,
		close = true,
	},

	["shampoo"] = {
		label = "Shampoo", description = 'Shampoo.',
		weight = 1,
		stack = true,
		close = true,
	},

	["shoebox"] = {
		label = "Shoe box", description = 'Shoe box.',
		weight = 1,
		stack = true,
		close = true,
	},

	["skull"] = {
		label = "Skull Art with diamonds", description = 'Kraniekunst med diamanter.',
		weight = 1,
		stack = true,
		close = true,
	},

	["soap"] = {
		label = "Soap", description = 'Soap.',
		weight = 1,
		stack = true,
		close = true,
	},

	["tapeplayer"] = {
		label = "Coffee machine", description = 'Coffee machine.',
		weight = 1,
		stack = true,
		close = true,
	},

	["toiletry"] = {
		label = "Toiletry", description = 'Toiletry.',
		weight = 1,
		stack = true,
		close = true,
	},

	["toothpaste"] = {
		label = "Tandpasta", description = 'Tandpasta.',
		weight = 1,
		stack = true,
		close = true,
	},

	["coffemachine"] = {
		label = "Tape Player", description = 'Tape Player.',
		weight = 1,
		stack = true,
		close = true,
	},

	["earings"] = {
		label = "Earrings", description = 'Earrings.',
		weight = 1,
		stack = true,
		close = true,
	},

	["fan"] = {
		label = "Fan", description = 'Fan.',
		weight = 1,
		stack = true,
		close = true,
	},

	["flat_television"] = {
		label = "Flat TV", description = 'Flat TV.',
		weight = 1,
		stack = true,
		close = true,
	},

	["gold_bracelet"] = {
		label = "Gold bracelet", description = 'Gold bracelet.',
		weight = 1,
		stack = true,
		close = true,
	},

	["gold_watch"] = {
		label = "Gold watch", description = 'Gold watch.',
		weight = 1,
		stack = true,
		close = true,
	},

	["hack_laptop"] = {
		label = "Hacking Laptop", description = 'Hacking Laptop.',
		weight = 1,
		stack = true,
		close = true,
	},

	["hairdryer"] = {
		label = "Hairdryer", description = 'Hairdryer.',
		weight = 1,
		stack = true,
		close = true,
	},

	["house_locator"] = {
		label = "House locator", description = 'House locator.',
		weight = 1,
		stack = true,
		close = true,
	},

	["j_phone"] = {
		label = "Phone", description = 'Phone.',
		weight = 1,
		stack = true,
		close = true,
	},

	["loot_bag"] = {
		label = "Duffle bag", description = 'Duffle bag.',
		weight = 1,
		stack = true,
		close = true,
	},

	["towing_rope"] = {
		label = "Reb", description = 'Reb.',
		weight = 1,
		stack = true,
		close = true,
	},

	["scuba_set"] = {
        label = "Dykkerudstyr",
        weight = 250,
        description = "Dykkerudstyr",
        stack = false,
        client = {
            export = "mani-divingsystem.equipScuba",
        },
    },

	["scuba_tank"] = {
        label = "Ilttank", description = 'Ilttank.',
        weight = 500,
        stack = false,
        client = {
            export = "mani-divingsystem.refillOxygen",
        },
    },

	['police_rappel'] = {
		label = 'Politiets rappelling', description = 'Politiets rappelling.',
		weight = 100,
		stack = false,
		close = true,
		consume = 0,
		client = {
			event = 'p_policejob/client/heli/usePoliceRappel'
		}
	},

	['fingerprint_scanner'] = {
		label = 'Fingerprint Scanner', description = 'Fingerprint Scanner.',
		weight = 200,
		stack = false,
		close = true,
	},

	['spike_strip'] = {
		label = 'Spike strip', description = 'Spike strip.',
		weight = 50,
		stack = true,
		consume = 1,
		client = {
			export = 'p_policejob.spike_strip'
		}
	},

	['road_cone'] = {
		label = 'Trafikkegle', description = 'Trafikkegle.',
		weight = 50,
		stack = true,
	},

	['consign'] = {
		label = 'Road Sign', description = 'Road Sign.',
		weight = 1500,
		stack = true,
		close = true,
	},

	['barrier'] = {
		label = 'Barrier', description = 'Barrier.',
		weight = 2000,
		stack = true,
		close = true,
	},

	['roadcone_light'] = {
		label = 'Road cone light', description = 'Road cone light.',
		weight = 50,
		stack = true,
	},

	['headbag'] = {
		label = 'Head Bag', description = 'Head Pose.',
		weight = 200,
		stack = false,
		close = true,
	},

	['police_diving_suit'] = {
		label = 'Police Diving Suit', description = 'Police Diving Suit.',
		weight = 2000,
		stack = false,
		close = true,
	},

	['player_clothes'] = {
		label = 'Civilian Clothes', description = 'Civilian Clothes.',
		weight = 100,
		stack = false,
		close = true,
	},

	['fingerprint'] = {
		label = 'Fingeraftryksprøve', description = 'En fingeraftryksprøve.',
		weight = 5,
		stack = false,
		consume = 0,
	},

	['bullet'] = {
		label = 'Kugleprøve', description = 'En kugleprøve.',
		weight = 5,
		stack = false,
		consume = 0
	},

	['blood'] = {
		label = 'Blodprøve', description = 'En blodprøve.',
		weight = 5,
		stack = false,
		consume = 0
	},

	['tracking_band'] = {
		label = 'Tracking Band', description = 'Tracking Band.',
		weight = 250,
		stack = false,
		close = true,
	},

	['body_cam'] = {
		label = 'Body Camera', description = 'Body Camera.',
		weight = 500,
		stack = false,
		close = true,
	},

	['gps'] = {
		label = 'GPS', description = 'GPS.',
		weight = 100,
		stack = false,
		close = false,
	},

	['camera'] = {
		label = 'Camera', description = 'Camera.',
		weight = 1000,
		stack = false,
		close = true,
	},

	['photo'] = {
		label = 'Foto', description = 'Foto.',
		stack = false,
		close = true,
		weight = 10,
		consume = 0,
		server = {
			export = 'p_policejob.photo'
		},
		buttons = {
			{
				label = 'Copy URL',
				action = function(slot)
					TriggerServerEvent('p_policejob/server_camera/CopyPhoto', slot)
				end
			},
		},
	},

	['handcuffs'] = {
		label = 'Handcuffs', description = 'Handcuffs.',
		weight = 250,
		stack = true,
		close = false,
	},

	['cable_ties'] = {
		label = 'Cable Ties', description = 'Cable Ties.',
		weight = 100,
		stack = true,
		close = false,
	},

	['mouthtape'] = {
		label = 'Duct Tape', description = 'Duct Tape.',
		weight = 100,
		stack = false,
		close = false,
	},

	['police_shield'] = {
		label = 'Police Shield', description = 'Police Shield.',
		weight = 2500,
		stack = false,
		close = false,
	},

	['evidence_camera'] = {
		label = 'Beviskamera', description = 'Beviskamera.',
		weight = 100,
		stack = false,
		close = true,
		client = {
			export = 'p_policejob.evidence_camera'
		}
	},

	['megaphone'] = {
		label = 'Megaphone', description = 'Megaphone.',
		weight = 800,
		stack = false,
		close = false,
	},

	['traffic_ticket'] = {
		label = 'Trafikbøde', description = 'En trafikbøde.',
		weight = 50,
		stack = false,
		close = false,
		consume = 0,
	},

	['breathalyzer'] = {
		label = 'Breathalyzer', description = 'Breathalyzer.',
		weight = 200,
		stack = false,
		close = true,
	},

	['cuffs_key'] = {
		label = 'Handcuff Key', description = 'Handcuff Key.',
		weight = 50,
		stack = false,
		close = true,
	},

	['wheel_clamp'] = {
		label = 'Wheel Clamp', description = 'Wheel Clamp.',
		weight = 5000,
		stack = true,
		close = true,
	},

	["pencil"] = {
		label = "Pencil", description = 'Pencil.',
		weight = 1,
		stack = true,
		close = true,
	},

	["television"] = {
		label = "TV", description = 'TV.',
		weight = 1,
		stack = true,
		close = true,
	},

	["ammo-taser"] = {
		label = "Ammo Taser",
		description = "Skud til Taser",
		weight = 500,
		stack = true,
		close = true
	},

	["wood"] = {
		label = "Wood", description = 'Wood.',
		weight = 1,
		stack = true,
		close = true,
	},

	['wrench'] = {
        label = 'Skruenøgle',
        weight = 500,
        stack = false,
        close = true,
        description = 'Til at fjerne døre og hjul.',
    },

	['crowbar'] = {
        label = 'Koben',
        weight = 800,
        stack = false,
        close = true,
        description = 'Til motorhjelm og bagklap.',
    },

	['scrap'] = {
        label = 'Scrap',
        weight = 100,
        stack = true,
        close = true,
		image = 'scrapmetal.png',
        description = 'Skrotmetal fra ophuggede biler.',
    },

	['rare_scrap'] = {
        label = 'Sjældent Scrap',
        weight = 150,
        stack = true,
        close = true,
		image = 'scrapmetal.png',
        description = 'Værdifuldt skrot fra bilophugning.',
    },

	['wallet_whucci'] = {
		label = 'Whucci',
		weight = 150,
		stack = false,
		close = false,
		consume = 0,
		description = 'En simpel lommebog til alle dine ting.',
		client = {
			image = 'wallet_whucci.png',
		},
	},

	['wallet_luvipant'] = {
		label = 'Luvipant',
		weight = 200,
		stack = false,
		close = false,
		consume = 0,
		description = 'En luksus lommebog med ekstra plads.',
		client = {
			image = 'wallet_luvipant.png',
		},
	},

	['bank_card'] = {
		label = 'Bankkort',
		weight = 10,
		stack = false,
		close = true,
		description = 'Bankkort til hævning af kontanter.',
		client = {
			image = 'bank_card.png',
		},
	},

	["bread"] = {
		label = "Bread", description = 'Bread.',
		weight = 1,
		stack = true,
		close = true,
	},

	['flour_packet'] = { label = 'Flour Packet', weight = 200, stack = true, close = true, description = 'Pizza ingredient' },

	['cube_of_yeast'] = { label = 'Cube of Yeast', weight = 50, stack = true, close = true, description = 'Pizza ingredient' },

	['suger'] = { label = 'Sugar', weight = 50, stack = true, close = true, description = 'Pizza ingredient' },

	['mozzarella'] = { label = 'Mozzarella', weight = 150, stack = true, close = true, description = 'Pizza ingredient' },

	['tomatto_sauce'] = { label = 'Tomato Sauce', weight = 150, stack = true, close = true, description = 'Pizza ingredient' },

	['basil'] = { label = 'Basil', weight = 50, stack = true, close = true, description = 'Pizza ingredient' },

	['chili'] = { label = 'Chili', weight = 50, stack = true, close = true, description = 'Pizza ingredient' },

	['mushroom'] = { label = 'Mushroom', weight = 80, stack = true, close = true, description = 'Pizza ingredient' },

	['olives'] = { label = 'Olives', weight = 80, stack = true, close = true, description = 'Pizza ingredient' },

	['prosciutto_cotto'] = { label = 'Prosciutto Cotto', weight = 150, stack = true, close = true, description = 'Pizza ingredient' },

	['spici_salami'] = { label = 'Spicy Salami', weight = 150, stack = true, close = true, description = 'Pizza ingredient' },

	['artichokes'] = { label = 'Artichokes', weight = 100, stack = true, close = true, description = 'Pizza ingredient' },

	['aubergines'] = { label = 'Aubergine', weight = 120, stack = true, close = true, description = 'Pizza ingredient' },

	['roasted_fresh_vegetables'] = { label = 'Roasted Vegetables', weight = 150, stack = true, close = true, description = 'Pizza ingredient' },

	['pasta'] = { label = 'Pasta', weight = 150, stack = true, close = true, description = 'Pizza ingredient' },

	['meatballs'] = { label = 'Meatballs', weight = 200, stack = true, close = true, description = 'Pizza ingredient' },

	['diced_prosciutto'] = { label = 'Diced Prosciutto', weight = 150, stack = true, close = true, description = 'Pizza ingredient' },

	['vodka_sauce'] = { label = 'Vodka Sauce', weight = 150, stack = true, close = true, description = 'Pizza ingredient' },

	['calamari'] = { label = 'Calamari', weight = 180, stack = true, close = true, description = 'Pizza ingredient' },

	['squid_rings'] = { label = 'Squid Rings', weight = 150, stack = true, close = true, description = 'Pizza ingredient' },

	['shrimps'] = { label = 'Shrimps', weight = 150, stack = true, close = true, description = 'Pizza ingredient' },

	['clams'] = { label = 'Clams', weight = 150, stack = true, close = true, description = 'Pizza ingredient' },

	['empty_beer'] = { label = 'Fadeølsglas (tom)', weight = 80, stack = true, close = true, description = 'Tomt fadeølsglas' },

	['bar_bowl'] = { label = 'Bowl', weight = 100, stack = true, close = true, description = 'Clean bowl' },

	['pizza_wood'] = { label = 'Wooden Pizza Tray', weight = 200, stack = true, close = true, description = 'Clean pizza tray' },

	['mascarpone'] = { label = 'Mascarpone', weight = 120, stack = true, close = true, description = 'Dessert ingredient' },

	['chocolate_mocha'] = { label = 'Chocolate Mocha', weight = 100, stack = true, close = true, description = 'Dessert ingredient' },

	['vanilla_ice_cream'] = { label = 'Vanilla Ice Cream', weight = 100, stack = true, close = true, description = 'Dessert ingredient' },

	['chocolate_ice_cream'] = { label = 'Chocolate Ice Cream', weight = 100, stack = true, close = true, description = 'Dessert ingredient' },

	['strawberry'] = { label = 'Strawberry', weight = 50, stack = true, close = true, description = 'Fruit' },

	['blueberry'] = { label = 'Blueberry', weight = 50, stack = true, close = true, description = 'Fruit' },

	['raspberry'] = { label = 'Raspberry', weight = 50, stack = true, close = true, description = 'Fruit' },

	['mango'] = { label = 'Mango', weight = 80, stack = true, close = true, description = 'Fruit' },

	['pizza_ice'] = { label = 'Ice Cubes', weight = 50, stack = true, close = true, description = 'Ice Cubes.' },

	['pizza_delivery_bag'] = { label = 'Pizza Delivery Bag', weight = 500, stack = false, close = true, description = 'Pizza Delivery Pose.' },

	['pizza_dough'] = { label = 'Pizza Dough', weight = 250, stack = true, close = true, description = 'Fresh dough' },

	['pizza_base'] = { label = 'Pizza Base', weight = 250, stack = true, close = true, description = 'Rolled pizza base' },

	['raw_pizza_margherita'] = { label = 'Raw Margherita', weight = 400, stack = true, close = true, description = 'Raw Margherita.' },

	['raw_pizza_diavola'] = { label = 'Raw Diavola', weight = 420, stack = true, close = true, description = 'Raw Diavola.' },

	['raw_pizza_marinara'] = { label = 'Raw Marinara', weight = 380, stack = true, close = true, description = 'Raw Marinara.' },

	['raw_pizza_prosciutto'] = { label = 'Raw Prosciutto e Funghi', weight = 430, stack = true, close = true, description = 'Raw Prosciutto e Funghi.' },

	['raw_pizza_capricciosa'] = { label = 'Raw Capricciosa', weight = 440, stack = true, close = true, description = 'Raw Capricciosa.' },

	['raw_pizza_vegetariana'] = { label = 'Raw Vegetariana', weight = 420, stack = true, close = true, description = 'Raw Vegetariana.' },

	['bar_bowl_dirty'] = { label = 'Dirty Bowl', weight = 100, stack = true, close = true, description = 'Needs washing' },

	['pizza_wood_dirt'] = { label = 'Dirty Pizza Tray', weight = 200, stack = true, close = true, description = 'Needs washing' },

	['empty_beer_dirt'] = { label = 'Beskidt fadeølsglas', weight = 80, stack = true, close = true, description = 'Skal vaskes' },

	['pizza_margherita'] = {
	        label = 'Margherita Pizza', weight = 450, stack = true, close = true, description = 'Fresh from Pizza This',
	        client = { export = 'pizzajob.pizza_margherita' },
	    },

	['pizza_diavola'] = {
	        label = 'Diavola Pizza', weight = 470, stack = true, close = true, description = 'Fresh from Pizza This',
	        client = { export = 'pizzajob.pizza_diavola' },
	    },

	['pizza_marinara'] = {
	        label = 'Marinara Pizza', weight = 430, stack = true, close = true, description = 'Fresh from Pizza This',
	        client = { export = 'pizzajob.pizza_marinara' },
	    },

	['pizza_prosciutto_e_funghi'] = {
	        label = 'Prosciutto e Funghi', weight = 480, stack = true, close = true, description = 'Fresh from Pizza This',
	        client = { export = 'pizzajob.pizza_prosciutto_e_funghi' },
	    },

	['pizza_capricciosa'] = {
	        label = 'Capricciosa Pizza', weight = 490, stack = true, close = true, description = 'Fresh from Pizza This',
	        client = { export = 'pizzajob.pizza_capricciosa' },
	    },

	['pizza_vegetariana'] = {
	        label = 'Vegetariana Pizza', weight = 460, stack = true, close = true, description = 'Fresh from Pizza This',
	        client = { export = 'pizzajob.pizza_vegetariana' },
	    },

	['alla_vodka'] = {
	        label = 'Alla Vodka', weight = 350, stack = true, close = true, description = 'Pasta dish',
	        client = { export = 'pizzajob.alla_vodka' },
	    },

	['bolognese'] = {
	        label = 'Bolognese', weight = 360, stack = true, close = true, description = 'Pasta dish',
	        client = { export = 'pizzajob.bolognese' },
	    },

	['calamari_marinara'] = {
	        label = 'Calamari Marinara', weight = 350, stack = true, close = true, description = 'Pasta dish',
	        client = { export = 'pizzajob.calamari_marinara' },
	    },

	['pescatore'] = {
	        label = 'Pescatore', weight = 370, stack = true, close = true, description = 'Pasta med skaldyr.',
	        client = { export = 'pizzajob.pescatore' },
	    },

	['chocolate_vanilla_gelato'] = {
	        label = 'Chocolate & Vanilla Gelato', weight = 200, stack = true, close = true, description = 'Dessert.',
	        client = { export = 'pizzajob.chocolate_vanilla_gelato' },
	    },

	['medaly_of_fresh_fruits'] = {
	        label = 'Fresh Fruit Medley', weight = 180, stack = true, close = true, description = 'Dessert.',
	        client = { export = 'pizzajob.medaly_of_fresh_fruits' },
	    },

	['tiramisu'] = {
	        label = 'Tiramisu', weight = 220, stack = true, close = true, description = 'Dessert.',
	        client = { export = 'pizzajob.tiramisu' },
	    },

	['piswasser'] = {
	        label = 'Fadeølsglas', weight = 250, stack = true, close = true, description = 'Fadeøl.',
	        client = { export = 'pizzajob.piswasser' },
	    },

	['logger'] = {
	        label = 'Logger Beer', weight = 250, stack = true, close = true, description = 'Øl.',
	        client = { export = 'pizzajob.logger' },
	    },

	['am_beer'] = {
	        label = 'A.M. Beer', weight = 250, stack = true, close = true, description = 'Øl.',
	        client = { export = 'pizzajob.am_beer' },
	    },

	['thermalvision'] = {
		label = 'Thermal Goggles', description = 'Termisk kikkert.',
		weight = 500,
		stack = false,
		close = false,
	},

	['diving_suit'] = {
		label = 'Diving Suit', description = 'Dykkerdragt.',
		weight = 2000,
		stack = false,
		close = true,
	},

	['rappel_kit'] = {
		label = 'Rappel Kit', description = 'Rappelsæt.',
		weight = 1000,
		stack = false,
		close = true,
	},

	['nightvision'] = {
		label = 'Night Vision Goggles', description = 'Nattesynskikkert.',
		weight = 500,
		stack = false,
		close = false,
	},

	['swab_kit'] = {
		label = 'Swab Kit', description = 'Podningssæt til spor.',
		weight = 100,
		stack = true,
		close = true,
	},

	['evidence_kit'] = {
		label = 'Evidence Kit', description = 'Bevissæt.',
		weight = 300,
		stack = true,
		close = true,
	},

	['tracking_vehicle'] = {
		label = 'Vehicle Tracker', description = 'Køretøjssporing.',
		weight = 500,
		stack = false,
		close = true,
	},

	['evidence_drug_residue'] = {
		label = 'Drug Residue', description = 'Stofrester.',
		weight = 50,
		stack = false,
		close = true,
	},

	['evidence_fragment'] = {
		label = 'Weapon Fragment', description = 'Våbenfragment.',
		weight = 100,
		stack = false,
		close = true,
	},

	['fingerprint_kit'] = {
		label = 'Fingerprint Kit', description = 'Fingeraftrykssæt.',
		weight = 200,
		stack = true,
		close = true,
	},

	['drug_test_kit'] = {
		label = 'Drug Test Kit', description = 'Stoftestsæt.',
		weight = 200,
		stack = true,
		close = true,
	},

	['evidence_reconstructor'] = {
		label = 'Evidence Reconstructor', description = 'Bevis-rekonstruktor.',
		weight = 500,
		stack = false,
		close = true,
	},

	['roadcone'] = {
		label = 'Road Cone', description = 'Trafikkegle.',
		weight = 800,
		stack = true,
		close = true,
	},

	['battering_ram'] = {
		label = 'Battering Ram', description = 'Dørhammer / battering ram.',
		weight = 8000,
		stack = false,
		close = true,
	},

	['spikestrip'] = {
		label = 'Spike Strip', description = 'Sømmåtte.',
		weight = 3000,
		stack = true,
		close = true,
	},

	['evidence_casing'] = {
		label = 'Bullet Casing', description = 'Patronhylster.',
		weight = 30,
		stack = false,
		close = true,
	},

	['metalscrap'] = {
    label = 'Metalskrot', description = 'Metalskrot.',
    weight = 200,
    stack = true,
    close = true,
    client = {
        image = 'scrapmetal.png',
    }
},

	['electronics'] = {
    label = 'Elektronik', description = 'Elektronikdele.',
    weight = 250,
    stack = true,
    close = true,
    client = {
        image = 'electronics.png',
    }
},

	['aluminum'] = {
    label = 'Aluminium', description = 'Aluminium.',
    weight = 200,
    stack = true,
    close = true,
    client = {
        image = 'aluminum.png',
    }
},

	['titanium'] = {
    label = 'Titanium', description = 'Titanium.',
    weight = 200,
    stack = true,
    close = true,
    client = {
        image = 'titanium.png',
    }
},

	['carbon'] = {
    label = 'Carbon', description = 'Carbon.',
    weight = 150,
    stack = true,
    close = true,
    client = {
        image = 'carbon.png',
    }
},

	['glass'] = {
    label = 'Glas', description = 'Glas.',
    weight = 100,
    stack = true,
    close = true,
    client = {
        image = 'glass.png',
    }
},

	['brittle_bones'] = {
		label = 'Skøre knogler',
		description = 'Gamle knoglestumper fra en grav. Værdifulde på det sorte marked.',
		weight = 250,
		stack = true,
		close = true,
	},

	['severed_hand'] = {
		label = 'Afskåret hånd',
		description = 'En afskåret hånd fra en grav. Skal leveres diskret.',
		weight = 400,
		stack = true,
		close = true,
	},

	['rotten_leg'] = {
		label = 'Råddent ben',
		description = 'Et råddent ben fra en grav. Eftertragtet af underground købere.',
		weight = 650,
		stack = true,
		close = true,
	},

	['skovl'] = {
		label = 'Skovl',
		description = 'En skovl til hyggelig gravedigger på kirkegården.',
		weight = 350,
		stack = false,
		close = true,
		client = {
			image = 'skovl.png',
		},
	},

	-- peuren_drugs items
	['burner_phone'] = {
		label = 'Burner Phone',
		weight = 100,
		stack = true,
		close = true,
		description = 'Disposable phone for private calls',
		client = {
			image = 'burner_phone.png',
			export = 'war_drugs.useBurner',
		},
	},

	['weed_pot'] = {
		label = 'Plant Pot',
		weight = 500,
		stack = true,
		close = true,
		description = 'Pot for planting various plants',
		client = {
			image = 'weed_pot.png',
		},
	},
	['weed_water'] = {
		label = 'Distilled Water',
		weight = 500,
		stack = true,
		close = true,
		description = 'Distilled water for plants',
		client = {
			image = 'weed_water.png',
		},
	},
	['weed_fertilizer'] = {
		label = 'Plant Fertilizer',
		weight = 500,
		stack = true,
		close = true,
		description = 'Fertilizer for plants',
		client = {
			image = 'weed_fertilizer.png',
		},
	},
	['white_widow_seed'] = {
		label = 'White Widow Seed',
		weight = 500,
		stack = true,
		close = false,
		description = 'A White Widow Seed',
		client = {
			image = 'white_widow_seed.png',
		},
	},
	['white_widow_bud'] = {
		label = 'White Widow Bud',
		weight = 500,
		stack = true,
		close = false,
		description = 'A White Widow Bud',
		client = {
			image = 'white_widow_bud.png',
		},
	},
	['white_widow'] = {
		label = 'White Widow 1g',
		weight = 1,
		stack = true,
		close = false,
		description = 'A gram of White Widow Weed',
		client = {
			image = 'white_widow.png',
		},
	},
	['white_widow_joint'] = {
		label = 'White Widow Joint',
		weight = 10,
		stack = true,
		close = true,
		description = 'A White Widow joint',
		client = {
			image = 'white_widow_joint.png',
		},
	},
	['white_widow_brick'] = {
		label = 'White Widow Brick',
		weight = 1000,
		stack = true,
		close = true,
		description = 'A brick of White Widow (1000g / 1kg)',
		client = {
			image = 'white_widow_joint.png',
		},
	},
	['drug_brick_foil'] = {
		label = 'Plastic Packing Foil',
		weight = 1,
		stack = true,
		close = true,
		description = 'Foil for wrapping',
		client = {
			image = 'drug_brick_foil.png',
		},
	},
	['small_drying_rack'] = {
		label = 'Small Drying Rack',
		weight = 1,
		stack = true,
		close = true,
		description = 'A small drying rack used for drying various plants',
		client = {
			image = 'small_drying_rack.png',
		},
	},
	['medium_drying_rack'] = {
		label = 'Medium Drying Rack',
		weight = 1,
		stack = true,
		close = true,
		description = 'A medium drying rack used for drying various plants',
		client = {
			image = 'medium_drying_rack.png',
		},
	},
	['large_drying_rack'] = {
		label = 'Large Drying Rack',
		weight = 1,
		stack = true,
		close = true,
		description = 'A large drying rack used for drying various plants',
		client = {
			image = 'large_drying_rack.png',
		},
	},
	['cocaine_barrel'] = {
		label = 'Barrel',
		weight = 500,
		stack = true,
		close = true,
		description = 'Just an empty metal barrel',
		client = {
			image = 'cocaine_barrel.png',
		},
	},
	['coco_leaves_batch'] = {
		label = 'Coco Leaves',
		weight = 500,
		stack = true,
		close = true,
		description = 'A batch of coco leaves',
		client = {
			image = 'coco_leaves_batch.png',
		},
	},
	['gasoline'] = {
		label = 'Gasoline Can',
		weight = 500,
		stack = true,
		close = true,
		description = 'A full can of gasoline',
		client = {
			image = 'gasoline.png',
		},
	},
	['cocaine_alkaloid'] = {
		label = 'Cocaine Alkaloid',
		weight = 500,
		stack = true,
		close = true,
		description = 'Cocaine alkaloid',
		client = {
			image = 'cocaine_alkaloid.png',
		},
	},
	['cocaine_base'] = {
		label = 'Cocaine Base',
		weight = 500,
		stack = true,
		close = true,
		description = 'Cocaine base',
		client = {
			image = 'cocaine_base.png',
		},
	},
	['ammonia'] = {
		label = 'Ammonia',
		weight = 500,
		stack = true,
		close = true,
		description = 'Ammonia',
		client = {
			image = 'ammonia.png',
		},
	},
	['cocaine_paste'] = {
		label = 'Cocaine Paste',
		weight = 500,
		stack = true,
		close = true,
		description = 'Cocaine paste',
		client = {
			image = 'cocaine_paste.png',
		},
	},
	['hydrochloric_acid'] = {
		label = 'Hydrochloric Acid',
		weight = 500,
		stack = true,
		close = true,
		description = 'Hydrochloric acid',
		client = {
			image = 'hydrochloric_acid.png',
		},
	},
	['cocaine_hydrochloride'] = {
		label = 'Cocaine Hydrochloride',
		weight = 500,
		stack = true,
		close = true,
		description = 'Cocaine hydrochloride',
		client = {
			image = 'cocaine_hydrochloride.png',
		},
	},
	['wet_cocaine_brick'] = {
		label = 'Wet Cocaine Brick',
		weight = 1000,
		stack = true,
		close = true,
		description = 'Wet cocaine brick',
		client = {
			image = 'wet_cocaine_brick.png',
		},
	},
	['cocaine_brick'] = {
		label = 'Cocaine Brick',
		weight = 1000,
		stack = true,
		close = true,
		description = 'Cocaine brick',
		client = {
			image = 'cocaine_brick.png',
		},
	},
	['pseudoephedrine'] = {
		label = 'Pseudoephedrine',
		weight = 100,
		stack = true,
		close = true,
		description = 'Pharmaceutical precursor',
		client = {
			image = 'pseudoephedrine.png',
		},
	},
	['ephedrine_solution'] = {
		label = 'Ephedrine Solution',
		weight = 100,
		stack = true,
		close = true,
		description = 'Processed ephedrine solution',
		client = {
			image = 'ephedrine_solution.png',
		},
	},
	['red_phosphorus'] = {
		label = 'Red Phosphorus',
		weight = 100,
		stack = true,
		close = true,
		description = 'Red phosphorus powder',
		client = {
			image = 'red_phosphorus.png',
		},
	},
	['iodine'] = {
		label = 'Iodine',
		weight = 100,
		stack = true,
		close = true,
		description = 'Crystalline iodine',
		client = {
			image = 'iodine.png',
		},
	},
	['methamphetamine'] = {
		label = 'Methamphetamine',
		weight = 100,
		stack = true,
		close = true,
		description = 'Crude methamphetamine',
		client = {
			image = 'methamphetamine.png',
		},
	},
	['sodium_hydroxide'] = {
		label = 'Sodium Hydroxide',
		weight = 100,
		stack = true,
		close = true,
		description = 'Caustic base',
		client = {
			image = 'sodium_hydroxide.png',
		},
	},
	['crystal_methamphetamine'] = {
		label = 'Crystal Meth',
		weight = 100,
		stack = true,
		close = true,
		description = 'Purified crystal methamphetamine',
		client = {
			image = 'crystal_methamphetamine.png',
		},
	},
	['meth_batch'] = {
		label = 'Meth Batch',
		weight = 1000,
		stack = true,
		close = true,
		description = 'Large batch of methamphetamine',
		client = {
			image = 'meth_batch.png',
		},
	},
	['crack_oil'] = {
		label = 'Crack Oil',
		weight = 100,
		stack = true,
		close = true,
		description = 'Crack oil',
		client = {
			image = 'crack_oil.png',
		},
	},
	['crack_rocks'] = {
		label = 'Crack Rocks',
		weight = 100,
		stack = true,
		close = true,
		description = 'Crack rocks',
		client = {
			image = 'crack_rocks.png',
		},
	},
	['crack'] = {
		label = 'Crack',
		weight = 1000,
		stack = true,
		close = true,
		description = 'Crack cocaine',
		client = {
			image = 'crack.png',
		},
	},
	['baking_soda'] = {
		label = 'Baking Soda',
		weight = 100,
		stack = true,
		close = true,
		description = 'Baking soda',
		client = {
			image = 'baking_soda.png',
		},
	},
	['crack_filter'] = {
		label = 'Crack Filter',
		weight = 100,
		stack = true,
		close = true,
		description = 'Crack filter',
		client = {
			image = 'crack_filter.png',
		},
	},

	['antilag'] = {
		label = 'Antilag',
		weight = 1000,
		stack = true,
		close = true,
		consume = 0,
		description = 'Antilag-kit til køretøjer. Kun mekanikere kan montere det.',
		client = {
			event = 'antilag:client:useItem',
			image = 'antilag.png',
		},
	},

	-- drc_pearls
	['red_onion'] = { label = 'Rødløg', weight = 80, stack = true, close = true, description = 'Pearls ingrediens.' },
	['penne_pasta'] = { label = 'Penne pasta', weight = 150, stack = true, close = true, description = 'Pearls ingrediens.' },
	['shrimp'] = { label = 'Rejer', weight = 150, stack = true, close = true, description = 'Pearls ingrediens.' },
	['shrimp_bowl'] = { label = 'Kogte rejer', weight = 180, stack = true, close = true, description = 'Tilberedt Pearls ingrediens.' },
	['chocolate_and_vanilla_gelato_ice_cream'] = { label = 'Chokolade & vanilje gelato', weight = 200, stack = true, close = true, description = 'Pearls dessert.' },
	['grilled_meat'] = { label = 'Grillet kød', weight = 300, stack = true, close = true, description = 'Pearls ret.' },
	['meat'] = { label = 'Kød', weight = 250, stack = true, close = true, description = 'Pearls ingrediens.' },
	['crawfish'] = { label = 'Hummer', weight = 250, stack = true, close = true, description = 'Pearls ingrediens.' },
	['crawfish_cut'] = { label = 'Tilberedt hummer', weight = 250, stack = true, close = true, description = 'Tilberedt Pearls ingrediens.' },
	['crawfish_plate'] = { label = 'Hummerret', weight = 400, stack = true, close = true, description = 'Pearls hovedret.' },
	['fish'] = { label = 'Fisk', weight = 200, stack = true, close = true, description = 'Pearls ingrediens.' },
	['fish_cut'] = { label = 'Tilberedt fisk', weight = 200, stack = true, close = true, description = 'Tilberedt Pearls ingrediens.' },
	['fish_plate'] = { label = 'Fiskeret', weight = 400, stack = true, close = true, description = 'Pearls hovedret.' },
	['fish_and_chips'] = { label = 'Fish and chips', weight = 450, stack = true, close = true, description = 'Pearls hovedret.' },
	['ahi_tuna'] = { label = 'Ahi tun', weight = 400, stack = true, close = true, description = 'Pearls hovedret.' },
	['tuna_steak'] = { label = 'Tunsteak', weight = 400, stack = true, close = true, description = 'Pearls hovedret.' },
	['octopus'] = { label = 'Blæksprutte', weight = 250, stack = true, close = true, description = 'Pearls ingrediens.' },
	['octopus_cut'] = { label = 'Tilberedt blæksprutte', weight = 250, stack = true, close = true, description = 'Tilberedt Pearls ingrediens.' },
	['octopus_plate'] = { label = 'Blæksprutteret', weight = 400, stack = true, close = true, description = 'Pearls hovedret.' },
	['soy_sauce'] = { label = 'Sojasauce', weight = 100, stack = true, close = true, description = 'Pearls ingrediens.' },
	['teriyaki_sauce'] = { label = 'Teriyaki sauce', weight = 100, stack = true, close = true, description = 'Pearls ingrediens.' },
	['potato'] = { label = 'Kartoffel', weight = 120, stack = true, close = true, description = 'Pearls ingrediens.' },
	['potato_package_fries'] = { label = 'Pommes frites (rå)', weight = 200, stack = true, close = true, description = 'Pearls ingrediens.' },
	['rice'] = { label = 'Ris', weight = 150, stack = true, close = true, description = 'Pearls ingrediens.' },
	['boat_big'] = { label = 'Stor serveringsbåd', weight = 400, stack = true, close = true, description = 'Pearls servering.' },
	['boat_small'] = { label = 'Lille serveringsbåd', weight = 250, stack = true, close = true, description = 'Pearls servering.' },
	['brown_sugar'] = { label = 'Brunt sukker', weight = 50, stack = true, close = true, description = 'Pearls ingrediens.' },
	['lettuce'] = { label = 'Salat', weight = 50, stack = true, close = true, description = 'Pearls ingrediens.' },
	['mussels'] = { label = 'Muslinger', weight = 180, stack = true, close = true, description = 'Pearls ingrediens.' },
	['shrimp_ajillo'] = { label = 'Rejer ajillo', weight = 350, stack = true, close = true, description = 'Pearls hovedret.' },
	['salmon_grilled'] = { label = 'Grillet laks', weight = 300, stack = true, close = true, description = 'Tilberedt Pearls ingrediens.' },
	['salmon_plate'] = { label = 'Lakseret', weight = 400, stack = true, close = true, description = 'Pearls hovedret.' },
	['salmon_teriyaki'] = { label = 'Laks teriyaki', weight = 400, stack = true, close = true, description = 'Pearls hovedret.' },
	['seafood_penne'] = { label = 'Seafood penne', weight = 400, stack = true, close = true, description = 'Pearls hovedret.' },
	['fish_sticks'] = { label = 'Fiskepinde', weight = 300, stack = true, close = true, description = 'Pearls ret.' },
	['cioppino'] = { label = 'Cioppino', weight = 400, stack = true, close = true, description = 'Pearls hovedret.' },
	['beer'] = { label = 'A.M. Øl', weight = 250, stack = true, close = true, description = 'Pearls øl.' },
	['duscbe_gold'] = { label = 'Dusche Gold', weight = 250, stack = true, close = true, description = 'Pearls øl.' },
	['ragga_rum'] = { label = 'Ragga Rum', weight = 250, stack = true, close = true, description = 'Pearls drink.' },
	['cherenkov'] = { label = 'Cherenkov', weight = 250, stack = true, close = true, description = 'Pearls drink.' },
	['empty_rum'] = { label = 'Tomt rumglas', weight = 80, stack = true, close = true, description = 'Rent rumglas.' },
	['pearl_wood'] = { label = 'Pearls træbakke', weight = 200, stack = true, close = true, description = 'Ren træbakke.' },
	['table_plate'] = { label = 'Tallerken', weight = 150, stack = true, close = true, description = 'Ren tallerken.' },
	['table_plate_dirty'] = { label = 'Beskidt tallerken', weight = 150, stack = true, close = true, description = 'Skal vaskes.' },
	['pearl_wood_dirt'] = { label = 'Beskidt træbakke', weight = 200, stack = true, close = true, description = 'Skal vaskes.' },
	['empty_rum_dirt'] = { label = 'Beskidt rumglas', weight = 80, stack = true, close = true, description = 'Skal vaskes.' },
	['shrimp_plate'] = { label = 'Rejerret', weight = 350, stack = true, close = true, description = 'Pearls hovedret.' },
	['meat_fries'] = { label = 'Kød med pommes', weight = 450, stack = true, close = true, description = 'Pearls hovedret.' },

	-- nw-restaurants
	['nw_prepared_food'] = {
		label = 'Restaurantret',
		weight = 250,
		stack = true,
		close = true,
		consume = 1,
		client = {
			image = 'nw_meal_heartstopper.png',
			status = { hunger = 500000 },
			usetime = 3500,
			cancel = true,
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
			disable = { combat = true },
		},
	},
	['nw_prepared_drink'] = {
		label = 'Restaurantdrik',
		weight = 350,
		stack = true,
		close = true,
		consume = 1,
		client = {
			image = 'nw_meal_orange.png',
			status = { thirst = 450000 },
			usetime = 2500,
			cancel = true,
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			disable = { combat = true },
		},
	},
    ['nw_burgershot_bag'] = { label = 'Burger Shot-pose', description = 'Isoleret pose til færdig mad og drikke fra restauranter.', weight = 150, stack = false, close = false, consume = 0, client = { image = 'nw_burgershot_bag.png' } },
    ['nw_bun'] = { label = 'Burgerbolle', weight = 100, stack = true, close = true, client = { image = 'nw_bun.png' } },
    ['nw_cheese'] = { label = 'Ost', weight = 30, stack = true, close = true, client = { image = 'nw_cheese.png' } },
    ['nw_bacon'] = { label = 'Bacon', weight = 40, stack = true, close = true, client = { image = 'nw_bacon.png' } },
    ['nw_beef'] = { label = 'Bøf', weight = 150, stack = true, close = true, client = { image = 'nw_beef.png' } },
    ['nw_onion'] = { label = 'Løg', weight = 40, stack = true, close = true, client = { image = 'nw_onion.png' } },
    ['nw_fried_onion'] = { label = 'Stegte løg', weight = 40, stack = true, close = true, client = { image = 'nw_fried_onion.png' } },
    ['nw_potato'] = { label = 'Pomfritter', weight = 150, stack = true, close = true, client = { image = 'nw_potato.png' } },
    ['nw_lettuce'] = { label = 'Salat', weight = 30, stack = true, close = true, client = { image = 'nw_lettuce.png' } },
    ['nw_tomato'] = { label = 'Tomat', weight = 40, stack = true, close = true, client = { image = 'nw_tomato.png' } },
    ['nw_pickles'] = { label = 'Pickles', weight = 20, stack = true, close = true, client = { image = 'nw_pickles.png' } },
    ['nw_ketchup'] = { label = 'Ketchup', weight = 20, stack = true, close = true, client = { image = 'nw_ketchup.png' } },
    ['nw_mayo'] = { label = 'Mayonnaise', weight = 20, stack = true, close = true, client = { image = 'nw_mayo.png' } },
    ['nw_mustard'] = { label = 'Sennep', weight = 20, stack = true, close = true, client = { image = 'nw_mustard.png' } },
    ['nw_ecola'] = { label = 'eCola-sirup', weight = 250, stack = true, close = true, client = { image = 'nw_ecola.png' } },
    ['nw_orange'] = { label = 'Zest Orange-sirup', weight = 250, stack = true, close = true, client = { image = 'nw_orange.png' } },
    ['nw_sprunk'] = { label = 'Sprunk-sirup', weight = 250, stack = true, close = true, client = { image = 'nw_sprunk.png' } },
    ['nw_chicken'] = { label = 'Kylling', weight = 150, stack = true, close = true, client = { image = 'nw_chicken.png' } },
    ['nw_nuggets'] = { label = 'Nuggets', weight = 150, stack = true, close = true, client = { image = 'nw_nuggets.png' } },
    ['nw_icecream'] = { label = 'Is', weight = 100, stack = true, close = true, client = { image = 'nw_icecream.png' } },
    ['nw_milk'] = { label = 'Milkshakebase', weight = 200, stack = true, close = true, client = { image = 'nw_milk.png' } },
    ['nw_ice'] = { label = 'Isterninger', weight = 100, stack = true, close = true, client = { image = 'nw_ice.png' } },
    ['nw_salt'] = { label = 'Salt', weight = 10, stack = true, close = true, client = { image = 'nw_salt.png' } },
    ['nw_pepper'] = { label = 'Peber', weight = 10, stack = true, close = true, client = { image = 'nw_pepper.png' } },
    ['nw_oil'] = { label = 'Olie', weight = 50, stack = true, close = true, client = { image = 'nw_oil.png' } },
    ['nw_coffee'] = { label = 'Kaffe', weight = 30, stack = true, close = true, client = { image = 'nw_coffee.png' } },
    ['nw_tea'] = { label = 'Sunset Iced Tea-sirup', weight = 250, stack = true, close = true, client = { image = 'nw_tea.png' } },
    ['nw_water'] = { label = 'Vand', weight = 250, stack = true, close = true, client = { image = 'nw_water.png' } },
    ['nw_energy'] = { label = 'Volt Rush-sirup', weight = 250, stack = true, close = true, client = { image = 'nw_energy.png' } },
    ['nw_chocolate_syrup'] = { label = 'Chokoladesirup', weight = 120, stack = true, close = true, client = { image = 'nw_chocolate_syrup.png' } },
    ['nw_strawberry_syrup'] = { label = 'Jordbærsirup', weight = 120, stack = true, close = true, client = { image = 'nw_strawberry_syrup.png' } },
    ['nw_fruit_punch'] = { label = 'South Seas Punch-sirup', weight = 250, stack = true, close = true, client = { image = 'nw_fruit_punch.png' } },
    ['nw_lime'] = { label = 'Lime Fizz-sirup', weight = 250, stack = true, close = true, client = { image = 'nw_lime.png' } },
    ['nw_pineapple'] = { label = 'Pineapple Fizz-sirup', weight = 250, stack = true, close = true, client = { image = 'nw_pineapple.png' } },
    ['nw_meal_heartstopper'] = { label = 'Heart Stopper', weight = 250, stack = true, close = true, consume = 1, client = { status = { hunger = 500000 }, image = 'nw_meal_heartstopper.png', usetime = 2500, cancel = true, notification = 'Du nød Heart Stopper' } },
    ['nw_meal_bleeder'] = { label = 'The Bleeder', weight = 250, stack = true, close = true, consume = 1, client = { status = { hunger = 500000 }, image = 'nw_meal_bleeder.png', usetime = 2500, cancel = true, notification = 'Du nød The Bleeder' } },
    ['nw_meal_chicken'] = { label = 'Crispy Clucker', weight = 250, stack = true, close = true, consume = 1, client = { status = { hunger = 500000 }, image = 'nw_meal_chicken.png', usetime = 2500, cancel = true, notification = 'Du nød Crispy Clucker' } },
    ['nw_meal_classicshot'] = { label = 'Classic Shot', weight = 250, stack = true, close = true, consume = 1, client = { status = { hunger = 500000 }, image = 'nw_meal_classicshot.png', usetime = 2500, cancel = true, notification = 'Du nød Classic Shot' } },
    ['nw_meal_moneyshot'] = { label = 'Money Shot', weight = 350, stack = true, close = true, consume = 1, client = { status = { hunger = 500000 }, image = 'nw_meal_moneyshot.png', usetime = 2500, cancel = true, notification = 'Du nød Money Shot' } },
    ['nw_meal_cheesemelt'] = { label = 'Cheese Melt', weight = 280, stack = true, close = true, consume = 1, client = { status = { hunger = 500000 }, image = 'nw_meal_cheesemelt.png', usetime = 2500, cancel = true, notification = 'Du nød Cheese Melt' } },
    ['nw_meal_baconblast'] = { label = 'Bacon Blast', weight = 380, stack = true, close = true, consume = 1, client = { status = { hunger = 500000 }, image = 'nw_meal_baconblast.png', usetime = 2500, cancel = true, notification = 'Du nød Bacon Blast' } },
    ['nw_meal_cluckintower'] = { label = 'Cluckin Tower', weight = 360, stack = true, close = true, consume = 1, client = { status = { hunger = 500000 }, image = 'nw_meal_cluckintower.png', usetime = 2500, cancel = true, notification = 'Du nød Cluckin Tower' } },
    ['nw_meal_picklestack'] = { label = 'Pickle Stack', weight = 340, stack = true, close = true, consume = 1, client = { status = { hunger = 500000 }, image = 'nw_meal_picklestack.png', usetime = 2500, cancel = true, notification = 'Du nød Pickle Stack' } },
    ['nw_meal_onionmelt'] = { label = 'Onion Melt', weight = 360, stack = true, close = true, consume = 1, client = { status = { hunger = 500000 }, image = 'nw_meal_onionmelt.png', usetime = 2500, cancel = true, notification = 'Du nød Onion Melt' } },
    ['nw_meal_smokeshot'] = { label = 'Smoke Shot', weight = 300, stack = true, close = true, consume = 1, client = { status = { hunger = 500000 }, image = 'nw_meal_smokeshot.png', usetime = 2500, cancel = true, notification = 'Du nød Smoke Shot' } },
    ['nw_meal_doubleshot'] = { label = 'Double Shot', weight = 370, stack = true, close = true, consume = 1, client = { status = { hunger = 500000 }, image = 'nw_meal_doubleshot.png', usetime = 2500, cancel = true, notification = 'Du nød Double Shot' } },
    ['nw_meal_tripleshot'] = { label = 'Triple Shot', weight = 480, stack = true, close = true, consume = 1, client = { status = { hunger = 500000 }, image = 'nw_meal_tripleshot.png', usetime = 2500, cancel = true, notification = 'Du nød Triple Shot' } },
    ['nw_meal_ringburner'] = { label = 'Ring Burner', weight = 340, stack = true, close = true, consume = 1, client = { status = { hunger = 500000 }, image = 'nw_meal_ringburner.png', usetime = 2500, cancel = true, notification = 'Du nød Ring Burner' } },
    ['nw_meal_mustardmelt'] = { label = 'Mustard Melt', weight = 360, stack = true, close = true, consume = 1, client = { status = { hunger = 500000 }, image = 'nw_meal_mustardmelt.png', usetime = 2500, cancel = true, notification = 'Du nød Mustard Melt' } },
    ['nw_meal_loadedshot'] = { label = 'Loaded Shot', weight = 520, stack = true, close = true, consume = 1, client = { status = { hunger = 500000 }, image = 'nw_meal_loadedshot.png', usetime = 2500, cancel = true, notification = 'Du nød Loaded Shot' } },
    ['nw_meal_fries'] = { label = 'Shot Fries', weight = 250, stack = true, close = true, consume = 1, client = { status = { hunger = 350000 }, image = 'nw_meal_fries.png', usetime = 2500, cancel = true, notification = 'Du nød Shot Fries' } },
    ['nw_meal_nuggets'] = { label = 'Golden Nuggets', weight = 250, stack = true, close = true, consume = 1, client = { status = { hunger = 350000 }, image = 'nw_meal_nuggets.png', usetime = 2500, cancel = true, notification = 'Du nød Golden Nuggets' } },
    ['nw_meal_ecola'] = { label = 'eCola', weight = 350, stack = true, close = true, consume = 1, client = { status = { thirst = 450000 }, image = 'nw_meal_ecola.png', usetime = 2500, cancel = true, notification = 'Du nød eCola' } },
    ['nw_meal_sprunk'] = { label = 'Sprunk', weight = 350, stack = true, close = true, consume = 1, client = { status = { thirst = 450000 }, image = 'nw_meal_sprunk.png', usetime = 2500, cancel = true, notification = 'Du nød Sprunk' } },
    ['nw_meal_orange'] = { label = 'Zest Orange', weight = 350, stack = true, close = true, consume = 1, client = { status = { thirst = 450000 }, image = 'nw_meal_orange.png', usetime = 2500, cancel = true, notification = 'Du nød Zest Orange' } },
    ['nw_meal_shake'] = { label = 'Vanilla Shot Shake', weight = 350, stack = true, close = true, consume = 1, client = { status = { hunger = 150000, thirst = 400000 }, image = 'nw_meal_shake.png', usetime = 2500, cancel = true, notification = 'Du nød Vanilla Shot Shake' } },
    ['nw_meal_coffee'] = { label = 'Bean Machine Coffee', weight = 350, stack = true, close = true, consume = 1, client = { status = { thirst = 450000 }, image = 'nw_meal_coffee.png', usetime = 2500, cancel = true, notification = 'Du nød Bean Machine Coffee' } },
    ['nw_meal_tea'] = { label = 'Sunset Iced Tea', weight = 350, stack = true, close = true, consume = 1, client = { status = { thirst = 450000 }, image = 'nw_meal_tea.png', usetime = 2500, cancel = true, notification = 'Du nød Sunset Iced Tea' } },
    ['nw_meal_water'] = { label = 'Chiliad Spring', weight = 350, stack = true, close = true, consume = 1, client = { status = { thirst = 450000 }, image = 'nw_meal_water.png', usetime = 2500, cancel = true, notification = 'Du nød Chiliad Spring' } },
    ['nw_meal_energy'] = { label = 'Volt Rush', weight = 350, stack = true, close = true, consume = 1, client = { status = { thirst = 450000 }, image = 'nw_meal_energy.png', usetime = 2500, cancel = true, notification = 'Du nød Volt Rush' } },
    ['nw_meal_loaded_cheese_fries'] = { label = 'Loaded Cheese Fries', weight = 320, stack = true, close = true, consume = 1, client = { status = { hunger = 350000 }, image = 'nw_meal_loaded_cheese_fries.png', usetime = 2500, cancel = true, notification = 'Du nød Loaded Cheese Fries' } },
    ['nw_meal_loaded_bacon_fries'] = { label = 'Bacon Loaded Fries', weight = 380, stack = true, close = true, consume = 1, client = { status = { hunger = 350000 }, image = 'nw_meal_loaded_bacon_fries.png', usetime = 2500, cancel = true, notification = 'Du nød Bacon Loaded Fries' } },
    ['nw_meal_loaded_chicken_fries'] = { label = 'Cluckin Loaded Fries', weight = 420, stack = true, close = true, consume = 1, client = { status = { hunger = 350000 }, image = 'nw_meal_loaded_chicken_fries.png', usetime = 2500, cancel = true, notification = 'Du nød Cluckin Loaded Fries' } },
    ['nw_meal_chocolate_shake'] = { label = 'Chocolate Shot Shake', weight = 420, stack = true, close = true, consume = 1, client = { status = { hunger = 150000, thirst = 400000 }, image = 'nw_meal_chocolate_shake.png', usetime = 2500, cancel = true, notification = 'Du nød Chocolate Shot Shake' } },
    ['nw_meal_strawberry_shake'] = { label = 'Strawberry Shot Shake', weight = 420, stack = true, close = true, consume = 1, client = { status = { hunger = 150000, thirst = 400000 }, image = 'nw_meal_strawberry_shake.png', usetime = 2500, cancel = true, notification = 'Du nød Strawberry Shot Shake' } },
    ['nw_meal_fruit_punch_soda'] = { label = 'South Seas Punch', weight = 350, stack = true, close = true, consume = 1, client = { status = { thirst = 450000 }, image = 'nw_meal_fruit_punch_soda.png', usetime = 2500, cancel = true, notification = 'Du nød South Seas Punch' } },
    ['nw_meal_lime_soda'] = { label = 'Lime Fizz', weight = 350, stack = true, close = true, consume = 1, client = { status = { thirst = 450000 }, image = 'nw_meal_lime_soda.png', usetime = 2500, cancel = true, notification = 'Du nød Lime Fizz' } },
    ['nw_meal_pineapple_soda'] = { label = 'Pineapple Fizz', weight = 350, stack = true, close = true, consume = 1, client = { status = { thirst = 450000 }, image = 'nw_meal_pineapple_soda.png', usetime = 2500, cancel = true, notification = 'Du nød Pineapple Fizz' } },
    ['nw_meal_strawberry_soda'] = { label = 'Strawberry Fizz', weight = 350, stack = true, close = true, consume = 1, client = { status = { thirst = 450000 }, image = 'nw_meal_strawberry_soda.png', usetime = 2500, cancel = true, notification = 'Du nød Strawberry Fizz' } },

	-- mach1ne_policetape: stack = false fordi hver rulle har sin egen durability (meter tape tilbage),
	-- consume = 0 fordi scriptet selv trækker tape fra rullen i stedet for at ox_inventory fjerner itemet.
	['policetape'] = {
		label = 'Afspærringstape',
		weight = 200,
		stack = false,
		close = true,
		consume = 0,
		description = 'Politiets afspærringstape',
		client = {
			export = 'mach1ne_policetape.useTape'
		},
	},

	['bodycam'] = {
		label = 'Bodycam',
		weight = 200,
		stack = false,
		close = true,
		server = {
			export = nil,
		},
		client = {
			event = 'spy-bodycam:bodycamstatus',
		},
	},

	['dashcam'] = {
		label = 'Dashcam',
		weight = 500,
		stack = false,
		close = true,
		client = {
			event = 'spy-bodycam:toggleCarCam',
		},
	},
 

	["radio_alarm"] = {
		label = "Radio",
		weight = 1,
		stack = true,
		close = true,
	},

	-- ===== b-popdiner (Pop's Diner) =====

	['popdiner_bun'] = {
		label = 'Burgerbolle', description = 'Blød briochebolle.',
		weight = 80,
		stack = true,
		close = false,
		client = { image = 'bun_1.png' },
	},

	['popdiner_patty_raw'] = {
		label = 'Rå bøf', description = 'Hakket oksekød, klar til grillen.',
		weight = 150,
		stack = true,
		close = false,
		client = { image = 'raw_patty.png' },
	},

	['popdiner_bacon_raw'] = {
		label = 'Rå bacon', description = 'Skiver af bacon.',
		weight = 100,
		stack = true,
		close = false,
		client = { image = 'bacon.png' },
	},

	['popdiner_cheese'] = {
		label = 'Cheddarskive', description = 'En skive cheddar.',
		weight = 30,
		stack = true,
		close = false,
		client = { image = 'cheese.png' },
	},

	['popdiner_lettuce'] = {
		label = 'Salat', description = 'Frisk icebergsalat.',
		weight = 80,
		stack = true,
		close = false,
		client = { image = 'lettuce.png' },
	},

	['popdiner_tomato'] = {
		label = 'Tomat', description = 'En moden tomat.',
		weight = 100,
		stack = true,
		close = false,
		client = { image = 'tomato.png' },
	},

	['popdiner_onion'] = {
		label = 'Løg', description = 'Et gult løg.',
		weight = 100,
		stack = true,
		close = false,
		client = { image = 'onion.png' },
	},

	['popdiner_potato'] = {
		label = 'Kartoffel', description = 'Til pommes frites.',
		weight = 150,
		stack = true,
		close = false,
		client = { image = 'potato.png' },
	},

	['popdiner_egg'] = {
		label = 'Æg', description = 'Et frilandsæg.',
		weight = 60,
		stack = true,
		close = false,
		client = { image = 'egg.png' },
	},

	['popdiner_milk'] = {
		label = 'Mælk', description = 'Sødmælk.',
		weight = 250,
		stack = true,
		close = false,
		client = { image = 'milk.png' },
	},

	['popdiner_sugar'] = {
		label = 'Sukker', description = 'En pose sukker.',
		weight = 100,
		stack = true,
		close = false,
		client = { image = 'sugar.png' },
	},

	['popdiner_icecream'] = {
		label = 'Vaniljeis', description = 'Til milkshakes og desserter.',
		weight = 200,
		stack = true,
		close = false,
		client = { image = 'vanilla_ice_cream.png' },
	},

	['popdiner_strawberry'] = {
		label = 'Jordbær', description = 'Friske jordbær.',
		weight = 80,
		stack = true,
		close = false,
		client = { image = 'strawberry.png' },
	},

	['popdiner_chocolate'] = {
		label = 'Chokoladesauce', description = 'Mørk chokoladesauce.',
		weight = 150,
		stack = true,
		close = false,
		client = { image = 'nw_chocolate_syrup.png' },
	},

	['popdiner_whipped'] = {
		label = 'Flødeskum', description = 'En dåse flødeskum.',
		weight = 150,
		stack = true,
		close = false,
		client = { image = 'whipped_cream.png' },
	},

	['popdiner_coffee_beans'] = {
		label = 'Kaffebønner', description = 'Malede kaffebønner.',
		weight = 100,
		stack = true,
		close = false,
		client = { image = 'coffee_beans.png' },
	},

	['popdiner_syrup'] = {
		label = 'Sodavandssirup', description = 'Sirup til Pop\'s Cola.',
		weight = 200,
		stack = true,
		close = false,
		client = { image = 'burgershot_postmix.png' },
	},

	['popdiner_lemon'] = {
		label = 'Citron', description = 'En saftig citron.',
		weight = 80,
		stack = true,
		close = false,
		client = { image = 'lemon.png' },
	},

	['popdiner_cup'] = {
		label = 'Papkrus', description = 'Et tomt papkrus.',
		weight = 20,
		stack = true,
		close = false,
		client = { image = 'cup.png' },
	},

	['popdiner_patty'] = {
		label = 'Stegt bøf', description = 'Grillet bøf, klar til burgeren.',
		weight = 150,
		stack = true,
		close = false,
		client = { image = 'cooked_patty.png' },
	},

	['popdiner_bacon'] = {
		label = 'Sprød bacon', description = 'Stegt sprød bacon.',
		weight = 80,
		stack = true,
		close = false,
		client = { image = 'nw_bacon.png' },
	},

	['popdiner_salad'] = {
		label = 'Burgersalat', description = 'Salat, tomat og løg.',
		weight = 100,
		stack = true,
		close = false,
		client = { image = 'burger_salad.png' },
	},

	['popdiner_burger'] = {
		label = 'Pop\'s Classic Burger', description = 'Husets klassiker fra Pop\'s Diner.',
		weight = 350,
		stack = true,
		client = {
			image = 'burger.png',
			status = { hunger = 600000 },
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger_fp' },
			prop = { model = `prop_cs_burger_01`, pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 0.0, 0.0) },
			usetime = 4000,
			notification = 'Du spiser en burger',
		},
	},

	['popdiner_baconburger'] = {
		label = 'Bacon Double', description = 'Dobbelt bøf, dobbelt ost og bacon.',
		weight = 450,
		stack = true,
		client = {
			image = 'horn_burger_bacon.png',
			status = { hunger = 800000 },
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger_fp' },
			prop = { model = `prop_cs_burger_01`, pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 0.0, 0.0) },
			usetime = 5000,
			notification = 'Du spiser en Bacon Double',
		},
	},

	['popdiner_pancakes'] = {
		label = 'Pandekager med bacon', description = 'Amerikanske pandekager med sprød bacon.',
		weight = 350,
		stack = true,
		client = {
			image = 'french_toast_bacon.png',
			status = { hunger = 550000 },
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger_fp' },
			usetime = 4000,
			notification = 'Du spiser pandekager',
		},
	},

	['popdiner_fries'] = {
		label = 'Pommes frites', description = 'Sprøde pommes frites.',
		weight = 200,
		stack = true,
		client = {
			image = 'fries.png',
			status = { hunger = 300000 },
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger_fp' },
			prop = { model = `prop_food_bs_chips`, pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 0.0, 0.0) },
			usetime = 3000,
			notification = 'Du spiser',
		},
	},

	['popdiner_onionrings'] = {
		label = 'Løgringe', description = 'Friturestegte løgringe.',
		weight = 200,
		stack = true,
		client = {
			image = 'onionring.png',
			status = { hunger = 300000 },
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger_fp' },
			prop = { model = `prop_food_bs_chips`, pos = vec3(0.02, 0.02, -0.02), rot = vec3(0.0, 0.0, 0.0) },
			usetime = 3000,
			notification = 'Du spiser',
		},
	},

	['popdiner_cola'] = {
		label = 'Pop\'s Cola', description = 'Iskold cola.',
		weight = 350,
		stack = true,
		client = {
			image = 'cola.png',
			status = { thirst = 500000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_food_bs_juice01`, pos = vec3(0.01, -0.01, -0.06), rot = vec3(0.0, 0.0, 0.0) },
			usetime = 3000,
			notification = 'Du drikker',
		},
	},

	['popdiner_lemonade'] = {
		label = 'Hjemmelavet lemonade', description = 'Frisk citronlemonade.',
		weight = 350,
		stack = true,
		client = {
			image = 'lemon_juice.png',
			status = { thirst = 500000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_food_bs_juice01`, pos = vec3(0.01, -0.01, -0.06), rot = vec3(0.0, 0.0, 0.0) },
			usetime = 3000,
			notification = 'Du drikker',
		},
	},

	['popdiner_coffee'] = {
		label = 'Filterkaffe', description = 'En kop sort kaffe.',
		weight = 300,
		stack = true,
		client = {
			image = 'coffee.png',
			status = { thirst = 350000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `p_amb_coffeecup_01`, pos = vec3(0.0, 0.0, 0.0), rot = vec3(0.0, 0.0, 0.0) },
			usetime = 3000,
			notification = 'Du drikker kaffe',
		},
	},

	['popdiner_shake_vanilla'] = {
		label = 'Vaniljemilkshake', description = 'Tyk vaniljemilkshake.',
		weight = 400,
		stack = true,
		client = {
			image = 'nw_meal_shake.png',
			status = { hunger = 200000, thirst = 400000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_food_bs_juice01`, pos = vec3(0.01, -0.01, -0.06), rot = vec3(0.0, 0.0, 0.0) },
			usetime = 3500,
			notification = 'Du drikker en milkshake',
		},
	},

	['popdiner_shake_strawberry'] = {
		label = 'Jordbærmilkshake', description = 'Milkshake med friske jordbær.',
		weight = 400,
		stack = true,
		client = {
			image = 'nw_meal_strawberry_shake.png',
			status = { hunger = 200000, thirst = 400000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_food_bs_juice01`, pos = vec3(0.01, -0.01, -0.06), rot = vec3(0.0, 0.0, 0.0) },
			usetime = 3500,
			notification = 'Du drikker en milkshake',
		},
	},

	['popdiner_shake_chocolate'] = {
		label = 'Chokolademilkshake', description = 'Milkshake med chokoladesauce.',
		weight = 400,
		stack = true,
		client = {
			image = 'nw_meal_chocolate_shake.png',
			status = { hunger = 200000, thirst = 400000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_food_bs_juice01`, pos = vec3(0.01, -0.01, -0.06), rot = vec3(0.0, 0.0, 0.0) },
			usetime = 3500,
			notification = 'Du drikker en milkshake',
		},
	},

	['popdiner_sundae'] = {
		label = 'Is-sundae', description = 'Vaniljeis med chokolade og flødeskum.',
		weight = 250,
		stack = true,
		client = {
			image = 'chocolate_ice_cream.png',
			status = { hunger = 300000 },
			anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger_fp' },
			usetime = 3500,
			notification = 'Du spiser en is',
		},
	},
	['rw2_plant_pot'] = {
		label = 'Plant Pot',
		description = 'En plastikpotte til at dyrke planter i.',
		weight = 25,
		client = { image = 'rw2_plant_pot.png' },
	},
	['rw2_soil'] = {
		label = 'Basic Soil',
		description = 'Standard jordblanding til plantdyrkning.',
		weight = 40,
		client = { image = 'rw2_soil.png' },
	},
	['rw2_watering_can'] = {
		label = 'Watering Can',
		description = 'En vandkande til at vande planter.',
		weight = 30,
		client = { image = 'rw2_watering_can.png' },
	},
	['rw2_fertilizer'] = {
		label = 'Basic Fertilizer',
		description = 'Standardgødning til plantdyrkning.',
		weight = 30,
		client = { image = 'rw2_fertilizer.png' },
	},
	['rw2_empty_baggy'] = {
		label = 'Empty Baggy',
		description = 'En lille tom pose til at pakke cannabis i.',
		weight = 1,
		client = { image = 'rw2_empty_baggy.png' },
	},
	['rw2_rolling_paper'] = {
		label = 'Rolling Paper',
		description = 'Tyndt papir til at rulle joints med.',
		weight = 1,
		client = { image = 'rw2_rolling_paper.png' },
	},

	-- Strains: frø, skunk, buds, poser og joints (skunk bruger bud-billedet)
	['rw2_plain_jane_seed'] = {
		label = 'Plain Jane Seed',
		description = 'Frø fra en mild og nem Plain Jane.',
		weight = 1,
		client = { image = 'rw2_plain_jane_seed.png' },
	},
	['rw2_plain_jane_skunk'] = {
		label = 'Plain Jane Skunk',
		description = 'Frisk høstet Plain Jane. Hæng den til tørre, så bliver den til tørrede klatter.',
		weight = 10,
		client = { image = 'rw2_plain_jane_skunk.png' },
	},
	['rw2_plain_jane_bud'] = {
		label = 'Plain Jane Bud',
		description = 'En top fra en mild og nem Plain Jane.',
		weight = 5,
		client = { image = 'rw2_plain_jane_bud.png' },
	},
	['rw2_plain_jane_bag'] = {
		label = 'Plain Jane Bag',
		description = 'En pose med Plain Jane.',
		weight = 10,
		client = { image = 'rw2_plain_jane_bag.png' },
	},
	['rw2_plain_jane_joint'] = {
		label = 'Plain Jane Joint',
		description = 'En joint med Plain Jane.',
		weight = 10,
		client = { image = 'rw2_plain_jane_joint.png' },
	},
	['rw2_og_kush_seed'] = {
		label = 'OG Kush Seed',
		description = 'En klassisk OG Kush cannabisfrø.',
		weight = 1,
		client = { image = 'rw2_og_kush_seed.png' },
	},
	['rw2_og_kush_skunk'] = {
		label = 'OG Kush Skunk',
		description = 'Frisk høstet OG Kush. Hæng den til tørre, så bliver den til tørrede klatter.',
		weight = 10,
		client = { image = 'rw2_og_kush_skunk.png' },
	},
	['rw2_og_kush_bud'] = {
		label = 'OG Kush Bud',
		description = 'En klassisk OG Kush cannabis top.',
		weight = 5,
		client = { image = 'rw2_og_kush_bud.png' },
	},
	['rw2_og_kush_bag'] = {
		label = 'OG Kush Bag',
		description = 'En klassisk OG Kush cannabispose.',
		weight = 10,
		client = { image = 'rw2_og_kush_bag.png' },
	},
	['rw2_og_kush_joint'] = {
		label = 'OG Kush Joint',
		description = 'En klassisk OG Kush cannabis joint.',
		weight = 10,
		client = { image = 'rw2_og_kush_joint.png' },
	},
	['rw2_blue_dream_seed'] = {
		label = 'Blue Dream Seed',
		description = 'En populær Blue Dream cannabisfrø.',
		weight = 1,
		client = { image = 'rw2_blue_dream_seed.png' },
	},
	['rw2_blue_dream_skunk'] = {
		label = 'Blue Dream Skunk',
		description = 'Frisk høstet Blue Dream. Hæng den til tørre, så bliver den til tørrede klatter.',
		weight = 10,
		client = { image = 'rw2_blue_dream_skunk.png' },
	},
	['rw2_blue_dream_bud'] = {
		label = 'Blue Dream Bud',
		description = 'En populær Blue Dream cannabis top.',
		weight = 5,
		client = { image = 'rw2_blue_dream_bud.png' },
	},
	['rw2_blue_dream_bag'] = {
		label = 'Blue Dream Bag',
		description = 'En populær Blue Dream cannabispose.',
		weight = 10,
		client = { image = 'rw2_blue_dream_bag.png' },
	},
	['rw2_blue_dream_joint'] = {
		label = 'Blue Dream Joint',
		description = 'En populær Blue Dream cannabis joint.',
		weight = 10,
		client = { image = 'rw2_blue_dream_joint.png' },
	},
	['rw2_lemon_haze_seed'] = {
		label = 'Lemon Haze Seed',
		description = 'Frø fra en frisk, citrusagtig Lemon Haze.',
		weight = 1,
		client = { image = 'rw2_lemon_haze_seed.png' },
	},
	['rw2_lemon_haze_skunk'] = {
		label = 'Lemon Haze Skunk',
		description = 'Frisk høstet Lemon Haze. Hæng den til tørre, så bliver den til tørrede klatter.',
		weight = 10,
		client = { image = 'rw2_lemon_haze_skunk.png' },
	},
	['rw2_lemon_haze_bud'] = {
		label = 'Lemon Haze Bud',
		description = 'En top fra en frisk, citrusagtig Lemon Haze.',
		weight = 5,
		client = { image = 'rw2_lemon_haze_bud.png' },
	},
	['rw2_lemon_haze_bag'] = {
		label = 'Lemon Haze Bag',
		description = 'En pose med Lemon Haze.',
		weight = 10,
		client = { image = 'rw2_lemon_haze_bag.png' },
	},
	['rw2_lemon_haze_joint'] = {
		label = 'Lemon Haze Joint',
		description = 'En joint med Lemon Haze.',
		weight = 10,
		client = { image = 'rw2_lemon_haze_joint.png' },
	},
	['rw2_purple_haze_seed'] = {
		label = 'Purple Haze Seed',
		description = 'En farverig Purple Haze cannabisfrø.',
		weight = 1,
		client = { image = 'rw2_purple_haze_seed.png' },
	},
	['rw2_purple_haze_skunk'] = {
		label = 'Purple Haze Skunk',
		description = 'Frisk høstet Purple Haze. Hæng den til tørre, så bliver den til tørrede klatter.',
		weight = 10,
		client = { image = 'rw2_purple_haze_skunk.png' },
	},
	['rw2_purple_haze_bud'] = {
		label = 'Purple Haze Bud',
		description = 'En farverig Purple Haze cannabis top.',
		weight = 5,
		client = { image = 'rw2_purple_haze_bud.png' },
	},
	['rw2_purple_haze_bag'] = {
		label = 'Purple Haze Bag',
		description = 'En farverig Purple Haze cannabispose.',
		weight = 10,
		client = { image = 'rw2_purple_haze_bag.png' },
	},
	['rw2_purple_haze_joint'] = {
		label = 'Purple Haze Joint',
		description = 'En farverig Purple Haze cannabis joint.',
		weight = 10,
		client = { image = 'rw2_purple_haze_joint.png' },
	},
	['rw2_banana_kush_seed'] = {
		label = 'Banana Kush Seed',
		description = 'En tropisk Banana Kush cannabisfrø.',
		weight = 1,
		client = { image = 'rw2_banana_kush_seed.png' },
	},
	['rw2_banana_kush_skunk'] = {
		label = 'Banana Kush Skunk',
		description = 'Frisk høstet Banana Kush. Hæng den til tørre, så bliver den til tørrede klatter.',
		weight = 10,
		client = { image = 'rw2_banana_kush_skunk.png' },
	},
	['rw2_banana_kush_bud'] = {
		label = 'Banana Kush Bud',
		description = 'En tropisk Banana Kush cannabis top.',
		weight = 5,
		client = { image = 'rw2_banana_kush_bud.png' },
	},
	['rw2_banana_kush_bag'] = {
		label = 'Banana Kush Bag',
		description = 'En tropisk Banana Kush cannabispose.',
		weight = 10,
		client = { image = 'rw2_banana_kush_bag.png' },
	},
	['rw2_banana_kush_joint'] = {
		label = 'Banana Kush Joint',
		description = 'En tropisk Banana Kush cannabis joint.',
		weight = 10,
		client = { image = 'rw2_banana_kush_joint.png' },
	},
	['rw2_orange_crush_seed'] = {
		label = 'Orange Crush Seed',
		description = 'En frisk Orange Crush cannabisfrø.',
		weight = 1,
		client = { image = 'rw2_orange_crush_seed.png' },
	},
	['rw2_orange_crush_skunk'] = {
		label = 'Orange Crush Skunk',
		description = 'Frisk høstet Orange Crush. Hæng den til tørre, så bliver den til tørrede klatter.',
		weight = 10,
		client = { image = 'rw2_orange_crush_skunk.png' },
	},
	['rw2_orange_crush_bud'] = {
		label = 'Orange Crush Bud',
		description = 'En frisk Orange Crush cannabis top.',
		weight = 5,
		client = { image = 'rw2_orange_crush_bud.png' },
	},
	['rw2_orange_crush_bag'] = {
		label = 'Orange Crush Bag',
		description = 'En frisk Orange Crush cannabispose.',
		weight = 10,
		client = { image = 'rw2_orange_crush_bag.png' },
	},
	['rw2_orange_crush_joint'] = {
		label = 'Orange Crush Joint',
		description = 'En frisk Orange Crush cannabis joint.',
		weight = 10,
		client = { image = 'rw2_orange_crush_joint.png' },
	},
	['rw2_gelato_seed'] = {
		label = 'Gelato Seed',
		description = 'Frø fra en sød og cremet Gelato.',
		weight = 1,
		client = { image = 'rw2_gelato_seed.png' },
	},
	['rw2_gelato_skunk'] = {
		label = 'Gelato Skunk',
		description = 'Frisk høstet Gelato. Hæng den til tørre, så bliver den til tørrede klatter.',
		weight = 10,
		client = { image = 'rw2_gelato_skunk.png' },
	},
	['rw2_gelato_bud'] = {
		label = 'Gelato Bud',
		description = 'En top fra en sød og cremet Gelato.',
		weight = 5,
		client = { image = 'rw2_gelato_bud.png' },
	},
	['rw2_gelato_bag'] = {
		label = 'Gelato Bag',
		description = 'En pose med Gelato.',
		weight = 10,
		client = { image = 'rw2_gelato_bag.png' },
	},
	['rw2_gelato_joint'] = {
		label = 'Gelato Joint',
		description = 'En joint med Gelato.',
		weight = 10,
		client = { image = 'rw2_gelato_joint.png' },
	},
	['rw2_cosmic_kush_seed'] = {
		label = 'Cosmic Kush Seed',
		description = 'En mystisk Cosmic Kush cannabisfrø.',
		weight = 1,
		client = { image = 'rw2_cosmic_kush_seed.png' },
	},
	['rw2_cosmic_kush_skunk'] = {
		label = 'Cosmic Kush Skunk',
		description = 'Frisk høstet Cosmic Kush. Hæng den til tørre, så bliver den til tørrede klatter.',
		weight = 10,
		client = { image = 'rw2_cosmic_kush_skunk.png' },
	},
	['rw2_cosmic_kush_bud'] = {
		label = 'Cosmic Kush Bud',
		description = 'En mystisk Cosmic Kush cannabis top.',
		weight = 5,
		client = { image = 'rw2_cosmic_kush_bud.png' },
	},
	['rw2_cosmic_kush_bag'] = {
		label = 'Cosmic Kush Bag',
		description = 'En mystisk Cosmic Kush cannabispose.',
		weight = 10,
		client = { image = 'rw2_cosmic_kush_bag.png' },
	},
	['rw2_cosmic_kush_joint'] = {
		label = 'Cosmic Kush Joint',
		description = 'En mystisk Cosmic Kush cannabis joint.',
		weight = 10,
		client = { image = 'rw2_cosmic_kush_joint.png' },
	},
	['rw2_white_widow_seed'] = {
		label = 'White Widow Seed',
		description = 'Frø fra en frostklædt White Widow.',
		weight = 1,
		client = { image = 'rw2_white_widow_seed.png' },
	},
	['rw2_white_widow_skunk'] = {
		label = 'White Widow Skunk',
		description = 'Frisk høstet White Widow. Hæng den til tørre, så bliver den til tørrede klatter.',
		weight = 10,
		client = { image = 'rw2_white_widow_skunk.png' },
	},
	['rw2_white_widow_bud'] = {
		label = 'White Widow Bud',
		description = 'En top fra en frostklædt White Widow.',
		weight = 5,
		client = { image = 'rw2_white_widow_bud.png' },
	},
	['rw2_white_widow_bag'] = {
		label = 'White Widow Bag',
		description = 'En pose med White Widow.',
		weight = 10,
		client = { image = 'rw2_white_widow_bag.png' },
	},
	['rw2_white_widow_joint'] = {
		label = 'White Widow Joint',
		description = 'En joint med White Widow.',
		weight = 10,
		client = { image = 'rw2_white_widow_joint.png' },
	},

	-- Politiet
	['rw2_camera'] = {
		label = 'Skjult kamera',
		description = 'Sæt det op ved en mistænkelig dør. Det logger hvem der går ind og ud.',
		weight = 400,
		stack = true,
		client = { image = 'rw2_camera.png' },
	},
	['rw2_ledger'] = {
		label = 'Regnskabsbog',
		description = 'Fundet i et lab.',
		weight = 300,
		stack = false,
		client = { image = 'rw2_ledger.png' },
	},
	['rw2_stormram'] = {
		label = 'Stormram',
		description = 'Politiets dørbryder. Bruges til at bryde ind i et lab.',
		weight = 8000,
		stack = false,
		client = { image = 'rw2_stormram.png' },
	},
	["low_printer"] = {
	label = "Small printer",
	weight = 500,
	stack = true,
	close = true,
		client = {
			export = 'mt_printers.usePrinter'
		}
	},

	["print_document"] = {
	label = "Printed document",
	weight = 0,
	stack = true,
	close = true,
		client = {
			export = 'mt_printers.useDocument'
		}
	},

	["printer_paper"] = {
	label = "Blank paper",
	weight = 0,
	stack = true,
	close = true,
	},

	--[[
    NW Civilian Jobs - items for ox_inventory.
    Paste the entries below into ox_inventory/data/items.lua (inside its `return { ... }`).
    Copy install/images/*.png to ox_inventory/web/images/ (the file name is the item name).
    Weights are grams.
]]

['trash_bag'] = {
    label = 'Skraldepose',
    weight = 500,
    stack = true,
    close = true,
    description = 'En fyldt skraldepose. Kan genbruges på genbrugsstationen.',
},

['scrapmetal'] = {
    label = 'Skrotmetal',
    weight = 300,
    stack = true,
    close = true,
    description = 'Gammelt metal fra skraldet.',
},

['plastic'] = {
    label = 'Plastik',
    weight = 100,
    stack = true,
    close = true,
    description = 'Genbrugsplast.',
},

['copper'] = {
    label = 'Kobber',
    weight = 200,
    stack = true,
    close = true,
    description = 'Rent kobber. Fra genbrug eller smeltet kobbermalm.',
},

['aluminum'] = {
    label = 'Aluminium',
    weight = 200,
    stack = true,
    close = true,
    description = 'Genbrugsaluminium.',
},

['rubber'] = {
    label = 'Gummi',
    weight = 150,
    stack = true,
    close = true,
    description = 'Genbrugsgummi.',
},

['stone'] = {
    label = 'Sten',
    weight = 500,
    stack = true,
    close = true,
    description = 'Almindelig sten fra stenbruddet.',
},

['carbon'] = {
    label = 'Kul',
    weight = 300,
    stack = true,
    close = true,
    description = 'Kul fra stenbruddet. Tre kul bliver til stål på støberiet.',
},

['ironore'] = {
    label = 'Jernmalm',
    weight = 600,
    stack = true,
    close = true,
    description = 'Smeltes til jernbarrer på støberiet.',
},

['copperore'] = {
    label = 'Kobbermalm',
    weight = 600,
    stack = true,
    close = true,
    description = 'Smeltes til kobber på støberiet.',
},

['silverore'] = {
    label = 'Sølvmalm',
    weight = 600,
    stack = true,
    close = true,
    description = 'Smeltes til sølvbarrer på støberiet.',
},

['goldore'] = {
    label = 'Guldmalm',
    weight = 700,
    stack = true,
    close = true,
    description = 'Smeltes til guldbarrer på støberiet.',
},

['uncut_emerald'] = {
    label = 'Uslebet smaragd',
    weight = 100,
    stack = true,
    close = true,
    description = 'Slibes ved ædelstensslibningen i stenbruddet.',
},

['uncut_ruby'] = {
    label = 'Uslebet rubin',
    weight = 100,
    stack = true,
    close = true,
    description = 'Slibes ved ædelstensslibningen i stenbruddet.',
},

['uncut_sapphire'] = {
    label = 'Uslebet safir',
    weight = 100,
    stack = true,
    close = true,
    description = 'Slibes ved ædelstensslibningen i stenbruddet.',
},

['uncut_diamond'] = {
    label = 'Uslebet diamant',
    weight = 100,
    stack = true,
    close = true,
    description = 'Slibes ved ædelstensslibningen i stenbruddet.',
},

['emerald'] = {
    label = 'Smaragd',
    weight = 50,
    stack = true,
    close = true,
    description = 'En slebet smaragd.',
},

['ruby'] = {
    label = 'Rubin',
    weight = 50,
    stack = true,
    close = true,
    description = 'En slebet rubin.',
},

['sapphire'] = {
    label = 'Safir',
    weight = 50,
    stack = true,
    close = true,
    description = 'En slebet safir.',
},

['diamond'] = {
    label = 'Diamant',
    weight = 50,
    stack = true,
    close = true,
    description = 'En slebet diamant.',
},

['ironingot'] = {
    label = 'Jernbarre',
    weight = 1000,
    stack = true,
    close = true,
    description = 'En barre jern fra støberiet.',
},

['silveringot'] = {
    label = 'Sølvbarre',
    weight = 1000,
    stack = true,
    close = true,
    description = 'En barre sølv fra støberiet.',
},

['goldingot'] = {
    label = 'Guldbarre',
    weight = 1000,
    stack = true,
    close = true,
    description = 'En barre guld fra støberiet.',
},

['steel'] = {
    label = 'Stålbarre',
    weight = 1000,
    stack = true,
    close = true,
    description = 'En barre stål fra støberiet.',
},

}
