dofile(LockOn_Options.script_path.."HUD/Indicator_mk/HUD_definitions.lua")

local hud_init_pos = {0,0}

local HUDNAVPAGECOMN = CreateElement "ceSimple"
HUDNAVPAGECOMN.name  = create_guid_string()
HUDNAVPAGECOMN.init_pos			= hud_init_pos 
HUDNAVPAGECOMN.element_params 	= {"VVMODE" }
HUDNAVPAGECOMN.controllers    	= {{"parameter_in_range",0,2}}
AddElementHUD(HUDNAVPAGECOMN)

local HUDNAVPAGECOMN1 = CreateElement "ceSimple"
HUDNAVPAGECOMN1.name  = create_guid_string()
HUDNAVPAGECOMN1.init_pos			= hud_init_pos 
-- HUDNAVPAGECOMN1.element_params 	= {"VVMODE" }
-- HUDNAVPAGECOMN1.controllers    	= {{"parameter_in_range",0,2}}
AddElementHUD(HUDNAVPAGECOMN1)

local HUDCNAVPAGE = CreateElement "ceSimple"
HUDCNAVPAGE.name  = create_guid_string()
HUDCNAVPAGE.init_pos			= hud_init_pos 
HUDCNAVPAGE.element_params 	= { "CURMODE"}
-- Su-34: Fahrt, Hoehe und Kurs in allen Modi (NAV, A/A, A/G), nicht nur in NAV
HUDCNAVPAGE.controllers    	= {{"parameter_in_range",0,0.5,3.5}}
AddElementHUD(HUDCNAVPAGE)

AddElementHUD(add_text_param(0.7,-1.0,"MODETXT"   , "%s", HUDNAVPAGECOMN, HUD_strdefs_text1))
AddElementHUD(add_text_param(0.7,-1.1,"MODENAVTXT", "%s", HUDCNAVPAGE, HUD_strdefs_text1))

local hud_NWS = add_text(getLocale("NWS"),-0.9, -0.3, HUDNAVPAGECOMN1, HUD_strdefs_text1)
hud_NWS.element_params 	= { "UFC1HUDBRT", "NOSEWS_STATE" }
hud_NWS.controllers = {{"opacity_using_parameter" ,0},{"parameter_in_range",1,1}}
AddElementHUD(hud_NWS) 
 
local hud_RFM_BG = CreateElement "ceSimple"
hud_RFM_BG.name  = create_guid_string()
hud_RFM_BG.init_pos			= {-0.9, -0.47}  
hud_RFM_BG.parent_element = HUDNAVPAGECOMN1.name
hud_RFM_BG.element_params 	= {"RFMODE"}
hud_RFM_BG.controllers    	= {{"parameter_in_range",0,1}, }
AddElementHUD(hud_RFM_BG)

local hud_RFM1 = add_text(getLocale("RFM\nOFF"),0,0, hud_RFM_BG, HUD_strdefs_text1)
hud_RFM1.element_params = { "UFC1HUDBRT", "FCS_Refuel_Mode" }
hud_RFM1.controllers = {{"opacity_using_parameter" ,0},{"parameter_in_range",1,0}}
AddElementHUD(hud_RFM1) 

local hud_RFM1 = add_text(getLocale("RFM\nON"),0,0, hud_RFM_BG, HUD_strdefs_text1)
hud_RFM1.element_params = { "UFC1HUDBRT", "FCS_Refuel_Mode" }
hud_RFM1.controllers = {{"opacity_using_parameter" ,0},{"parameter_in_range",1,1}}
AddElementHUD(hud_RFM1) 

local hud_RFM1 = add_text(getLocale("RFM\nON"),0,0, hud_RFM_BG, HUD_strdefs_text1)
hud_RFM1.element_params = { "UFC1HUDBRT", "FCS_Refuel_Mode" }
hud_RFM1.controllers = {{"opacity_using_parameter" ,0},{"parameter_in_range",1,2}}
AddElementHUD(hud_RFM1) 


local w_aircraft_indicator			= create_mfd_tex( HUDELEMENT, 16, 141, 238, 202)
w_aircraft_indicator.name				= create_guid_string()
w_aircraft_indicator.init_pos			= {0, 0}  
w_aircraft_indicator.parent_element  	= HUDNAVPAGECOMN.name
w_aircraft_indicator.element_params 	= {"UFC1HUDBRT"}
w_aircraft_indicator.controllers    	= {{"opacity_using_parameter" ,0}}
AddElementHUD(w_aircraft_indicator)

local HUDNAVPAGE = CreateElement "ceSimple"
HUDNAVPAGE.name  = create_guid_string()
HUDNAVPAGE.init_pos			= hud_init_pos 
HUDNAVPAGE.element_params 	= {"VVMODE", "CURMODE"}
HUDNAVPAGE.controllers    	= {{"parameter_in_range",0,2}, {"parameter_in_range",1,1}}
AddElementHUD(HUDNAVPAGE)

local lineSize = aspect + 0.8
local HorizLine			= CreateElement "ceSimpleLineObject"
HorizLine.name			= create_guid_string()
HorizLine.material		= materials["DGREEN"]
HorizLine.width			= 0.004
HorizLine.init_pos 		= { 0, -0.27} 
HorizLine.vertices		= {{-lineSize, 0}, {lineSize, 0}}
HorizLine.parent_element = HUDNAVPAGE.name
HorizLine.element_params = {"UFC1HUDBRT", "HUD_ROLL", "HUD_PITCH"}
HorizLine.controllers    = {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, 1 }, {"move_up_down_using_parameter",2,  -0.53},}
-- AddElementHUD(HorizLine)

