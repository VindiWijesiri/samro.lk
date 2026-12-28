-- =======================================================
-- SAMRO.LK (Samro International Holding (Pvt) Ltd)
-- Full Catalog Seed: Categories, Subcategories, Products & Mega Deals
-- Compatible with MySQL / MariaDB (phpMyAdmin)
-- Safe to re-run (uses ON DUPLICATE KEY UPDATE)
-- =======================================================

USE `samro_db`;

SET FOREIGN_KEY_CHECKS = 0;

-- -------------------------------------------------------
-- 1. CATEGORIES (6 Core Online Divisions)
-- Note: Road Construction is handled as a quote/inquiry service section
-- -------------------------------------------------------
INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `sort_order`, `status`) VALUES
(1, 'Electrical Items', 'electrical-items', 'Wires, cables, switches, sockets, circuit breakers, distribution boards, LED lighting, motors, and electrical protection gear.', 'assets/uploads/categories/samro-cat-electrical-items.jpg', 1, 'active'),
(2, 'Agriculture', 'agriculture', 'Agricultural sprayers, farm tools, seeds, fertilizers, greenhouses, shade nets, and harvesting supplies for Sri Lankan farms.', 'assets/uploads/categories/samro-cat-agriculture.jpg', 2, 'active'),
(3, 'Irrigation Systems', 'irrigation-systems', 'Complete drip irrigation kits, brass and plastic sprinklers, emitters, disc filters, valves, and automated irrigation accessories.', 'assets/uploads/categories/samro-cat-irrigation-systems.jpg', 3, 'active'),
(4, 'Water Supply', 'water-supply', 'Submersible and centrifugal water pumps, HDPE & uPVC pipes, water storage tanks, float valves, and pressure controllers.', 'assets/uploads/categories/samro-cat-water-supply.jpg', 4, 'active'),
(5, 'Building & House Construction', 'building-house-construction', 'Plumbing & sanitary ware, power & hand tools, hardware, fasteners, paints, waterproofing, and house construction materials.', 'assets/uploads/categories/samro-cat-building-house-construction.jpg', 5, 'active'),
(6, 'Machinery Supplies', 'machinery-supplies', 'Industrial bearings, V-belts, roller chains, hydraulic fittings, industrial lubricants, and certified safety gear (PPE).', 'assets/uploads/categories/samro-cat-machinery-supplies.jpg', 6, 'active')
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`),
    `description` = VALUES(`description`),
    `image` = VALUES(`image`),
    `sort_order` = VALUES(`sort_order`),
    `status` = VALUES(`status`);

-- -------------------------------------------------------
-- 2. SUBCATEGORIES (24 Subcategories — 4 per category)
-- -------------------------------------------------------
INSERT INTO `subcategories` (`id`, `category_id`, `name`, `slug`, `description`, `image`, `sort_order`, `status`) VALUES
-- Electrical Items
(1, 1, 'Wires & Cables', 'wires-cables', 'Copper building wires, armored cables, flexible cords, and earth cables.', 'assets/uploads/subcategories/samro-sub-wires-cables.jpg', 1, 'active'),
(2, 1, 'Switches & Sockets', 'switches-sockets', 'Wall switches, 13A sockets, industrial plugs, and weatherproof enclosures.', 'assets/uploads/subcategories/samro-sub-switches-sockets.jpg', 2, 'active'),
(3, 1, 'Circuit Breakers & DBs', 'circuit-breakers-dbs', 'MCBs, RCCBs, isolators, surge protectors, and distribution boards.', 'assets/uploads/subcategories/samro-sub-circuit-breakers-dbs.jpg', 3, 'active'),
(4, 1, 'Lighting & LEDs', 'lighting-leds', 'LED floodlights, street lights, battens, high-bay lamps, and solar lights.', 'assets/uploads/subcategories/samro-sub-lighting-leds.jpg', 4, 'active'),
-- Agriculture
(5, 2, 'Sprayers & Farm Tools', 'sprayers-farm-tools', 'Battery knapsack sprayers, mist blowers, brush cutters, and hand tools.', 'assets/uploads/subcategories/samro-sub-sprayers-farm-tools.jpg', 1, 'active'),
(6, 2, 'Seeds & Fertilizers', 'seeds-fertilizers', 'Hybrid vegetable seeds, NPK fertilizers, micronutrients, and organic boosters.', 'assets/uploads/subcategories/samro-sub-seeds-fertilizers.jpg', 2, 'active'),
(7, 2, 'Greenhouses & Shade Nets', 'greenhouses-shade-nets', 'UV-stabilized polythene films, shade nets, insect mesh, and mulch sheets.', 'assets/uploads/subcategories/samro-sub-greenhouses-shade-nets.jpg', 3, 'active'),
(8, 2, 'Harvesting & Storage', 'harvesting-storage', 'Harvest crates, pruning shears, tarpaulins, and grain storage bags.', 'assets/uploads/subcategories/samro-sub-harvesting-storage.jpg', 4, 'active'),
-- Irrigation Systems
(9, 3, 'Drip Irrigation Kits', 'drip-irrigation-kits', 'Pre-packed drip kits for home gardens, greenhouses, and commercial plots.', 'assets/uploads/subcategories/samro-sub-drip-irrigation-kits.jpg', 1, 'active'),
(10, 3, 'Sprinklers & Nozzles', 'sprinklers-nozzles', 'Brass impact sprinklers, pop-up lawns, micro-jets, and fogger nozzles.', 'assets/uploads/subcategories/samro-sub-sprinklers-nozzles.jpg', 2, 'active'),
(11, 3, 'Valves & Filters', 'valves-filters', 'Disc/screen filters, ball valves, air release valves, and venturi injectors.', 'assets/uploads/subcategories/samro-sub-valves-filters.jpg', 3, 'active'),
(12, 3, 'Drip Lines & Fittings', 'drip-lines-fittings', 'Inline drip tape, laterals, grommets, joiners, tees, and end caps.', 'assets/uploads/subcategories/samro-sub-drip-lines-fittings.jpg', 4, 'active'),
-- Water Supply
(13, 4, 'Water Pumps', 'water-pumps', 'Domestic centrifugal, deep-well submersible, booster, and sewage pumps.', 'assets/uploads/subcategories/samro-sub-water-pumps.jpg', 1, 'active'),
(14, 4, 'PVC & HDPE Pipes', 'pvc-hdpe-pipes', 'Pressure uPVC pipes, PE100 HDPE coils, suction hoses, and flexible pipes.', 'assets/uploads/subcategories/samro-sub-pvc-hdpe-pipes.jpg', 2, 'active'),
(15, 4, 'Water Tanks & Fittings', 'water-tanks-fittings', 'Overhead UV-protected tanks, float valves, tank connectors, and level switches.', 'assets/uploads/subcategories/samro-sub-water-tanks-fittings.jpg', 3, 'active'),
(16, 4, 'Pump Controllers & Meters', 'pump-controllers-meters', 'Automatic pressure switches, float switches, non-return valves, and water meters.', 'assets/uploads/subcategories/samro-sub-pump-controllers-meters.jpg', 4, 'active'),
-- Building & House Construction
(17, 5, 'Plumbing & Sanitary', 'plumbing-sanitary', 'uPVC drainage fittings, stainless sinks, mixers, taps, and bathroom accessories.', 'assets/uploads/subcategories/samro-sub-plumbing-sanitary.jpg', 1, 'active'),
(18, 5, 'Hand & Power Tools', 'hand-power-tools', 'Angle grinders, rotary hammer drills, cutting discs, levels, and measuring tapes.', 'assets/uploads/subcategories/samro-sub-hand-power-tools.jpg', 2, 'active'),
(19, 5, 'Hardware & Fasteners', 'hardware-fasteners', 'Anchor bolts, roofing screws, hinges, door locks, and steel wire mesh.', 'assets/uploads/subcategories/samro-sub-hardware-fasteners.jpg', 3, 'active'),
(20, 5, 'Paints & Waterproofing', 'paints-waterproofing', 'Exterior weather-shield paints, roof sealants, tile adhesives, and primers.', 'assets/uploads/subcategories/samro-sub-paints-waterproofing.jpg', 4, 'active'),
-- Machinery Supplies
(21, 6, 'Bearings & Belts', 'bearings-belts', 'Deep groove ball bearings, pillow blocks, V-belts, and timing belts.', 'assets/uploads/subcategories/samro-sub-bearings-belts.jpg', 1, 'active'),
(22, 6, 'Hydraulics & Fittings', 'hydraulics-fittings', 'High-pressure hydraulic hoses, brass couplings, seals, and pressure gauges.', 'assets/uploads/subcategories/samro-sub-hydraulics-fittings.jpg', 2, 'active'),
(23, 6, 'Lubricants & Industrial Oils', 'lubricants-industrial-oils', 'Hydraulic oils, gear oils, engine lubricants, and heavy-duty lithium grease.', 'assets/uploads/subcategories/samro-sub-lubricants-industrial-oils.jpg', 3, 'active'),
(24, 6, 'Safety Gear & PPE', 'safety-gear-ppe', 'Safety helmets, reflective vests, steel-toe boots, gloves, and goggles.', 'assets/uploads/subcategories/samro-sub-safety-gear-ppe.jpg', 4, 'active')
ON DUPLICATE KEY UPDATE
    `category_id` = VALUES(`category_id`),
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`),
    `description` = VALUES(`description`),
    `image` = VALUES(`image`),
    `sort_order` = VALUES(`sort_order`),
    `status` = VALUES(`status`);

