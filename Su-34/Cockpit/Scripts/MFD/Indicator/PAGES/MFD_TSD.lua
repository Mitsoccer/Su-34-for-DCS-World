dofile(LockOn_Options.script_path.."locale.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/TSD-Compass.lua")

local SHOW_MASKS = false
local TST  		 = MakeMaterial(nil,{0,0,0,255})

MFD_TSD 			= CreateElement "ceSimple"
MFD_TSD.init_pos	= {0.06,-0.05}
MFD_TSD.name		= create_guid_string()
MFD_TSD.element_params = {"SU30MFD"..SU30MFDID.."MODE"}
MFD_TSD.controllers    = {{"parameter_compare_with_number",0, SUB_PAGE_ID.TSD}}
AddElement_a(MFD_TSD)

add_text_param(0.81  ,0.85 , "ALT_BARO", "%04.0f", MFD_TSD, mfd_strdefs_menu,"FONT_WHITE","RightCenter")
add_text_param(0.865 ,0.78 , "ALT_RADAR", "%04.0f R", MFD_TSD, mfd_strdefs_menu,"FONT_WHITE","RightCenter")

add_text_param(-0.745,0.85 , "CUR_IAS", "%04.0f", MFD_TSD, mfd_strdefs_menu,"FONT_WHITE","RightCenter")
add_text_param(-0.7  ,0.78 , "CUR_TAS", "%04.0f T", MFD_TSD, mfd_strdefs_menu,"FONT_WHITE","RightCenter")

add_text_param(-0.94,-0.65 ,"NOWTIME", "%s", MFD_TSD, mfd_strdefs_menu, "FONT_WHITE",'LeftCenter')

--************************ Wind Velocity
windVel_base 			= CreateElement "ceSimple"
windVel_base.init_pos	= { -0.56,0.78}
windVel_base.name		= create_guid_string()
windVel_base.parent_element    = MFD_TSD.name

local windVel_ciclre = AddArcCircle( -0.56,0.78, 0.08, 360, 13, MFD_TSD.name, false, "MWHITE" )
add_text_param(0.21,0, "PARAM_WINDHEADING", "%03.0f/", windVel_ciclre, mfd_strdefs_menu,"FONT_WHITE","RightCenter")
add_text_param(0.21,0, "PARAM_WINDSPEED", "%0.0f", windVel_ciclre, mfd_strdefs_menu,"FONT_WHITE","LeftCenter")

local windVel_arrow				= create_mfd_tex1( VSD_ELEMENTS, 1, 1, 23, 98)
windVel_arrow.name				= create_guid_string()
windVel_arrow.init_pos			= {0,0}
windVel_arrow.element_params 	= { "SU30MFD"..(SU30MFDID).."BRIGHT", "PARAM_INC"}
windVel_arrow.controllers	 	= {{"opacity_using_parameter", 0}, {"rotate_using_parameter" ,1, -math.rad(360)/360}} 
windVel_arrow.parent_element	= windVel_ciclre.name
AddElement(windVel_arrow)

 
----------------------------------
MFD_TSD_CS_0			= CreateElement "ceSimple"
MFD_TSD_CS_0.init_pos	= {0,0}
MFD_TSD_CS_0.name		= create_guid_string()
MFD_TSD_CS_0.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.CS}
MFD_TSD_CS_0.controllers	= {{"parameter_in_range" ,0,-0.1,0.1}}
MFD_TSD_CS_0.parent_element	= MFD_TSD.name
AddElement_a(MFD_TSD_CS_0)

MFD_TSD_CS_TD = Copy(MFD_TSD_CS_0)
MFD_TSD_CS_TD.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.TD}
MFD_TSD_CS_TD.controllers	= {{"parameter_in_range" ,0,-0.1,0.1}}
MFD_TSD_CS_TD.parent_element	= MFD_TSD_CS_0.name
AddElement_a(MFD_TSD_CS_TD)

mfd_tsd_compass_map 				= CreateElement "ceSimple"
mfd_tsd_compass_map.name			= create_guid_string()
mfd_tsd_compass_map.parent_element	= MFD_TSD_CS_0.name
mfd_tsd_compass_map.init_pos		= {0,0}
AddElement_a(mfd_tsd_compass_map)	

