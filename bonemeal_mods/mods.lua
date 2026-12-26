
-- Helper

local function has(name)
	return core.get_modpath(name) and true
end

-- Grab flower list from global

local flowers = bonemeal.flowers

-- Farming redo crops

if has("farming") and farming and farming.mod == "redo" then

	bonemeal:add_crop({
		{"farming:tomato_", 8},
		{"farming:corn_", 8},
		{"farming:melon_", 8},
		{"farming:pumpkin_", 8},
		{"farming:beanpole_", 5},
		{"farming:blueberry_", 4},
		{"farming:raspberry_", 4},
		{"farming:carrot_", 8},
		{"farming:cocoa_", 4},
		{"farming:coffee_", 5},
		{"farming:cucumber_", 4},
		{"farming:potato_", 4},
		{"farming:grapes_", 8},
		{"farming:rhubarb_", 4},
		{"farming:barley_", 8, "farming:seed_barley"},
		{"farming:hemp_", 8, "farming:seed_hemp"},
		{"farming:chili_", 8},
		{"farming:garlic_", 5},
		{"farming:onion_", 5},
		{"farming:pepper_", 7},
		{"farming:pineapple_", 8},
		{"farming:pea_", 5},
		{"farming:beetroot_", 5},
		{"farming:rye_", 8, "farming:seed_rye"},
		{"farming:oat_", 8, "farming:seed_oat"},
		{"farming:rice_", 8, "farming:seed_rice"},
		{"farming:mint_", 4, "farming:seed_mint"},
		{"farming:cabbage_", 6},
		{"farming:lettuce_", 5},
		{"farming:blackberry_", 4},
		{"farming:vanilla_", 8},
		{"farming:soy_", 7},
		{"farming:artichoke_", 5},
		{"farming:parsley_", 3},
		{"farming:sunflower_", 8, "farming:seed_sunflower"},
		{"farming:asparagus_", 5},
		{"farming:eggplant_", 4},
		{"farming:spinach_", 4},
		{"farming:ginger_", 4},
		{"ethereal:strawberry_", 8}
	})

	bonemeal:add_sapling({
		{"farming:kiwi_sapling", farming.grow_kiwi_vine, "soil"}
	})
end

-- Ethereal crops, saplings and grass