--******* 
HLDGLINE				 = CreateElement "ceSimpleLineObject"
HLDGLINE.name			 = create_guid_string()
HLDGLINE.material		 =  MakeMaterial(nil, {0,100,0, 255})
HLDGLINE.width			 = 1
HLDGLINE.parent_element  = HUDNAVPAGE.name
HLDGLINE.vertices	 	 =  {{18, 0}, {-18,0}}
HLDGLINE.init_pos        = {0,-160}
HLDGLINE.element_params  = { "ADI_V", "NAVMODE", "UFC1HUDBRT"}
HLDGLINE.controllers	 = {{"move_up_down_using_parameter"		,0, -0.01 },
							{"parameter_in_range",1,3},
							{"opacity_using_parameter",2} 
							}
-- AddElementHUD(HLDGLINE)

--******* 
local yglide = -1.25
local hud_glide_marks	 = create_mfd_tex( HUDELEMENT, 7, 885, 197, 1066,nil,nil,5.4)
hud_glide_marks.name	 = create_guid_string()
hud_glide_marks.init_pos = { -0.01, yglide + 0.002 }  
hud_glide_marks.parent_element = HUDNAVPAGE.name
hud_glide_marks.element_params = {"UFC1HUDBRT", "NAVMODE"}
hud_glide_marks.controllers    = {{"opacity_using_parameter" ,0}, {"parameter_in_range",1,3},}
AddElementHUD(hud_glide_marks)

local LndPath = 0.21
local VLndPath = create_line(0, yglide, -0.5, 0.01, HUDNAVPAGE, "DGREEN", {{0, LndPath}, {0,-LndPath}} )
VLndPath.element_params 	 = {"UFC1HUDBRT",  "MFD_GPATH_H", "NAVMODE"}
VLndPath.controllers    	 = {{"opacity_using_parameter", 0},  {"move_left_right_using_parameter",1, 0.0105 }, {"parameter_in_range",2,3},}
AddElementHUD(VLndPath)

local HLndPath = create_line(0, yglide, -0.5, 0.01, HUDNAVPAGE, "DGREEN", {{-LndPath, 0}, {LndPath,0}} )
HLndPath.element_params 	 = {"UFC1HUDBRT",  "MFD_GPATH_V", "NAVMODE"}
HLndPath.controllers    	 = {{"opacity_using_parameter", 0},  {"move_up_down_using_parameter",1, 0.0105 }, {"parameter_in_range",2,3},}
AddElementHUD(HLndPath)

--[[
local hud_vslide_marks	 = create_mfd_tex( HUDELEMENT, 6, 853, 211, 882,nil,nil,5.7)
hud_vslide_marks.name	 = create_guid_string()
hud_vslide_marks.init_pos = { -0.01, yglide - 0.3 }  
hud_vslide_marks.parent_element = HUDNAVPAGE.name
hud_vslide_marks.element_params = {"UFC1HUDBRT", "NAVMODE"}
hud_vslide_marks.controllers    = {{"opacity_using_parameter" ,0}, {"parameter_in_range",1,3},}
AddElementHUD(hud_vslide_marks)
]]

AddElementHUD(add_text_param(0,-1.75,"CURRENTDESTTEXT", "%s", HUDCNAVPAGE, HUD_strdefs_1))

--**************************
local pth_indicator_circle				= create_mfd_tex( HUDELEMENT, 242, 3, 313, 74, 277, 38)
pth_indicator_circle.name				= create_guid_string()
pth_indicator_circle.init_pos			= {0, 0.0255}
pth_indicator_circle.parent_element = HUDNAVPAGE.name
pth_indicator_circle.element_params 	= {"HUD_FPM_SLIDE", "HUD_FPM_VERT", "HUD_DRIFT_CO", "UFC1HUDBRT", 'GUNMODE'}
pth_indicator_circle.controllers 	 	= {{"move_left_right_using_parameter", 0, 0.01}, 
								{"move_up_down_using_parameter", 1, 0.01}, 
								{"parameter_compare_with_number",2,0}, 
								{"opacity_using_parameter", 3},
								{'parameter_compare_with_number', 4, 0}
							   }
AddElementHUD(pth_indicator_circle)

local pth_indicator_cross				= create_mfd_tex( HUDELEMENT, 6, 6, 236, 75, 119, 71)
pth_indicator_cross.name				= create_guid_string()
pth_indicator_cross.init_pos			= {0, 0.0}
pth_indicator_cross.parent_element 		= pth_indicator_circle.name
pth_indicator_cross.element_params 		= {"FPM_cross", "UFC1HUDBRT"}
pth_indicator_cross.controllers 		= {{"parameter_compare_with_number", 0, 1}, {"opacity_using_parameter", 1}}
AddElementHUD(pth_indicator_cross)

local hacc_indicator_base 			= CreateElement "ceSimple"
hacc_indicator_base.name  			= create_guid_string()
hacc_indicator_base.init_pos		= {0.0, -0.0}   
hacc_indicator_base.parent_element 	= pth_indicator_circle.name
hacc_indicator_base.element_params 	= {"acc_on_v"}
hacc_indicator_base.controllers    	= {{"move_up_down_using_parameter", 0, 0.01}}
AddElementHUD(hacc_indicator_base)

local hacc_indicator_l				= create_mfd_tex( HUDELEMENT, 16, 360, 106, 460)
hacc_indicator_l.name				= create_guid_string()
hacc_indicator_l.init_pos			= {-0.6, 0}  
hacc_indicator_l.parent_element  	= hacc_indicator_base.name
hacc_indicator_l.element_params 	= {"UFC1HUDBRT", "acc_blink"}
hacc_indicator_l.controllers    	= {{"opacity_using_parameter" ,0},{'parameter_compare_with_number', 1, 1}}
AddElementHUD(hacc_indicator_l)

