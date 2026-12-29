dofile(LockOn_Options.common_script_path.."elements_defs.lua")

local HUD_BASE 				= CreateElement "ceSimple"
HUD_BASE.name  				= create_guid_string()
HUD_BASE.init_pos			= {1,0}									--{0, -1.345,0} -- 0,0.7,-1.5
-- HUD_BASE.parent_element	= base.name						--{0, -1.345,0} -- 0,0.7,-1.5
-- HUD_BASE.element_params     = {"MAINPOWER","HORIZONTAL_VIEW_HMD","VERTICAL_VIEW_HMD", "HMDTOGGLE"}          
-- HUD_BASE.controllers        = {{"parameter_in_range" ,0,0.9,1.1},{"parameter_in_range" ,1, 23,360},{"parameter_in_range" ,2, -30,180}, {"parameter_in_range" ,3, 0.9,1.1} }
Add(HUD_BASE)

mfd_strdefs_text  = {0.025,0.025, 0, 0}

--*********************************
local BASE_COLOR_GREEN  = {108, 232, 108, 255}
local FONT_ = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_cockpit_rus_2"}, BASE_COLOR_GREEN)
local FONT_ = MakeFont({used_DXUnicodeFontData = "font_cockpit_rus_2"},BASE_COLOR_GREEN,40,"test_font") --this is font object declaration. Mig-21 does not have fonts, therefore disabled.

local IAS_output           = CreateElement "ceStringPoly"
IAS_output.name            = create_guid_string()
IAS_output.material        = FONT_
IAS_output.init_pos        = {0,0}
IAS_output.alignment       = "CenterCenter"
IAS_output.stringdefs      = mfd_strdefs_text
IAS_output.formats         = {"CUR_IAS:%0.0f","%s"} 
IAS_output.element_params  = {"CUR_IAS"}--{"HDG_PARAM"}
IAS_output.controllers     = {{"text_using_parameter",0,0}} --first index is for element_params (starting with 0) , second for formats ( starting with 0)
IAS_output.parent_element  = HUD_BASE.name
IAS_output.additive_alpha  = true
IAS_output.collimated      = false
Add(IAS_output)