-- -------------------------------------------------------
-- 3. PRODUCTS (36 Realistic Products — 6 per Category)
-- -------------------------------------------------------
INSERT INTO `products` (`id`, `category_id`, `subcategory_id`, `name`, `slug`, `description`, `details`, `price`, `original_price`, `stock`, `warranty_period`, `image`, `author`, `status`, `featured`, `sort_order`) VALUES
-- Electrical Items (1–6)
(1, 1, 1, 'Copper Building Wire 2.5mm² (100m Coil)', 'copper-building-wire-2-5mm-100m',
 'Flame-retardant PVC insulated single-core pure copper building wire suitable for residential and commercial power circuits.',
 'Conductor: 99.9% Electrolytic Copper\nCross Section: 2.5 mm²\nVoltage Rating: 450/750V\nLength: 100m Coil\nStandard: SLS / BS 6004 compliant',
 18500.00, 21000.00, 45, '12 months', 'assets/uploads/products/samro-prod-01.jpg', 'SAMRO.LK', 'active', 1, 1),

(2, 1, 3, '32A Double Pole MCB Circuit Breaker', '32a-double-pole-mcb-breaker',
 'High-breaking capacity miniature circuit breaker designed for overload and short-circuit protection in single-phase distribution boards.',
 'Rated Current: 32A\nPoles: 2P (Double Pole)\nCurve: C-Curve\nBreaking Capacity: 6kA\nMounting: 35mm DIN Rail',
 2950.00, 3400.00, 80, '24 months', 'assets/uploads/products/samro-prod-02.jpg', 'SAMRO.LK', 'active', 0, 2),

