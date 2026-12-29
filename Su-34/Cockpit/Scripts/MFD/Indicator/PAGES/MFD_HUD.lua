dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")
local hud_init_pos =   {0,0}

MFD_HUD_BASE 			= CreateElement "ceSimple"
MFD_HUD_BASE.init_pos	= {0.06,-0.05}
MFD_HUD_BASE.name		= create_guid_string()
MFD_HUD_BASE.element_params = {"SU30MFD"..SU30MFDID.."MODE" }
MFD_HUD_BASE.controllers    = {{"parameter_compare_with_number",0, SUB_PAGE_ID.HUD}}
AddElement(MFD_HUD_BASE)

-- AddElement(add_text( getLocale("HUD Standby")  , 0,0 , MFD_HUD_BASE))
 
HUDNAVPAGECOMN 			= CreateElement "ceSimple"
HUDNAVPAGECOMN.init_pos	= hud_init_pos
HUDNAVPAGECOMN.name		= create_guid_string()
HUDNAVPAGECOMN.parent_element = MFD_HUD_BASE.name
HUDNAVPAGECOMN.element_params 	= {"SU30MFD"..SU30MFDID.."MODE" }
HUDNAVPAGECOMN.controllers    	= {{"parameter_compare_with_number",0, SUB_PAGE_ID.HUD}}
AddElement(HUDNAVPAGECOMN)

local HUDCNAVPAGE          = CreateElement "ceSimple"
HUDCNAVPAGE.name  		   = create_guid_string()
HUDCNAVPAGE.init_pos	   = hud_init_pos 
HUDCNAVPAGE.parent_element = MFD_HUD_BASE.name
HUDCNAVPAGE.element_params = {"SU30MFD"..SU30MFDID.."MODE", "CURMODE"}
HUDCNAVPAGE.controllers    = {{"parameter_in_range",0,1}, {"parameter_in_range",1,1}}
AddElement(HUDCNAVPAGE) 

MFD_HUD_DANGER                = CreateElement "ceSimple"
MFD_HUD_DANGER.init_pos	      = {0, -0.49}
MFD_HUD_DANGER.name           = create_guid_string()
MFD_HUD_DANGER.parent_element = HUDNAVPAGECOMN.name
MFD_HUD_DANGER.element_params = {"SU30MFD"..tostring(SU30MFDID).."BRIGHT", "ALTWARNTXT", "CONTROL_FBW_TXT"}
MFD_HUD_DANGER.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0.5, 1.1}, {"parameter_in_range", 2, 0}}
AddElement(MFD_HUD_DANGER)
AddElement(add_text(getLocale("D A N G E R"), 0, 0, MFD_HUD_DANGER, nil, "FONT_GREEN2"))

local hud_takeoff_prohibited          = add_text(getLocale("TAKE OFF  PROHIBITED"), 0, -0.49, nil, mfd_strdefs_text, "FONT_GREEN2")		--OVEL
hud_takeoff_prohibited.parent_element = HUDNAVPAGECOMN.name
hud_takeoff_prohibited.element_params = {"SU30MFD"..tostring(SU30MFDID).."BRIGHT", "TAKEOFF_PROHIBITED_TXT"}
hud_takeoff_prohibited.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0.5, 1.1}}
AddElement(hud_takeoff_prohibited)

 
--[[
local w_aircraft_indicator				= create_mfd_tex( HUDELEMENT, 16, 141, 238, 202,1.3)
w_aircraft_indicator.name				= create_guid_string()
w_aircraft_indicator.init_pos			= {-0.005, 0.35}  
w_aircraft_indicator.parent_element  	= HUDNAVPAGECOMN.name
w_aircraft_indicator.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT"}
w_aircraft_indicator.controllers    	= {{"opacity_using_parameter" ,0}}
AddElement(w_aircraft_indicator) 
]]

local HUDNAVPAGE = CreateElement "ceSimple"
HUDNAVPAGE.name  = create_guid_string()
HUDNAVPAGE.init_pos			= hud_init_pos 
HUDNAVPAGE.parent_element  	= HUDCNAVPAGE.name
HUDNAVPAGE.element_params 	= {"UFC1HUDSWPSM", "CURMODE"}
HUDNAVPAGE.controllers    	= {{"parameter_in_range",0,1}, {"parameter_in_range",1,1}}
AddElement(HUDNAVPAGE)

--   ШКАЛА УГЛОВ КРЕНА - OVEL
--*******************************
local hud_nav	= create_mfd_tex(MFD_HUD, 926, 20, 1524, 320)
hud_nav.name			= create_guid_string()
hud_nav.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT"}
hud_nav.controllers    	= {{"opacity_using_parameter", 0}}
hud_nav.init_pos		= {0, -0.193}  
hud_nav.parent_element  = HUDNAVPAGECOMN.name
AddElement(hud_nav)

