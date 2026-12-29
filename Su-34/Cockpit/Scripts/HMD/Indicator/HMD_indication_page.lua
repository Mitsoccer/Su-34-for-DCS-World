dofile(LockOn_Options.script_path.."HMD/Indicator/HMD_def.lua")
-- dofile(LockOn_Options.script_path.."MFD/device/func.lua")
-- dofile(LockOn_Options.script_path.."MFD/device/smsdata.lua")

local HMD_BASE = CreateElement "ceSimple"
HMD_BASE.name  = create_guid_string()
HMD_BASE.init_pos			= HMD_init_pos 
HMD_BASE.element_params     = {"HORIZONTAL_VIEW_HMD","VERTICAL_VIEW_HMD" }          
HMD_BASE.controllers        = {{"parameter_in_range" ,0, 23,360},{"parameter_in_range" ,1, -30,180}}
AddElementHUD(HMD_BASE)

AddElementHUD(add_text_param(1,-1  ,"MODETXT"	, "%s", HMD_BASE, HMD_strdefs_indc,"RightCenter"))
AddElementHUD(add_text_param(1,-1.5,"MODENAVTXT", "%s", HMD_BASE, HMD_strdefs_indc,"RightCenter"))

--**********************
local HDG_TYPE_BASE 	= CreateElement "ceSimple"
HDG_TYPE_BASE.name  	= create_guid_string()
HDG_TYPE_BASE.init_pos	= { 0, 1.0}  
HDG_TYPE_BASE.parent_element = HMD_BASE.name
AddElementHUD(HDG_TYPE_BASE)

local headingtape_indc_hline		= CreateElement "ceSimpleLineObject"
headingtape_indc_hline.name			= create_guid_string()
headingtape_indc_hline.material		= materials["DGREEN"]
headingtape_indc_hline.width		= 0.007
headingtape_indc_hline.init_pos 	= { 0, 1.0} 
headingtape_indc_hline.vertices		= {{-0.8, 0}, {0.8, 0}}
headingtape_indc_hline.parent_element = HDG_TYPE_BASE.name
headingtape_indc_hline.element_params 	= {"HMD_BRIGHTNESS"}
headingtape_indc_hline.controllers    	= {{"opacity_using_parameter" ,0}}
AddElementHUD(headingtape_indc_hline)

headingtape_bg_clicp				 = CreateElement "ceSimpleLineObject"
headingtape_bg_clicp.name			 = create_guid_string()
headingtape_bg_clicp.material		 = materials["DGREEN"]
headingtape_bg_clicp.width		 	 = 0.7
headingtape_bg_clicp.vertices	 	 = {{0, 0.40}, {0,0}}
headingtape_bg_clicp.init_pos        = {0, 1}
headingtape_bg_clicp.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL  
headingtape_bg_clicp.level			 = HMD_DEFAULT_LEVEL  
headingtape_bg_clicp.isvisible		 = false
headingtape_bg_clicp.parent_element = HDG_TYPE_BASE.name
AddElementHUD2(headingtape_bg_clicp)

local headingtape_bg 		= create_hdg_textr_box(HEADINGTAPE, 1, 0, 2870, 64, 22,142.5)
headingtape_bg.name			= create_guid_string()
headingtape_bg.init_pos		= {0, 1.17}
headingtape_bg.element_params  = {"HMD_BRIGHTNESS", "HUD_HDG","HORIZONTAL_VIEW_HMD_OFFSET"}
headingtape_bg.controllers	   = {{"opacity_using_parameter" ,0}, 
								  {"move_left_right_using_parameter" ,1,   -0.00234 },
								  {"move_left_right_using_parameter" ,2,   0.00234 },
								  }
headingtape_bg.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL  
headingtape_bg.level           = HMD_DEFAULT_LEVEL + 1
headingtape_bg.parent_element  = HDG_TYPE_BASE.name
AddElementHUD2(headingtape_bg)	