(3, 1, 3, '40A 30mA RCCB Earth Leakage Breaker', '40a-30ma-rccb-breaker',
 'Sensitive residual current circuit breaker providing vital shock and earth-fault protection for homes, workshops, and water pumps.',
 'Rated Current: 40A\nSensitivity: 30mA\nPoles: 2P\nRated Voltage: 230/240V AC\nTest Button: Integrated',
 7450.00, 8500.00, 38, '24 months', 'assets/uploads/products/samro-prod-03.jpg', 'SAMRO.LK', 'active', 1, 3),

(4, 1, 4, '100W IP66 Outdoor LED Floodlight', '100w-ip66-led-floodlight',
 'Weatherproof die-cast aluminum LED floodlight ideal for construction sites, yards, warehouses, farms, and compound security.',
 'Power: 100W\nLuminous Flux: 10,000 lm\nColor Temp: 6500K Daylight\nProtection: IP66 Waterproof\nInput: AC 165–265V',
 5600.00, 6800.00, 60, '18 months', 'assets/uploads/products/samro-prod-04.jpg', 'SAMRO.LK', 'active', 1, 4),

(5, 1, 2, '13A Twin Switched Socket Outlet (IP55)', '13a-twin-socket-weatherproof-ip55',
 'Heavy-duty outdoor weatherproof twin switched socket with hinged protective cover for gardens, pump rooms, and workshops.',
 'Rating: 13A / 250V AC\nGang: Twin Switched\nIngress Rating: IP55 Weatherproof\nMaterial: UV-Stabilized Polycarbonate',
 3200.00, 3750.00, 52, '12 months', 'assets/uploads/products/samro-prod-05.jpg', 'SAMRO.LK', 'active', 0, 5),

