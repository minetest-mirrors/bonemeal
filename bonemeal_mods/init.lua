
-- le Path

local path = core.get_modpath("bonemeal_mods")

-- Wait before adding support for loaded mods

core.after(0, function()
	dofile(path .. "/mods.lua")
end)

-- Finshed

print ("[MOD] Bonemeal MOD Support loaded")