local hacc_indicator_r		= Copy(hacc_indicator_l)
hacc_indicator_r.init_rot 	= {180, 0} 
hacc_indicator_r.init_pos	= {0.57, 0}  
AddElementHUD(hacc_indicator_r)
--
local hacc_indicator_l_burn 			= Copy(hacc_indicator_l)
hacc_indicator_l_burn.init_pos 			= {-0.66, 0}
hacc_indicator_l_burn.element_params 	= {"UFC1HUDBRT", "acc_blink", "leftBurnerState"}
hacc_indicator_l_burn.controllers 		= {{"opacity_using_parameter" ,0}, {'parameter_compare_with_number', 1, 1}, {'parameter_compare_with_number', 2, 1}}
AddElementHUD(hacc_indicator_l_burn)

local hacc_indicator_r_burn 			= Copy(hacc_indicator_l_burn)
hacc_indicator_r_burn.init_rot 			= {180, 0}
hacc_indicator_r_burn.init_pos 			= {0.63, 0}
hacc_indicator_r_burn.element_params 	= {"UFC1HUDBRT", "acc_blink", "rightBurnerState"}
hacc_indicator_r_burn.controllers 		= {{"opacity_using_parameter" ,0}, {'parameter_compare_with_number', 1, 1}, {'parameter_compare_with_number', 2, 1}}
AddElementHUD(hacc_indicator_r_burn)

local FGEARPOS			= CreateElement "ceSimpleLineObject"
FGEARPOS.name			= create_guid_string()
FGEARPOS.material		= materials["DGREEN"]
FGEARPOS.width			= 0.007
FGEARPOS.init_pos 		= {0,-0.05} 
FGEARPOS.vertices		= {{0, 0}, {0,-0.04}}
FGEARPOS.parent_element = pth_indicator_circle.name
FGEARPOS.element_params = {"UFC1HUDBRT", "HNoseLandingGear" }
FGEARPOS.controllers    = {{"opacity_using_parameter" ,0}, {"parameter_in_range",1,1},}
AddElementHUD(FGEARPOS)

local LGEARPOS = Copy(FGEARPOS)
LGEARPOS.init_pos 		= {-0.12, 0} 
LGEARPOS.element_params = {"UFC1HUDBRT", "HLeftMainLandingGear" }
LGEARPOS.controllers    = {{"opacity_using_parameter" ,0}, {"parameter_in_range",1,1},}
AddElementHUD(LGEARPOS)

local RGEARPOS = Copy(FGEARPOS)
RGEARPOS.init_pos 		= {0.12, 0} 
RGEARPOS.element_params = {"UFC1HUDBRT", "HRightMainLandingGear" }
RGEARPOS.controllers    = {{"opacity_using_parameter" ,0}, {"parameter_in_range",1,1},}
AddElementHUD(RGEARPOS)

--**************************
local hud_RECOVER_WARN = add_text(getLocale("RECOV\nLVLNG"),0.1, -0.66	, HUDNAVPAGECOMN,nil,'CenterCenter')
hud_RECOVER_WARN.element_params = { "UFC1HUDBRT", "PARAM_RECOVER_WARN" }
hud_RECOVER_WARN.controllers = {{"opacity_using_parameter" ,0},{"parameter_in_range",1,1}}
AddElementHUD(hud_RECOVER_WARN)

local hud_ESC_WARN = add_text(getLocale("ESC OFF"), 1.15, -1.45	, HUDNAVPAGECOMN,nil,'CenterCenter')
hud_ESC_WARN.element_params = { "UFC1HUDBRT", "PARAM_ESC_WARN" }
hud_ESC_WARN.controllers = {{"opacity_using_parameter" ,0},{"parameter_in_range",1,1}}
AddElementHUD(hud_ESC_WARN)

--**********************
local HUDCSHOW_IAS = CreateElement "ceSimple"
HUDCSHOW_IAS.name  = create_guid_string()
HUDCSHOW_IAS.init_pos			= hud_init_pos 
HUDCSHOW_IAS.element_params 	= { "HUDCSHOWIAS"}
HUDCSHOW_IAS.parent_element 	= HUDNAVPAGECOMN.name
HUDCSHOW_IAS.controllers    	= {{"parameter_in_range",0,1}}
AddElementHUD(HUDCSHOW_IAS)

local HUDCSHOW_TAS = CreateElement "ceSimple"
HUDCSHOW_TAS.name  = create_guid_string()
HUDCSHOW_TAS.init_pos			= hud_init_pos 
HUDCSHOW_TAS.element_params 	= { "HUDCSHOWIAS"}
HUDCSHOW_TAS.controllers    	= {{"parameter_in_range",0,0}}
AddElementHUD(HUDCSHOW_TAS)

local headingtape_indc_hline		= CreateElement "ceSimpleLineObject"
headingtape_indc_hline.name			= create_guid_string()
headingtape_indc_hline.material		= materials["DGREEN"]
headingtape_indc_hline.width		= 0.007
headingtape_indc_hline.init_pos 	= { 0, 0.58} 
headingtape_indc_hline.vertices		= {{-0.4, 0}, {0.5, 0}}
--headingtape_indc_hline.parent_element = HUDNAVPAGECOMN.name
headingtape_indc_hline.parent_element = HUDCNAVPAGE.name		--OVEL
headingtape_indc_hline.element_params 	= {"UFC1HUDBRT"}
headingtape_indc_hline.controllers    	= {{"opacity_using_parameter" ,0}}
AddElementHUD(headingtape_indc_hline)

AddElementHUD(add_text_param(-0.6 , 0.15 , "SSPEED"  , "%0.0f", headingtape_indc_hline, HUD_strdefs_text1, nil, 'RightCenter' ))

--AddElementHUD(add_text_param(-0.6 , 0.58+0.05 , "CUR_IAS" , "%0.0f", HUDCSHOW_IAS, HUD_strdefs_text , nil, 'RightCenter' ))
AddElementHUD(add_text_param(-0.6 , 0.58+0.05 , "CUR_IAS" , "%0.0f", HUDCNAVPAGE, HUD_strdefs_text , nil, 'RightCenter' ))
--AddElementHUD(add_text_param(-0.6 , 0.58+0.05 , "CUR_TAS" , "%0.0fT", HUDCSHOW_TAS, HUD_strdefs_text , nil, 'RightCenter' ))

