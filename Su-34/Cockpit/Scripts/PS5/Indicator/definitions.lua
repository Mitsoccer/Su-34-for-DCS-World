dofile(LockOn_Options.common_script_path.."elements_defs.lua")
dofile(LockOn_Options.script_path.."materials.lua")

SetScale(FOV)

-- materials = {}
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

stringdefs = {0.012,0.75 * 0.012, 0, 0}
mfd_strdefs_mdf_data  = {0.0051,0.0007, 0, 0}
mfd_strdefs_menu  = {0.0061,0.001, 0, 0}
mfd_strdefs_text  = {0.0062,0.0018, 0, 0}
mfd_strdefs_head  = {0.007,0.002, 0, 0}
mfd_strdefs_digit = {0.008,0.002, 0, 0}
mfd_strdefs_digit_b = {0.01,0.002, 0, 0}
mfd_strdefs_digit_f = {0.01,0.0028, 0, 0}

fonts["FONT_WHITE"]  = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_arial_17"},materials["DBG_WHITE"],50,"test_font")
fonts["FONT_BLUE"]   = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_arial_17"},materials["DBG_BLUE"],50,"test_font") 
fonts["FONT_RED"]    = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_arial_17"},materials["DBG_RED"],50,"test_font") 
fonts["FONT_GREEN"]  = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_arial_17"}, materials["DBG_GREEN"],50,"test_font") 
fonts["BFONT_GREEN"]  = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_arial_17"}, materials["BASE_GREEN"],50,"test_font") 
fonts["FONT_BLACK"]  = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_arial_17"}, materials["DBG_BLACK"],50,"test_font") 
fonts["FONT_CYAN"]   = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_arial_17"}, materials["DBG_CYAN"],50,"test_font") 
fonts["FONT_YELLOW"]   = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_arial_17"}, materials["DBG_YELLOW"],50,"test_font") 


PS5_DEFAULT_LEVEL = 5
PS5_DEFAULT_NOCLIP_LEVEL  = PS5_DEFAULT_LEVEL - 1

function AddElement(object)
    -- object.use_mipfilter    = true
	-- object.additive_alpha   = true
	object.h_clip_relation  = h_clip_relations.COMPARE
	object.level			= PS5_DEFAULT_LEVEL
    Add(object)
end

function create_line(PosX, PosY, lLenght, lwidth, parent, material, vertices)
	vmaterial =  materials["BGREEN"]
	if material ~= nil then
		vmaterial =  materials[material]
	end
	vvertices = {{0, 0}, {lLenght,0}}
	if vertices ~= nil then
		vvertices = vertices
	end	
	line_object				 = CreateElement "ceSimpleLineObject"
	line_object.name		 = create_guid_string()
	line_object.material	 = vmaterial
	line_object.width		 = lwidth
	line_object.vertices	 =  vvertices
	line_object.init_pos     = {PosX, PosY}
	if parent ~= nil then
		line_object.parent_element	= parent.name
	end
	line_object.element_params = {"PS1BRT", "PS51POWER_STATE"}
	line_object.controllers    = {{"opacity_using_parameter",0}, {"parameter_in_range" ,1,0.9,1.1}}
	return line_object
end