local mfd_tsd_compass0 = AddCompass(mfd_tsd_compass_map, "MAGNATICHEADINGCOMPASS", 1,nil,true)
AddCircleClip(0, 0, 1/3.15, 9, MFD_TSD_CS_TD.name, false, "DGREEN" )

add_text_param(0.27,0.25,"MAPSCALE_RANGE-"..SU30MFDID, "%1.0f", MFD_TSD_CS_TD, mfd_strdefs_text, "FONT_WHITE", 'CenterCenter')

MFD_TSD_CS_TD = Copy(MFD_TSD_CS_0)
MFD_TSD_CS_TD.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.TD}
MFD_TSD_CS_TD.controllers	= {{"parameter_in_range" ,0,-0.1,0.1}}
MFD_TSD_CS_TD.parent_element	= MFD_TSD_CS_0.name
AddElement_a(MFD_TSD_CS_TD)


----------------------------------
MFD_TSD_CS_1			= CreateElement "ceSimple"
MFD_TSD_CS_1.init_pos	= {0,0}
MFD_TSD_CS_1.name		= create_guid_string()
MFD_TSD_CS_1.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.CS}
MFD_TSD_CS_1.controllers	= {{"parameter_in_range" ,0,0.6,1.1}}
MFD_TSD_CS_1.parent_element	= MFD_TSD.name
AddElement_a(MFD_TSD_CS_1)

local ypos       = 0
mfd_tsd_compass11 				= CreateElement "ceSimple"
mfd_tsd_compass11.init_pos		= {0, vypos}
mfd_tsd_compass11.name			= create_guid_string()
mfd_tsd_compass11.parent_element	= mfd_tsd_compass_base.name
mfd_tsd_compass11.element_params 	= {"MAGNATICHEADINGCOMPASS"}
mfd_tsd_compass11.controllers		= {{"rotate_using_parameter" ,0, math.rad(1)}} 	
AddElement_a(mfd_tsd_compass11)	

local ypos = -0.72
mfd_tsd_compass_map_exp 				= Copy(mfd_tsd_compass_map)
mfd_tsd_compass_map_exp.init_pos		= {0,ypos}
mfd_tsd_compass_map_exp.parent_element	= MFD_TSD_CS_1.name
AddElement_a(mfd_tsd_compass_map_exp)	

------------ aircraft
AddElement_a(create_line(0, ypos, -0.3, 0.006, MFD_TSD_CS_1, "DGREEN", {{-0.045, 0}, {0.045,0}} ))		
AddElement_a(create_line(0, ypos, -0.3, 0.006, MFD_TSD_CS_1, "DGREEN", {{0, 0}, {0,0.065}} ))		
AddCircle(0 , ypos - 0.04, 0.035, 4, MFD_TSD_CS_1.name, false, "DGREEN" )
add_text_param(-0.04,ypos + 0.05 ,"COMMNETID", "%1.0f", MFD_TSD_CS_1, mfd_strdefs_text, "FONT_GREEN", 'CenterCenter')

local mfd_tsd_compass = AddCompass(mfd_tsd_compass_map_exp, "MAGNATICHEADINGCOMPASS", 2.13, nil,true)
AddCircleClip2(0, 0, 2.13/3.15, 9, mfd_tsd_compass.name, false, "DGREEN" )
add_text_param(0.28,-0.1,"MAPSCALETXT-"..SU30MFDID, "%1.0f", MFD_TSD_CS_1, mfd_strdefs_text, "FONT_WHITE", 'LeftCenter')

----------------------------------
MFD_TSD_TD			= CreateElement "ceSimple"
MFD_TSD_TD.init_pos	= {0,0}
MFD_TSD_TD.name		= create_guid_string()
MFD_TSD_TD.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.TD}
MFD_TSD_TD.controllers	= {{"parameter_in_range" ,0,0.6,1.1}}
MFD_TSD_TD.parent_element	= MFD_TSD.name
AddElement_a(MFD_TSD_TD)

local ypos = 0
mfd_tsd_compass_map_td 				= Copy(mfd_tsd_compass_map)
mfd_tsd_compass_map_td.init_pos		= {0, ypos}
mfd_tsd_compass_map_td.parent_element = MFD_TSD_TD.name
AddElement_a(mfd_tsd_compass_map_td)	