-- ИНДИКАЦИЯ "МРПК" -  OVEL
--***************************
local hud_NWS = add_text(getLocale("NWS"), -0.85, 0, HUDNAVPAGECOMN, mfd_strdefs_text1, "FONT_GREEN2", "CenterCenter")
hud_NWS.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "NOSEWS_STATE" }
hud_NWS.controllers = {{"opacity_using_parameter" ,0},{"parameter_in_range",1,1}}
AddElement(hud_NWS) 

--  ИНДИКАЦИЯ "МРШ/ВЗВ/ПОС"
--**************************
add_text_param(-0.85, -0.5, "MODENAVTXT", "%s", HUDNAVPAGECOMN, mfd_strdefs_text1, "FONT_GREEN2", "CenterCenter")

-- РЕЖИМ НАВИГАЦИИ "НАВ-МРШ" - OVEL
--***********************************
local HUD_NAV_MARSH            = CreateElement "ceSimple"
HUD_NAV_MARSH.name             = create_guid_string()
HUD_NAV_MARSH.init_pos		   = {0, 0}  
HUD_NAV_MARSH.parent_element   = HUDNAVPAGECOMN.name
HUD_NAV_MARSH.element_params   = {"SU30MFD"..(SU30MFDID).."BRIGHT", "NAVMODE"}
HUD_NAV_MARSH.controllers      = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}, }		--режима навигации "МАРШ" - OVEL
AddElement(HUD_NAV_MARSH)
add_text_param(0, -0.8, "DEST_TEXT", "%0.1f", HUD_NAV_MARSH, mfd_strdefs_text1, "FONT_GREEN2", "CenterCenter")			-- дальность до ППМ - OVEL

add_text_param(-0.7 , 0.82 , "SSPEED"  , "%0.0f", HUD_NAV_MARSH, mfd_strdefs_text1, "FONT_GREEN2", 'RightCenter' )
create_rect(-0.8, 0.82, 0.13, 0.04, 0.003, HUD_NAV_MARSH, "DGREEN2", 'RightCenter')

add_text_param( 0.89, 0.82, "SALT_BARO" , "%0.0f" , HUD_NAV_MARSH, mfd_strdefs_text1, "FONT_GREEN2", 'RightCenter' )
create_rect(0.8, 0.82, 0.13, 0.04, 0.003, HUD_NAV_MARSH, "DGREEN2", 'RightCenter')


--ИНДИКАЦИЯ РЕЖИМА - "НАВ-ПОС" - OVEL
--***************************************
local DEST_NAV_VZV	 	   = create_hud_tex(MFD_HUD, 0, 0, 0, 0, nil, nil, nil)
DEST_NAV_VZV.name	       = create_guid_string()
DEST_NAV_VZV.init_pos 	   = {0, 0}  
DEST_NAV_VZV.parent_element = HUDNAVPAGECOMN.name
DEST_NAV_VZV.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "NAVMODE"}
DEST_NAV_VZV.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 2}, }
AddElement(DEST_NAV_VZV)
add_text_param(0, -0.8, "DEST_TEXT", "%0.1f", DEST_NAV_VZV, mfd_strdefs_text1, "FONT_GREEN2", "CenterCenter")

--	ИНДИКАЦИЯ КУРСО-ГЛИССАДНОЙ СИСТЕМЫ ПОСАДКИ "НАВ-ПОС" - OVEL
--****************************************************************
local hud_glide_marks	 = create_hud_tex(MFD_HUD, 7, 885, 197, 1067, ((7+197)/2), ((885+1067)/2),5.6)
hud_glide_marks.name	 = create_guid_string()
hud_glide_marks.init_pos = {-0.01, -0.75 }  
hud_glide_marks.parent_element = HUDNAVPAGECOMN.name
hud_glide_marks.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "NAVMODE"}
hud_glide_marks.controllers    = {{"opacity_using_parameter" ,0}, {"parameter_in_range",1,3},}
AddElement(hud_glide_marks)
AddElement(add_text(getLocale("C"), -0.13, 0.13, hud_glide_marks, mfd_strdefs_text1, "FONT_GREEN2", "LeftCenter"))
AddElement(add_text(getLocale("G"), 0.15, -0.15, hud_glide_marks, mfd_strdefs_text1, "FONT_GREEN2", "LeftCenter"))
add_text_param(0.55, 0, "DEST_TEXT", "%0.1f", hud_glide_marks, mfd_strdefs_text1, "FONT_GREEN2", "RightCenter")