(6, 1, 4, '150W Solar Street Light with Panel & Remote', '150w-solar-street-light-panel',
 'All-in-one solar LED street light featuring dusk-to-dawn radar sensor, LiFePO4 battery, high-efficiency panel, and remote control.',
 'Power: 150W Equivalent\nBattery: LiFePO4 Long-Life\nProtection: IP65\nRuntime: 12+ Hours per charge\nIncludes: Light, Panel, Remote & Bracket',
 14900.00, 17500.00, 26, '12 months', 'assets/uploads/products/samro-prod-06.jpg', 'SAMRO.LK', 'active', 0, 6),

-- Agriculture (7–12)
(7, 2, 5, '16L Rechargeable Battery Knapsack Sprayer', '16l-battery-knapsack-sprayer',
 'Ergonomic 16-liter battery-operated agricultural sprayer with adjustable brass nozzle, dual lance options, and padded shoulder straps.',
 'Tank Capacity: 16 Liters\nBattery: 12V 8Ah Sealed Lead Acid\nWorking Pressure: 0.2–0.45 MPa\nCharge Runtime: 4–5 Hours\nIncludes: 4 Nozzles & Charger',
 13500.00, 15900.00, 34, '6 months', 'assets/uploads/products/samro-prod-07.jpg', 'SAMRO.LK', 'active', 1, 1),

(8, 2, 5, '4-Stroke Petrol Brush Cutter (35cc)', '4-stroke-petrol-brush-cutter-35cc',
 'Reliable heavy-duty brush cutter for clearing weeds, paddy bunds, plantations, and estates with low fuel consumption.',
 'Engine: 35.8cc 4-Stroke Air Cooled\nShaft: Straight Heavy-Duty Alloy\nIncludes: Nylon Trimmer Head, Metal Blade & Harness',
 44500.00, 49500.00, 14, '12 months', 'assets/uploads/products/samro-prod-08.jpg', 'SAMRO.LK', 'active', 1, 2),

(9, 2, 7, 'UV Stabilized Green Shade Net 50% (4m x 50m)', 'green-shade-net-50-4m-50m',
 'High-density knitted HDPE shade netting protecting nurseries, vegetables, orchids, and poly-tunnels from excess heat and UV rays.',
 'Shade Factor: 50%\nRoll Size: 4m × 50m (200 m²)\nMaterial: UV-Stabilized Virgin HDPE\nColor: Dark Agricultural Green',
 19800.00, 22500.00, 22, NULL, 'assets/uploads/products/samro-prod-09.jpg', 'SAMRO.LK', 'active', 0, 3),

(10, 2, 7, '200 Micron UV Greenhouse Polythene Film (6m Wide)', '200-micron-greenhouse-polythene-6m',
 'Multi-layer anti-drip UV-stabilized greenhouse cladding film engineered for tropical Sri Lankan climates and high crop yields.',
 'Thickness: 200 Micron\nWidth: 6 Meters (sold per 10m section)\nFeatures: UV-5 Stabilized, Anti-Dust, Diffused Light',
 16500.00, 18900.00, 18, NULL, 'assets/uploads/products/samro-prod-10.jpg', 'SAMRO.LK', 'active', 0, 4),

(11, 2, 6, 'Balanced NPK 20-20-20 Water Soluble Fertilizer (5kg)', 'npk-20-20-20-fertilizer-5kg',
 'Fully water-soluble balanced NPK plant nutrition ideal for fertigation, drip irrigation systems, vegetables, and flowering crops.',
 'Weight: 5 kg Foil Bag\nFormula: NPK 20-20-20 + Micronutrients\nApplication: Drip Fertigation & Foliar Spray',
 6400.00, 7200.00, 50, NULL, 'assets/uploads/products/samro-prod-11.jpg', 'SAMRO.LK', 'active', 0, 5),