local mfd_tsd_compass_td = AddCompass(mfd_tsd_compass_map_td, "MAGNATICHEADINGCOMPASS", 1,nil,true)

MFD_TSD_TD1			= CreateElement "ceSimple"
MFD_TSD_TD1.init_pos	= {0,0}
MFD_TSD_TD1.name		= create_guid_string()
MFD_TSD_TD1.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.TD}
MFD_TSD_TD1.controllers	= {{"parameter_in_range" ,0,0.6,1.1}}
MFD_TSD_TD1.parent_element = mfd_tsd_compass_td.name
AddElement_a(MFD_TSD_TD1)

local current_wp_arrow_TD1			= create_mfd_tex1( TSD_COMPASS, 961, 176, 1021, 434, nil,nil, 434 + 50)
current_wp_arrow_TD1.name			= create_guid_string()
current_wp_arrow_TD1.init_rot		= {0, 0} 
current_wp_arrow_TD1.init_pos		= {0,0} --0.4
current_wp_arrow_TD1.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CURRENT-WP-HDG",}
current_wp_arrow_TD1.controllers	= {{"opacity_using_parameter", 0},{"rotate_using_parameter" ,1, -math.rad(360)/360}, } 
current_wp_arrow_TD1.parent_element = MFD_TSD_TD1.name
AddElement_a(current_wp_arrow_TD1)

local current_wp_arrow_TD1b			= create_mfd_tex1( TSD_COMPASS, 933, 176, 960, 434, nil, nil, 176 - 50)
current_wp_arrow_TD1b.name			= create_guid_string()
current_wp_arrow_TD1b.init_rot		= {0, 0} 
current_wp_arrow_TD1b.init_pos		= {0,0} --0.4
current_wp_arrow_TD1b.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CURRENT-WP-HDG",}
current_wp_arrow_TD1b.controllers	= {{"opacity_using_parameter", 0},{"rotate_using_parameter" ,1, -math.rad(360)/360}, } 
current_wp_arrow_TD1b.parent_element = MFD_TSD_TD1.name
AddElement_a(current_wp_arrow_TD1b)
-----------------------------------------------------------------------------------------------------
------------ Common
create_rect(0,0.83, 0.12, 0.05, 0.005, MFD_TSD, "DGREEN")
local TSD_HEAD_LINE = create_line(0,0.83 - 0.046, 0.3, 0.006, MFD_TSD, "DGREEN", {{0, 0}, {0,-0.18}} )
AddElement_a(TSD_HEAD_LINE)
add_text_param(0, 0.83, "MAGNATICHEADINGCOMPASS", "%0.0f", MFD_TSD)

----------------------------- MAP
------------------ MAP EXPEND 0
MFD_TSD_TD0			= CreateElement "ceSimple"
MFD_TSD_TD0.init_pos	= {0,0}
MFD_TSD_TD0.name		= create_guid_string()
MFD_TSD_TD0.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.TD, "ALIGN_READY"}
MFD_TSD_TD0.controllers	   = {{"parameter_in_range" ,0,-0.1,0.1}, {"parameter_in_range" ,1,1}}
MFD_TSD_TD0.parent_element = mfd_tsd_compass0.name
AddElement_a(MFD_TSD_TD0)

local current_wp_arrow			= create_mfd_tex1( TSD_COMPASS, 753, 188, 785, 312, 6,nil, 312 + 174 )
current_wp_arrow.name			= create_guid_string()
current_wp_arrow.init_rot		= {0, 0} 
current_wp_arrow.init_pos		= {0,0} --0.4
current_wp_arrow.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CURRENT-WP-HDG",}
current_wp_arrow.controllers	= {{"opacity_using_parameter", 0},
								   {"rotate_using_parameter" ,1, -math.rad(360)/360}, 
								  } 
current_wp_arrow.parent_element = MFD_TSD_TD0.name
AddElement_a(current_wp_arrow)