local LndPath = 0.18
local VLndPath = create_line(0, 0, -0.5, 0.01, hud_glide_marks, "DGREEN2", {{0, LndPath}, {0,-LndPath}} )
VLndPath.element_params 	 = {"SU30MFD"..(SU30MFDID).."BRIGHT",  "MFD_GPATH_H", "NAVMODE"}
VLndPath.controllers    	 = {{"opacity_using_parameter", 0},  {"move_left_right_using_parameter",1, 0.0105 }, {"parameter_in_range",2,3},}
AddElement(VLndPath)

local HLndPath = create_line(0.01, 0, -0.5, 0.01, hud_glide_marks, "DGREEN2", {{-LndPath, 0}, {LndPath,0}} )
HLndPath.element_params 	 = {"SU30MFD"..(SU30MFDID).."BRIGHT",  "MFD_GPATH_V", "NAVMODE"}
HLndPath.controllers    	 = {{"opacity_using_parameter", 0},  {"move_up_down_using_parameter",1, 0.0105 }, {"parameter_in_range",2,3},}
AddElement(HLndPath)

--**************************

local hud_aircraft	= create_hud_tex( MFD_HUD, 11, 464, 552, 664, 282, 612)
hud_aircraft.name	= create_guid_string()
hud_aircraft.init_pos = { 0, 0}  
hud_aircraft.parent_element = HUDNAVPAGECOMN.name
hud_aircraft.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ADI_ROT"}
hud_aircraft.controllers    = {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, 1 }}
AddElement(hud_aircraft)

local FGEARPOS			= CreateElement "ceSimpleLineObject"
FGEARPOS.name			= create_guid_string()
FGEARPOS.material		= materials["DGREEN1"]
FGEARPOS.width			= 0.01
FGEARPOS.init_pos 		= {0.005, -0.05} 
FGEARPOS.vertices		= {{0, 0}, {0, -0.06}}
FGEARPOS.parent_element = hud_aircraft.name
FGEARPOS.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "HNoseLandingGear" }
FGEARPOS.controllers    = {{"opacity_using_parameter" ,0}, {"parameter_in_range", 1, 0.1, 1.1}}
AddElement(FGEARPOS)

local LGEARPOS = Copy(FGEARPOS)
LGEARPOS.init_pos 		= {-0.12, -0.11} 
LGEARPOS.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "HLeftMainLandingGear" }
LGEARPOS.controllers    = {{"opacity_using_parameter" ,0}, {"parameter_in_range", 1, 0.1, 1.1}}
AddElement(LGEARPOS)

local RGEARPOS = Copy(FGEARPOS)
RGEARPOS.init_pos 		= {0.13, -0.105} 
RGEARPOS.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "HRightMainLandingGear" }
RGEARPOS.controllers    = {{"opacity_using_parameter" ,0}, {"parameter_in_range", 1, 0.1, 1.1}}
AddElement(RGEARPOS)


--  ЛИНИЯ ПОД ШКАЛОЙ КУРСА - OVEL
--**********************************
local headingtape_indc_hline		= CreateElement "ceSimpleLineObject"
headingtape_indc_hline.name			= create_guid_string()
headingtape_indc_hline.material		= materials["DGREEN1"]
headingtape_indc_hline.width		= 0.007
headingtape_indc_hline.init_pos 	= { -0.03, 0.702} 		--OVEL
headingtape_indc_hline.vertices		= {{-0.4, 0}, {0.5, 0}}
headingtape_indc_hline.parent_element = HUDNAVPAGECOMN.name
headingtape_indc_hline.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT"}
headingtape_indc_hline.controllers    	= {{"opacity_using_parameter" ,0}}
AddElement(headingtape_indc_hline)

add_text_param(-0.66, 0.03, "HUD_IAS" , "%0.0f", headingtape_indc_hline, mfd_strdefs_text1 , "FONT_GREEN2", 'RightCenter' )
--add_text_param( 0.93, 0.03, "HUD_ALT"   , "%0.0f" , headingtape_indc_hline, mfd_strdefs_text1 , "FONT_GREEN2", 'RightCenter' )
add_text_param( 0.93, 0.03, "baro_alt"   , "%0.0f" , headingtape_indc_hline, mfd_strdefs_text1 , "FONT_GREEN2", 'RightCenter' )

--   ШКАЛА КУРСА - OVEL
--************************
headingtape_bg_clicp				 = CreateElement "ceSimpleLineObject"
headingtape_bg_clicp.name			 = create_guid_string()
headingtape_bg_clicp.material		 = materials["DGREEN1"]
headingtape_bg_clicp.width		 	 = 0.35
headingtape_bg_clicp.vertices	 	 = {{0, 0.2}, {0,0}}
headingtape_bg_clicp.init_pos        = {0, 0.67}
headingtape_bg_clicp.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL  
headingtape_bg_clicp.level			 = MFD_DEFAULT_LEVEL  
headingtape_bg_clicp.isvisible		 = false
headingtape_bg_clicp.parent_element  = HUDNAVPAGECOMN.name
AddElementp(headingtape_bg_clicp)