(12, 2, 8, 'Heavy-Duty Agricultural Harvest Crate (50L)', 'heavy-duty-harvest-crate-50l',
 'Stackable ventilated food-grade HDPE crate designed for safe harvesting, washing, and transporting fruits and vegetables.',
 'Capacity: 50 Liters\nDimensions: 600 × 400 × 320 mm\nLoad Capacity: Up to 25 kg\nMaterial: Virgin Ventilated HDPE',
 2850.00, 3200.00, 120, NULL, 'assets/uploads/products/samro-prod-12.jpg', 'SAMRO.LK', 'active', 0, 6),

-- Irrigation Systems (13–18)
(13, 3, 9, 'Complete 100-Plant Drip Irrigation Kit', 'complete-100-plant-drip-irrigation-kit',
 'Ready-to-install gravity or pump-fed drip irrigation starter kit ideal for home gardens, greenhouses, and vegetable plots.',
 'Coverage: Up to 100 Plants\nIncludes: 16mm Mainline Pipe, 100 Pressure Drippers, Tees, Elbows, Valve & Punch Tool\nInstallation: Tool-Free',
 8900.00, 10500.00, 40, '6 months', 'assets/uploads/products/samro-prod-13.jpg', 'SAMRO.LK', 'active', 1, 1),

(14, 3, 10, 'Heavy Brass Impact Sprinkler Head (3/4" Male)', 'brass-impact-sprinkler-3-4',
 'Durable full/part-circle solid brass agricultural impact sprinkler delivering uniform long-range coverage in windy field conditions.',
 'Inlet: 3/4" BSP Male Thread\nRadius: 12–16 Meters\nOperating Pressure: 2.0–4.0 bar\nBody: Forged Brass with Stainless Spring',
 3450.00, 4100.00, 65, '12 months', 'assets/uploads/products/samro-prod-14.jpg', 'SAMRO.LK', 'active', 1, 2),

(15, 3, 12, '16mm Inline Drip Tape Roll (500m, 20cm Spacing)', '16mm-inline-drip-tape-500m',
 'High-uniformity inline flat drip tape with clog-resistant turbulent emitters spaced every 20 cm for row crops and commercial farms.',
 'Diameter: 16mm\nEmitter Spacing: 20 cm\nFlow Rate: 2.0 LPH per emitter\nRoll Length: 500 Meters',
 11200.00, 12800.00, 28, NULL, 'assets/uploads/products/samro-prod-15.jpg', 'SAMRO.LK', 'active', 0, 3),

(16, 3, 11, '2" Irrigation Disc Filter (120 Mesh)', '2-inch-irrigation-disc-filter-120-mesh',
 'High-flow Y-type disc filter protecting drip emitters, sprinklers, and valves from sand, silt, and organic debris.',
 'Connection: 2" BSP Male\nFiltration Grade: 120 Mesh (130 Micron)\nMax Flow Rate: 20 m³/h\nMax Pressure: 8 bar',
 6750.00, 7800.00, 32, '12 months', 'assets/uploads/products/samro-prod-16.jpg', 'SAMRO.LK', 'active', 0, 4),

(17, 3, 11, '1" Venturi Fertilizer Injector Assembly', '1-inch-venturi-fertilizer-injector',
 'Chemical-resistant differential pressure venturi injector for accurate liquid fertilizer and micronutrient dosing in drip lines.',
 'Size: 1" BSP Male\nSuction Capacity: 30–180 L/h\nIncludes: Suction Tube, Strainer & Control Valve',
 4800.00, 5500.00, 30, NULL, 'assets/uploads/products/samro-prod-17.jpg', 'SAMRO.LK', 'active', 0, 5),

(18, 3, 10, '360° Micro Fogger / Mist Nozzle Pack (50 pcs)', 'micro-fogger-mist-nozzle-50-pack',
 'Fine mist cooling and humidity control nozzles tailored for poly-tunnels, nurseries, mushroom houses, and seedling trays.',
 'Quantity: 50 Nozzles with Tee Connectors\nSpray Radius: 0.8–1.2m\nPressure: 1.5–3.0 bar\nFlow: 15–25 L/h',
 3900.00, 4600.00, 55, NULL, 'assets/uploads/products/samro-prod-18.jpg', 'SAMRO.LK', 'active', 0, 6),