AddElementHUD(add_text_param(-0.62, -0.05, "CUR_MACH", "%0.1f", headingtape_indc_hline, HUD_strdefs_text1, nil, 'RightCenter' ))

AddElementHUD(add_text_param( 1.0, 0.15, "SALT_BARO", "%0.0f", headingtape_indc_hline, HUD_strdefs_text1, nil, 'RightCenter' ))
AddElementHUD(add_text_param( 1.0, 0.05, "HUD_ALT", "%0.0f"  , headingtape_indc_hline, HUD_strdefs_text , nil, 'RightCenter' ))
-- AddElementHUD(add_text_param( 1.0, 0.05, "HUD_ALT_R" , "%0.0fR", headingtape_indc_hline, HUD_strdefs_text, nil, 'RightCenter' ))

--[[
--  ИНДИКАЦИЯ "О2 остаток менее 15%" - OVEL
--*******************************************

local OxygenLow 		 = create_mfd_tex(HUDELEMENT, 256, 980, 348, 1069, nil, nil, 6)	-- символ "О2" на HUD
OxygenLow.name	 		 = create_guid_string()
OxygenLow.init_pos		 = {-1.7, -1.57}  
OxygenLow.parent_element = HUDCNAVPAGE.name
OxygenLow.element_params = {"UFC1HUDBRT", "OXYGEN_LOW"}
OxygenLow.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}, }
AddElementHUD(OxygenLow)
AddElement(add_text(getLocale("RESIDUE LESS 15%"), 0.65, 0, OxygenLow, nil, nil, "LeftCenter"))
]]

--  ИНДИКАЦИЯ "О2 остаток менее 15%" - OVEL
--*******************************************
local OxygenLow 		 = create_mfd_tex(HUDELEMENT, 256, 980, 348, 1069, nil, nil, 6)	-- символ "О2" на HUD
OxygenLow.name	 		 = create_guid_string()
OxygenLow.init_pos		 = {-0.52, 0.85}  
OxygenLow.parent_element = HUDNAVPAGECOMN.name
OxygenLow.element_params = {"UFC1HUDBRT", "OXYGEN_LOW"}
OxygenLow.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}, }
AddElementHUD(OxygenLow)
AddElementHUD(add_text(getLocale("RESIDUE LESS 15%"), 0.65, 0, OxygenLow, nil, nil, "LeftCenter"))

  
headingtape_bg_clicp				 = CreateElement "ceSimpleLineObject"
headingtape_bg_clicp.name			 = create_guid_string()
headingtape_bg_clicp.material		 = materials["DGREEN"]
headingtape_bg_clicp.width		 	 = 0.4
headingtape_bg_clicp.vertices	 	 = {{0, 0.25}, {0,0}}
headingtape_bg_clicp.init_pos        = {0, 0.58}
headingtape_bg_clicp.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL  
headingtape_bg_clicp.level			 = HUD_DEFAULT_LEVEL  
headingtape_bg_clicp.isvisible		 = false
--headingtape_bg_clicp.parent_element  = HUDNAVPAGECOMN.name
headingtape_bg_clicp.parent_element  = HUDCNAVPAGE.name		--OVEL
AddElementHUD2(headingtape_bg_clicp)

--local headingtape_bg 		= create_hdg_textr_box(HEADINGTAPE, 1, 0, 2870, 64, 11, 142.5)
local headingtape_bg 		= create_hdg_textr_box(HEADINGTAPE, 1, 2, 2870, 64, 11, 142.5)		--OVEL
headingtape_bg.name			= create_guid_string()
headingtape_bg.init_pos		= {0, 0.66}
headingtape_bg.element_params  = {"UFC1HUDBRT", "HUD_HDG",}
headingtape_bg.controllers	   = {{"opacity_using_parameter" ,0}, {"move_left_right_using_parameter" ,1,   -0.00188 },}
headingtape_bg.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL  
headingtape_bg.level           = HUD_DEFAULT_LEVEL + 1
--headingtape_bg.parent_element  = HUDNAVPAGECOMN.name
headingtape_bg.parent_element  = HUDCNAVPAGE.name
AddElementHUD2(headingtape_bg)	

local headingtape_indc			= CreateElement "ceSimpleLineObject"
headingtape_indc.name			= create_guid_string()
headingtape_indc.material		= materials["DGREEN"]
headingtape_indc.width			= 0.008
headingtape_indc.init_pos 		= { 0, 0.57} 
headingtape_indc.vertices		= {{0, 0}, {0, -0.06}}
--headingtape_indc.parent_element = HUDNAVPAGECOMN.name
headingtape_indc.parent_element = HUDCNAVPAGE.name		--OVEL
headingtape_indc.element_params = {"UFC1HUDBRT"}
headingtape_indc.controllers    = {{"opacity_using_parameter" ,0}}
AddElementHUD(headingtape_indc)

local curs_indicator		= create_mfd_tex( HUDELEMENT, 15, 361, 106, 460, 106, 411)
curs_indicator.name			= create_guid_string()
curs_indicator.init_pos		= {0,0.59} 
curs_indicator.init_rot		= {90, 0}  
--curs_indicator.parent_element  	= HUDNAVPAGECOMN.name
curs_indicator.parent_element  	= HUDCNAVPAGE.name		--OVEL
curs_indicator.element_params 	= {"UFC1HUDBRT", "ADI_ROT"}
curs_indicator.controllers      = {{"opacity_using_parameter" ,0}, {"move_left_right_using_parameter",1, -0.00234 }}
-- AddElementHUD(curs_indicator)