local headingtape_indc			= CreateElement "ceSimpleLineObject"
headingtape_indc.name			= create_guid_string()
headingtape_indc.material		= materials["DGREEN"]
headingtape_indc.width			= 0.009
headingtape_indc.init_pos 		= { 0, 1.01} 
headingtape_indc.vertices		= {{0, 0}, {0, -0.1}}
headingtape_indc.parent_element = HDG_TYPE_BASE.name
headingtape_indc.element_params 	= {"HMD_BRIGHTNESS"}
headingtape_indc.controllers    	= {{"opacity_using_parameter" ,0}}
-- AddElementHUD(headingtape_indc)

local curs_indicator		= create_mfd_tex( HUDELEMENT, 15, 361, 106, 460, 106, 411)
curs_indicator.name			= create_guid_string()
curs_indicator.init_pos		= {0, 1.01}
curs_indicator.init_rot		= {90, 0}  
curs_indicator.parent_element  	= HDG_TYPE_BASE.name
curs_indicator.element_params 	= {"HMD_BRIGHTNESS", "ADI_ROT"}
curs_indicator.controllers      = {{"opacity_using_parameter" ,0}, {"move_left_right_using_parameter",1, -0.00234 }}
-- AddElementHUD(curs_indicator)

--**************************

local clamb_rate_inc	= create_mfd_tex( HUDELEMENT, 458, 2, 683, 375)
clamb_rate_inc.name	= create_guid_string()
clamb_rate_inc.init_pos = { 2.5, 0}  
clamb_rate_inc.parent_element = HMD_BASE.name
clamb_rate_inc.element_params 	= {"HMD_BRIGHTNESS"}
clamb_rate_inc.controllers    	= {{"opacity_using_parameter" ,0}}
AddElementHUD(clamb_rate_inc)

local clamb_rate_inc_arrow	= create_mfd_tex( HUDELEMENT, 119, 415, 320, 452, 320, 436) 
clamb_rate_inc_arrow.name	= create_guid_string()
clamb_rate_inc_arrow.init_pos = { 0.2, 0}  
clamb_rate_inc_arrow.parent_element = clamb_rate_inc.name
clamb_rate_inc_arrow.element_params 	= {"HMD_BRIGHTNESS", "HUD_VCR"}
clamb_rate_inc_arrow.controllers    	= {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, -math.rad(90)/180 }}
AddElementHUD(clamb_rate_inc_arrow)

local clamb_rate_inc_txt 			= CreateElement "ceSimple"
clamb_rate_inc_txt.name  			= create_guid_string()
clamb_rate_inc_txt.init_pos			= {-0.8, 0}  
clamb_rate_inc_txt.element_params 	= {"HMD_BRIGHTNESS", "HUD_VCR"}
clamb_rate_inc_txt.controllers    	= {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, math.rad(90)/180 }}
clamb_rate_inc_txt.parent_element 	= clamb_rate_inc_arrow.name
AddElementHUD(clamb_rate_inc_txt)

AddElementHUD(add_text_param(0, 0, "HUD_VCR", "%0.0f", clamb_rate_inc_txt, HMD_strdefs_indc ))
 
--*****************

local aoa_indicator				= create_mfd_tex( HUDELEMENT, 330, 2, 450, 286)
aoa_indicator.name				= create_guid_string()
aoa_indicator.init_pos			= {-2.5, -1.5}  
aoa_indicator.parent_element  	= HMD_BASE.name
aoa_indicator.element_params 	= {"HMD_BRIGHTNESS"}
aoa_indicator.controllers    	= {{"opacity_using_parameter" ,0}}
AddElementHUD(aoa_indicator)

local aoa_aicraft				= create_mfd_tex( HUDELEMENT, 1, 213, 280, 286, 700, 286)
aoa_aicraft.name				= create_guid_string()
aoa_aicraft.init_pos			= {2.1, -0.22}  
aoa_aicraft.parent_element  	= aoa_indicator.name
aoa_aicraft.element_params 		= {"HMD_BRIGHTNESS", "HUD_AOA"}
aoa_aicraft.controllers    		= {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, -math.rad(45)/90 }}
AddElementHUD(aoa_aicraft)
 