-- Water Supply (19–24)
(19, 4, 13, '1 HP Centrifugal Surface Water Pump', '1hp-centrifugal-water-pump',
 'High-efficiency copper-winding 1 HP surface water pump engineered for domestic overhead tank filling, gardens, and small farms.',
 'Power: 1 HP (0.75 kW), 230V\nMax Head: 34m\nMax Flow: 95 L/min\nPort Size: 1" × 1"\nImpeller: Brass',
 28500.00, 32900.00, 20, '12 months', 'assets/uploads/products/samro-prod-19.jpg', 'SAMRO.LK', 'active', 1, 1),

(20, 4, 13, '1.5 HP Deep Well Submersible Pump (4")', '1-5hp-submersible-water-pump-4in',
 'Stainless steel multi-stage submersible borehole pump with thermal protection and control box for high-head water extraction.',
 'Power: 1.5 HP (1.1 kW), 230V\nDiameter: 4 Inch (98mm)\nMax Head: 68m\nBody: SS 304 Stainless Steel',
 56500.00, 64000.00, 10, '12 months', 'assets/uploads/products/samro-prod-20.jpg', 'SAMRO.LK', 'active', 1, 2),

(21, 4, 14, '32mm HDPE PE100 Pressure Pipe (100m Roll, PN10)', '32mm-hdpe-pe100-pipe-100m-pn10',
 'Flexible UV-resistant PE100 HDPE pipe coil ideal for agricultural mainlines, underground water distribution, and estate supply.',
 'Outer Diameter: 32mm (1")\nPressure Rating: PN10 (10 bar)\nLength: 100m Coil\nMaterial: Virgin PE100 HDPE',
 17900.00, 20500.00, 25, NULL, 'assets/uploads/products/samro-prod-21.jpg', 'SAMRO.LK', 'active', 0, 3),

(22, 4, 15, '1000L Triple-Layer UV Water Storage Tank', '1000l-triple-layer-water-tank',
 'Food-grade triple-layer polyethylene overhead water tank with algae-blocking black middle layer and insulated lid.',
 'Capacity: 1000 Liters\nLayers: 3-Layer UV & Algae Guard\nMaterial: Food-Grade LLDPE\nIncludes: Threaded Cover',
 29500.00, 33500.00, 16, '5 years', 'assets/uploads/products/samro-prod-22.jpg', 'SAMRO.LK', 'active', 0, 4),

(23, 4, 16, 'Automatic Electronic Pump Pressure Controller', 'automatic-pump-pressure-controller',
 'Smart digital/electronic pressure switch replacing traditional pressure tanks — includes dry-run protection and built-in check valve.',
 'Voltage: 220–240V AC\nMax Current: 10A (up to 1.5 HP)\nPort Size: 1" Male\nProtection: IP65 + Dry-Run Cutout',
 7900.00, 9200.00, 42, '12 months', 'assets/uploads/products/samro-prod-23.jpg', 'SAMRO.LK', 'active', 0, 5),

(24, 4, 14, '1" Pressure uPVC Pipe (Class 1000, 4m Length)', '1-inch-upvc-pressure-pipe-4m',
 'High-strength rigid uPVC pressure pipe for domestic plumbing, house water supply lines, and irrigation sub-mains.',
 'Size: 1 Inch (32mm Nominal)\nPressure Class: 1000 (PN11)\nLength: 4 Meters\nStandard: SLS 147 Compliant',
 1650.00, 1900.00, 150, NULL, 'assets/uploads/products/samro-prod-24.jpg', 'SAMRO.LK', 'active', 0, 6),

-- Building & House Construction (25–30)
(25, 5, 18, '850W Heavy-Duty 4" Angle Grinder', '850w-4-inch-angle-grinder',
 'Compact industrial angle grinder with high-power copper motor, spindle lock, metal gear housing, and ergonomic side handle.',
 'Power: 850W\nDisc Diameter: 100mm (4")\nNo-Load Speed: 11,500 RPM\nIncludes: Guard, Handle & Spanner',
 12900.00, 14900.00, 28, '12 months', 'assets/uploads/products/samro-prod-25.jpg', 'SAMRO.LK', 'active', 1, 1),