local wp_indicator			= create_mfd_tex( HUDELEMENT, 327, 298, 389, 360, 359, 298, 3.8)
wp_indicator.name			= create_guid_string()
wp_indicator.init_pos		= {0,0.57} 
--wp_indicator.parent_element = HUDNAVPAGECOMN.name
wp_indicator.parent_element = HUDCNAVPAGE.name		--OVEL
wp_indicator.element_params = { "UFC1HUDBRT", "CURRENT-WP-DECAL" }
wp_indicator.controllers    = {{"opacity_using_parameter" ,0}, {"move_left_right_using_parameter",1, -0.00234 }}
AddElementHUD(wp_indicator)

local wp_indicator_offset = CreateElement "ceSimple"
wp_indicator_offset.name  = create_guid_string()
wp_indicator_offset.init_pos	   = {0, -0.145}   
wp_indicator_offset.parent_element = wp_indicator.name
wp_indicator_offset.element_params = {"CURRENT-WP-DECAL-VIS" }
wp_indicator_offset.controllers    = {{"parameter_in_range",0,1}}
AddElementHUD(wp_indicator_offset)

create_rect(0, 0, 0.09, 0.05, 0.007, wp_indicator_offset, "DGREEN")
AddElementHUD(add_text_param(0.0,-0.005,"CURRENT-WP-HDG", "%0.0f", wp_indicator_offset,HUD_strdefs_text2,nil,'CenterCenter'))

--**************************

--[[
local clamb_rate_inc	= create_mfd_tex( HUDELEMENT, 458, 2, 683, 375)
clamb_rate_inc.name	= create_guid_string()
clamb_rate_inc.init_pos = { 1.06, -0.26}  
clamb_rate_inc.parent_element = HUDNAVPAGECOMN.name
clamb_rate_inc.element_params 	= {"UFC1HUDBRT"}
clamb_rate_inc.controllers    	= {{"opacity_using_parameter" ,0}}
AddElementHUD(clamb_rate_inc)

local clamb_rate_inc_arrow	= create_mfd_tex( HUDELEMENT, 119, 415, 320, 452, 320, 436) 
clamb_rate_inc_arrow.name	= create_guid_string()
clamb_rate_inc_arrow.init_pos = { 0.2, 0}  
clamb_rate_inc_arrow.parent_element = clamb_rate_inc.name
clamb_rate_inc_arrow.element_params 	= {"UFC1HUDBRT", "HUD_VCR"}
--clamb_rate_inc_arrow.controllers    	= {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, -math.rad(90)/180 }}
clamb_rate_inc_arrow.controllers    	= {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, -math.rad(90)/30 }}		--OVEL
AddElementHUD(clamb_rate_inc_arrow)

local clamb_rate_inc_txt 			= CreateElement "ceSimple"
clamb_rate_inc_txt.name  			= create_guid_string()
clamb_rate_inc_txt.init_pos			= {-0.4, 0}  
clamb_rate_inc_txt.element_params 	= {"UFC1HUDBRT", "HUD_VCR"}
--clamb_rate_inc_txt.controllers    	= {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, math.rad(90)/180 }}
clamb_rate_inc_txt.controllers    	= {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, math.rad(90)/30 }}		--OVEL
clamb_rate_inc_txt.parent_element 	= clamb_rate_inc_arrow.name
AddElementHUD(clamb_rate_inc_txt)

AddElementHUD(add_text_param(0, 0, "HUD_VCR", "%0.0f", clamb_rate_inc_txt, HUD_strdefs_text ))
]] 

-- ИНДИКАТОР ВЕРТИКАЛЬНОЙ СКОРОСТИ
--************************************
local clamb_rate_inc		  = create_mfd_tex(HUDELEMENT, 464, 1, 672, 369)		-- шкала вертикальной скорости
clamb_rate_inc.name			  = create_guid_string()
clamb_rate_inc.init_pos 	  = { 1.2, -0.28}  
clamb_rate_inc.parent_element = HUDCNAVPAGE.name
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
clamb_rate_inc_txt.element_params 	= {"UFC1HUDBRT", "HUD_VCR"}
clamb_rate_inc_txt.controllers    	= {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, math.rad(90)/30}}
clamb_rate_inc_txt.parent_element 	= clamb_rate_inc_arrow.name
AddElementHUD(clamb_rate_inc_txt)

AddElementHUD(add_text_param(0, 0, "HUD_VCR_TXT", "%0.0f", clamb_rate_inc_txt, HUD_strdefs_text ))		-- цифровой индикатор вертикальной скорости

--*****************

--[[
local aoa_indicator				= create_mfd_tex( HUDELEMENT, 334, 4, 450, 286)
aoa_indicator.name				= create_guid_string()
aoa_indicator.init_pos			= {-1, -1.3}  
aoa_indicator.parent_element  	= HUDNAVPAGECOMN.name
aoa_indicator.element_params 	= {"UFC1HUDBRT", "TVC_STATE", "aoa_blink"}
aoa_indicator.controllers    	= {{"opacity_using_parameter" ,0}, {'parameter_in_range', 1, 0}, {'parameter_compare_with_number', 2, 1}}
AddElementHUD(aoa_indicator)

local aoa_aicraft				= create_mfd_tex( HUDELEMENT, 5, 213, 280, 286, 700, 286)
aoa_aicraft.name				= create_guid_string()
aoa_aicraft.init_pos			= {0.82, -0.093}  
aoa_aicraft.parent_element  	= aoa_indicator.name
aoa_aicraft.element_params 		= {"UFC1HUDBRT", "HUD_AOA", "TVC_STATE", "aoa_blink"}
aoa_aicraft.controllers    		= {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, -math.rad(45)/90 }, {'parameter_in_range', 2, 0}, {'parameter_compare_with_number', 3, 1}}
AddElementHUD(aoa_aicraft)

local aoa_indicator_360				= create_mfd_tex( HUDELEMENT, 4, 1092, 291, 1379)
aoa_indicator_360.name				= create_guid_string()
aoa_indicator_360.init_pos			= {-0.88, -1.38}  
aoa_indicator_360.parent_element  	= HUDNAVPAGECOMN.name
aoa_indicator_360.element_params 	= {"UFC1HUDBRT", "TVC_STATE"}
aoa_indicator_360.controllers    	= {{"opacity_using_parameter" ,0},
										{"parameter_in_range", 1, 1}
										}
AddElementHUD(aoa_indicator_360)

local aoa_aicraft_360				= create_mfd_tex( HUDELEMENT, 5, 213, 280, 286, 157, 276)
aoa_aicraft_360.name				= create_guid_string()
aoa_aicraft_360.init_pos			= {0.0, -0.0}  
aoa_aicraft_360.parent_element  	= aoa_indicator_360.name
aoa_aicraft_360.element_params 		= {"UFC1HUDBRT", "HUD_AOA360", "TVC_STATE"}
aoa_aicraft_360.controllers    		= {{"opacity_using_parameter" ,0},
										{"rotate_using_parameter",1, -math.rad(180)/180 }, 
										{"parameter_in_range", 2, 1}}
AddElementHUD(aoa_aicraft_360)

]]