if has("ethereal") then

	bonemeal:add_crop({
		{"ethereal:strawberry_", 8},
		{"ethereal:onion_", 5}
	})

	bonemeal:add_sapling({
		{"ethereal:palm_sapling", ethereal.grow_palm_tree, "soil"},
		{"ethereal:palm_sapling", ethereal.grow_palm_tree, "sand"},
		{"ethereal:yellow_tree_sapling", ethereal.grow_yellow_tree, "soil"},
		{"ethereal:big_tree_sapling", ethereal.grow_big_tree, "soil"},
		{"ethereal:banana_tree_sapling", ethereal.grow_banana_tree, "soil"},
		{"ethereal:frost_tree_sapling", ethereal.grow_frost_tree, "soil"},
		{"ethereal:mushroom_sapling", ethereal.grow_mushroom_tree, "soil"},
		{"ethereal:mushroom_brown_sapling", ethereal.grow_mushroom_brown_tree, "soil"},
		{"ethereal:willow_sapling", ethereal.grow_willow_tree, "soil"},
		{"ethereal:redwood_sapling", ethereal.grow_redwood_tree, "soil"},
		{"ethereal:giant_redwood_sapling", ethereal.grow_giant_redwood_tree, "soil"},
		{"ethereal:orange_tree_sapling", ethereal.grow_orange_tree, "soil"},
		{"ethereal:bamboo_sprout", ethereal.grow_bamboo_tree, "soil"},
		{"ethereal:birch_sapling", ethereal.grow_birch_tree, "soil"},
		{"ethereal:sakura_sapling", ethereal.grow_sakura_tree, "soil"},
		{"ethereal:lemon_tree_sapling", ethereal.grow_lemon_tree, "soil"},
		{"ethereal:olive_tree_sapling", ethereal.grow_olive_tree, "soil"},
		{"ethereal:basandra_bush_sapling", ethereal.grow_basandra_bush, "soil"},
		{"ethereal:mangrove_sapling", ethereal.grow_mangrove_tree, "soil"},
		{"ethereal:poplar_sapling", ethereal.grow_poplar_tree, "soil"}
	})

	local grass = {"default:grass_3", "default:grass_4", "default:grass_5", ""}

	bonemeal:add_deco({
		{"ethereal:crystal_dirt", {}, {"ethereal:crystalgrass"}},
		{"ethereal:fiery_dirt", {}, {"ethereal:dry_shrub"}},
		{"ethereal:prairie_dirt", grass, {"flowers:rose", "bakedclay:thistle",
			"flowers:dandelion_yellow", "flowers:viola", "ethereal:strawberry_7"}},
		{"ethereal:gray_dirt", {"ethereal:snowygrass", "", ""},
			{"", "", "", "flowers:chrysanthemum_green", "flowers:dandelion_white"}},
		{"ethereal:cold_dirt", {"default:grass_4", "default:fern_1", "default:fern_2",
			"default:fern_3", ""}, {"flowers:viola", "bakedclay:delphinium", "", ""}},
		{"ethereal:mushroom_dirt", {}, {"flowers:mushroom_red", "flowers:mushroom_brown",
			"ethereal:spore_grass", "ethereal:spore_grass", "", "", ""}},
		{"ethereal:jungle_dirt", {"default:junglegrass", "", "", ""},
			{"flowers:geranium", "", ""}},
		{"ethereal:grove_dirt", grass, {"ethereal:fern", "", "flowers:tulip",
			"flowers:geranium"}},
		{"ethereal:bamboo_dirt", grass, {"ethereal:lilac", "flowers:geranium", "", ""}},
		{"ethereal:mud", {"default:fern_1", "default:fern_2", "default:fern_3", "", "",
			"default:grass_5", "default:junglegrass", "bakedclay:mannagrass"},
			{"", "", "flowers:geranium"}},
		{"ethereal:tawny_dirt", {"ethereal:tawny_grass", "", ""}, {"ethereal:shrub_red",
			"flowers:viola", "flowers:dandelion_yellow"}},
		{"ethereal:magical_dirt", {"ethereal:magical_grass", "", "", ""}, flowers}
	})
end

-- Moretrees saplings

if has("moretrees") then

	local function fir_grow(pos) -- Special Fir sapling check for snow

		if core.find_node_near(pos, 1,
			{"default:snow", "default:snowblock", "default:dirt_with_snow"}) then

			moretrees.grow_fir_snow(pos)
		else
			moretrees.grow_fir(pos)
		end
	end

	bonemeal:add_sapling({
		{"moretrees:beech_sapling", moretrees.spawn_beech_object, "soil"},
		{"moretrees:apple_tree_sapling", moretrees.spawn_apple_tree_object, "soil"},
		{"moretrees:oak_sapling", moretrees.spawn_oak_object, "soil"},
		{"moretrees:sequoia_sapling", moretrees.spawn_sequoia_object, "soil"},
		{"moretrees:birch_sapling", moretrees.grow_birch, "soil"},
		{"moretrees:palm_sapling", moretrees.spawn_palm_object, "soil"},
		{"moretrees:palm_sapling", moretrees.spawn_palm_object, "sand"},
		{"moretrees:date_palm_sapling", moretrees.spawn_date_palm_object, "soil"},
		{"moretrees:date_palm_sapling", moretrees.spawn_date_palm_object, "sand"},
		{"moretrees:spruce_sapling", moretrees.grow_spruce, "soil"},
		{"moretrees:cedar_sapling", moretrees.spawn_cedar_object, "soil"},
		{"moretrees:poplar_sapling", moretrees.spawn_poplar_object, "soil"},
		{"moretrees:poplar_small_sapling", moretrees.spawn_poplar_small_object, "soil"},
		{"moretrees:willow_sapling", moretrees.spawn_willow_object, "soil"},
		{"moretrees:rubber_tree_sapling", moretrees.spawn_rubber_tree_object, "soil"},
		{"moretrees:fir_sapling", fir_grow, "soil"}
	})