local headingtape_bg = create_hdg_textr_box(HEADINGTAPE1, 2, 1, 2870, 64, 11, 142.5)
headingtape_bg.name			= create_guid_string()
headingtape_bg.init_pos		= {0, 0.78}
headingtape_bg.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT",  "HUD_HDG",}
headingtape_bg.controllers	   = {{"opacity_using_parameter" ,0}, 
								  {"move_left_right_using_parameter" ,1,   -0.001495 },
								  }
headingtape_bg.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL  
headingtape_bg.level           = MFD_DEFAULT_LEVEL + 1
headingtape_bg.parent_element  = HUDNAVPAGECOMN.name
AddElementp(headingtape_bg)	

--  ИНДЕКС КУРСА под ШКАЛОЙ КУРСА
--*********************************
local headingtape_indc			= CreateElement "ceSimpleLineObject"
headingtape_indc.name			= create_guid_string()
headingtape_indc.material		= materials["DGREEN1"]
headingtape_indc.width			= 0.004
headingtape_indc.init_pos 		= { 0, 0.69} 
headingtape_indc.vertices		= {{0, 0}, {0, -0.05}}
headingtape_indc.parent_element = HUDNAVPAGECOMN.name
headingtape_indc.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT"}
headingtape_indc.controllers    = {{"opacity_using_parameter" ,0}}
AddElement(headingtape_indc)

--  ИНДИКАЦИЯ РАДИОВЫСОТЫ - OVEL
--********************************
local MFD_HUD_ALT_RDR          = CreateElement "ceSimple"
MFD_HUD_ALT_RDR.name	   	   = create_guid_string()
MFD_HUD_ALT_RDR.init_pos	   = {0, 0}
MFD_HUD_ALT_RDR.parent_element = HUDNAVPAGECOMN.name
MFD_HUD_ALT_RDR.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ControlAltRDR_1000"}
MFD_HUD_ALT_RDR.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}}
AddElement(MFD_HUD_ALT_RDR)
AddElement(add_text(getLocale("R "), 0.91, 0.65, MFD_HUD_ALT_RDR, mfd_strdefs_text1, "FONT_GREEN2", "LeftCenter"))
add_text_param(0.90, 0.65, "HUD_ALT_R", "%0.0f", MFD_HUD_ALT_RDR, mfd_strdefs_text1, "FONT_GREEN2", "RightCenter")		-- текущая радиовысота


--  ШКАЛА УГЛА ТАНГАЖА
--**********************
hud_pitch_nav_clicp1			 	 = CreateElement "ceSimpleLineObject"
hud_pitch_nav_clicp1.name			 = create_guid_string()
hud_pitch_nav_clicp1.material		 = materials["DGREEN"]
hud_pitch_nav_clicp1.width		 	 = 0.12
hud_pitch_nav_clicp1.vertices	     = {{0, 0.24}, {0, -0.26}}		-- (0, вверх), (0, вниз)
hud_pitch_nav_clicp1.init_pos        = {0.45, 0}
hud_pitch_nav_clicp1.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL  
hud_pitch_nav_clicp1.level			 = MFD_DEFAULT_LEVEL - 1
hud_pitch_nav_clicp1.isvisible		 = false
hud_pitch_nav_clicp1.parent_element  = HUDNAVPAGECOMN.name
AddElement(hud_pitch_nav_clicp1)

local hud_pitch_nav1		   = create_hud_tex(MFD_HUD, 1803, 5, 1932, 1388, nil, nil, nil)		-- шкала угла тангажа
hud_pitch_nav1.name			   = create_guid_string()
hud_pitch_nav1.init_pos		   = { 0.45, -0.06 }  
hud_pitch_nav1.parent_element  = HUDNAVPAGECOMN.name
hud_pitch_nav1.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL  
hud_pitch_nav1.level           = MFD_DEFAULT_LEVEL  + 1
hud_pitch_nav1.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "HUD_PITCH"}
hud_pitch_nav1.controllers     = {{"opacity_using_parameter" , 0}, {"move_up_down_using_parameter", 1, -0.04}}
AddElement(hud_pitch_nav1)	