--ИНДИКАТОР УГЛА АТАКИ
--***********************
 
local aoa_indicator			 = create_mfd_tex(HUDELEMENT, 332, 4, 450, 286)		-- шкала индикатора угла атаки
aoa_indicator.name			 = create_guid_string()
--aoa_indicator.init_pos		 = {-1.22, -1.22}  
aoa_indicator.init_pos		 = {-1.3, -1.6}  
aoa_indicator.parent_element = HUDNAVPAGECOMN.name
aoa_indicator.element_params = {"UFC1HUDBRT", "TVC_STATE", "aoa_blink"}
aoa_indicator.controllers    = {{"opacity_using_parameter", 0}, {'parameter_in_range', 1, 0}, {'parameter_compare_with_number', 2, 1}}
AddElementHUD(aoa_indicator)

local aoa_aicraft		   = create_mfd_tex(HUDELEMENT, 242, 864, 488, 929, 900, 923)		-- силуэт самолета - индекс угла атаки
aoa_aicraft.name		   = create_guid_string()
aoa_aicraft.init_pos	   = {0.82, -0.081}  
aoa_aicraft.parent_element = aoa_indicator.name
aoa_aicraft.element_params = {"UFC1HUDBRT", "HUD_AOA", "TVC_STATE", "aoa_blink"}
aoa_aicraft.controllers    = {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(45)/90 }, {'parameter_in_range', 2, 0}, {'parameter_compare_with_number', 3, 1}}
AddElementHUD(aoa_aicraft)

local aoa_indicator_360			 = create_mfd_tex(HUDELEMENT, 4, 1092, 291, 1379)		-- шкала положения самолета 360 градусов - в режиме "СДУ маневр"
aoa_indicator_360.name			 = create_guid_string()
--aoa_indicator_360.init_pos		 = {-1.1, -1.3}  
aoa_indicator_360.init_pos		 = {-1.3, -1.6}  
aoa_indicator_360.parent_element = HUDNAVPAGECOMN.name
aoa_indicator_360.element_params = {"UFC1HUDBRT", "TVC_STATE"}
aoa_indicator_360.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElementHUD(aoa_indicator_360)

local aoa_aicraft_360		   = create_mfd_tex(HUDELEMENT, 242, 864, 488, 929, 365, 924)		-- силуэт самолета - индекс угла атаки (в режиме "СДУ маневр")
aoa_aicraft_360.name		   = create_guid_string()
aoa_aicraft_360.init_pos	   = {0.0, -0.0}  
aoa_aicraft_360.parent_element = aoa_indicator_360.name
aoa_aicraft_360.element_params = {"UFC1HUDBRT", "HUD_AOA360", "TVC_STATE"}
aoa_aicraft_360.controllers    = {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(180)/180 }, {"parameter_in_range", 2, 1}}
AddElementHUD(aoa_aicraft_360)

 
--*****************

--[[
gforce_indi = AddCircle_b(-0.98, 0.55, 0.1, 12, false)
gforce_indi.parent_element = HUDNAVPAGECOMN.name
gforce_indi.element_params = {"UFC1HUDBRT"  }
gforce_indi.controllers    = {{"opacity_using_parameter" ,0} }
AddElementHUD(gforce_indi)	

AddElementHUD(add_text_param(0,0,"HUD_VAC", "%0.1f", gforce_indi, HUD_strdefs_text))
]]

--********************************

-- ИНДИКАТОР ПЕРЕГРУЗКИ
--*************************

gforce_indi = AddCircle_b(-1.2, 0.39, 0.1, 15, false)
gforce_indi.parent_element = HUDNAVPAGECOMN.name
gforce_indi.element_params = {"UFC1HUDBRT"}
gforce_indi.controllers    = {{"opacity_using_parameter", 0}}
AddElementHUD(gforce_indi)	

AddElementHUD(add_text_param(0, 0, "HUD_VAC", "%0.1f", gforce_indi, HUD_strdefs_text))		-- цифровой индикатор перегрузки

--механизм отображения положительной перегрузки
gforce_indicator_mask_0_5			      = CreateElement "ceSimpleLineObject"
gforce_indicator_mask_0_5.name			  = create_guid_string()
gforce_indicator_mask_0_5.material		  = materials["MWHITE1"]
gforce_indicator_mask_0_5.width		 	  = 0.09
gforce_indicator_mask_0_5.vertices	 	  = {{0, 0.35}, {0,0}}
gforce_indicator_mask_0_5.init_pos        = {0.087, -0.17}
gforce_indicator_mask_0_5.element_params  = {"UFC1HUDBRT", "GFORCE_0_5"}
gforce_indicator_mask_0_5.controllers     = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
gforce_indicator_mask_0_5.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL  
gforce_indicator_mask_0_5.level			  = HUD_DEFAULT_LEVEL
gforce_indicator_mask_0_5.isvisible		  = false
gforce_indicator_mask_0_5.parent_element  = gforce_indi.name
AddElementHUD2(gforce_indicator_mask_0_5)