end

-- Technic rubber tree

if has("technic_worldgen") then

	bonemeal:add_sapling({
		{"moretrees:rubber_tree_sapling", technic.rubber_tree_model, "soil"}
	})
end

-- Caverealms mushroom

if has("caverealms") then

	local fil = core.get_modpath("caverealms") .. "/schematics/shroom.mts"
	local add_shroom = function(pos)

		core.swap_node(pos, {name = "air"})

		core.place_schematic(
			{x = pos.x - 5, y = pos.y, z = pos.z - 5}, fil, 0, nil, false)
	end

	bonemeal:add_sapling({
		{"caverealms:mushroom_sapling", add_shroom, "soil"}
	})
end

-- Y-position helper

local function y_func(grow_func)
	return function(pos) grow_func({x = pos.x, y = pos.y - 1, z = pos.z}) end
end

-- Ferns

if core.get_modpath("ferns") then

	bonemeal:add_sapling({
		{"ferns:sapling_giant_tree_fern",
				y_func(abstract_ferns.grow_giant_tree_fern), "soil"},
		{"ferns:sapling_giant_tree_fern",
				y_func(abstract_ferns.grow_giant_tree_fern), "sand"},
		{"ferns:sapling_tree_fern",
				y_func(abstract_ferns.grow_tree_fern), "soil"}
	})
end

-- Dryplants sapling

if has("dryplants") then

	bonemeal:add_sapling({
		{"dryplants:reedmace_sapling", y_func(abstract_dryplants.grow_reedmace), "soil"}
	})
end

-- DF Trees

if has("df_trees") then

	local function spore_tree_fix(pos)
		core.remove_node(pos) ; df_trees.spawn_spore_tree(pos)
	end

	local function fungiwood_fix(pos)
		core.remove_node(pos) ; df_trees.spawn_fungiwood(pos)
	end

	local function tunnel_fix(pos)
		core.remove_node(pos) ; df_trees.spawn_tunnel_tube(pos)
	end

	local function black_cap_fix(pos)
		core.remove_node(pos) ; df_trees.spawn_black_cap(pos)
	end

	local function goblin_cap_fix(pos)
		core.remove_node(pos) ; df_trees.spawn_goblin_cap(pos)
	end

	local function tower_cap_fix(pos)
		core.remove_node(pos) ; df_trees.spawn_tower_cap(pos)
	end

	local function nether_cap_fix(pos)
		core.remove_node(pos) ; df_trees.spawn_nether_cap(pos)
	end

	local function blood_fix(pos)
		df_trees.grow_blood_thorn(pos, core.get_node(pos))
	end

	bonemeal:add_sapling({
		{"df_trees:black_cap_sapling", black_cap_fix, "soil", true},
		{"df_trees:fungiwood_sapling", fungiwood_fix, "soil", true},
		{"df_trees:goblin_cap_sapling", goblin_cap_fix, "soil", true},
		{"df_trees:spore_tree_sapling", spore_tree_fix, "soil", true},
		{"df_trees:tower_cap_sapling", tower_cap_fix, "soil", true},
		{"df_trees:tunnel_tube_sapling", tunnel_fix, "soil", true},
		{"df_trees:nether_cap_sapling", nether_cap_fix, "group:nether_cap", true},
		{"df_trees:nether_cap_sapling", nether_cap_fix, "group:cools_lava", true},
		{"df_trees:blood_thorn", blood_fix, "sand", true}
	})