local current_ils_arrow			= create_mfd_tex1( TSD_COMPASS, 717, 188, 750, 312, 6,nil, 312 + 174 )
current_ils_arrow.name			= create_guid_string()
current_ils_arrow.init_rot		= {0, 0} 
current_ils_arrow.init_pos		= {0,0} --0.4
current_ils_arrow.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CURRENT-ILS-HDG",}
current_ils_arrow.controllers	= {{"opacity_using_parameter", 0},
								   {"rotate_using_parameter" ,1, -math.rad(360)/360}, 
								  } 
current_ils_arrow.parent_element = MFD_TSD_TD0.name
AddElement_a(current_ils_arrow) 

------------------ MAP EXPEND 1
MFD_TSD_TD01			= CreateElement "ceSimple"
MFD_TSD_TD01.init_pos	= {0,0}
MFD_TSD_TD01.name		= create_guid_string()
MFD_TSD_TD01.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.TD, "ALIGN_READY"}
MFD_TSD_TD01.controllers	= {{"parameter_in_range" ,0,-0.1,0.1}, {"parameter_in_range" ,1,1}}
MFD_TSD_TD01.parent_element = mfd_tsd_compass.name
AddElement_a(MFD_TSD_TD01)

local current_wp_arrow_b			= create_mfd_tex1( TSD_COMPASS, 753, 188, 785, 312, 14,nil, 312 + 144 )
current_wp_arrow_b.name			= create_guid_string()
current_wp_arrow_b.init_rot		= {0, 0} 
current_wp_arrow_b.init_pos		= {0,0} --0.4
current_wp_arrow_b.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CURRENT-WP-HDG",}
current_wp_arrow_b.controllers	= {{"opacity_using_parameter", 0},{"rotate_using_parameter" ,1, -math.rad(360)/360}, } 
current_wp_arrow_b.parent_element = MFD_TSD_TD01.name
AddElement_a(current_wp_arrow_b)

local current_ils_arrow_b		= create_mfd_tex1( TSD_COMPASS, 717, 188, 750, 312, 14,nil, 312 + 144 )
current_ils_arrow_b.name			= create_guid_string()
current_ils_arrow_b.init_rot		= {0, 0} 
current_ils_arrow_b.init_pos		= {0,0} --0.4
current_ils_arrow_b.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CURRENT-ILS-HDG",}
current_ils_arrow_b.controllers	  = {{"opacity_using_parameter", 0},{"rotate_using_parameter" ,1, -math.rad(360)/360}, } 
current_ils_arrow_b.parent_element  = MFD_TSD_TD01.name
AddElement_a(current_ils_arrow_b) 

MFD_TSD_MAP_DATA			= CreateElement "ceSimple"
MFD_TSD_MAP_DATA.init_pos	= {0,0}
MFD_TSD_MAP_DATA.name		= create_guid_string()
MFD_TSD_MAP_DATA.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.TD, "ALIGN_READY"}
MFD_TSD_MAP_DATA.controllers	= {{"parameter_in_range" ,0,-0.1,0.1}, {"parameter_in_range" ,1,1}}
MFD_TSD_MAP_DATA.parent_element = MFD_TSD.name
AddElement_a(MFD_TSD_MAP_DATA)

add_text_param(-0.94,-0.73,"CURRENT-ILS-NAME", "%s", MFD_TSD_MAP_DATA, mfd_strdefs_menu, "FONT_CYAN",'LeftCenter')
add_text_param(-0.94,-0.8 ,"CURRENT-ILS-DATA", "%s", MFD_TSD_MAP_DATA, mfd_strdefs_menu, "FONT_CYAN",'LeftCenter')

-- add_text_param(-0.94,-0.9 ,"NOWTIME", "%s", MFD_TSD, MFD_TSD_MAP_DATA, "font_yellow",'LeftCenter')

align_timer_txt = add_text_param( 0, 0.53, "ALIGN_TIMER", "%s", MFD_TSD, mfd_strdefs_menu, "FONT_YELLOW",'CenterCenter')
align_timer_txt.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ALIGN_TIMER", "ALIGN_READY"}
align_timer_txt.controllers	    = {{"opacity_using_parameter", 0}, {"text_using_parameter",1},{"parameter_in_range" ,2,0} }

add_text_param(-0.57,-0.9,"MAPSCALETXT-"..SU30MFDID, "%03.0f", MFD_TSD_MAP_DATA, nil, nil, 'LeftCenter')
		  