--*****************

local wp_indicator			= create_mfd_tex( HUDELEMENT, 327, 298, 389, 390, 359, 298)
wp_indicator.name			= create_guid_string()
wp_indicator.init_pos		= {0,0.99} 
wp_indicator.parent_element  	= HMD_BASE.name
wp_indicator.element_params 	= { "HMD_BRIGHTNESS", "CURRENT-WP-DECAL" }
wp_indicator.controllers        = {{"opacity_using_parameter" ,0}, {"move_left_right_using_parameter",1, -0.00234 }}
-- AddElementHUD(wp_indicator)

local wp_indicator_offset = CreateElement "ceSimple"
wp_indicator_offset.name  = create_guid_string()
wp_indicator_offset.init_pos	   = {0, 0.0}   
wp_indicator_offset.parent_element = wp_indicator.name
wp_indicator_offset.element_params = {"CURRENT-WP-DECAL-VIS" }
wp_indicator_offset.controllers    = {{"parameter_in_range",0,1}}
-- AddElementHUD(wp_indicator_offset)

-- create_rect(0, -0.21, 0.13, 0.07, 0.007, wp_indicator_offset, "DGREEN")
-- AddElementHUD(add_text_param(0.0,-0.215,"CURRENT-WP-HDG", "%0.0f", wp_indicator_offset,nil,nil,'CenterCenter'))

--**************************
gforce_indi = AddCircle_b(-2.0, 0.8, 0.2, 20, false)
gforce_indi.parent_element = HDG_TYPE_BASE.name
gforce_indi.element_params = {"HMD_BRIGHTNESS"  }
gforce_indi.controllers    = {{"opacity_using_parameter" ,0} }
AddElementHUD(gforce_indi)	

AddElementHUD(add_text_param(0,0, "HUD_VAC", "%0.1f", gforce_indi, HMD_strdefs_indc))

--**********************
local HUDSMSPAGE = CreateElement "ceSimple"
HUDSMSPAGE.name  = create_guid_string()
HUDSMSPAGE.init_pos			= HMD_init_pos
HUDSMSPAGE.element_params     = {"HORIZONTAL_VIEW_HMD","VERTICAL_VIEW_HMD", "CURMODE" }          
HUDSMSPAGE.controllers        = {{"parameter_in_range" ,0, 23,360},{"parameter_in_range" ,1, -30,180},{"parameter_in_range",2,1.5,3.5}}
AddElementHUD(HUDSMSPAGE)

local Pylons_enumeration = {}
 Pylons_enumeration = {11, 9, 7, 5, 3, 1, 2, 4, 6, 8, 10, 12}

local payload_indicator			 = create_mfd_tex( HUDELEMENT,  10, 756, 964, 849,nil,nil,9 )
payload_indicator.name			 = create_guid_string()
payload_indicator.init_pos		 = {0.0, -2.6, 0.0}
payload_indicator.parent_element = HUDSMSPAGE.name
payload_indicator.element_params = {"HMD_BRIGHTNESS" }
payload_indicator.controllers    = {{"opacity_using_parameter",0}, {"parameter_in_range",1,1.5,3.5}} 
AddElementHUD(payload_indicator)

setp_x = 0.24
setpx = setp_x
xoffset = 0
setpy = 0