gforce_indicator_mask_5_10		           = CreateElement "ceSimpleLineObject"
gforce_indicator_mask_5_10.name			   = create_guid_string()
gforce_indicator_mask_5_10.material		   = materials["MWHITE1"]
gforce_indicator_mask_5_10.width		   = 0.09
gforce_indicator_mask_5_10.vertices	 	   = {{0, 0.35}, {0,0}}
gforce_indicator_mask_5_10.init_pos        = {-0.087, -0.17}
gforce_indicator_mask_5_10.element_params  = {"UFC1HUDBRT", "GFORCE_5_10"}
gforce_indicator_mask_5_10.controllers     = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
gforce_indicator_mask_5_10.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL  
gforce_indicator_mask_5_10.level		   = HUD_DEFAULT_LEVEL
gforce_indicator_mask_5_10.isvisible	   = false
gforce_indicator_mask_5_10.parent_element  = gforce_indi.name
AddElementHUD2(gforce_indicator_mask_5_10)

gforce_indicator_circle				 	= create_mfd_tex(HUDELEMENT, 334, 1109, 467, 1366, 463, 1238)
gforce_indicator_circle.name		    = create_guid_string()
gforce_indicator_circle.init_pos 	    = {0, 0}  
gforce_indicator_circle.element_params  = {"UFC1HUDBRT", "HUD_VAC"}
gforce_indicator_circle.controllers     = {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(360/10)}, }
gforce_indicator_circle.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL  
gforce_indicator_circle.level           = HUD_DEFAULT_LEVEL + 1
gforce_indicator_circle.parent_element  = gforce_indi.name
AddElementHUD2(gforce_indicator_circle)

gforce_circle_180				  = create_mfd_tex(HUDELEMENT, 721, 1109, 829, 1366, 721, 1238)
gforce_circle_180.name		      = create_guid_string()
gforce_circle_180.init_pos 	      = {0, 0}  
gforce_circle_180.element_params  = {"UFC1HUDBRT", "GFORCE_5_10"}
gforce_circle_180.controllers     = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
gforce_circle_180.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL  
gforce_circle_180.level           = HUD_DEFAULT_LEVEL + 1
gforce_circle_180.parent_element  = gforce_indi.name
AddElementHUD2(gforce_circle_180)

--механизм отображения отрицательной перегрузки
gforce_indicator_mask_0		            = CreateElement "ceSimpleLineObject"
gforce_indicator_mask_0.name		    = create_guid_string()
gforce_indicator_mask_0.material	    = materials["MWHITE1"]
gforce_indicator_mask_0.width		    = 0.09
gforce_indicator_mask_0.vertices	    = {{0, 0.35}, {0,0}}
gforce_indicator_mask_0.init_pos        = {-0.087, -0.17}
gforce_indicator_mask_0.element_params  = {"UFC1HUDBRT", "GFORCE_0"}
gforce_indicator_mask_0.controllers     = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
gforce_indicator_mask_0.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL  
gforce_indicator_mask_0.level			= HUD_DEFAULT_LEVEL
gforce_indicator_mask_0.isvisible		= false
gforce_indicator_mask_0.parent_element  = gforce_indi.name
AddElementHUD2(gforce_indicator_mask_0)

gforce_indicator_circle_0				  = create_mfd_tex(HUDELEMENT, 485, 1109, 599, 1366, 490, 1238)
gforce_indicator_circle_0.name		      = create_guid_string()
gforce_indicator_circle_0.init_pos 	      = {0, 0}  
gforce_indicator_circle_0.element_params  = {"UFC1HUDBRT", "HUD_VAC", "GFORCE_0"}
gforce_indicator_circle_0.controllers     = {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(360/10)}, {"parameter_compare_with_number", 2, 1} }
gforce_indicator_circle_0.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL  
gforce_indicator_circle_0.level           = HUD_DEFAULT_LEVEL + 1
gforce_indicator_circle_0.parent_element  = gforce_indi.name
AddElementHUD2(gforce_indicator_circle_0)

--******************************************

--************ Waypoint indicator
local WP_POINT_BG = CreateElement "ceSimple"
WP_POINT_BG.name  = create_guid_string()
WP_POINT_BG.parent_element = HUDNAVPAGECOMN.name
WP_POINT_BG.init_pos			= { 0.1, 0}  
WP_POINT_BG.element_params  	= { "HUD_POINT_UD","HUD_POINT_LR", "DESTTYPE"}
WP_POINT_BG.controllers     	= { 
									{"move_up_down_using_parameter"		,0,0.0136},
									{"move_left_right_using_parameter"	,1,0.0136},
									{"parameter_in_range" 				,2,1},
								  } 
AddElementHUD(WP_POINT_BG)

--**** waypoint marquer
wp_position = AddCircle_b(0,0, 0.03, 10, false, WP_POINT_BG)
wp_position.collimated			= false
wp_position.element_params  	= {"UFC1HUDBRT", "CURRENTMODE_ID"}
wp_position.controllers     	= { {"opacity_using_parameter" ,0},
									{"parameter_in_range"	   ,1,2}
								  } 
AddElementHUD(wp_position)	

wp_position_line =  create_line(0, 0, 0, 0.006, wp_position, nil , {{0, 0.03}, { 0 , 0.15}})
wp_position_line.element_params = {	"UFC1HUDBRT", "HUD_ROLL", }
wp_position_line.controllers    = {	
									{"opacity_using_parameter"  ,0   },
									{"rotate_using_parameter"   ,1,1},
								  } 