------------ aircraft
MFD_TSD_MAP_DATA			= CreateElement "ceSimple"
MFD_TSD_MAP_DATA.init_pos	= {0,0}
MFD_TSD_MAP_DATA.name		= create_guid_string()
MFD_TSD_MAP_DATA.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.TD, "ALIGN_READY"}
MFD_TSD_MAP_DATA.controllers	= {{"parameter_in_range" ,0,-0.1,0.1}, {"parameter_in_range" ,1,1}}
MFD_TSD_MAP_DATA.parent_element = MFD_TSD.name
AddElement_a(MFD_TSD_MAP_DATA)

AddElement(create_line(0,0, 0.3, 0.006, MFD_TSD_CS_TD, "DGREEN", {{-0.045, 0}, {0.045,0}} ))		
AddElement(create_line(0,0, 0.3, 0.006, MFD_TSD_CS_TD, "DGREEN", {{0, 0}, {0,0.065}} ))		
AddCircle(0,-0.04, 0.035, 4, MFD_TSD_CS_TD.name, false, "DGREEN" )
add_text_param(-0.04,0.055,"COMMNETID", "%1.0f", MFD_TSD_CS_TD, mfd_strdefs_text, "FONT_GREEN", 'CenterCenter')

---------------------------------
local scale = 10

MFD_TSD_MAP				= CreateElement "ceSimple"
MFD_TSD_MAP.init_pos	= {0,0}
MFD_TSD_MAP.name		= create_guid_string()
MFD_TSD_MAP.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.MAP, "ALIGN_READY"}
MFD_TSD_MAP.controllers	   = {{"parameter_in_range" ,0, 0.5,1.1}, {"parameter_in_range" ,1,1}}
MFD_TSD_MAP.parent_element = MFD_TSD.name
AddElement_a(MFD_TSD_MAP)

local MAP1_P	    = create_mfd_tex_map(MAP1, 0, 0, 6924 ,4985, scale,0,0 )
MAP1_P.name			= create_guid_string()
MAP1_P.init_pos		= {0,0} 
MAP1_P.parent_element  = MFD_TSD_MAP.name
MAP1_P.controllers     = {
								{"move_up_down_using_parameter"		,0,  0.0000882},
								{"move_left_right_using_parameter"	,1, -0.0000926},
								-- {"parameter_in_range" 				,2, -0.1,0.1},
								{"opacity_using_parameter"          ,2}	
							  } 
MAP1_P.element_params  = {	
								"TSD_MAP1_Y",
								"TSD_MAP1_X",
								-- "TSD_MAP1_S",
								"SU30MFD"..(SU30MFDID).."BRIGHT"
							}
AddElement(MAP1_P)

----------------------------------
RS = 1
ud_scale 	= 0.095	  * 0.9	* 2
lr_scale 	= 0.095	  * 0.9	* 2	
 
local radar_cursor			 = create_mfd_tex1(TSD_COMPASS, 833, 335, 931, 432)
radar_cursor.name			 = create_guid_string()
radar_cursor.init_pos		 = {0.3, 0} 
radar_cursor.parent_element  = MFD_TSD.name
radar_cursor.controllers     = {
								{"move_up_down_using_parameter"		,0, ud_scale},
								{"move_left_right_using_parameter"	,1, lr_scale},
								{"parameter_in_range",2,SU30MFDID},	
							  } 
radar_cursor.element_params  = {	
								"MFD"..SU30MFDID.."UD",
								"MFD"..SU30MFDID.."LR",
								"MFDSLEW",
							  }
AddElement(radar_cursor)



-- local MAP2_P			= create_mfd_tex_map(MAP1, 0, 0, 6924 ,4985,12)
-- MAP2_P.name			= create_guid_string()
-- MAP2_P.init_pos		= {0, 0} 
-- MAP2_P.parent_element  = MFD_TSD_MAP.name
-- MAP2_P.controllers     = {
								-- {"move_up_down_using_parameter"		,0, mils_per_pixel / 2},
								-- {"move_left_right_using_parameter"	,1, mils_per_pixel / 1.8},
								-- {"parameter_in_range" 				,2, 0.2,0.3},
								-- {"opacity_using_parameter"          ,3}	
							  -- } 