-- ИНДИКАЦИЯ КУРСА НА ППМ
--**************************
local wp_indicator			= create_hud_tex(MFD_HUD, 327, 298, 389, 360, 359, 298, 3.8)		-- индекс курса на ППМ (стрелка)
wp_indicator.name			= create_guid_string()
wp_indicator.init_pos		= {0, 0.7} 
wp_indicator.parent_element = HUDNAVPAGECOMN.name
wp_indicator.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CURRENT-WP-DECAL"}
wp_indicator.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, -0.00234}}
AddElement(wp_indicator)

local wp_indicator_offset 		   = CreateElement "ceSimple"
wp_indicator_offset.name  		   = create_guid_string()
wp_indicator_offset.init_pos	   = {0, -0.145}   
wp_indicator_offset.parent_element = wp_indicator.name
wp_indicator_offset.element_params = {"CURRENT-WP-DECAL-VIS" }
wp_indicator_offset.controllers    = {{"parameter_in_range", 0, 1}}
AddElement(wp_indicator_offset)

create_rect(0, 0.01, 0.09, 0.05, 0.002, wp_indicator_offset, "DGREEN2")
add_text_param(0, 0.01, "CURRENT-WP-HDG", "%0.0f", wp_indicator_offset, mfd_strdefs_text1, "FONT_GREEN2", 'CenterCenter')		-- индикация цифрового курса на ППМ (в прямоугольнике)


-- ИНДИКАТОР ВЕРТИКАЛЬНОЙ СКОРОСТИ
--***********************************
local clamb_rate_inc	= create_hud_tex( HUDELEMENT, 458, 2, 683, 375,nil,nil,3.0)
clamb_rate_inc.name	= create_guid_string()
clamb_rate_inc.init_pos = {0.8, 0}  
clamb_rate_inc.parent_element = HUDNAVPAGECOMN.name
clamb_rate_inc.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT"}
clamb_rate_inc.controllers    	= {{"opacity_using_parameter" ,0}}
AddElement(clamb_rate_inc)

local clamb_rate_inc_arrow	= create_hud_tex( HUDELEMENT, 122, 420, 284, 451, 284, 436, 3.0)
clamb_rate_inc_arrow.name	= create_guid_string()
clamb_rate_inc_arrow.init_pos = { 0.11, 0.005}  
clamb_rate_inc_arrow.parent_element = clamb_rate_inc.name
clamb_rate_inc_arrow.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "HUD_VCR"}
clamb_rate_inc_arrow.controllers    	= {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, -math.rad(90)/30 }}
AddElement(clamb_rate_inc_arrow)

local clamb_rate_inc_txt 			= CreateElement "ceSimple"
clamb_rate_inc_txt.name  			= create_guid_string()
clamb_rate_inc_txt.init_pos			= {-0.28, 0}  
clamb_rate_inc_txt.parent_element 	= clamb_rate_inc_arrow.name
clamb_rate_inc_txt.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "HUD_VCR"}
clamb_rate_inc_txt.controllers    	= {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, math.rad(90)/30 }}
AddElement(clamb_rate_inc_txt)

add_text_param(0, 0, "HUD_VCR_TXT"  , "%0.0f", clamb_rate_inc_txt, mfd_strdefs_text1, "FONT_GREEN2")

-- ЛИНИЯ ГОРИЗОНТА
--*******************
local HorizLine			 = CreateElement "ceSimpleLineObject"
HorizLine.name			 = create_guid_string()
HorizLine.material		 = materials["DGREEN2"]
HorizLine.width			 = 0.004
HorizLine.init_pos 		 = {0, 0.06}
HorizLine.vertices		 = {{-0.4, 0}, {0.4, 0}}
HorizLine.parent_element = HUDNAVPAGECOMN.name
HorizLine.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "LINE_HORIZ_VIS", "HUD_ROLL", "HUD_PITCH"}
HorizLine.controllers    = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}, {"rotate_using_parameter", 2, 1 }, {"move_up_down_using_parameter", 3, -0.53}}
AddElement(HorizLine)

--    УВОД - OVEL
--******************

-- индикация "УВОД"
local hud_RECOVER_WARN = add_text(getLocale("RECOV\nLVLNG"), 0, 0.3, HUDNAVPAGECOMN, mfd_strdefs_text1, "FONT_GREEN2", 'CenterCenter')
hud_RECOVER_WARN.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "PARAM_RECOVER_WARN" }
hud_RECOVER_WARN.controllers = {{"opacity_using_parameter" ,0}, {"parameter_in_range", 1, 1}}
AddElement(hud_RECOVER_WARN)

-- стрелка к индикации "УВОД"
local hud_RECOVER_WARN_arrow          = create_mfd_tex(MFD_HUD, 380, 359, 457, 459, nil, nil, nil)    -- стрелка к индикации "УВОД"
hud_RECOVER_WARN_arrow.name	          = create_guid_string()
hud_RECOVER_WARN_arrow.init_pos       = {0, 0.45}  
hud_RECOVER_WARN_arrow.parent_element = HUDNAVPAGECOMN.name
hud_RECOVER_WARN_arrow.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "PARAM_RECOVER_WARN"}
hud_RECOVER_WARN_arrow.controllers    = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
AddElement(hud_RECOVER_WARN_arrow)

