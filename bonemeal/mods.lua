
-- Recipe to craft bones from animalmaterials into bonemeal

if core.get_modpath("animalmaterials") then

	core.register_craft({
		output = "bonemeal:bonemeal 2", recipe = {{"animalmaterials:bone"}}
	})
end

-- Convert bonified bone_meal and fertilizer

if core.get_modpath("bonified") then

	core.register_craft({
		output = "bonemeal:bonemeal 2",
		recipe = {{"bonified:bone_meal", "bonified:bone_meal"}}
	})

	core.register_craft({
		output = "bonemeal:fertiliser 2",
		recipe = {{"bonified:fertilizer", "bonified:fertilizer"}}
	})
end

-- Add all flowers from other mods to table (with a few exceptions)

local flowers = {}

for node, def in pairs(core.registered_nodes) do

	if def.groups and def.groups.flower
	and not node:find("waterlily", 1, true)
	and not node:find("seaweed", 1, true)
	and not node:find("xdecor:potted_", 1, true)
	and not node:find("df_farming:", 1, true)
	and not node:find("xnether:", 1, true) then
		flowers[#flowers + 1] = node
	end
end

bonemeal.flowers = flowers -- add to global

-- Default additions

if core.get_modpath("default") then

	-- saplings

	local function pine_grow(pos)

		if core.find_node_near(pos, 1,
			{"default:snow", "default:snowblock", "default:dirt_with_snow"}) then

			default.grow_new_snowy_pine_tree(pos)
		else
			default.grow_new_pine_tree(pos)
		end
	end

	local function cactus_grow(pos)
		default.grow_cactus(pos, core.get_node(pos))
	end

	local function papyrus_grow(pos)
		default.grow_papyrus(pos, core.get_node(pos))
	end

	bonemeal:add_sapling({
		{"default:sapling", default.grow_new_apple_tree, "soil"},
		{"default:junglesapling", default.grow_new_jungle_tree, "soil"},
		{"default:emergent_jungle_sapling", default.grow_new_emergent_jungle_tree, "soil"},
		{"default:acacia_sapling", default.grow_new_acacia_tree, "soil"},
		{"default:aspen_sapling", default.grow_new_aspen_tree, "soil"},
		{"default:pine_sapling", pine_grow, "soil"},
		{"default:bush_sapling", default.grow_bush, "soil"},
		{"default:acacia_bush_sapling", default.grow_acacia_bush, "soil"},
		{"default:large_cactus_seedling", default.grow_large_cactus, "sand"},
		{"default:blueberry_bush_sapling", default.grow_blueberry_bush, "soil"},
		{"default:pine_bush_sapling", default.grow_pine_bush, "soil"},
		{"default:cactus", cactus_grow, "sand"},
		{"default:papyrus", papyrus_grow, "soil"}
	})

	-- decoration

	local green_grass = {
		"default:grass_2", "default:grass_3", "default:grass_4",
		"default:grass_5", "", ""
	}

	local dry_grass = {
		"default:dry_grass_2", "default:dry_grass_3", "default:dry_grass_4",
		"default:dry_grass_5", "", ""
	}

	bonemeal:add_deco({
		{"default:dirt", green_grass, flowers},
		{"default:dirt_with_grass", green_grass, flowers},
		{"default:dry_dirt", dry_grass, {}},
		{"default:dry_dirt_with_dry_grass", dry_grass, {}},
		{"default:dirt_with_dry_grass", dry_grass, flowers},
		{"default:sand", {}, {"default:dry_shrub", "", "", "", "default:marram_grass_1"} },
		{"default:desert_sand", {}, {"default:dry_shrub", "", "", ""} },
		{"default:silver_sand", {}, {"default:dry_shrub", "", "", ""} },
		{"default:dirt_with_rainforest_litter", {}, {"default:junglegrass", "", "", ""} },
		{"default:dirt_with_coniferous_litter", {}, {"default:fern_1", "default:fern_2",
			"default:fern_3", "", "", ""}}
	})
end

-- Default farming crops

if core.get_modpath("farming") then

	bonemeal:add_crop({
		{"farming:cotton_", 8, "farming:seed_cotton"},
		{"farming:wheat_", 8, "farming:seed_wheat"}
	})
end

-- Add dye recipes

local dye_mod = core.get_modpath("mcl_dyes") and "mcl_dyes:"
		or core.get_modpath("dye") and "dye:"

if dye_mod then

	local bonemeal_dyes = {bonemeal = "white", fertiliser = "green", mulch = "brown"}

	for mat, dye in pairs(bonemeal_dyes) do

		core.register_craft({
			output = dye_mod .. dye .. " 4",
			recipe = {
				{"bonemeal:" .. mat}
			}
		})
	end
end