(26, 5, 18, '1050W SDS-Plus Rotary Hammer Drill', '1050w-sds-plus-rotary-hammer-drill',
 '3-mode rotary hammer (drill, hammer drill, chisel) built for reinforced concrete, masonry walls, and house construction.',
 'Power: 1050W\nImpact Energy: 3.5 J\nMax Concrete Bit: 26mm\nIncludes: Carry Case, 3 Bits & 2 Chisels',
 24500.00, 28500.00, 18, '12 months', 'assets/uploads/products/samro-prod-26.jpg', 'SAMRO.LK', 'active', 1, 2),

(27, 5, 20, 'Elastomeric Roof Waterproofing Sealer (20L)', 'roof-waterproofing-sealer-20l',
 'Flexible UV-resistant liquid waterproofing membrane preventing leaks on concrete slabs, gutters, parapets, and flat roofs.',
 'Pack Size: 20 Liters Bucket\nCoverage: ~1.5–2.0 m² per Liter (2 coats)\nFinish: Flexible Matte Elastomeric Membrane',
 26900.00, 31000.00, 15, NULL, 'assets/uploads/products/samro-prod-27.jpg', 'SAMRO.LK', 'active', 0, 3),

(28, 5, 20, 'Exterior Weather-Shield Emulsion Paint (10L)', 'exterior-weather-shield-paint-10l',
 'Anti-fungal, dirt-resistant acrylic exterior emulsion formulated for tropical monsoon rain and strong coastal sunlight.',
 'Pack Size: 10 Liters\nCoverage: 110–130 sq.ft per Liter\nFinish: Low-Sheen Exterior Matt\nBase: White / Tintable',
 18900.00, 21500.00, 24, NULL, 'assets/uploads/products/samro-prod-28.jpg', 'SAMRO.LK', 'active', 0, 4),

(29, 5, 17, 'Stainless Steel 304 Single Bowl Kitchen Sink', 'ss-304-single-bowl-kitchen-sink',
 'Brushed 304-grade stainless steel kitchen sink with sound-dampening undercoating and complete waste trap strainer assembly.',
 'Material: SS 304 (1.0mm Gauge)\nSize: 680 × 450 × 210 mm\nIncludes: Basket Waste, Overflow & Pipe Set',
 22500.00, 26000.00, 12, '24 months', 'assets/uploads/products/samro-prod-29.jpg', 'SAMRO.LK', 'active', 0, 5),

(30, 5, 19, 'Stainless Steel Expansion Anchor Bolts M10 (Box of 50)', 'ss-expansion-anchor-bolts-m10-50',
 'Heavy-duty wedge expansion anchor bolts for structural steel brackets, railings, machinery bases, and concrete fixing.',
 'Thread Size: M10 × 100mm\nMaterial: 304 Stainless Steel\nQuantity: 50 Pieces per Box',
 7200.00, 8400.00, 40, NULL, 'assets/uploads/products/samro-prod-30.jpg', 'SAMRO.LK', 'active', 0, 6),

-- Machinery Supplies (31–36)
(31, 6, 21, 'Heavy-Duty Pillow Block Bearing Unit UCP206', 'pillow-block-bearing-ucp206',
 'Self-aligning cast iron pillow block bearing assembly with grease nipple and double-lip seal for conveyors and farm machinery.',
 'Bore Diameter: 30mm\nHousing: Solid Cast Iron P206\nSeal: Double-Lip Rubber Contact Seal\nRelubricatable: Yes',
 3650.00, 4200.00, 48, NULL, 'assets/uploads/products/samro-prod-31.jpg', 'SAMRO.LK', 'active', 1, 1),

(32, 6, 21, 'Industrial Wrapped V-Belt B-68', 'industrial-v-belt-b68',
 'Oil- and heat-resistant polyester-cord rubber V-belt engineered for water pumps, concrete mixers, mills, and generators.',
 'Section: B-Type (17 × 11 mm)\nLength: B-68 (1727mm Inner)\nFeatures: Anti-Static, Heat & Oil Resistant',
 1850.00, 2200.00, 75, NULL, 'assets/uploads/products/samro-prod-32.jpg', 'SAMRO.LK', 'active', 0, 2),

