dofile(LockOn_Options.script_path.."PS5/Indicator/definitions.lua")

local PS_Contrast = 100

local BASE_COLOR  		= {0,255,0,255}
local BASE_COLOR_GREEN  = {0,200,0,255}
local BASE_COLOR_2  	= {255,0,0,128}

-- *******************************************************************

local FONT_PS        = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_cockpit_rus_2"}, BASE_COLOR_GREEN) --this is font object declaration. Mig-21 does not have fonts, therefore disabled.
local BASE_COLOR_MAT = MakeMaterial(nil, BASE_COLOR)

function SetCenterOrigin(object)
	object.parent_element =  "CenterOrigin"
end

local full_radius = 1 -- is this the radius of "HUD/net view field"? Units (pixels or angular units)?
local grid_shift  = 0 -- explain shift?
local grid_radius =  full_radius + grid_shift

-- stringdefs = {0.004, 0.004, 0.0, 0.0028}
stringdefs = {0.004, 0.0037, 0.0, 0.0}

TextureSize		= 1.0
TextureScale	= 1.0

function use_mipfilter(object)
	if mip_filter_used then
		object.use_mipfilter = true
	end
end

local ps_stringdefs =  {0.0045, 0.0045}

PS5_BASE 			= CreateElement "ceSimple"
PS5_BASE.init_pos	= {0,0}
PS5_BASE.name		= create_guid_string()
PS5_BASE.element_params = {"PS51POWER_STATE"}
PS5_BASE.controllers    = {{"parameter_in_range" ,0,0.9,1.1}}
AddElement(PS5_BASE)

 
function add_ps_txt(params, posx, posy, align_t, ps5_line_br, dirc)
	PS5_TXT_BASE 			= CreateElement "ceSimple"
	PS5_TXT_BASE.init_pos	= {posx, posy}
	PS5_TXT_BASE.name		= create_guid_string()
	PS5_TXT_BASE.parent_element  = PS5_BASE.name
	AddElement(PS5_TXT_BASE)
	
	if dirc ~= nil then
		local PS5_grid_vline = create_line(0, 0, 0.9 * dirc, 0.09, PS5_TXT_BASE, "CGREEN" )
			  PS5_grid_vline.element_params = {"PS1BRT", "PS51POWER_STATE", "PS1EDIT"..ps5_line_br}
			  PS5_grid_vline.controllers    = {{"opacity_using_parameter",0}, 
												{"parameter_in_range"  	,1,0.9,1.1},
												{"parameter_in_range" 	,2,0.5,1.1}
												}
		AddElement(PS5_grid_vline)
	
		local object           = CreateElement "ceStringPoly"
		object.name            = create_guid_string()
		object.material        = fonts["FONT_WHITE"]
		object.init_pos        = {0,0}
		object.alignment	   = align_t
		object.parent_element  = PS5_TXT_BASE.name
		object.formats         = {"%s"} 
		if ps5_line_br ~= nil then
			object.controllers     = {{"text_using_parameter",0}, {"opacity_using_parameter",1}, {"parameter_in_range" 	,2,1}}
			object.element_params  = {params, "PS1BRT", "PS1EDIT"..ps5_line_br }
		else
			object.controllers     = {{"text_using_parameter",0}, {"opacity_using_parameter",1}}
			object.element_params  = {params, "PS1BRT" }
		end
		object.stringdefs      = mfd_strdefs_text
		AddElement(object)
	
	end

	local object           = CreateElement "ceStringPoly"
	object.name            = create_guid_string()
	object.material        = fonts["BFONT_GREEN"]
	object.init_pos        = {0,0}
	object.alignment	   = align_t
	object.parent_element  = PS5_TXT_BASE.name
	object.formats         = {"%s"} 
	if ps5_line_br ~= nil and dirc ~= nil then
		object.controllers     = {{"text_using_parameter",0}, {"opacity_using_parameter",1}, {"parameter_in_range" 	,2,0}}
		object.element_params  = {params, "PS1BRT", "PS1EDIT"..ps5_line_br }
	else
		object.controllers     = {{"text_using_parameter",0}, {"opacity_using_parameter",1}}
		object.element_params  = {params, "PS1BRT" }
	end
	if ps5_line_br ~= nil then
		object.stringdefs      = mfd_strdefs_text
	else
		object.stringdefs      = mfd_strdefs_head
	end
	AddElement(object)
	

end

local x_size = 0.01
local y_size = 0.9

local PS5_grid_vline = create_line(0.05, y_size - 0.1, 0.9, 0.01, PS5_BASE, "BGREEN",  {{0, 0}, {0,-0.15-y_size*2}})
 PS5_grid_vline.element_params = {"PS1BRT", "PS51POWER_STATE", "PS51VLINE"}
 PS5_grid_vline.controllers    = {{"opacity_using_parameter",0}, 
								  {"parameter_in_range"  	,1,0.9,1.1},
								  {"parameter_in_range" 	,2,0.5,1.1}
								  }
Add(PS5_grid_vline)

local y_size = 0.01
local x_size = 1.2

local step_line = 0.38
for line=0, 4 do
 local PS5_grid_hline = create_line(0, 0.8 - (line * step_line), 0.9, 0.01, PS5_BASE, "BGREEN",  {{-x_size, 0}, {x_size,0}})
 Add(PS5_grid_hline)
end

for ps5_line=1,5 do
	add_ps_txt("PS1LINE"..(ps5_line)    	 , -0.87, 1.1 - (ps5_line * 0.38), "LeftCenter", (ps5_line))
	add_ps_txt("PS1LINE"..(ps5_line + 5)	 ,   1.01, 1.1 - (ps5_line * 0.38), "RightCenter", (ps5_line + 5))
	---***********
	add_ps_txt("PS1INPUTLINE"..(ps5_line)    , -0.87, 0.94 - (ps5_line * 0.38), "LeftCenter",(ps5_line),1)
	add_ps_txt("PS1INPUTLINE"..(ps5_line + 5),   1.01, 0.94 - (ps5_line * 0.38), "RightCenter",(ps5_line + 5), -1)
end

add_ps_txt("PS1HEADER", -0.85, 1.4,"LeftCenter")
add_ps_txt("PS1ERRORS", -0.85, 1.0,"LeftCenter")