-- MAP2_P.element_params  = {	
								-- "TSD_MAP1_Y",
								-- "TSD_MAP1_X",
								-- "SU30MFD"..(SU30MFDID).."TSD_MAP1_S",
								-- "SU30MFD"..(SU30MFDID).."BRIGHT"
							-- }
-- AddElement_a(MAP2_P)

-- local MAP3_P		= create_mfd_tex_map(MAP1, 0, 0, 6924 ,4985,12)
-- MAP3_P.name			= create_guid_string()
-- MAP3_P.init_pos		= {0, 0} 
-- MAP3_P.parent_element  = MFD_TSD_MAP.name
-- MAP3_P.controllers     = {
								-- {"move_up_down_using_parameter"		,0, mils_per_pixel / 2},
								-- {"move_left_right_using_parameter"	,1, mils_per_pixel / 1.8},
								-- {"parameter_in_range" 				,2, 0.3,0.4},
								-- {"opacity_using_parameter"          ,3}	
							  -- } 
-- MAP3_P.element_params  = {	
								-- "TSD_MAP1_Y",
								-- "TSD_MAP1_X",
								-- "TSD_MAP1_S",
								-- "SU30MFD"..(SU30MFDID).."BRIGHT"
							-- }
-- AddElement_a(MAP3_P)
---------------------------------
AddMenuOption(0, SUB_PAGE_NAME[SUB_PAGE_ID.VSD] , MFD_TSD, SUB_PAGE_ID.VSD)
AddMenuOption(1, SUB_PAGE_NAME[SUB_PAGE_ID.TSD] , MFD_TSD, SUB_PAGE_ID.TSD)
AddMenuOption(2, SUB_PAGE_NAME[SUB_PAGE_ID.RWR] , MFD_TSD, SUB_PAGE_ID.RWR)
AddMenuOption(3, SUB_PAGE_NAME[SUB_PAGE_ID.MFWS], MFD_TSD, SUB_PAGE_ID.MFWS)
AddMenuOption(4, SUB_PAGE_NAME[SUB_PAGE_ID.MASD], MFD_TSD, SUB_PAGE_ID.MASD)
AddMenuOption(22, SUB_PAGE_NAME[SUB_PAGE_ID.HUD] , MFD_TSD, SUB_PAGE_ID.HUD)

AddMenuOption(5, getLocale("S\nE\nC") , MFD_TSD, SUB_PAGE_ID.TSD, SUB_PAGE_ID.SEC)
AddMenuOption(6, getLocale("V\nO\nR") , MFD_TSD, SUB_PAGE_ID.TSD, SUB_PAGE_ID.BOR)
AddMenuOption(7, getLocale("M\nA\nP") , MFD_TSD, SUB_PAGE_ID.TSD, SUB_PAGE_ID.MAP)
AddMenuOption(8, getLocale("T\nD")    , MFD_TSD, SUB_PAGE_ID.TSD, SUB_PAGE_ID.TD)
AddMenuOption(9, getLocale("G\nN\nD") , MFD_TSD, SUB_PAGE_ID.TSD, SUB_PAGE_ID.GND)

AddMenuOption(10, getLocale("DATA"), MFD_TSD, SUB_PAGE_ID.TSD, SUB_PAGE_ID.DATA)
AddMenuOption(11, getLocale("DCLT"), MFD_TSD, SUB_PAGE_ID.TSD, SUB_PAGE_ID.DCLT)
AddMenuOption(12, getLocale("CS")  , MFD_TSD, SUB_PAGE_ID.TSD, SUB_PAGE_ID.CS)

AddMenuOption(16, getLocale("T\nC\nT") , MFD_TSD, SUB_PAGE_ID.TSD, SUB_PAGE_ID.TCT)
AddMenuOption(17, getLocale("F\nP\nL") , MFD_TSD, SUB_PAGE_ID.TSD, SUB_PAGE_ID.FPL)
AddMenuOption(19, getLocale("P\nL\nN") , MFD_TSD, SUB_PAGE_ID.TSD, SUB_PAGE_ID.PLN)
AddMenuOption(20, getLocale("I\nO\nG") , MFD_TSD, SUB_PAGE_ID.TSD, SUB_PAGE_ID.IOG)
