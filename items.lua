
-- Translation

local S = core.get_translator "bonemeal"

-- MineClonia / VoxeLibre check

local mcl = core.get_modpath("mcl_core")

-- Add to global

bonemeal.item_list = {
	bucket_water = mcl and "mcl_buckets:bucket_water" or "bucket:bucket_water",
	bucket_empty = mcl and "mcl_buckets:bucket_empty" or "bucket:bucket_empty",
	dirt = mcl and "mcl_core:dirt" or "default:dirt",
	torch = mcl and "mcl_torches:torch" or "default:torch",
	coral = mcl and "mcl_ocean:dead_horn_coral_block" or "default:coral_skeleton"
}

local a = bonemeal.item_list

-- Bone

core.register_craftitem("bonemeal:bone", {
	description = S("Bone"),
	inventory_image = "bonemeal_bone.png",
	groups = {bone = 1}
})

-- Gelatin powder

core.register_craftitem("bonemeal:gelatin_powder", {
	description = S("Gelatin Powder"),
	inventory_image = "bonemeal_gelatin_powder.png",
	groups = {food_gelatin = 1, flammable = 2}
})

core.register_craft({
	output = "bonemeal:gelatin_powder 4",
	recipe = {
		{"group:bone", "group:bone", "group:bone"},
		{a.bucket_water, a.bucket_water, a.bucket_water},
		{a.bucket_water, a.torch, a.bucket_water}
	},
	replacements = {
		{a.bucket_water, a.bucket_empty .. " 5"}
	}
})

-- bonemeal (from bone)

core.register_craft({
	type = "cooking",
	output = "bonemeal:bonemeal 2",
	recipe = "group:bone",
	cooktime = 4
})

-- bonemeal (from player bones)

if core.settings:get_bool("bonemeal.disable_deathbones_recipe") ~= true then

	core.register_craft({
		output = "bonemeal:bone 2",
		recipe = {{"bones:bones"}}
	})
end

-- bonemeal (from coral skeleton)

core.register_craft({
	output = "bonemeal:bonemeal 2",
	recipe = {{a.coral}}
})

-- mulch

core.register_craft({
	output = "bonemeal:mulch 4",
	recipe = {
		{"group:tree", "group:leaves", "group:leaves"},
		{"group:leaves", "group:leaves", "group:leaves"},
		{"group:leaves", "group:leaves", "group:leaves"}
	}
})

core.register_craft({
	output = "bonemeal:mulch",
	recipe = {
		{"group:seed", "group:seed", "group:seed"},
		{"group:seed", "group:seed", "group:seed"},
		{"group:seed", "group:seed", "group:seed"}
	}
})

core.register_craft({
	type = "fuel",
	recipe = "bonemeal:mulch",
	burntime = 3
})

-- fertiliser

core.register_craft({
	output = "bonemeal:fertiliser 2",
	recipe = {{"bonemeal:bonemeal", "bonemeal:mulch"}}
})

-- add bones to dirt node drops

if core.registered_items[a.dirt] then

	core.override_item(a.dirt, {
		drop = {
			max_items = 1,
			items = {
				{items = {"bonemeal:bone"}, rarity = 40},
				{items = {a.dirt}}
			}
		}
	})
end

-- sounds

local bone_sounds = {
	footstep = {name = "default_hard_footstep", gain = 0.2},
	dug = {name = "default_hard_footstep", gain = 1.0},
	place = {name = "default_place_node_hard", gain = 1.0}
}

-- bone block

core.register_node("bonemeal:bone_block", {
	description = S("Bone Block"),
	tiles = {
		"bonemeal_bone_block_top.png", "bonemeal_bone_block.png",
		"bonemeal_bone_block.png"
	},
	groups = {oddly_breakable_by_hand = 3, cracky = 3},
	is_ground_content = false,
	paramtype2 = "facedir",
	sounds = bone_sounds,
	on_place = core.rotate_node
})

core.register_craft({
	output = "bonemeal:bone_block",
	recipe = {
		{"bonemeal:bone", "bonemeal:bone", "bonemeal:bone"},
		{"bonemeal:bone", "bonemeal:bone", "bonemeal:bone"},
		{"bonemeal:bone", "bonemeal:bone", "bonemeal:bone"}
	}
})

-- bone brick

core.register_node("bonemeal:bone_brick", {
	description = S("Bone Brick"),
	tiles = {"bonemeal_bone_brick.png"},
	groups = {oddly_breakable_by_hand = 3, cracky = 3},
	is_ground_content = false,
	paramtype2 = "facedir",
	sounds = bone_sounds,
	on_place = core.rotate_node
})

core.register_craft({
	output = "bonemeal:bone_brick 4",
	recipe = {
		{"bonemeal:bone_block", "bonemeal:bone_block"},
		{"bonemeal:bone_block", "bonemeal:bone_block"}
	}
})

-- tiled bone

core.register_node("bonemeal:bone_tile", {
	description = S("Bone Tile"),
	tiles = {"bonemeal_bone_tile.png"},
	groups = {oddly_breakable_by_hand = 3, cracky = 3},
	is_ground_content = false,
	sounds = bone_sounds
})

core.register_craft({
	output = "bonemeal:bone_tile 9",
	recipe = {
		{"bonemeal:bone_block", "bonemeal:bone_block", "bonemeal:bone_block"},
		{"bonemeal:bone_block", "bonemeal:bone_block", "bonemeal:bone_block"},
		{"bonemeal:bone_block", "bonemeal:bone_block", "bonemeal:bone_block"}
	}
})

-- blocks back to bone

core.register_craft({ output = "bonemeal:bone 9", recipe = {{"bonemeal:bone_block"}} })
core.register_craft({ output = "bonemeal:bone 9", recipe = {{"bonemeal:bone_brick"}} })
core.register_craft({ output = "bonemeal:bone 9", recipe = {{"bonemeal:bone_tile"}} })
