dofile(LockOn_Options.script_path.."HUD/Indicator_sm/HUD_definitions.lua")

local HUDAAPAGE = CreateElement "ceSimple"
HUDAAPAGE.name  = create_guid_string()
HUDAAPAGE.init_pos			= hud_init_pos 
HUDAAPAGE.element_params 	= {"UFC1HUDSWPSM", "CURMODE"}
HUDAAPAGE.controllers    	= {{"parameter_in_range",0,1}, {"parameter_in_range",1,2}}
AddElementHUD(HUDAAPAGE)

local hud_nav	        = create_mfd_tex(HUDELEMENT, 929, 25, 1695, 407, nil, nil, 3.2)			-- указатели углов крена из линий
hud_nav.name			= create_guid_string()
hud_nav.element_params 	= {"UFC1HUDBRT"}
hud_nav.controllers    	= {{"opacity_using_parameter", 0}}
hud_nav.init_pos		= { 0, -0.485} 
hud_nav.parent_element  = HUDAAPAGE.name
AddElementHUD(hud_nav)

-- ИНДИКАЦИЯ КУРСА НА ППМ
--**************************
local wp_indicator			= create_mfd_tex(HUDELEMENT, 327, 298, 389, 360, 359, 298, 3.8) 	-- индекс курса на ППМ
wp_indicator.name			= create_guid_string()
wp_indicator.init_pos		= {0, 0.33} 
wp_indicator.parent_element = HUDAAPAGE.name
wp_indicator.element_params = { "UFC1HUDBRT", "CURRENT-WP-DECAL" }
wp_indicator.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, -0.0016}}
AddElementHUD(wp_indicator)

local wp_indicator_offset          = CreateElement "ceSimple"
wp_indicator_offset.name           = create_guid_string()
wp_indicator_offset.init_pos	   = {0, -0.145}   
wp_indicator_offset.parent_element = wp_indicator.name
wp_indicator_offset.element_params = {"CURRENT-WP-DECAL-VIS" }
wp_indicator_offset.controllers    = {{"parameter_in_range", 0, 1}}
AddElementHUD(wp_indicator_offset)

create_rect(0, 0, 0.09, 0.05, 0.007, wp_indicator_offset, "DGREEN")
AddElementHUD(add_text_param(0.0, -0.005, "CURRENT-WP-HDG", "%0.0f", wp_indicator_offset, HUD_strdefs_text2, nil, 'CenterCenter'))		-- индикация цифрового курса на ППМ (в прямоугольнике)

-- ИНДИКАТОР ВЕРТИКАЛЬНОЙ СКОРОСТИ
--************************************

local clamb_rate_inc		  = create_mfd_tex(HUDELEMENT, 464, 1, 672, 369)		-- шкала вертикальной скорости
clamb_rate_inc.name			  = create_guid_string()
clamb_rate_inc.init_pos 	  = { 1.2, -0.28}  
clamb_rate_inc.parent_element = HUDAAPAGE.name
clamb_rate_inc.element_params = {"UFC1HUDBRT"}
clamb_rate_inc.controllers    = {{"opacity_using_parameter", 0}}
AddElementHUD(clamb_rate_inc)

local clamb_rate_inc_arrow			= create_mfd_tex(HUDELEMENT, 122, 420, 284, 451, 284, 436) 		-- стрелка вертикальной скорости
clamb_rate_inc_arrow.name			= create_guid_string()
clamb_rate_inc_arrow.init_pos	 	= {0.13, 0.002}  
clamb_rate_inc_arrow.parent_element = clamb_rate_inc.name
clamb_rate_inc_arrow.element_params = {"UFC1HUDBRT", "HUD_VCR"}
clamb_rate_inc_arrow.controllers    = {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(90)/30}}
AddElementHUD(clamb_rate_inc_arrow)

