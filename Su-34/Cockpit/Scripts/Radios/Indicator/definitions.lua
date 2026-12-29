dofile(LockOn_Options.common_script_path.."elements_defs.lua")
dofile(LockOn_Options.script_path.."materials.lua")

SetScale(FOV)

RADIO_DEFAULT_LEVEL = 7
RADIO_DEFAULT_NOCLIP_LEVEL  = RADIO_DEFAULT_LEVEL - 1


local BASE_COLOR  = {255,255,0,255}
local BASE_COLOR2 = {0,255,0,255} --128,165,0,120
local BASE_YELLOW = {255,211,0, 255} --128,165,0,120

-- *******************************************************************

local FONT_NAV     = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_cockpit_rus_2"},BASE_COLOR) --this is font object declaration. Mig-21 does not have fonts, therefore disabled.
local FONT_YELLOW  = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_arial_17"}, BASE_YELLOW,50,"test_font") 

stringdefs = {0.009, 0.0017}
stringdefs = {0.0065, 0.005}
 
materials = {}
materials["DBG_GREY"]    = {5, 5, 5, 255}
materials["DBG_BLACK"]   = {0, 0, 0, 255}
materials["DBG_BLUE"]    = {0, 0, 100, 255}
materials["DBG_GREEN"]   = {108, 232, 108, 255}
materials["DBG_RED"]     = {255, 0, 0, 255}
materials["DBG_WHITE"]   = {255, 255, 255, 255}
materials["DBG_CYAN"]    = {1, 244, 244, 255}
materials["DBG_YELLOW"]    = {255,255,0,255}
materials["BASE_GREEN"]  = {0,255,0, 255}
materials["BASE_CREEN"]  = {108, 232, 108, 50}
materials["RADAR_GRID"] = {0,100,0,192}

materials["DGREEN"]     = MakeMaterial(nil, materials["DBG_GREEN"])
materials["BGCOLOR"]    = MakeMaterial(nil,{242, 235, 179,255})

materials["MWHITE"]     = MakeMaterial(nil, materials["DBG_WHITE"])
materials["BBLACK"]     = MakeMaterial(nil, materials["DBG_BLACK"])
materials["RED"]     	= MakeMaterial(nil, materials["DBG_RED"])
materials["CYAN"]     	= MakeMaterial(nil, materials["DBG_CYAN"])
materials["BLUE"]     	= MakeMaterial(nil, materials["DBG_BLUE"])
materials["GREY"]     	= MakeMaterial(nil, materials["DBG_GREY"])
materials["DYELLOW"]    = MakeMaterial(nil, materials["DBG_YELLOW"])
materials["BGREEN"]     = MakeMaterial(nil, materials["BASE_GREEN"])
materials["CGREEN"]     = MakeMaterial(nil, materials["BASE_CREEN"])

function AddElement(object)
    object.use_mipfilter    = false
	object.additive_alpha   = false
	object.h_clip_relation  = h_clip_relations.COMPARE
	object.level			= RADIO_DEFAULT_LEVEL
    Add(object)
end

function create_line(PosX, PosY, lLenght, lwidth, parent, material, vertices)
	vmaterial =  materials["CGREEN"]
	-- if material ~= nil then
		-- vmaterial =  materials[material]
	-- end
	vvertices = {{0, 0}, {lLenght,0}}
	if vertices ~= nil then
		vvertices = vertices
	end	
	line_object				 = CreateElement "ceSimpleLineObject"
	line_object.name		 = create_guid_string()
	line_object.material	 =  MakeMaterial(nil,{108, 232, 108, 50})
	line_object.width		 = lwidth
	line_object.vertices	 =  vvertices
	line_object.init_pos     = {PosX, PosY}
	if parent ~= nil then
		line_object.parent_element	= parent.name
	end
	-- line_object.element_params = {"RADIO1BRT" }
	-- line_object.controllers    = {{"opacity_using_parameter",0} }
	return line_object
end