-- индикация "УВОД ОТКЛ"
local hud_ESC_WARN = add_text(getLocale("ESC OFF"), 0.7, -0.5, HUDNAVPAGECOMN, mfd_strdefs_text1, "FONT_GREEN2", 'CenterCenter')
hud_ESC_WARN.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "PARAM_ESC_WARN" }
hud_ESC_WARN.controllers = {{"opacity_using_parameter" ,0},{"parameter_in_range",1,1}}
AddElement(hud_ESC_WARN)


-- Индекс тяги и форсажа (>  <)
--*******************************
local hacc_indicator_base 			= CreateElement "ceSimple"
hacc_indicator_base.name  			= create_guid_string()
hacc_indicator_base.init_pos		= {0, 0}   
hacc_indicator_base.parent_element 	= HUDNAVPAGECOMN.name
hacc_indicator_base.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "acc_on_v", 'GUNMODE'}
hacc_indicator_base.controllers    	= {{'opacity_using_parameter', 0},
										{"move_up_down_using_parameter", 1, 0.01},
										{'parameter_compare_with_number', 2, 0}
									}
AddElement(hacc_indicator_base)

local hacc_indicator_l			= create_mfd_tex(MFD_HUD, 10, 364, 55, 407)		-- Индекс тяги
hacc_indicator_l.name			= create_guid_string()
hacc_indicator_l.init_pos		= {-0.58, 0}     
hacc_indicator_l.parent_element = hacc_indicator_base.name
hacc_indicator_l.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "acc_blink"}
hacc_indicator_l.controllers    = {{"opacity_using_parameter" ,0},{'parameter_compare_with_number', 1, 1}}
AddElement(hacc_indicator_l)

local hacc_indicator_r	  = Copy(hacc_indicator_l)
hacc_indicator_r.init_rot = {180, 0} 
hacc_indicator_r.init_pos = {0.58, 0} 
AddElement(hacc_indicator_r)

local hacc_indicator_l_burn 		 = Copy(hacc_indicator_l)
hacc_indicator_l_burn.init_pos 		 = {-0.62, 0}  
hacc_indicator_l_burn.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "acc_blink", "leftBurnerState"}
hacc_indicator_l_burn.controllers 	 = {{"opacity_using_parameter" ,0}, {'parameter_compare_with_number', 1, 1}, {'parameter_compare_with_number', 2, 1}}
AddElement(hacc_indicator_l_burn)

local hacc_indicator_r_burn 		 = Copy(hacc_indicator_l_burn)
hacc_indicator_r_burn.init_rot 		 = {180, 0}
hacc_indicator_r_burn.init_pos 		 = {0.62, 0} 
hacc_indicator_r_burn.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "acc_blink", "rightBurnerState"}
hacc_indicator_r_burn.controllers 	 = {{"opacity_using_parameter" ,0}, {'parameter_compare_with_number', 1, 1}, {'parameter_compare_with_number', 2, 1}}
AddElement(hacc_indicator_r_burn)

--  ИНДЕКС НАПРАВЛЕНИЯ САМОЛЕТА - OVEL
--***************************************
local pth_indicator_circle				= create_hud_tex(MFD_HUD, 241, 2, 288, 49, 264, 25)		-- индекс направления (круг)
pth_indicator_circle.name				= create_guid_string()
pth_indicator_circle.parent_element 	= HUDNAVPAGECOMN.name
pth_indicator_circle.init_pos			= {0, 0.4}
pth_indicator_circle.element_params 	= {"HUD_FPM_SLIDE", "HUD_FPM_VERT", "HUD_DRIFT_CO", "SU30MFD"..(SU30MFDID).."BRIGHT", 'GUNMODE', "INDEX_FLY_VIS"}
pth_indicator_circle.controllers 	 	= {{"move_left_right_using_parameter", 0, 0.01}, 
											{"move_up_down_using_parameter", 1, 0.01}, 
											{"parameter_compare_with_number", 2, 0}, 
											{"opacity_using_parameter", 3},
											{'parameter_compare_with_number', 4, 0},
											{"parameter_in_range", 5, 1}
										   }									   
AddElement(pth_indicator_circle)