local clamb_rate_inc_txt 			= CreateElement "ceSimple"
clamb_rate_inc_txt.name  			= create_guid_string()
clamb_rate_inc_txt.init_pos			= {-0.35, 0}  
clamb_rate_inc_txt.element_params 	= {"UFC1HUDBRT", "HUD_VCR", "HUD_VCR_VISIBLE"}
clamb_rate_inc_txt.controllers    	= {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, math.rad(90)/30}, {"parameter_in_range", 2, 1}}
clamb_rate_inc_txt.parent_element 	= clamb_rate_inc_arrow.name
AddElementHUD(clamb_rate_inc_txt)

AddElementHUD(add_text_param(0, 0, "HUD_VCR_TXT", "%0.0f", clamb_rate_inc_txt, HUD_strdefs_text ))		-- цифровой индикатор вертикальной скорости

-- СООБЩЕНИЕ "ВКЛЮЧИ ОХЛ 73" - OVEL
--************************************
--[[
local Msg_On_Cool_73 		  = add_text(getLocale("TURN ON COOLING 73"), 0, 0, HUDAAPAGE, HUD_strdefs_text1)
Msg_On_Cool_73.name  		  = create_guid_string()
Msg_On_Cool_73.init_pos		  = {0, -1.2}  
Msg_On_Cool_73.element_params = {"UFC1HUDBRT", "ON_COOL_73"}
Msg_On_Cool_73.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElementHUD(Msg_On_Cool_73)
]]

local Msg_On_Cool_73_pylon11 		 = add_text(getLocale("TURN ON COOLING 73"), 0, 0, HUDAAPAGE, HUD_strdefs_text1)
Msg_On_Cool_73_pylon11.name  		 = create_guid_string()
Msg_On_Cool_73_pylon11.init_pos		 = {0, -1.2}  
Msg_On_Cool_73_pylon11.element_params = {"UFC1HUDBRT", "ON_COOL_73", "PYLON_11_LOAD", "CWS_SELECTED_PYLON"}
Msg_On_Cool_73_pylon11.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}, {"parameter_in_range", 2, 1}, {"parameter_in_range", 3, 0}}
AddElementHUD(Msg_On_Cool_73_pylon11)

local Msg_On_Cool_73_pylon9 		  = add_text(getLocale("TURN ON COOLING 73"), 0, 0, HUDAAPAGE, HUD_strdefs_text1)
Msg_On_Cool_73_pylon9.name  		  = create_guid_string()
Msg_On_Cool_73_pylon9.init_pos		  = {0, -1.2}  
Msg_On_Cool_73_pylon9.element_params = {"UFC1HUDBRT", "ON_COOL_73", "PYLON_9_LOAD", "CWS_SELECTED_PYLON"}
Msg_On_Cool_73_pylon9.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}, {"parameter_in_range", 2, 1}, {"parameter_in_range", 3, 2}}
AddElementHUD(Msg_On_Cool_73_pylon9)

local Msg_On_Cool_73_pylon7 		  = add_text(getLocale("TURN ON COOLING 73"), 0, 0, HUDAAPAGE, HUD_strdefs_text1)
Msg_On_Cool_73_pylon7.name  		  = create_guid_string()
Msg_On_Cool_73_pylon7.init_pos		  = {0, -1.2}  
Msg_On_Cool_73_pylon7.element_params = {"UFC1HUDBRT", "ON_COOL_73", "PYLON_7_LOAD", "CWS_SELECTED_PYLON"}
Msg_On_Cool_73_pylon7.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}, {"parameter_in_range", 2, 1}, {"parameter_in_range", 3, 4}}
AddElementHUD(Msg_On_Cool_73_pylon7)

