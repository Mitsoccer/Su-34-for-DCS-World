dofile(LockOn_Options.common_script_path.."elements_defs.lua")
-- dofile(LockOn_Options.script_path.."materials.lua")

SetScale(FOV)

ECM_DEFAULT_LEVEL = 5
ECM_DEFAULT_NOCLIP_LEVEL  = ECM_DEFAULT_LEVEL - 1

function AddElement(object)
    object.use_mipfilter    = false
	object.additive_alpha   = false
	object.h_clip_relation  = h_clip_relations.COMPARE
	object.level			= ECM_DEFAULT_LEVEL
    Add(object)
end


materials = {}
materials["BASE_GREEN"]  = {0,255,0, 255}
materials["BASE_YELLOW"] = {255,220,0, 255}

materials["YELLOW"]     = MakeMaterial(nil, materials["BASE_YELLOW"])

fonts = {}
fonts["FONT_YELLOW"]   = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_arial_17"}, materials["BASE_YELLOW"],50,"test_font") 