end

-- DF Farming

if has("df_farming") then

	bonemeal:add_crop({
		{"df_farming:cave_wheat_", 8, "df_farming:cave_wheat_seed", true},
		{"df_farming:dimple_cup_", 4, "df_farming:dimple_cup_seed", true},
		{"df_farming:pig_tail_", 8, "df_farming:pig_tail_seed", true},
		{"df_farming:plump_helmet_", 4, "df_farming:plump_helmet_spawn", true},
		{"df_farming:quarry_bush_", 5, "df_farming:quarry_bush_seed", true},
		{"df_farming:sweet_pod_", 6, "df_farming:sweet_pod_seed", true}
	})
end

-- DF Primordial Items

if has("df_primordial_items") then

	local function mush_fix(pos)

		core.set_node(pos, {name = "air"})

		mapgen_helper.place_schematic(pos,
			df_primordial_items.get_primordial_mushroom(), (math.random(4) - 1) * 90)
	end

	local function fern_fix(pos)

		core.set_node(pos, {name = "air"})

		local rotations = {0, 90, 180, 270}

		mapgen_helper.place_schematic(pos,
			df_primordial_items.get_fern_schematic(), rotations[math.random(#rotations)])
	end

	bonemeal:add_sapling({
		{"df_primordial_items:jungle_mushroom_sapling",
				df_primordial_items.spawn_jungle_mushroom, "soil", true},
		{"df_primordial_items:jungletree_sapling",
				df_primordial_items.spawn_jungle_tree, "soil", true},
		{"df_primordial_items:mush_sapling", mush_fix, "soil", true},
		{"df_primordial_items:fern_sapling", fern_fix, "soil", true},
	})

	local jgrass = {
		"df_primordial_items:jungle_grass_1",
		"df_primordial_items:jungle_grass_2",
		"df_primordial_items:jungle_grass_3",
		"df_primordial_items:fern_1",
		"df_primordial_items:fern_2",
		"", "", "", ""
	}

	local jdeco = {
		"df_primordial_items:jungle_mushroom_1",
		"df_primordial_items:jungle_mushroom_2",
		"df_primordial_items:glow_plant_1",
		"df_primordial_items:glow_plant_2",
		"df_primordial_items:glow_plant_3",
		"", "", ""
	}

	bonemeal:add_deco({
		{"df_primordial_items:dirt_with_jungle_grass", jgrass, jdeco}
	})

	local fgrass = {
		"df_primordial_items:fungal_grass_1",
		"df_primordial_items:fungal_grass_2",
		"", "", "", ""
	}

	local fdeco = {
		"df_primordial_items:glow_orb_stalks",
		"df_primordial_items:glow_pods",
		"", "", ""
	}

	bonemeal:add_deco({
		{"df_primordial_items:dirt_with_mycelium", fgrass, fdeco}
	})
end

-- Everness saplings

if has("everness") then

	bonemeal:add_sapling({
		{"everness:baobab_sapling", Everness.grow_baobab_tree, "soil"},
		{"everness:coral_tree_bioluminescent_sapling",
				Everness.coral_tree_bioluminescent, "soil"},
		{"everness:coral_tree_sapling", Everness.grow_coral_tree, "soil"},
		{"everness:crystal_bush_sapling", Everness.grow_crystal_bush, "soil"},
		{"everness:crystal_tree_large_sapling", Everness.grow_crystal_large_tree, "soil"},
		{"everness:crystal_tree_sapling", Everness.grow_crystal_tree, "soil"},
		{"everness:cursed_bush_sapling", Everness.grow_cursed_bush, "soil"},
		{"everness:cursed_dream_tree_sapling", Everness.grow_cursed_dream_tree, "soil"},
		{"everness:dry_tree_sapling", Everness.grow_dry_tree, "soil"},
		{"everness:lava_tree_sapling", Everness.grow_lava_tree, "soil"},
		{"everness:mese_tree_sapling", Everness.grow_mese_tree, "soil"},
		{"everness:palm_tree_sapling", Everness.grow_palm_tree, "soil"},
		{"everness:sequoia_tree_sapling", Everness.grow_sequoia_tree, "soil"},
		{"everness:willow_tree_sapling", Everness.grow_willow_tree, "soil"}
	})
end

-- Bushes Classic fruit

if has("bushes_classic") then

	local function grow_bush(pos)

		local meta = core.get_meta(pos)
		local bush_name = meta and meta:get_string("bush_type")

		if not bush_name or bush_name == "" then bush_name = "blueberry" end

		core.swap_node(pos, {name = "bushes:" .. bush_name .. "_bush"})
	end

	bonemeal:add_sapling({ {"bushes:fruitless_bush", grow_bush, "soil"} })
end

-- Reduce nodetimer helper

local function reduce_timer(pos)
	core.get_node_timer(pos):start(1) -- reduce timer to 1 second for quick grow
end

-- nether (custom function for xnether trees for both separate mod and xanadu)

if has("nether") then

	bonemeal:add_sapling({
		{"xnether:purple_sapling", reduce_timer, "nether:rack", true},
		{"xnether:blue_sapling", reduce_timer, "nether:rack_deep", true}
	})
end

-- Natural biomes

if has("naturalbiomes") then

	bonemeal:add_sapling({
		{"naturalbiomes:alder_sapling", reduce_timer, "soil"},
		{"naturalbiomes:palm_sapling", reduce_timer, "soil"},
		{"naturalbiomes:pine_sapling", reduce_timer, "soil"},
		{"naturalbiomes:birch_sapling", reduce_timer, "soil"},
		{"naturalbiomes:olive_sapling", reduce_timer, "soil"},
		{"naturalbiomes:acacia_sapling", reduce_timer, "soil"},
		{"naturalbiomes:bamboo_sapling", reduce_timer, "soil"},
		{"naturalbiomes:banana_sapling", reduce_timer, "soil"},
		{"naturalbiomes:willow_sapling", reduce_timer, "soil"},
		{"naturalbiomes:junpier_sapling", reduce_timer, "soil"},
		{"naturalbiomes:outback_sapling", reduce_timer, "soil"},
		{"naturalbiomes:alppine1_sapling", reduce_timer, "soil"},
		{"naturalbiomes:alppine2_sapling", reduce_timer, "soil"},
		{"naturalbiomes:med_bush_sapling", reduce_timer, "soil"},
		{"naturalbiomes:beach_bush_sapling", reduce_timer, "sand"},
		{"naturalbiomes:outback_buch_sapling", reduce_timer, "soil"},
		{"naturalbiomes:alpine_cowberry_sapling", reduce_timer, "soil"},
		{"naturalbiomes:bushland_hazelnutbush_sapling", reduce_timer, "soil"},
		{"naturalbiomes:bushland_wildrosebush_sapling", reduce_timer, "soil"},
		{"naturalbiomes:bushland_blackberrybush_sapling", reduce_timer, "soil"}
	})
end

-- X Farming trees

if has("x_farming") then

	bonemeal:add_crop({
		{"x_farming:melon_", 8, "x_farming:seed_melon"},
		{"x_farming:pumpkin_", 8, "x_farming:seed_pumpkin"}
	})

	bonemeal:add_sapling({
		{"x_farming:christmas_tree_sapling", x_farming.grow_christmas_tree, "soil"},
		{"x_farming:kiwi_sapling", x_farming.grow_kiwi_tree, "soil"},
		{"x_farming:large_cactus_with_fruit_seedling", x_farming.grow_large_cactus, "sand"},
		{"x_farming:jungle_with_cocoa_sapling", x_farming.grow_jungle_tree, "soil"},
		{"x_farming:pine_nut_sapling", x_farming.grow_pine_nut_tree, "soil"},
	})
end