local pth_indicator_cross				= create_hud_tex(MFD_HUD, 30, 10, 179, 66, 105, 62)		-- силуэт самолета
pth_indicator_cross.name				= create_guid_string()
pth_indicator_cross.init_pos			= {0, 0}
pth_indicator_cross.parent_element 		= pth_indicator_circle.name
pth_indicator_cross.element_params 		= {"FPM_cross", "SU30MFD"..(SU30MFDID).."BRIGHT"}
pth_indicator_cross.controllers 		= {--[[{"parameter_compare_with_number", 0, 1}, ]]{"opacity_using_parameter", 1}}
AddElement(pth_indicator_cross)


-- ИНДИКАТОР ПЕРЕГРУЗКИ
--*************************

local gforce_indi_bg 			= CreateElement "ceSimple"
gforce_indi_bg.name  			= create_guid_string()
gforce_indi_bg.init_pos			= {-0.8, 0.5}  
gforce_indi_bg.parent_element 	= HUDNAVPAGECOMN.name
AddElement(gforce_indi_bg)

gforce_indi = AddCircle_b2(0,0, 0.1, 7, false, nil, "DGREEN1")
gforce_indi.parent_element = gforce_indi_bg.name
gforce_indi.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT" }
gforce_indi.controllers    = {{"opacity_using_parameter" ,0} }
AddElement(gforce_indi)	
 
add_text_param(0,0,"HUD_VAC", "%0.1f", gforce_indi_bg, mfd_strdefs_text1, "FONT_GREEN2")


--механизм отображения положительной перегрузки
gforce_indicator_mask_0_5			      = CreateElement "ceSimpleLineObject"
gforce_indicator_mask_0_5.name			  = create_guid_string()
gforce_indicator_mask_0_5.material		  = materials["DGREEN"]
gforce_indicator_mask_0_5.width		 	  = 0.09
gforce_indicator_mask_0_5.vertices	 	  = {{0, 0.35}, {0,0}}
gforce_indicator_mask_0_5.init_pos        = {0.095, -0.17}
gforce_indicator_mask_0_5.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "GFORCE_0_5"}
gforce_indicator_mask_0_5.controllers     = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
gforce_indicator_mask_0_5.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL  
gforce_indicator_mask_0_5.level			  = MFD_DEFAULT_LEVEL - 1
gforce_indicator_mask_0_5.isvisible		  = false
gforce_indicator_mask_0_5.parent_element  = gforce_indi.name
AddElement(gforce_indicator_mask_0_5)

gforce_indicator_mask_5_10		           = CreateElement "ceSimpleLineObject"
gforce_indicator_mask_5_10.name			   = create_guid_string()
gforce_indicator_mask_5_10.material		   = materials["DGREEN"]
gforce_indicator_mask_5_10.width		   = 0.09
gforce_indicator_mask_5_10.vertices	 	   = {{0, 0.35}, {0,0}}
gforce_indicator_mask_5_10.init_pos        = {-0.087, -0.17}
gforce_indicator_mask_5_10.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "GFORCE_5_10"}
gforce_indicator_mask_5_10.controllers     = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
gforce_indicator_mask_5_10.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL  
gforce_indicator_mask_5_10.level		   = MFD_DEFAULT_LEVEL - 1
gforce_indicator_mask_5_10.isvisible	   = false
gforce_indicator_mask_5_10.parent_element  = gforce_indi.name
AddElement(gforce_indicator_mask_5_10)

gforce_indicator_circle				= create_hud_tex(MFD_HUD, 334, 1109, 467, 1366, 463, 1238)
gforce_indicator_circle.name		    = create_guid_string()
gforce_indicator_circle.init_pos 	    = {0, 0}  
gforce_indicator_circle.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "HUD_VAC"}
gforce_indicator_circle.controllers     = {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(360/10)}, }
gforce_indicator_circle.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL  
gforce_indicator_circle.level           = MFD_DEFAULT_LEVEL + 1
gforce_indicator_circle.parent_element  = gforce_indi.name
AddElement(gforce_indicator_circle)

gforce_circle_180				  = create_hud_tex(MFD_HUD, 721, 1109, 829, 1366, 721, 1238)
gforce_circle_180.name		      = create_guid_string()
gforce_circle_180.init_pos 	      = {0, 0}  
gforce_circle_180.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "GFORCE_5_10"}
gforce_circle_180.controllers     = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
gforce_circle_180.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL  
gforce_circle_180.level           = MFD_DEFAULT_LEVEL + 1
gforce_circle_180.parent_element  = gforce_indi.name
AddElement(gforce_circle_180)