local Msg_On_Cool_73_pylon8 		  = add_text(getLocale("TURN ON COOLING 73"), 0, 0, HUDAAPAGE, HUD_strdefs_text1)
Msg_On_Cool_73_pylon8.name  		  = create_guid_string()
Msg_On_Cool_73_pylon8.init_pos		  = {0, -1.2}  
Msg_On_Cool_73_pylon8.element_params = {"UFC1HUDBRT", "ON_COOL_73", "PYLON_8_LOAD", "CWS_SELECTED_PYLON"}
Msg_On_Cool_73_pylon8.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}, {"parameter_in_range", 2, 1}, {"parameter_in_range", 3, 5}}
AddElementHUD(Msg_On_Cool_73_pylon8)

local Msg_On_Cool_73_pylon10 		  = add_text(getLocale("TURN ON COOLING 73"), 0, 0, HUDAAPAGE, HUD_strdefs_text1)
Msg_On_Cool_73_pylon10.name  		  = create_guid_string()
Msg_On_Cool_73_pylon10.init_pos		  = {0, -1.2}  
Msg_On_Cool_73_pylon10.element_params = {"UFC1HUDBRT", "ON_COOL_73", "PYLON_10_LOAD", "CWS_SELECTED_PYLON"}
Msg_On_Cool_73_pylon10.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}, {"parameter_in_range", 2, 1}, {"parameter_in_range", 3, 3}}
AddElementHUD(Msg_On_Cool_73_pylon10)

local Msg_On_Cool_73_pylon12 		  = add_text(getLocale("TURN ON COOLING 73"), 0, 0, HUDAAPAGE, HUD_strdefs_text1)
Msg_On_Cool_73_pylon12.name  		  = create_guid_string()
Msg_On_Cool_73_pylon12.init_pos		  = {0, -1.2}  
Msg_On_Cool_73_pylon12.element_params = {"UFC1HUDBRT", "ON_COOL_73", "PYLON_12_LOAD", "CWS_SELECTED_PYLON"}
Msg_On_Cool_73_pylon12.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}, {"parameter_in_range", 2, 1}, {"parameter_in_range", 3, 1}}
AddElementHUD(Msg_On_Cool_73_pylon12)

-- ******************

-- local target_cross			= create_mfd_tex(HUDELEMENT, 710, 11, 906, 206)
-- target_cross.name				= create_guid_string()
-- target_cross.init_pos			= {0.005, 0.355}  
-- target_cross.parent_element  	= HUDAAPAGE.name
-- target_cross.element_params 	= {"UFC1HUDBRT","TARGETCROSS-LR","TARGETCROSS-UD"}
-- target_cross.controllers    	= {{"opacity_using_parameter" ,0},
								   -- {"move_left_right_using_parameter", 1, 1}, 
								   -- {"move_up_down_using_parameter"	 , 2, 1}
								  -- }
-- AddElementHUD(target_cross)

--[[
hud_x_scale = 0.0001 
hud_y_scale = 0.0001 
local target_cross			= create_mfd_tex(HUDELEMENT, 710, 11, 906, 206)
target_cross.name				= create_guid_string()
target_cross.init_pos			= {0.005, 0.355}  
target_cross.parent_element  	= HUDAAPAGE.name
target_cross.element_params 	= {"UFC1HUDBRT","RADAR_CONTACT1YS","RADAR_CONTACT1XS"}
target_cross.controllers    	= {{"opacity_using_parameter" ,0},
								   {"move_left_right_using_parameter", 1, -hud_x_scale}, 
								   {"move_up_down_using_parameter"	 , 2, hud_y_scale}
								  }
AddElementHUD(target_cross)
]]

--**************

--[[
local hud_nav	= create_mfd_tex( HUDELEMENT, 945, 25, 1742, 407,nil,nil,3.2)
hud_nav.name			= create_guid_string()
hud_nav.element_params 	= {"UFC1HUDBRT"}
hud_nav.controllers    	= {{"opacity_using_parameter" ,0}}
hud_nav.init_pos		= { 0.06, -0.49}  
hud_nav.parent_element  = HUDAAPAGE.name
AddElementHUD(hud_nav)
]]