AddElementHUD( wp_position_line)
--AddElementHUD(add_text_param(0, 0, "CURRENT-WP", "%0.0f", wp_position_line, HUD_strdefs_indc1 ))
AddElementHUD(add_text_param(0, 0, "CURRENT_WAYPOINT_N", "%0.0f", wp_position_line, HUD_strdefs_indc1 ))		--OVEL

wp_cross_line1 =  create_line(0, 0, 0, 0.006, wp_position_line, nil , {{0, -0.08}, { 0 , 0.08}})
wp_cross_line1.element_params = {	"UFC1HUDBRT", "HUD_POINT_OF", }
wp_cross_line1.init_rot = {45, 0} 
wp_cross_line1.controllers    = {	
									{"opacity_using_parameter"  ,0   },
									{"parameter_in_range"       ,1,1 },
								  } 
AddElementHUD( wp_cross_line1)

wp_cross_line2 =  Copy(wp_cross_line1)
wp_cross_line2.init_rot = {-45, 0} 
AddElementHUD( wp_cross_line2)

--**** Mark Point marquer 
local MARK_POINT_BG = CreateElement "ceSimple"
MARK_POINT_BG.name  = create_guid_string()
MARK_POINT_BG.parent_element = HUDNAVPAGECOMN.name
MARK_POINT_BG.init_pos			= { 0.1, 0}  
MARK_POINT_BG.element_params  	= { "HUD_POINT_UD","HUD_POINT_LR", "DESTTYPE"}
MARK_POINT_BG.controllers     	= { 
									{"move_up_down_using_parameter"		,0,0.0136},
									{"move_left_right_using_parameter"	,1,0.0136},
									{"parameter_in_range" 				,2,2},
								  } 
AddElementHUD(MARK_POINT_BG)

local mkr_hud_symbole			= create_mfd_tex( HUDELEMENT, 458, 364, 520, 457)
mkr_hud_symbole.name			= create_guid_string()
mkr_hud_symbole.init_pos		= {0,0} 
mkr_hud_symbole.parent_element  	= MARK_POINT_BG.name
mkr_hud_symbole.element_params  	= {"UFC1HUDBRT", "CURRENTMODE_ID", "HUD_ROLL"}
mkr_hud_symbole.controllers     	= { {"opacity_using_parameter" ,0},
										{"parameter_in_range"	   ,1,2},
										{"rotate_using_parameter"  ,2,1},
									  } 
AddElementHUD(mkr_hud_symbole)

AddElementHUD(add_text_param(0.05, 0.08, "MRKCURRENT-NAME", "%s", mkr_hud_symbole, HUD_strdefs_indc1,nil,"LeftCenter" ))

wp_cross_line1 =  create_line(0, 0, 0, 0.006, mkr_hud_symbole, nil , {{0, -0.08}, { 0 , 0.08}})
wp_cross_line1.element_params = {	"UFC1HUDBRT", "HUD_POINT_OF", }
wp_cross_line1.init_rot = {45, 0} 
wp_cross_line1.controllers    = {	
									{"opacity_using_parameter"  ,0   },
									{"parameter_in_range"       ,1,1 },
								  } 
AddElementHUD( wp_cross_line1)

wp_cross_line2 =  Copy(wp_cross_line1)
wp_cross_line2.init_rot = {-45, 0} 
AddElementHUD( wp_cross_line2)

--**** ILS Point marquer 
local ILS_POINT_BG = CreateElement "ceSimple"
ILS_POINT_BG.name  = create_guid_string()
ILS_POINT_BG.parent_element = HUDNAVPAGECOMN.name
ILS_POINT_BG.init_pos			= { 0.1, 0}  
ILS_POINT_BG.element_params  	= { "HUD_POINT_UD","HUD_POINT_LR", "DESTTYPE"}
ILS_POINT_BG.controllers     	= { 
									{"move_up_down_using_parameter"		,0,0.0136},
									{"move_left_right_using_parameter"	,1,0.0136},
									{"parameter_in_range" 				,2,3},
								  } 
AddElementHUD(ILS_POINT_BG)

local ils_hud_symbole			= create_mfd_tex( HUDELEMENT, 526, 384, 583, 443)
ils_hud_symbole.name			= create_guid_string()
ils_hud_symbole.init_pos		= {0,0} 
ils_hud_symbole.parent_element  	= ILS_POINT_BG.name
ils_hud_symbole.element_params  	= {"UFC1HUDBRT", "CURRENTMODE_ID", "HUD_ROLL"}
ils_hud_symbole.controllers     	= { {"opacity_using_parameter" ,0},
										{"parameter_in_range"	   ,1,2},
										{"rotate_using_parameter"  ,2,1},
									  } 
AddElementHUD(ils_hud_symbole)

ils_position_line =  create_line(0, 0, 0, 0.006, ils_hud_symbole, nil , {{0, 0.03}, { 0 , 0.15}})
ils_position_line.element_params = {"UFC1HUDBRT", }
ils_position_line.controllers    = {	
									{"opacity_using_parameter"  ,0   },
									
								  } 
AddElementHUD( ils_position_line)
AddElementHUD(add_text_param(0, 0, "CURRENT-ILS", "%0.0f", ils_position_line, HUD_strdefs_indc1 ))


ils_cross_line1 =  create_line(0, 0, 0, 0.006, ils_hud_symbole, nil , {{0, -0.08}, { 0 , 0.08}})
ils_cross_line1.element_params = {	"UFC1HUDBRT", "HUD_POINT_OF", }
ils_cross_line1.init_rot = {45, 0} 
ils_cross_line1.controllers    = {	
									{"opacity_using_parameter"  ,0   },
									{"parameter_in_range"       ,1,1 },
								  } 
AddElementHUD( ils_cross_line1)

ils_cross_line2 =  Copy(ils_cross_line1)
ils_cross_line2.init_rot = {-45, 0} 
AddElementHUD( ils_cross_line2)
 