(33, 6, 22, '2-Wire Braided Hydraulic Hose Assembly (1/2" × 2m)', 'hydraulic-hose-assembly-1-2-2m',
 'High-pressure R2AT double steel-wire braided hydraulic hose crimped with BSP swivel female fittings for loaders and excavators.',
 'Inner Diameter: 1/2 Inch\nLength: 2 Meters\nWorking Pressure: 275 bar (4000 PSI)\nStandard: EN 853 2SN / R2AT',
 8950.00, 10200.00, 30, NULL, 'assets/uploads/products/samro-prod-33.jpg', 'SAMRO.LK', 'active', 1, 3),

(34, 6, 23, 'ISO VG 68 Industrial Hydraulic Oil (20L)', 'iso-vg-68-hydraulic-oil-20l',
 'Premium anti-wear mineral hydraulic fluid offering superior thermal stability, rust protection, and foam control.',
 'Viscosity Grade: ISO VG 68\nVolume: 20 Liter Pail\nSuitable For: Excavators, Presses, Tippers & Industrial Systems',
 21800.00, 24900.00, 20, NULL, 'assets/uploads/products/samro-prod-34.jpg', 'SAMRO.LK', 'active', 0, 4),

(35, 6, 24, 'Industrial Safety Hard Hat with Ratchet Suspension', 'industrial-safety-hard-hat-ratchet',
 'ABS ventilated construction safety helmet with 6-point ratchet harness and chin strap for road and building project sites.',
 'Shell: High-Impact ABS\nSuspension: 6-Point Ratchet Adjust\nColor: High-Visibility Construction Yellow\nStandard: EN 397 Compliant',
 1650.00, 2100.00, 95, NULL, 'assets/uploads/products/samro-prod-35.jpg', 'SAMRO.LK', 'active', 0, 5),

(36, 6, 24, 'Steel-Toe Leather Work Safety Boots (Sizes 40–45)', 'steel-toe-safety-boots-leather',
 'Slip- and oil-resistant dual-density PU sole safety boots with 200J steel toe cap and puncture-resistant midsole.',
 'Toe Cap: 200J Steel\nOutsole: Oil & Acid Resistant PU\nUpper: Genuine Split Cow Leather\nSizes: EU 40 to 45',
 9800.00, 11500.00, 36, '6 months', 'assets/uploads/products/samro-prod-36.jpg', 'SAMRO.LK', 'active', 0, 6)
ON DUPLICATE KEY UPDATE
    `category_id` = VALUES(`category_id`),
    `subcategory_id` = VALUES(`subcategory_id`),
    `name` = VALUES(`name`),
    `slug` = VALUES(`slug`),
    `description` = VALUES(`description`),
    `details` = VALUES(`details`),
    `price` = VALUES(`price`),
    `original_price` = VALUES(`original_price`),
    `stock` = VALUES(`stock`),
    `warranty_period` = VALUES(`warranty_period`),
    `image` = VALUES(`image`),
    `author` = VALUES(`author`),
    `status` = VALUES(`status`),
    `featured` = VALUES(`featured`),
    `sort_order` = VALUES(`sort_order`);

-- -------------------------------------------------------
-- 4. WEEKLY / MEGA DEALS (4 Featured Promotions)
-- -------------------------------------------------------
INSERT INTO `mega_deals` (`product_id`, `deal_price`, `original_price`, `start_date`, `end_date`, `status`) VALUES
(1, 16900.00, 21000.00, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'active'),
(7, 11900.00, 15900.00, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'active'),
(13, 7450.00, 10500.00, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'active'),
(25, 11400.00, 14900.00, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'active')
ON DUPLICATE KEY UPDATE
    `deal_price` = VALUES(`deal_price`),
    `original_price` = VALUES(`original_price`),
    `start_date` = VALUES(`start_date`),
    `end_date` = VALUES(`end_date`),
    `status` = VALUES(`status`);

SET FOREIGN_KEY_CHECKS = 1;