--механизм отображения отрицательной перегрузки
gforce_indicator_mask_0		            = CreateElement "ceSimpleLineObject"
gforce_indicator_mask_0.name		    = create_guid_string()
gforce_indicator_mask_0.material	    = materials["DGREEN"]
gforce_indicator_mask_0.width		    = 0.09
gforce_indicator_mask_0.vertices	    = {{0, 0.35}, {0,0}}
gforce_indicator_mask_0.init_pos        = {-0.095, -0.17}
gforce_indicator_mask_0.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "GFORCE_0"}
gforce_indicator_mask_0.controllers     = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
gforce_indicator_mask_0.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL
gforce_indicator_mask_0.level			= MFD_DEFAULT_LEVEL - 1
gforce_indicator_mask_0.isvisible		= false
gforce_indicator_mask_0.parent_element  = gforce_indi.name
AddElement(gforce_indicator_mask_0)

gforce_indicator_circle_0				  = create_hud_tex(MFD_HUD, 485, 1109, 599, 1366, 490, 1238)
gforce_indicator_circle_0.name		      = create_guid_string()
gforce_indicator_circle_0.init_pos 	      = {0, 0}  
gforce_indicator_circle_0.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "HUD_VAC", "GFORCE_0"}
gforce_indicator_circle_0.controllers     = {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(360/10)}, {"parameter_compare_with_number", 2, 1} }
gforce_indicator_circle_0.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL  
gforce_indicator_circle_0.level           = MFD_DEFAULT_LEVEL + 1
gforce_indicator_circle_0.parent_element  = gforce_indi.name
AddElement(gforce_indicator_circle_0)

--******************************************

local aoa_indicator				= create_hud_tex(MFD_HUD, 330, 2, 450, 286,nil,nil,3.0)
aoa_indicator.name				= create_guid_string()
aoa_indicator.init_pos			= {-0.9, -0.75}  
aoa_indicator.parent_element  	= HUDNAVPAGECOMN.name
aoa_indicator.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "TVC_STATE"}
aoa_indicator.controllers    	= {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}}
AddElement(aoa_indicator)

local aoa_aicraft				= create_hud_tex(MFD_HUD, 1, 213, 280, 286, 700, 286,3.0)
aoa_aicraft.name				= create_guid_string()
aoa_aicraft.init_pos			= {0.74, -0.07}  
aoa_aicraft.parent_element  	= aoa_indicator.name
aoa_aicraft.element_params 		= {"SU30MFD"..(SU30MFDID).."BRIGHT", "TVC_STATE", "HUD_AOA"}
aoa_aicraft.controllers    		= {{"opacity_using_parameter" ,0}, {"parameter_in_range", 1, 0}, {"rotate_using_parameter",1, -math.rad(45)/90 }}
AddElement(aoa_aicraft)

local aoa_indicator_360			 = create_hud_tex(MFD_HUD, 4, 1092, 291, 1379)		-- шкала положения самолета 360 градусов - в режиме "СДУ маневр"
aoa_indicator_360.name			 = create_guid_string()
aoa_indicator_360.init_pos		 = {-0.75, -0.75}  
aoa_indicator_360.parent_element = HUDNAVPAGECOMN.name
aoa_indicator_360.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "TVC_STATE"}
aoa_indicator_360.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(aoa_indicator_360)

local aoa_aicraft_360		   = create_hud_tex(MFD_HUD, 242, 864, 488, 929, 365, 924)		-- силуэт самолета - индекс угла атаки (в режиме "СДУ маневр")
aoa_aicraft_360.name		   = create_guid_string()
aoa_aicraft_360.init_pos	   = {0, 0}  
aoa_aicraft_360.parent_element = aoa_indicator_360.name
aoa_aicraft_360.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "TVC_STATE", "HUD_AOA360"}
aoa_aicraft_360.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}, {"rotate_using_parameter", 2, -math.rad(180)/180 }}
AddElement(aoa_aicraft_360)
  
----------------------------------------------------------------------------

AddMenuOption(0, SUB_PAGE_NAME[SUB_PAGE_ID.VSD] , MFD_HUD_BASE, SUB_PAGE_ID.VSD)
AddMenuOption(1, SUB_PAGE_NAME[SUB_PAGE_ID.TSD] , MFD_HUD_BASE, SUB_PAGE_ID.TSD)
AddMenuOption(2, SUB_PAGE_NAME[SUB_PAGE_ID.RWR] , MFD_HUD_BASE, SUB_PAGE_ID.RWR)
AddMenuOption(3, SUB_PAGE_NAME[SUB_PAGE_ID.MFWS], MFD_HUD_BASE, SUB_PAGE_ID.MFWS)
AddMenuOption(4, SUB_PAGE_NAME[SUB_PAGE_ID.MASD], MFD_HUD_BASE, SUB_PAGE_ID.MASD)
AddMenuOption(22, SUB_PAGE_NAME[SUB_PAGE_ID.HUD] , MFD_HUD_BASE, SUB_PAGE_ID.HUD)
 