for payload_i=1, 12 do
	setpx = payload_i * setp_x
	setpy = 0
	if payload_i == 5 or payload_i == 8 then
		setpx = (payload_i * setp_x)  + 0.10 
		setpy = -0.26		
	elseif payload_i == 6 then
		xoffset = 0.2
	elseif payload_i == 9 then
		xoffset = 0.38
	end
	-- **************
	local payload_loaded		  = create_mfd_tex( HUDELEMENT,  705, 222, 755, 299 )
	payload_loaded.name			  = create_guid_string()
	payload_loaded.init_pos		  = {-(2.0 - 0.25) + setpx + xoffset, -0.02 + setpy}
	payload_loaded.parent_element = payload_indicator.name
	payload_loaded.element_params = {"PYLON"..tostring(payload_i).."LOAD", "HMD_BRIGHTNESS" }
	payload_loaded.controllers	  = {{"parameter_in_range" ,0,0.9,1.1} , {"opacity_using_parameter", 1} }	
	AddElementHUD(payload_loaded)
	-- **************
	local payload_selected			= create_mfd_tex( HUDELEMENT,  756, 222, 808, 299 )
	payload_selected.name			= create_guid_string()
	payload_selected.init_pos		= {-(2.0 - 0.25) + setpx + xoffset, -0.02 + setpy}
	payload_selected.parent_element = payload_indicator.name
	payload_selected.element_params = {"PYLON"..tostring(payload_i).."SELECT", "HMD_BRIGHTNESS" }
	payload_selected.controllers	= {{"parameter_in_range" ,0,0.9,1.1} , {"opacity_using_parameter", 1} }	
	AddElementHUD(payload_selected)
	-- **************	
	create_rect(0, 0.30, 0.1, 0.15, 0.017, payload_selected, "DGREEN")
	-- ***************
	AddElementHUD(add_text(string.format("%d", Pylons_enumeration[payload_i]), 0, 0.3, payload_loaded))
end
--**********************

-- local IAS_indicator = add_text_HMD_param(-3, 2  , "CUR_IAS", "HMD_BRIGHTNESS", "%0.0f", HUD_BASE, HUD_strdefs_digit_f, "FONT_GREEN")
-- local ALT_BAROr 	= add_text_HMD_param( 3, 2  , "ALT_BARO", "HMD_BRIGHTNESS", "%0.0f", HUD_BASE, HUD_strdefs_digit_f, "FONT_GREEN")
-- local HEADING 		= add_text_HMD_param( 0, -3 , "MAGNATICHEADINGCOMPASS", "HMD_BRIGHTNESS", "%03.0f", HUD_BASE, HUD_strdefs_digit_f, "FONT_GREEN")

-- local HUD_VAC 		= add_text_HMD_param( -2.5, 0.5 , "HUD_VAC", "HMD_BRIGHTNESS", "G: %0.0f", HUD_BASE, HUD_strdefs_digit_f, "FONT_GREEN","LeftCenter")
-- local AOAPOS 		= add_text_HMD_param( -2.5, 0.2 , "AOAPOS", "HMD_BRIGHTNESS", "A: %0.0f", HUD_BASE, HUD_strdefs_digit_f, "FONT_GREEN" ,"LeftCenter")

-- local CUR_MODE 		= add_text_HMD_param( 2.5, -0.4 , "MODETXT", "HMD_BRIGHTNESS", "%s", HUD_BASE, HUD_strdefs_digit_f, "FONT_GREEN" ,"RightCenter")
-- local LOAD_SEL 		= add_text_HMD_param( 2.5, -0.9 , "CURRENTWEAPONTXT", "HMD_BRIGHTNESS", "%s", HUD_BASE, HUD_strdefs_digit_f, "FONT_GREEN" ,"RightCenter")

-- create_rect(0,0, 0.6, 0.2, 0.01, IAS_indicator, "DGREEN")
-- create_rect(0,0, 0.6, 0.2, 0.01, ALT_BAROr, "DGREEN")
-- create_rect(0,0, 0.5, 0.2, 0.01, HEADING, "DGREEN")

 
AddElementHUD(add_text_param(-1.2,1, "CUR_IAS" , "%0.0f", HDG_TYPE_BASE, HMD_strdefs_indc))
AddElementHUD(add_text_param( 1.2,1, "ALT_BARO", "%0.0f", HDG_TYPE_BASE, HMD_strdefs_indc))

AddElementHUD(add_text_param(-2.0,-1.5, "MODETXT" , "%s", HDG_TYPE_BASE, HMD_strdefs_indc))
AddElementHUD(add_text_param( 2.4,-2.5, "CURRENTWEAPONTXT" , "%s", HDG_TYPE_BASE, HMD_strdefs_indc))
 