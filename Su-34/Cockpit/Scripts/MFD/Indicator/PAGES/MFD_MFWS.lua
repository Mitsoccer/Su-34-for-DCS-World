dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")

MFD_MFWS 				= CreateElement "ceSimple"
MFD_MFWS.name			= create_guid_string()
MFD_MFWS.init_pos		= {0.06,-0.05}
MFD_MFWS.element_params = {"SU30MFD"..SU30MFDID.."MODE"}
MFD_MFWS.controllers    = {{"parameter_compare_with_number", 0, SUB_PAGE_ID.MFWS}}
AddElement(MFD_MFWS)

MFD_MFWS_ONOFF				  = CreateElement "ceSimple"
MFD_MFWS_ONOFF.name 		  = create_guid_string()
MFD_MFWS_ONOFF.init_pos		  = {0,0}
MFD_MFWS_ONOFF.parent_element = MFD_MFWS.name
MFD_MFWS_ONOFF.element_params = {"MFWSPOWER_STATE"}
MFD_MFWS_ONOFF.controllers 	  = {{"parameter_compare_with_number", 0, 1}}
AddElement(MFD_MFWS_ONOFF)

sdef5 = {0.0035, 0.0008, 0.0, 0}
sdef8 = {0.0048, 0.0012, 0.0, 0}
sdef6 = {0.0050, 0.0010, 0.0, 0}      --OVEL
sdef2 = {0.0060, 0.0015, 0.0, 0}
sdef4 = {0.0070, 0.0015, 0.0, 0}
sdef7 = {0.0070, 0.0019, 0.0, 0}
sdef3 = {0.0098, 0.0020, 0.0, 0}
sdef1 = {0.0098, 0.0030, 0.0, 0}
sdef9 = {0.0140, 0.0030, 0.002, 0}

AddElement(add_text(getLocale("FUEL") 			   , -0.4, 0.79, MFD_MFWS_ONOFF, nil))		
AddElement(add_text(getLocale("RES =            t"), 0.03, 0.79, MFD_MFWS_ONOFF, sdef2 ))
add_text_param(0.14, 0.79, "TOTAL_FUEL", "%0.1f", MFD_MFWS_ONOFF, sdef3, "FONT_WHITE")		--OVEL

--[[
--  ПРИБОР НА ПАНЕЛИ - ОСТАТОК ТОПЛИВА - OVEL
--**********************************************

Panel_Total_Fuel 				= create_mfd_tex1(MFWS_VD_20, 595, 773, 1019, 1019, 6)
Panel_Total_Fuel.name		    = create_guid_string()
Panel_Total_Fuel.init_pos		= {-0.8, -2.0}     
Panel_Total_Fuel.controllers	= {{"opacity_using_parameter", 1}} 
Panel_Total_Fuel.parent_element = MFD_MFWS.name
AddElement(Panel_Total_Fuel)
add_text_param(0.25, 0, "GAUGE_TOTAL_FUEL", "%0.0f", Panel_Total_Fuel, sdef9, nil, "RightCenter")		--OVEL

--  ПРИБОР ВД-20 НА ПАНЕЛИ - ВЫСОТОМЕР
--****************************************

Gauge_VD_20 			   = create_mfd_tex1(MFWS_VD_20, 16, 462, 571, 1012, 5.5)
Gauge_VD_20.name		   = create_guid_string()
Gauge_VD_20.init_pos	   = {-3.25, -0.15}     
Gauge_VD_20.controllers	   = {{"opacity_using_parameter", 1}} 
Gauge_VD_20.parent_element = MFD_MFWS.name
AddElement(Gauge_VD_20)

local Gauge_VD_20_arrow_1000		  = create_mfd_tex1(MFWS_VD_20, 599, 554, 631, 698, 5.5, 614, 680)
Gauge_VD_20_arrow_1000.name			  = create_guid_string()
Gauge_VD_20_arrow_1000.init_pos		  = {0, 0}
Gauge_VD_20_arrow_1000.element_params = {"baro_alt1000"}
Gauge_VD_20_arrow_1000.controllers	  = {{"rotate_using_parameter", 0, -math.rad(360)/10000}}
Gauge_VD_20_arrow_1000.parent_element = Gauge_VD_20.name
AddElement(Gauge_VD_20_arrow_1000)

local Gauge_VD_20_arrow_100			 = create_mfd_tex1(MFWS_VD_20, 655, 502, 687, 735, 5.5, 670, 680)
Gauge_VD_20_arrow_100.name			 = create_guid_string()
Gauge_VD_20_arrow_100.init_pos		 = {0, 0}
Gauge_VD_20_arrow_100.element_params = {"baro_alt100"}
Gauge_VD_20_arrow_100.controllers	 = {{"rotate_using_parameter", 0, -math.rad(360)/1000}} 
Gauge_VD_20_arrow_100.parent_element = Gauge_VD_20.name
AddElement(Gauge_VD_20_arrow_100)

add_text_param(-0.01, -0.285, "QFE_mmGh", "%0.1f", Gauge_VD_20, sdef7, "FONT_WHITE", "CenterCenter")		

Gauge_VD_20_KM			  	  = CreateElement "ceSimple"
Gauge_VD_20_KM.name			  = create_guid_string()
Gauge_VD_20_KM.init_pos		  = {0, 0}
Gauge_VD_20_KM.element_params = {"GAUGE_VD_20_ZEBRA"}
Gauge_VD_20_KM.controllers	  = {{"parameter_compare_with_number", 0, 0}} 
Gauge_VD_20_KM.parent_element = Gauge_VD_20.name
AddElement(Gauge_VD_20_KM)
add_text_param(-0.195, -0.005, "ALT_THOUSANDS_BARO", "%0.0f", Gauge_VD_20_KM, nil, "FONT_WHITE", "RightCenter")		--OVEL

Gauge_VD_20_zebra				 = create_mfd_tex1(MFWS_VD_20, 581, 717, 614, 762, 5.5)
Gauge_VD_20_zebra.name			 = create_guid_string()
Gauge_VD_20_zebra.init_pos		 = {-0.235, -0.003}
Gauge_VD_20_zebra.element_params = {"GAUGE_VD_20_ZEBRA"}
Gauge_VD_20_zebra.controllers	 = {{"parameter_compare_with_number", 0, 1}} 
Gauge_VD_20_zebra.parent_element = Gauge_VD_20.name
AddElement(Gauge_VD_20_zebra)

--  ПРИБОР ВР-РПБ НА ПАНЕЛИ - ВАРИОМЕТР
--****************************************

Gauge_VR 			    = create_mfd_tex1(MFWS_VR, 30, 477, 552, 995, 5.5)
Gauge_VR.name		    = create_guid_string()
Gauge_VR.init_pos	    = {-2.07, -1.79}     
Gauge_VR.controllers	= {{"opacity_using_parameter", 1}} 
Gauge_VR.parent_element = MFD_MFWS.name
AddElement(Gauge_VR)

Gauge_VR_arrow		          = create_mfd_tex1(MFWS_VR, 23, 430, 257, 463, 5.5, 201, 447)
Gauge_VR_arrow.name			  = create_guid_string()
Gauge_VR_arrow.init_pos		  = {0, 0}
Gauge_VR_arrow.element_params = {"PANEL_GAUGE_VR"}
Gauge_VR_arrow.controllers	  = {{"rotate_using_parameter", 0, -math.rad(90)/25}} 
Gauge_VR_arrow.parent_element = Gauge_VR.name
AddElement(Gauge_VR_arrow)
]]

--***************

AddElement(add_text(getLocale("P\nG"), 0.9, 0.3, MFD_MFWS_ONOFF, sdef8))     --кнопка ПМТ на МФД - OVEL
AddElement(add_text(getLocale("T\nE\nC\nH"), 0.91, -0.015, MFD_MFWS_ONOFF, sdef8))     --кнопка ТЕХН на МФД - OVEL

--sep_line = create_line(0, 0.4, 0.36, 0.006, MFD_MFWS, "DGREEN", {{-0.9, 0}, {0.9,0}} )
sep_line = create_line(0, 0.4, 0.36, 0.006, MFD_MFWS, "DGREEN", {{-0.85, 0}, {0.85,0}} )
AddElement(sep_line)

--****************

AddElement(add_text(getLocale("1"), -0.26,  0.65 , MFD_MFWS_ONOFF, sdef4, "FONT_WHITE"))		--ШОА
AddElement(add_text(getLocale("2"), 0.26,  0.65 , MFD_MFWS_ONOFF, sdef4, "FONT_WHITE"))		--ШОА

--*****************

if FLANKER_Cfg.UFC_TYPE == "SM" then

	step_lines = 0.045
	sep_line1 = create_line(-0.85, 0.65, 0.3, 0.006, MFD_MFWS_ONOFF, "CYAN", {{0, step_lines}, {0, -step_lines}} )			
	AddElement(sep_line1)

	sep_line2 = create_line(-0.35, 0.65, 0.3, 0.006, MFD_MFWS_ONOFF, "CYAN", {{0, step_lines}, {0, -step_lines}} )			
	AddElement(sep_line2)

	sep_line3 = create_line(0.35, 0.65, 0.3, 0.006, MFD_MFWS_ONOFF, "CYAN", {{0, step_lines}, {0, -step_lines}} )			
	AddElement(sep_line3)

	sep_line4 = create_line(0.85, 0.65, 0.3, 0.006, MFD_MFWS_ONOFF, "CYAN", {{0, step_lines}, {0, -step_lines}} )			
	AddElement(sep_line4)

	-- Inhule_Indicator/Exhalation (индикатор вдох/выдох)
	--********************************************************
	Inhule_Indicator = create_mfd_tex1(MFWS_FPS, 2, 956, 960, 1021)
	Inhule_Indicator.name		= create_guid_string()
	Inhule_Indicator.init_pos		= { -0.001, 0.65}     
	Inhule_Indicator.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "Inhule_Indicator"}
	Inhule_Indicator.controllers    = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
	Inhule_Indicator.parent_element  = MFD_MFWS_ONOFF.name
	AddElement(Inhule_Indicator)

else

pilot1_o2_1            	 = CreateElement "ceSimple"
pilot1_o2_1.name		 = create_guid_string()
pilot1_o2_1.init_pos	 = {-0.3, 0.65}
pilot1_o2_1.parent_element = MFD_MFWS_ONOFF.name
AddElement(pilot1_o2_1)

step_lines = 0.045

sep_line1 = create_line(-0.05, 0, 0.3, 0.006, pilot1_o2_1, "CYAN", {{0, step_lines}, {0, -step_lines}} )			--ШОА
AddElement(sep_line1)	--ШОА

sep_line2 = create_line(-0.55, 0, 0.3, 0.006, pilot1_o2_1, "CYAN", {{0, step_lines}, {0, -step_lines}} )			--ШОА
AddElement(sep_line2)	--ШОА

sep_liner1h = create_line(0,-step_lines, 0.2, 0.005, sep_line1, "CYAN", {{0,0}, {0,0}}  )	
sep_liner1h.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",  "PILOT1O2LEVEL",0}	
sep_liner1h.controllers    = {{"opacity_using_parameter", 0},{"line_object_set_point_using_parameters", 0, 1, 2, -0.00011, 0},}											
AddElement_a(sep_liner1h)	

sep_liner2h = create_line(0,          0, 0.2, 0.005, sep_line1, "CYAN", {{0,0}, {0,0}}  )
sep_liner2h.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",  "PILOT1O2LEVEL",0}	
sep_liner2h.controllers    = {{"opacity_using_parameter", 0},{"line_object_set_point_using_parameters", 0, 1, 2, -0.00011, 0},}	
AddElement_a(sep_liner2h)	
sep_liner3h = create_line(0, step_lines, 0.2, 0.005, sep_line1, "CYAN", {{0,0}, {0,0}}  )
sep_liner3h.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",  "PILOT1O2LEVEL",0}	
sep_liner3h.controllers    = {{"opacity_using_parameter", 0},{"line_object_set_point_using_parameters", 0, 1, 2, -0.00011, 0},}	
AddElement_a(sep_liner3h)	

sep_linerlh = create_line(0,-step_lines, 0.2, 0.005, sep_line2, "CYAN", {{0,0}, {0,0}}  )	
sep_linerlh.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",  "PILOT1O2LEVEL",0}	
sep_linerlh.controllers    = {{"opacity_using_parameter", 0},{"line_object_set_point_using_parameters", 0, 1, 2, 0.00011, 0},}											
AddElement_a(sep_linerlh)	
sep_linel2h = create_line(0,          0, 0.2, 0.005, sep_line2, "CYAN", {{0,0}, {0,0}}  )
sep_linel2h.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",  "PILOT1O2LEVEL",0}	
sep_linel2h.controllers    = {{"opacity_using_parameter", 0},{"line_object_set_point_using_parameters", 0, 1, 2, 0.00011, 0},}	
AddElement_a(sep_linel2h)	
sep_linel3h = create_line(0, step_lines, 0.2, 0.005, sep_line2, "CYAN", {{0,0}, {0,0}}  )
sep_linel3h.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",  "PILOT1O2LEVEL",0}	
sep_linel3h.controllers    = {{"opacity_using_parameter", 0},{"line_object_set_point_using_parameters", 0, 1, 2, 0.00011, 0},}	
AddElement_a(sep_linel3h)	


pilot1_o2_2            	 = CreateElement "ceSimple"
pilot1_o2_2.name		 = create_guid_string()
pilot1_o2_2.init_pos	 = {0.9, 0.65}
pilot1_o2_2.parent_element = MFD_MFWS_ONOFF.name
AddElement(pilot1_o2_2)
 
sep_line1 = create_line(-0.05, 0, 0.3, 0.006, pilot1_o2_2, "CYAN", {{0, step_lines}, {0, -step_lines}} )			--ШОА
AddElement(sep_line1)	--ШОА

sep_line2 = create_line(-0.55, 0, 0.3, 0.006, pilot1_o2_2, "CYAN", {{0, step_lines}, {0, -step_lines}} )			--ШОА
AddElement(sep_line2)	--ШОА

sep_liner1h = create_line(0,-step_lines, 0.2, 0.005, sep_line1, "CYAN", {{0,0}, {0,0}}  )	
sep_liner1h.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",  "PILOT2O2LEVEL",0}	
sep_liner1h.controllers    = {{"opacity_using_parameter", 0},{"line_object_set_point_using_parameters", 0, 1, 2, -0.00011, 0},}											
AddElement_a(sep_liner1h)	
sep_liner2h = create_line(0,          0, 0.2, 0.005, sep_line1, "CYAN", {{0,0}, {0,0}}  )
sep_liner2h.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",  "PILOT2O2LEVEL",0}	
sep_liner2h.controllers    = {{"opacity_using_parameter", 0},{"line_object_set_point_using_parameters", 0, 1, 2, -0.00011, 0},}	
AddElement_a(sep_liner2h)	
sep_liner3h = create_line(0, step_lines, 0.2, 0.005, sep_line1, "CYAN", {{0,0}, {0,0}}  )
sep_liner3h.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",  "PILOT2O2LEVEL",0}	
sep_liner3h.controllers    = {{"opacity_using_parameter", 0},{"line_object_set_point_using_parameters", 0, 1, 2, -0.00011, 0},}	
AddElement_a(sep_liner3h)	

sep_linerlh = create_line(0,-step_lines, 0.2, 0.005, sep_line2, "CYAN", {{0,0}, {0,0}}  )	
sep_linerlh.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",  "PILOT2O2LEVEL",0}	
sep_linerlh.controllers    = {{"opacity_using_parameter", 0},{"line_object_set_point_using_parameters", 0, 1, 2, 0.00011, 0},}											
AddElement_a(sep_linerlh)	
sep_linel2h = create_line(0,          0, 0.2, 0.005, sep_line2, "CYAN", {{0,0}, {0,0}}  )
sep_linel2h.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",  "PILOT2O2LEVEL",0}	
sep_linel2h.controllers    = {{"opacity_using_parameter", 0},{"line_object_set_point_using_parameters", 0, 1, 2, 0.00011, 0},}	
AddElement_a(sep_linel2h)	
sep_linel3h = create_line(0, step_lines, 0.2, 0.005, sep_line2, "CYAN", {{0,0}, {0,0}}  )
sep_linel3h.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",  "PILOT2O2LEVEL",0}	
sep_linel3h.controllers    = {{"opacity_using_parameter", 0},{"line_object_set_point_using_parameters", 0, 1, 2, 0.00011, 0},}	
AddElement_a(sep_linel3h)	

end
	

-- Warning Msg	
--[[
if FLANKER_Cfg.UFC_TYPE == "MK" then
	add_text_param(0,0.55, "MFWS_WRNMSG_TXT", "%s", MFD_MFWS_ONOFF, sdef2, "FONT_YELLOW","CenterTop")
end
]]

--------------------- ENG
---------- ENG1

mfd_MFWS_engs            	 = CreateElement "ceSimple"
mfd_MFWS_engs.name			 = create_guid_string()
mfd_MFWS_engs.init_pos		 = {0, -0.1}
mfd_MFWS_engs.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.ENG}
mfd_MFWS_engs.controllers	 = {{"parameter_in_range" ,0,0.9,1.1}}
mfd_MFWS_engs.parent_element = MFD_MFWS_ONOFF.name
AddElement(mfd_MFWS_engs)

AddElement(add_text(getLocale("RPM%"), -0.3, 0.25 , mfd_MFWS_engs, sdef2 ))	--ШОА

--ШОА
mfd_MFWS_engs_cbt1            	  = CreateElement "ceSimple"			
mfd_MFWS_engs_cbt1.name			  = create_guid_string()		
mfd_MFWS_engs_cbt1.init_pos		  = {-0.10, 0.38}			
mfd_MFWS_engs_cbt1.element_params = {"ENGINE2_SPOOLING"}			
mfd_MFWS_engs_cbt1.controllers	  = {{"parameter_in_range" ,0,-1,0.8}}		
mfd_MFWS_engs_cbt1.parent_element = mfd_MFWS_engs.name
AddElement(mfd_MFWS_engs_cbt1)
add_text_param(0,0, "EN1-CBTMODE-TXT", "%s", mfd_MFWS_engs_cbt1, sdef2)
create_rect(0,0, 0.09, 0.05, 0.005, mfd_MFWS_engs_cbt1, "DGREEN")

--ШОА
mfd_MFWS_engs_cbt2            	 = CreateElement "ceSimple"
mfd_MFWS_engs_cbt2.name			 = create_guid_string()
mfd_MFWS_engs_cbt2.init_pos		 = {-0.51, 0.38}
mfd_MFWS_engs_cbt2.element_params = {"ENGINE1_SPOOLING"}
mfd_MFWS_engs_cbt2.controllers	 = {{"parameter_in_range" ,0,-1,0.8}}
mfd_MFWS_engs_cbt2.parent_element = mfd_MFWS_engs.name
AddElement(mfd_MFWS_engs_cbt2)
add_text_param(0,0, "EN2-CBTMODE-TXT", "%s", mfd_MFWS_engs_cbt2, sdef2)
create_rect(0, 0, 0.09, 0.05, 0.005, mfd_MFWS_engs_cbt2, "DGREEN")

local ENGINE1_AB = add_text(getLocale("AB"),  -0.78, 0.42 , mfd_MFWS_engs, sdef2, nil,"CenterCenter") -- -0.68, 0.35
ENGINE1_AB.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "leftBurnerState"}
ENGINE1_AB.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0.9, 1.1}}
AddElement(ENGINE1_AB)
create_rect(0,0, 0.08, 0.05, 0.005, ENGINE1_AB, "DGREEN")

local ENGINE1_Starting1 = add_text(getLocale("START"), -0.73, -0.31, mfd_MFWS_engs, sdef2, nil, "CenterCenter")
ENGINE1_Starting1.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "STARTER_LEFT"}
ENGINE1_Starting1.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(ENGINE1_Starting1)
local FUE_TXT_BOX = create_rect(0, 0, 0.17, 0.05, 0.005, ENGINE1_Starting1, "MWHITE")

ENGINE1_LAMP_PMT                = create_mfd_tex1(MFWS_ELEMENTS, 98, 198, 142, 317)
ENGINE1_LAMP_PMT.name	        = create_guid_string()
ENGINE1_LAMP_PMT.init_pos 	    = {0.9, 0.40}
ENGINE1_LAMP_PMT.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "PMT_LEFT_ON"}
ENGINE1_LAMP_PMT.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
ENGINE1_LAMP_PMT.parent_element = mfd_MFWS_engs.name
AddElement(ENGINE1_LAMP_PMT)

--left eng turbo cooling - in AIR
ENGINE1_COOLING = add_text(getLocale("COOL"),  -0.8, 0.277 , mfd_MFWS_engs, sdef2, nil,"CenterCenter") --0.23, 0.277
ENGINE1_COOLING.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "COOL_STATE_L"} 
ENGINE1_COOLING.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0.9, 1.1}}
AddElement(ENGINE1_COOLING)
create_rect(0,0, 0.12, 0.05, 0.005, ENGINE1_COOLING, "DGREEN")

--left eng turbo cooling - on the GROUND
ENGINE1_COOLING1 = add_text(getLocale("COOL"),  -0.8, 0.277 , mfd_MFWS_engs, sdef2, nil,"CenterCenter") --0.23, 0.277
ENGINE1_COOLING1.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "TURBO_COOL_L_GROUND"} 
ENGINE1_COOLING1.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(ENGINE1_COOLING1)
create_rect(0,0, 0.12, 0.05, 0.005, ENGINE1_COOLING1, "DGREEN")

--local mfd_MFWS_eng1_rpm				= create_mfd_tex1(MFWS_ELEMENTS, 235, 408, 506, 672)
local mfd_MFWS_eng1_rpm				= create_mfd_tex1(MFWS_ELEMENTS, 235, 429, 518, 693)
mfd_MFWS_eng1_rpm.name				= create_guid_string()
mfd_MFWS_eng1_rpm.init_pos			= {-0.57, 0}
mfd_MFWS_eng1_rpm.parent_element	= mfd_MFWS_engs.name
AddElement(mfd_MFWS_eng1_rpm)

ENGINE1_RPM          = CreateElement "ceSimple"
ENGINE1_RPM.name	 = create_guid_string()
ENGINE1_RPM.init_pos = {0, 0}
ENGINE1_RPM.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ENGINE_LEFT_RPM_VISIBLE"}
ENGINE1_RPM.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
ENGINE1_RPM.parent_element 	= mfd_MFWS_eng1_rpm.name
AddElement(ENGINE1_RPM)

add_text_param(0.16, 0.046, "RPM_ENG1", "%0.0f", ENGINE1_RPM, nil, "FONT_WHITE")

local mfd_MFWS_eng1_rpm_needl 			= create_line(0, 0, 0.3, 0.006, ENGINE1_RPM, "MWHITE", {{0, 0}, {0,0.23}})
mfd_MFWS_eng1_rpm_needl.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "RPM_ENG1"}
mfd_MFWS_eng1_rpm_needl.controllers	 	= {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(360)/100}} 
AddElement(mfd_MFWS_eng1_rpm_needl)

--шкала температуры двигателя №1 до запуска - OVEL
local mfd_MFWS_eng1_tmp				= create_mfd_tex1(MFWS_ELEMENTS, 5, 686, 192, 876)
mfd_MFWS_eng1_tmp.name				= create_guid_string()
mfd_MFWS_eng1_tmp.init_pos			= {-0.03, -0.55}
mfd_MFWS_eng1_tmp.parent_element	= mfd_MFWS_eng1_rpm.name
mfd_MFWS_eng1_tmp.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "ENGINE_LEFT_TEMP_VISIBLE"}
mfd_MFWS_eng1_tmp.controllers	 	= {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}} 
AddElement(mfd_MFWS_eng1_tmp)

if FLANKER_Cfg.UFC_TYPE == "MK" then
	local mfd_MFWS_eng1_tmp				= create_mfd_tex1(MFWS_ELEMENTS, 5, 686, 192, 876)
	mfd_MFWS_eng1_tmp.name				= create_guid_string()
	mfd_MFWS_eng1_tmp.init_pos			= {-0.03, -0.55}
	mfd_MFWS_eng1_tmp.parent_element	= mfd_MFWS_eng1_rpm.name
	AddElement(mfd_MFWS_eng1_tmp)
end

AddElement(add_text(getLocale("T°"), 0.1, 0.23 , mfd_MFWS_eng1_tmp, sdef2, "FONT_CYAN")) --0.01, 0.23

local mfd_MFWS_eng1_tmp_needl 			= create_line(0, 0, 0.3, 0.006, mfd_MFWS_eng1_tmp, "CYAN", {{0, 0}, {0, 0.15}})
mfd_MFWS_eng1_tmp_needl.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "T4_L"}
mfd_MFWS_eng1_tmp_needl.init_rot		= {125, 0, 0}
mfd_MFWS_eng1_tmp_needl.controllers	 	= {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(270)/1000}} 
AddElement(mfd_MFWS_eng1_tmp_needl)

add_text_param(-0.01, -0.12, "T4_L", "%0.0f", mfd_MFWS_eng1_tmp, nil, "FONT_CYAN")		--OVEL

--шкала температуры двигателя №1 после запуска - OVEL
local mfd_MFWS_eng11_tmp			= create_mfd_tex1(MFWS_ELEMENTS, 5, 487, 192, 677)
mfd_MFWS_eng11_tmp.name				= create_guid_string()
mfd_MFWS_eng11_tmp.init_pos			= {-0.03, -0.55}
mfd_MFWS_eng11_tmp.parent_element	= mfd_MFWS_eng1_rpm.name
mfd_MFWS_eng11_tmp.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "ENGINE_LEFT_TEMP_VISIBLE"}
mfd_MFWS_eng11_tmp.controllers	 	= {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}} 
AddElement(mfd_MFWS_eng11_tmp)

local mfd_MFWS_eng1_tmp_needl 			= create_line(0, 0, 0.3, 0.006, mfd_MFWS_eng11_tmp, "CYAN", {{0, 0}, {0, 0.15}})
mfd_MFWS_eng1_tmp_needl.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "T4_L"}
mfd_MFWS_eng1_tmp_needl.init_rot		= {125, 0, 0}
mfd_MFWS_eng1_tmp_needl.controllers	 	= {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(270)/1000}} 
AddElement(mfd_MFWS_eng1_tmp_needl)

AddElement(add_text(getLocale("T°"), 0.1, 0.23 , mfd_MFWS_eng11_tmp, sdef2, "FONT_CYAN")) --0.01, 0.23
add_text_param(-0.01, -0.12, "T4_L", "%0.0f", mfd_MFWS_eng11_tmp, nil, "FONT_CYAN")		--OVEL

---------- ENG2

local ENGINE2_AB = add_text(getLocale("AB"),  0.18, 0.42 , mfd_MFWS_engs, sdef2, nil,"CenterCenter") -- -0.68, 0.35
ENGINE2_AB.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "rightBurnerState"}
ENGINE2_AB.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0.9, 1.1}}
AddElement(ENGINE2_AB)
create_rect(0,0, 0.08, 0.05, 0.005, ENGINE2_AB, "DGREEN")

local ENGINE2_Starting1 		 = add_text(getLocale("START"), 0.18, -0.31, mfd_MFWS_engs, sdef2, nil, "CenterCenter")
ENGINE2_Starting1.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "STARTER_RIGHT"}
ENGINE2_Starting1.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(ENGINE2_Starting1)
local FUE_TXT_BOX = create_rect(0, 0, 0.17, 0.05, 0.005, ENGINE2_Starting1, "MWHITE")

ENGINE2_LAMP_PMT                = create_mfd_tex1(MFWS_ELEMENTS, 98, 198, 142, 317)
ENGINE2_LAMP_PMT.name	        = create_guid_string()
ENGINE2_LAMP_PMT.init_pos 	    = {0.9, 0.40}
ENGINE2_LAMP_PMT.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "PMT_RIGHT_ON"}
ENGINE2_LAMP_PMT.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
ENGINE2_LAMP_PMT.parent_element = mfd_MFWS_engs.name
AddElement(ENGINE2_LAMP_PMT)

--right eng turbo cooling - in AIR
ENGINE2_COOLING = add_text(getLocale("COOL"),  0.23, 0.277 , mfd_MFWS_engs, sdef2, nil,"CenterCenter") --0.23, 0.277
ENGINE2_COOLING.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "COOL_STATE_R"}
ENGINE2_COOLING.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0.9, 1.1}}
AddElement(ENGINE2_COOLING)
create_rect(0,0, 0.12, 0.05, 0.005, ENGINE2_COOLING, "DGREEN")

--right eng turbo cooling - on the GROUND
ENGINE2_COOLING1 = add_text(getLocale("COOL"),  0.23, 0.277 , mfd_MFWS_engs, sdef2, nil,"CenterCenter") --0.23, 0.277
ENGINE2_COOLING1.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "TURBO_COOL_R_GROUND"}
ENGINE2_COOLING1.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(ENGINE2_COOLING1)
create_rect(0,0, 0.12, 0.05, 0.005, ENGINE2_COOLING1, "DGREEN")

local mfd_MFWS_ENG2_rpm			    = create_mfd_tex1(MFWS_ELEMENTS, 235, 429, 518, 693)
mfd_MFWS_ENG2_rpm.name				= create_guid_string()
mfd_MFWS_ENG2_rpm.init_pos			= {-0.01, 0}
mfd_MFWS_ENG2_rpm.parent_element	= mfd_MFWS_engs.name
AddElement(mfd_MFWS_ENG2_rpm)

ENGINE2_RPM          = CreateElement "ceSimple"
ENGINE2_RPM.name	 = create_guid_string()
ENGINE2_RPM.init_pos = {0, 0}
ENGINE2_RPM.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ENGINE_RIGHT_RPM_VISIBLE"}
ENGINE2_RPM.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
ENGINE2_RPM.parent_element 	= mfd_MFWS_ENG2_rpm.name
AddElement(ENGINE2_RPM)

add_text_param(0.16, 0.046, "RPM_ENG2", "%0.0f", ENGINE2_RPM, nil, "FONT_WHITE")

local mfd_MFWS_ENG2_rpm_needl 			= create_line(0, 0, 0.3, 0.006, ENGINE2_RPM, "MWHITE", {{0, 0}, {0,0.23}} )
mfd_MFWS_ENG2_rpm_needl.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "RPM_ENG2"}
mfd_MFWS_ENG2_rpm_needl.controllers	 	= {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(360)/100}} 
AddElement(mfd_MFWS_ENG2_rpm_needl)

--шкала температуры двигателя №2 до запуска - OVEL
local mfd_MFWS_ENG2_tmp				= create_mfd_tex1(MFWS_ELEMENTS, 5, 686, 192, 876)
mfd_MFWS_ENG2_tmp.name				= create_guid_string()
mfd_MFWS_ENG2_tmp.init_pos			= {0.05, -0.55}
mfd_MFWS_ENG2_tmp.parent_element	= mfd_MFWS_ENG2_rpm.name
mfd_MFWS_ENG2_tmp.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "ENGINE_RIGHT_TEMP_VISIBLE"}
mfd_MFWS_ENG2_tmp.controllers	 	= {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}} 
AddElement(mfd_MFWS_ENG2_tmp)

if FLANKER_Cfg.UFC_TYPE == "MK" then
	local mfd_MFWS_ENG2_tmp				= create_mfd_tex1(MFWS_ELEMENTS, 5, 686, 192, 876)
	mfd_MFWS_ENG2_tmp.name				= create_guid_string()
	mfd_MFWS_ENG2_tmp.init_pos			= {0.05, -0.55}
	mfd_MFWS_ENG2_tmp.parent_element	= mfd_MFWS_ENG2_rpm.name
	AddElement(mfd_MFWS_ENG2_tmp)
end

add_text_param(-0.01, -0.12, "T4_R", "%0.0f", mfd_MFWS_ENG2_tmp, nil, "FONT_CYAN")
AddElement(add_text(getLocale("T°"), -0.1, 0.23 , mfd_MFWS_ENG2_tmp, sdef2, "FONT_CYAN")) --0.01, 0.23

local mfd_MFWS_ENG2_tmp_needl 			= create_line(0, 0, 0.3, 0.006, mfd_MFWS_ENG2_tmp, "CYAN", {{0, 0}, {0, 0.15}} )
mfd_MFWS_ENG2_tmp_needl.init_rot		= {125, 0, 0}
mfd_MFWS_ENG2_tmp_needl.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "T4_R"}
mfd_MFWS_ENG2_tmp_needl.controllers	 	= {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(270)/1000}} 
AddElement(mfd_MFWS_ENG2_tmp_needl)

--шкала температуры двигателя №2 после запуска - OVEL
local mfd_MFWS_eng22_tmp			= create_mfd_tex1(MFWS_ELEMENTS, 5, 487, 192, 677)
mfd_MFWS_eng22_tmp.name				= create_guid_string()
mfd_MFWS_eng22_tmp.init_pos			= {0.05, -0.55}
mfd_MFWS_eng22_tmp.parent_element	= mfd_MFWS_ENG2_rpm.name
mfd_MFWS_eng22_tmp.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "ENGINE_RIGHT_TEMP_VISIBLE"}
mfd_MFWS_eng22_tmp.controllers	 	= {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}} 
AddElement(mfd_MFWS_eng22_tmp)

local mfd_MFWS_eng2_tmp_needl 			= create_line(0, 0, 0.3, 0.006, mfd_MFWS_eng22_tmp, "CYAN", {{0, 0}, {0, 0.15}})
mfd_MFWS_eng2_tmp_needl.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "T4_R"}
mfd_MFWS_eng2_tmp_needl.init_rot		= {125, 0, 0}
mfd_MFWS_eng2_tmp_needl.controllers	 	= {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(270)/1000}} 
AddElement(mfd_MFWS_eng2_tmp_needl)

AddElement(add_text(getLocale("T°"), -0.1, 0.23 , mfd_MFWS_eng22_tmp, sdef2, "FONT_CYAN")) --0.01, 0.23
add_text_param(-0.01, -0.12, "T4_R", "%0.0f", mfd_MFWS_eng22_tmp, nil, "FONT_CYAN")		--OVEL

---------- PANELS M

local PANEL_M		    = create_mfd_tex1(MFWS_ELEMENTS1, 285, 137, 467, 515)
PANEL_M.name			= create_guid_string()
PANEL_M.init_pos		= {0.57, -0.31}
PANEL_M.parent_element = mfd_MFWS_engs.name
PANEL_M.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "TVC_STATE", "TVC_STATE_CONTROL_FBW", "MFD_PANEL_M"}
PANEL_M.controllers	= {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}, {"parameter_in_range", 2, 0}, {"parameter_in_range", 3, 1}} 
AddElement(PANEL_M) 

AddElement(add_text(getLocale("PANELS\nM"), 0, 0.5, PANEL_M, sdef2))

local PANEL_M_MASK         = create_line(0, -0.31, 0.05, 0.16, PANEL_M, "DGREEN", {{0, 0}, {0, 0.64}})
PANEL_M_MASK.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL 
PANEL_M_MASK.level  		 = MFD_DEFAULT_LEVEL  - 1
PANEL_M_MASK.isvisible		 = false
AddElement(PANEL_M_MASK)

local PANEL_M_BAR		    = create_mfd_tex1(MFWS_ELEMENTS1, 543, 137, 725, 501)
PANEL_M_BAR.name		    = create_guid_string()
PANEL_M_BAR.init_pos	    = {0, -2.22}
PANEL_M_BAR.parent_element  = PANEL_M.name
PANEL_M_BAR.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL 
PANEL_M_BAR.level  		 	= MFD_DEFAULT_LEVEL + 1
PANEL_M_BAR.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CUR_MACH"}
PANEL_M_BAR.controllers     = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, 0.068}}
AddElement(PANEL_M_BAR) 


---------- NOZZEL

local NOZZEL_STAT			 = create_mfd_tex1(MFWS_ELEMENTS, 258, 4, 388, 400, 6)
NOZZEL_STAT.name			 = create_guid_string()
NOZZEL_STAT.init_pos		 = {0.6, -0.3}
NOZZEL_STAT.parent_element   = mfd_MFWS_engs.name
NOZZEL_STAT.element_params   = {"SU30MFD"..(SU30MFDID).."BRIGHT", "TVC_STATE", "TVC_STATE_CONTROL_FBW"}		--OVEL
NOZZEL_STAT.controllers		 = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}, {"parameter_in_range", 2, 0}} 		--OVEL
AddElement(NOZZEL_STAT)

AddElement(add_text(getLocale("NOZZLE"), 0, 0.65, NOZZEL_STAT, sdef2 ))

NOZZEL_A			    = create_mfd_tex1(MFWS_ELEMENTS, 172, 197, 235, 244, 4)
NOZZEL_A.name			= create_guid_string()
NOZZEL_A.init_pos		= {0, 0.52}
NOZZEL_A.parent_element = NOZZEL_STAT.name
AddElement(NOZZEL_A)


local NOZZEL_UD =  0.026
local L_NOZZEL_ARROW			= create_mfd_tex1(MFWS_ELEMENTS, 172, 46, 197, 78, 7)
L_NOZZEL_ARROW.name			 	= create_guid_string()
L_NOZZEL_ARROW.init_pos		 	= {-0.16, 0.01}
L_NOZZEL_ARROW.parent_element   = NOZZEL_STAT.name
L_NOZZEL_ARROW.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "FCSLEFTNOZZLE"}
L_NOZZEL_ARROW.controllers	 	= {{"opacity_using_parameter", 0},
									{"move_up_down_using_parameter"		,1, NOZZEL_UD}
								  } 
AddElement(L_NOZZEL_ARROW)

local R_NOZZEL_ARROW			= create_mfd_tex1(MFWS_ELEMENTS, 172, 46, 197, 78, 7)
R_NOZZEL_ARROW.name			 	= create_guid_string()
R_NOZZEL_ARROW.init_pos		 	= {0.16, 0.01}
R_NOZZEL_ARROW.init_rot			= {-180, 0, 0}
R_NOZZEL_ARROW.parent_element   = NOZZEL_STAT.name
R_NOZZEL_ARROW.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "FCSRIGHTNOZZLE"}
R_NOZZEL_ARROW.controllers	 	= {{"opacity_using_parameter", 0},
									{"move_up_down_using_parameter"		,1, -NOZZEL_UD}
								  } 
AddElement(R_NOZZEL_ARROW)

--------- Hydraulic 
mfd_MFWS_HYD            	 	= CreateElement "ceSimple"
mfd_MFWS_HYD.name				= create_guid_string()
mfd_MFWS_HYD.init_pos			= {0, -0.3}
mfd_MFWS_HYD.element_params 	= {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.HYD}
mfd_MFWS_HYD.controllers	 	= {{"parameter_in_range" ,0,0.9,1.1}}
mfd_MFWS_HYD.parent_element 	= MFD_MFWS_ONOFF.name
AddElement(mfd_MFWS_HYD)

	AddElement(add_text(getLocale("HYDRO\nSYSTEM"), -0.37, 0.55, mfd_MFWS_HYD, sdef4 ))  --ГИДРОСИСТЕМА
	AddElement(add_text(getLocale("HYDRO_ACCUM"), -0.35, 0.37, mfd_MFWS_HYD, sdef5 ))  --ГИДРОАККУМУЛЯТОР
	AddElement(add_text(getLocale("PNEUMATIC\nSYSTEM"), 0.55, 0.55, mfd_MFWS_HYD, sdef4 ))     --ПНЕВМОСИСТЕМА
	AddElement(add_text(getLocale("L\nI\nN\nE \nU\nP\n \nN\nO\nR\nM\nA\nL"), 0.56, -0.07, mfd_MFWS_HYD, sdef5 ))   --СТАРТНОРМАЛ
	AddElement(add_text(getLocale("R\nE\nF\nU\nE\nL \nP\nR\nO\nB\nE"), 0.26, -0.11, mfd_MFWS_HYD, sdef5 ))   --ДЗПШТАНГА
  
	local HYD_1_Bar1		= create_mfd_tex1(MFWS_ELEMENTS,435, 5, 458, 398)
	HYD_1_Bar1.name			= create_guid_string()
	HYD_1_Bar1.init_pos		= {-0.60, -0.05}
	HYD_1_Bar1.parent_element = mfd_MFWS_HYD.name
	AddElement(HYD_1_Bar1) 

	local HYD_1_ARROW_R		 	 = create_mfd_tex1(MFWS_ELEMENTS, 122, 44, 198, 80)
	HYD_1_ARROW_R.name			 = create_guid_string()
	HYD_1_ARROW_R.init_pos		 = {-0.081, -0.345}
	HYD_1_ARROW_R.parent_element = HYD_1_Bar1.name
	HYD_1_ARROW_R.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT","HYDPUMP1"}
	HYD_1_ARROW_R.controllers    = {{"opacity_using_parameter", 0},{"move_up_down_using_parameter" ,1, 0.039},}  
	AddElement(HYD_1_ARROW_R)

	local HYD_1_Bar2		    = create_mfd_tex1(MFWS_ELEMENTS,394, 5, 418, 398)
	HYD_1_Bar2.name				= create_guid_string()
	HYD_1_Bar2.init_pos			= {-0.5, -0.05}
	HYD_1_Bar2.parent_element   = mfd_MFWS_HYD.name
	AddElement(HYD_1_Bar2) 

	local HYD_1_ARROW_L		 	 = create_mfd_tex1(MFWS_ELEMENTS, 171, 44, 198, 80)
	HYD_1_ARROW_L.name			 = create_guid_string()
	HYD_1_ARROW_L.init_pos		 = {0.035, -0.343}
	HYD_1_ARROW_L.init_rot		 = {180, 0}
	HYD_1_ARROW_L.parent_element  = HYD_1_Bar2.name
	HYD_1_ARROW_L.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT","HYDPUMP1"}
	HYD_1_ARROW_L.controllers    = {{"opacity_using_parameter", 0},{"move_up_down_using_parameter" ,1, -0.035},}  
	AddElement(HYD_1_ARROW_L)

	local HYD_1_ARROW_L_txt = add_text(getLocale("HYD"), -0.04, 0.03 , HYD_1_ARROW_R, sdef5)
	AddElement(HYD_1_ARROW_L_txt)


	--**********

	local HYD_2_Bar1		= create_mfd_tex1(MFWS_ELEMENTS,435, 5, 458, 398)
	HYD_2_Bar1.name			= create_guid_string()
	HYD_2_Bar1.init_pos		= {-0.1, -0.05}
	HYD_2_Bar1.parent_element = mfd_MFWS_HYD.name
	AddElement(HYD_2_Bar1) 

	local HYD_2_ARROW_R		 	 = create_mfd_tex1(MFWS_ELEMENTS, 122, 44, 198, 80)
	HYD_2_ARROW_R.name			 = create_guid_string()
	HYD_2_ARROW_R.init_pos		 = {0.081, -0.345}
	HYD_2_ARROW_R.init_rot		 = {180, 0}
	HYD_2_ARROW_R.parent_element = HYD_2_Bar1.name
	HYD_2_ARROW_R.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT","HYDPUMP2"}
	HYD_2_ARROW_R.controllers    = {{"opacity_using_parameter", 0},{"move_up_down_using_parameter" ,1, -0.042},}  
	AddElement(HYD_2_ARROW_R)

	local HYD_2_ARROW_R_txt = add_text(getLocale("HYD"), -0.04, -0.035 , HYD_2_ARROW_R, sdef5 )
	HYD_2_ARROW_R_txt.init_rot		 = {180, 0}
	AddElement(HYD_2_ARROW_R_txt)

	local HYD_2_Bar2		    = create_mfd_tex1(MFWS_ELEMENTS,394, 5, 418, 398)
	HYD_2_Bar2.name				= create_guid_string()
	HYD_2_Bar2.init_pos			= {-0.2, -0.05}
	HYD_2_Bar2.parent_element   = mfd_MFWS_HYD.name
	AddElement(HYD_2_Bar2) 

	local HYD_2_ARROW_L		 	 = create_mfd_tex1(MFWS_ELEMENTS, 171, 44, 198, 80)
	HYD_2_ARROW_L.name			 = create_guid_string()
	HYD_2_ARROW_L.init_pos		 = {-0.035, -0.343}
	HYD_2_ARROW_L.parent_element  = HYD_2_Bar2.name
	HYD_2_ARROW_L.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT","HYDPUMP2"}
	HYD_2_ARROW_L.controllers    = {{"opacity_using_parameter", 0},{"move_up_down_using_parameter" ,1, 0.038},}  
	AddElement(HYD_2_ARROW_L)


	--********* Brake

	local HYD_BREAK_BG			= create_mfd_tex1(MFWS_ELEMENTS, 551, 419, 672, 849)
	HYD_BREAK_BG.name			= create_guid_string()
	HYD_BREAK_BG.init_pos		= {0.56, -0.05}
	HYD_BREAK_BG.parent_element = mfd_MFWS_HYD.name
	AddElement(HYD_BREAK_BG)

	AddElement(add_text(getLocale("BRAKE"), 0, 0.42 , HYD_BREAK_BG, sdef5 ))
	AddElement(add_text(getLocale("L"), -0.09, 0.35 , HYD_BREAK_BG, sdef5 ))
	AddElement(add_text(getLocale("R"), 0.09, 0.35 , HYD_BREAK_BG, sdef5 ))


	local HYD_BREAK_ARROW_L		 	 = create_mfd_tex1(MFWS_ELEMENTS, 171, 44, 198, 80)
	HYD_BREAK_ARROW_L.name			 = create_guid_string()
	HYD_BREAK_ARROW_L.init_pos		 = {-0.12,-0.36}
	HYD_BREAK_ARROW_L.parent_element = HYD_BREAK_BG.name
	HYD_BREAK_ARROW_L.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT","LHBRAKPRESS"}
	HYD_BREAK_ARROW_L.controllers    = {{"opacity_using_parameter", 0},{"move_up_down_using_parameter" ,1, 0.0211},}  
	AddElement(HYD_BREAK_ARROW_L)

	local HYD_BREAK_ARROW_R		 	 = create_mfd_tex1(MFWS_ELEMENTS, 171, 44, 198, 80)
	HYD_BREAK_ARROW_R.name			 = create_guid_string()
	HYD_BREAK_ARROW_R.init_pos		 = {0.12, -0.36}
	HYD_BREAK_ARROW_R.parent_element = HYD_BREAK_BG.name
	HYD_BREAK_ARROW_R.init_rot		 = {180, 0}
	HYD_BREAK_ARROW_R.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT","RHBRAKPRESS"}
	HYD_BREAK_ARROW_R.controllers    = {{"opacity_using_parameter", 0},{"move_up_down_using_parameter" ,1, -0.0211},}  
	AddElement(HYD_BREAK_ARROW_R)

	--***** Extra 
	local HYD_EXTRA_BG			= create_mfd_tex1(MFWS_ELEMENTS, 682, 451, 748, 844)
	HYD_EXTRA_BG.name			= create_guid_string()
	HYD_EXTRA_BG.init_pos		= {0.2, -0.05}
	HYD_EXTRA_BG.parent_element = mfd_MFWS_HYD.name
	AddElement(HYD_EXTRA_BG)

	local HYD_EXTRA_ARROW_L		 	 = create_mfd_tex1(MFWS_ELEMENTS, 176, 44, 198, 80)
	HYD_EXTRA_ARROW_L.name			 = create_guid_string()
	HYD_EXTRA_ARROW_L.init_pos		 = {-0.073,-0.35}
	HYD_EXTRA_ARROW_L.parent_element = HYD_EXTRA_BG.name
	HYD_EXTRA_ARROW_L.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT","REFUELPROBPOS"}
	HYD_EXTRA_ARROW_L.controllers    = {{"opacity_using_parameter", 0},{"move_up_down_using_parameter" ,1, 0.2},}  
	AddElement(HYD_EXTRA_ARROW_L)

	local HYD_EXTRA_ARROW_R		 	 = create_mfd_tex1(MFWS_ELEMENTS, 176, 44, 198, 80)
	HYD_EXTRA_ARROW_R.name			 = create_guid_string()
	HYD_EXTRA_ARROW_R.init_pos		 = {-0.005,-0.35}
	HYD_EXTRA_ARROW_R.parent_element = HYD_EXTRA_BG.name
	HYD_EXTRA_ARROW_R.init_rot		 = {180, 0}
	HYD_EXTRA_ARROW_R.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT","REFUELPROBPOS"}
	HYD_EXTRA_ARROW_R.controllers    = {{"opacity_using_parameter", 0},{"move_up_down_using_parameter" ,1, -0.2},}  
	AddElement(HYD_EXTRA_ARROW_R)
 
--------- Fuel 
mfd_MFWS_FUE            	 	= CreateElement "ceSimple"
mfd_MFWS_FUE.name				= create_guid_string()
mfd_MFWS_FUE.init_pos			= {0, -0.3}
mfd_MFWS_FUE.element_params 	= {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.FUE}
mfd_MFWS_FUE.controllers	 	= {{"parameter_in_range" ,0,0.9,1.1}}
mfd_MFWS_FUE.parent_element 	= MFD_MFWS_ONOFF.name
AddElement(mfd_MFWS_FUE)

local FUE_BG		  = create_mfd_tex1(MFWS_ELEMENTS,730, 4, 822, 555)
FUE_BG.name			  = create_guid_string()
FUE_BG.init_pos		  = {0, 0.06}
FUE_BG.parent_element = mfd_MFWS_FUE.name
AddElement(FUE_BG) 

local FUE_BAR_MASK = create_line(0.11, -0.405, 0.8, 0.02, mfd_MFWS_FUE, "DGREEN", {{0, 0}, {0,0.9}} )
FUE_BAR_MASK.h_clip_relation   = h_clip_relations.INCREASE_IF_LEVEL 
FUE_BAR_MASK.level  		   = MFD_DEFAULT_LEVEL  - 1
FUE_BAR_MASK.isvisible		   = false
AddElement(FUE_BAR_MASK)

local FUE_BAR		   = create_mfd_tex1(MFWS_ELEMENTS,825, 61, 841, 539)
FUE_BAR.name		   = create_guid_string()
FUE_BAR.init_pos	   = {0.11, -0.825}
FUE_BAR.parent_element = mfd_MFWS_FUE.name
FUE_BAR.h_clip_relation  = h_clip_relations.DECREASE_IF_LEVEL 
FUE_BAR.level  		 	 = MFD_DEFAULT_LEVEL + 1
FUE_BAR.element_params   = {"SU30MFD"..(SU30MFDID).."BRIGHT", "TOTAL_FUEL"}
FUE_BAR.controllers      = {{"opacity_using_parameter", 0},{"move_up_down_using_parameter" ,1, 0.00545},}  
AddElement(FUE_BAR) 

local FUE_TXT_BOX = create_rect(0.25,0.52, 0.12, 0.05, 0.005, FUE_BG, "DGREEN")
add_text_param(0, 0, "TOTAL_FUEL", "%0.1f", FUE_TXT_BOX, nil, "FONT_WHITE")
AddElement(add_text(getLocale("FUEL QTE")   , -0.3, 0.6 , mfd_MFWS_FUE, sdef4 ))

local FUE_FLOW_TXT =  add_text(getLocale("FLOW L="), -0.5, -0.35 , FUE_BG, sdef2 )
AddElement(FUE_FLOW_TXT)
add_text_param(0.34, 0, "LFUEL_FLOW", "%0.2f", FUE_FLOW_TXT, sdef2, "FONT_WHITE")

local FUE_FLOW_TXT =  add_text(getLocale("FLOW R="), -0.5, -0.45 , FUE_BG, sdef2 )
AddElement(FUE_FLOW_TXT)
add_text_param(0.34, 0, "RFUEL_FLOW", "%0.2f", FUE_FLOW_TXT, sdef2, "FONT_WHITE")

local FUE_TXT_BOX = create_rect(0.65,0.52, 0.15, 0.05, 0.005, FUE_BG, "DGREEN")
add_text_param(0, 0, "FUEL_FLOW", "%0.1f", FUE_TXT_BOX, nil, "FONT_WHITE")

--------- LG
mfd_MFWS_LG            	 	= CreateElement "ceSimple"
mfd_MFWS_LG.name			= create_guid_string()
mfd_MFWS_LG.init_pos		= {0, 0.2}
mfd_MFWS_LG.element_params 	= {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.LG}
mfd_MFWS_LG.controllers	 	= {{"parameter_in_range" ,0,0.9,1.1}}
mfd_MFWS_LG.parent_element 	= MFD_MFWS_ONOFF.name
AddElement(mfd_MFWS_LG)

local LG_BG			 = create_mfd_tex1(MFWS_ELEMENTS, 0, 877, 712, 1024)
LG_BG.name			 = create_guid_string()
LG_BG.init_pos		 = {0, -0.2}
LG_BG.parent_element = mfd_MFWS_LG.name
AddElement(LG_BG) 

local LG_FLAPS1_BG			 = create_mfd_tex1(MFWS_ELEMENTS, 250, 835, 334, 859,9)
LG_FLAPS1_BG.name			 = create_guid_string()
LG_FLAPS1_BG.init_pos		 = {-0.43, -0.12}
LG_FLAPS1_BG.parent_element  = LG_BG.name
LG_FLAPS1_BG.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT","FLAPSPOS"}
LG_FLAPS1_BG.controllers	 = {{"opacity_using_parameter", 0},{"parameter_in_range" ,1,0.1,1.1} }
AddElement(LG_FLAPS1_BG)

local LG_FLAPS2_BG			= Copy(LG_FLAPS1_BG)
LG_FLAPS2_BG.init_pos		= {0.43, -0.12}
LG_FLAPS2_BG.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT","FLAPSPOS"}
LG_FLAPS2_BG.controllers	= {{"opacity_using_parameter", 0},{"parameter_in_range" ,1,0.1,1.1} }
AddElement(LG_FLAPS2_BG)

local LG_AB_BG			= create_mfd_tex1(MFWS_ELEMENTS, 346, 823, 376, 869,9)
LG_AB_BG.name			= create_guid_string()
LG_AB_BG.init_pos		= {0, 0.25}
LG_AB_BG.parent_element  = LG_BG.name
LG_AB_BG.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT","AIR_BRAK"}
LG_AB_BG.controllers	 = {{"opacity_using_parameter", 0},{"parameter_in_range" ,1,0.1,1.1} }
AddElement(LG_AB_BG)

local LG_FG_BG			= create_mfd_tex1(MFWS_ELEMENTS, 379, 835, 396, 869,9)
LG_FG_BG.name			= create_guid_string()
LG_FG_BG.init_pos		= {-0.005, -0.22}
LG_FG_BG.parent_element  = LG_BG.name
LG_FG_BG.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT","NoseLandingGear"}
LG_FG_BG.controllers	 = {{"opacity_using_parameter", 0},{"parameter_in_range" ,1,0.1,1.1} }
AddElement(LG_FG_BG)

local LG_LG			= Copy(LG_FG_BG)
LG_LG.init_pos		= {-0.13, -0.13}
LG_LG.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT","LeftMainLandingGear"}
LG_LG.controllers	 = {{"opacity_using_parameter", 0},{"parameter_in_range" ,1,0.1,1.1} }
LG_LG.parent_element = LG_FG_BG.name
AddElement(LG_LG)

local LG_RG			= Copy(LG_FG_BG)
LG_RG.init_pos		= {0.13, -0.13}
LG_RG.parent_element = LG_FG_BG.name
LG_RG.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT","RightMainLandingGear"}
LG_RG.controllers	 = {{"opacity_using_parameter", 0},{"parameter_in_range" ,1,0.1,1.1} }
AddElement(LG_RG)

local TRIMTAB_label =  add_text(getLocale("NEUTRE\nTRIMTAB"), 0.6, -0.45 , LG_BG, sdef2)
AddElement(TRIMTAB_label)

local ST_label 			= add_text(getLocale("ST"), 0, -0.14, TRIMTAB_label, sdef2)
ST_label.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "TRIMST"}
ST_label.controllers	= {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0.3, 1.1}}
AddElement(ST_label)

local AL_label 			= add_text(getLocale("AL"), 0, -0.22, TRIMTAB_label, sdef2)
AL_label.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "TRIMAL"}
AL_label.controllers	= {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0.3, 1.1}}
AddElement(AL_label)

local RD_label 			= add_text(getLocale("RD"), 0, -0.3 , TRIMTAB_label, sdef2)
RD_label.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "TRIMRD"}
RD_label.controllers	= {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0.3, 1.1}}
AddElement(RD_label) 

--------- MFWS - SYS_P1 (Page_1)
--*************************************

MFD_MFWS_SYS1            	= CreateElement "ceSimple"
MFD_MFWS_SYS1.name			= create_guid_string()
MFD_MFWS_SYS1.init_pos		= {0, 0}
MFD_MFWS_SYS1.element_params 	= {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.SYS}
MFD_MFWS_SYS1.controllers	 	= {{"parameter_in_range", 0, 0.9, 1.1}}
MFD_MFWS_SYS1.parent_element 	= MFD_MFWS_ONOFF.name
AddElement(MFD_MFWS_SYS1)

mfd_MFWS_SYS            	= CreateElement "ceSimple"
mfd_MFWS_SYS.name			= create_guid_string()
mfd_MFWS_SYS.init_pos		= {0, 0}
mfd_MFWS_SYS.element_params 	= {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.SYS}
mfd_MFWS_SYS.controllers	 	= {{"parameter_in_range", 0, 0.9, 1.1}}
mfd_MFWS_SYS.parent_element 	= MFD_MFWS_ONOFF.name
AddElement(mfd_MFWS_SYS)

local rec_w1 = 0.30
local rec_h1 = 0.10

mfd_MFWS_SYS_P1          = CreateElement "ceSimple"
mfd_MFWS_SYS_P1.name	 = create_guid_string()
mfd_MFWS_SYS_P1.init_pos = {-0.69, 0.3-0.04}
mfd_MFWS_SYS_P1.element_params 	= {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.SYS}
mfd_MFWS_SYS_P1.controllers	 	= {{"parameter_in_range", 0, 0.9, 1.1}}
mfd_MFWS_SYS_P1.parent_element 	= mfd_MFWS_SYS.name
AddElement(mfd_MFWS_SYS_P1)

-- GAE (ОСО - общесамолетное оборудование)
local GAE_BOX_G = create_rect(0.5 * (rec_w1 * 2), -0.05, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P1, "DGREEN")
GAE_BOX_G.element_params = {"POWER_SUPPLY_STATE"}
GAE_BOX_G.controllers    = {{"parameter_in_range", 0, 1}}
local GAE_TXT_G =  add_text(getLocale("GAE"), 0, 0 , GAE_BOX_G, nil)
AddElement(GAE_TXT_G)

local GAE_BOX_R = create_rect(0.5 * (rec_w1 * 2), -0.05, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P1, "RED")
GAE_BOX_R.element_params = {"POWER_SUPPLY_STATE"}
GAE_BOX_R.controllers    = {{"parameter_in_range", 0, 0}}
local GAE_TXT_R =  add_text(getLocale("GAE"), 0, 0 , GAE_BOX_R, nil, "FONT_RED" )
AddElement(GAE_TXT_R)

-- FNE (ПНО - Пилотажно Навигационное Оборудование)
local FNE_BOX_G = create_rect(1.7 * (rec_w1 * 2), -0.05, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P1, "DGREEN")
FNE_BOX_G.element_params = {"POWER_SUPPLY_STATE"}
FNE_BOX_G.controllers    = {{"parameter_in_range", 0, 1}}
local FNE_TXT_G =  add_text(getLocale("FNE"), 0, 0 , FNE_BOX_G, nil)
AddElement(FNE_TXT_G)

local FNE_BOX_R = create_rect(1.7 * (rec_w1 * 2), -0.05, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P1, "RED")
FNE_BOX_R.element_params = {"POWER_SUPPLY_STATE"}
FNE_BOX_R.controllers    = {{"parameter_in_range", 0, 0}}
local FNE_TXT_R =  add_text(getLocale("FNE"), 0, 0 , FNE_BOX_R, nil, "FONT_RED" )
AddElement(FNE_TXT_R)

-- FCS (СУО - Система Уравления Огнем)
local FCS_BOX_G = create_rect(0.5 * (rec_w1 * 2), -0.32, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P1, "DGREEN")
FCS_BOX_G.element_params = {"POWER_SUPPLY_STATE"}
FCS_BOX_G.controllers    = {{"parameter_in_range", 0, 1}}
local FCS_TXT_G =  add_text(getLocale("FCS"), 0, 0 , FCS_BOX_G, nil)
AddElement(FCS_TXT_G)

local FCS_BOX_R = create_rect(0.5 * (rec_w1 * 2), -0.32, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P1, "RED")
FCS_BOX_R.element_params = {"POWER_SUPPLY_STATE"}
FCS_BOX_R.controllers    = {{"parameter_in_range", 0, 0}}
local FCS_TXT_R =  add_text(getLocale("FCS"), 0, 0 , FCS_BOX_R, nil, "FONT_RED" )
AddElement(FCS_TXT_R)

-- ECM (РЭП - Радио Электронное Противодействие)
local ECM_BOX_G = create_rect(1.7 * (rec_w1 * 2), -0.32, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P1, "DGREEN")
ECM_BOX_G.element_params = {"RWRPOWER_STATE"}
ECM_BOX_G.controllers    = {{"parameter_in_range", 0, 1}}
local ECM_TXT_G =  add_text(getLocale("ECM"), 0, 0 , ECM_BOX_G, nil)
AddElement(ECM_TXT_G)

local ECM_BOX_R = create_rect(1.7 * (rec_w1 * 2), -0.32, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P1, "RED")
ECM_BOX_R.element_params = {"RWRPOWER_STATE"}
ECM_BOX_R.controllers    = {{"parameter_in_range", 0, 0}}
local ECM_TXT_R =  add_text(getLocale("ECM"), 0, 0 , ECM_BOX_R, nil, "FONT_RED" )
AddElement(ECM_TXT_R)

-- CTDE (АУЦ - аппаратура управления и целеуказания)
local CTDE_BOX_G = create_rect(0.5 * (rec_w1 * 2), -0.59, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P1, "DGREEN")
CTDE_BOX_G.element_params = {"POWER_SUPPLY_STATE"}
CTDE_BOX_G.controllers    = {{"parameter_in_range", 0, 1}}
local CTDE_TXT_G =  add_text(getLocale("CTDE"), 0, 0 , CTDE_BOX_G, nil)
AddElement(CTDE_TXT_G)

local CTDE_BOX_R = create_rect(0.5 * (rec_w1 * 2), -0.59, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P1, "RED")
CTDE_BOX_R.element_params = {"POWER_SUPPLY_STATE"}
CTDE_BOX_R.controllers    = {{"parameter_in_range", 0, 0}}
local CTDE_TXT_R =  add_text(getLocale("CTDE"), 0, 0 , CTDE_BOX_R, nil, "FONT_RED" )
AddElement(CTDE_TXT_R)

-- COMM (Связь) 
local COMM_BOX_G = create_rect(1.7 * (rec_w1 * 2), -0.59, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P1, "DGREEN")
COMM_BOX_G.element_params = {"COMM_STATE"}
COMM_BOX_G.controllers    = {{"parameter_in_range", 0, 1}}
local COMM_TXT_G =  add_text(getLocale("COMM"), 0, 0 , COMM_BOX_G, nil)
AddElement(COMM_TXT_G)

local COMM_BOX_R = create_rect(1.7 * (rec_w1 * 2), -0.59, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P1, "RED")
COMM_BOX_R.element_params = {"COMM_STATE"}
COMM_BOX_R.controllers    = {{"parameter_in_range", 0, 0}}
local COMM_TXT_R =  add_text(getLocale("COMM"), 0, 0 , COMM_BOX_R, nil, "FONT_RED" )
AddElement(COMM_TXT_R)

-- RDR (РЛС - радио-локационная станция)
local RDR_BOX_G = create_rect(0.5 * (rec_w1 * 2), -0.86, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P1, "DGREEN")
RDR_BOX_G.element_params = {"RADARPOWER_STATE"}
RDR_BOX_G.controllers    = {{"parameter_in_range", 0, 1}}
local RDR_TXT_G =  add_text(getLocale("RDR"), 0, 0 , RDR_BOX_G, nil)
AddElement(RDR_TXT_G)

local RDR_BOX_R = create_rect(0.5 * (rec_w1 * 2), -0.86, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P1, "RED")
RDR_BOX_R.element_params = {"RADARPOWER_STATE"}
RDR_BOX_R.controllers    = {{"parameter_in_range", 0, 0}}
local RDR_TXT_R =  add_text(getLocale("RDR"), 0, 0 , RDR_BOX_R, nil, "FONT_RED" )
AddElement(RDR_TXT_R)

-- OSS (ОПС - обзорно прицельная станция)
local OSS_BOX_G = create_rect(1.7 * (rec_w1 * 2), -0.86, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P1, "DGREEN")
OSS_BOX_G.element_params = {"POWER_SUPPLY_STATE"}
OSS_BOX_G.controllers    = {{"parameter_in_range", 0, 1}}
local OSS_TXT_G =  add_text(getLocale("OSS"), 0, 0 , OSS_BOX_G, nil)
AddElement(OSS_TXT_G)

local OSS_BOX_R = create_rect(1.7 * (rec_w1 * 2), -0.86, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P1, "RED")
OSS_BOX_R.element_params = {"POWER_SUPPLY_STATE"}
OSS_BOX_R.controllers    = {{"parameter_in_range", 0, 0}}
local OSS_TXT_R =  add_text(getLocale("OSS"), 0, 0 , OSS_BOX_R, nil, "FONT_RED" )
AddElement(OSS_TXT_R)


--------- MFWS - SYS_P2 (Page_2)
--*******************************************
 
mfd_MFWS_SYS_P            	= CreateElement "ceSimple"
mfd_MFWS_SYS_P.name			= create_guid_string()
mfd_MFWS_SYS_P.init_pos		= {0, 0}
mfd_MFWS_SYS_P.element_params 	= {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.SYS_P2}
mfd_MFWS_SYS_P.controllers	 	= {{"parameter_in_range", 0, 0.9, 1.1}}
mfd_MFWS_SYS_P.parent_element 	= MFD_MFWS_ONOFF.name
AddElement(mfd_MFWS_SYS_P)

mfd_MFWS_SYS_P2          = CreateElement "ceSimple"
mfd_MFWS_SYS_P2.name	 = create_guid_string()
mfd_MFWS_SYS_P2.init_pos = {-0.69, 0.3-0.04}
mfd_MFWS_SYS_P2.element_params 	= {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.SYS_P2}
mfd_MFWS_SYS_P2.controllers	 	= {{"parameter_in_range", 0, 0.9, 1.1}}
mfd_MFWS_SYS_P2.parent_element 	= mfd_MFWS_SYS_P.name
AddElement(mfd_MFWS_SYS_P2)

-- Batt 1
local BATT1_BOX_G = create_rect(0.5 * (rec_w1 * 2), -0.01, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "DGREEN")
BATT1_BOX_G.element_params = {"BATT1_SW_STATE"}
BATT1_BOX_G.controllers    = {{"parameter_in_range", 0, 1}}
local BATT1_TXT_G =  add_text(getLocale("BATT 1"), 0, 0 , BATT1_BOX_G, sdef2)
AddElement(BATT1_TXT_G)

local BATT1_BOX_R = create_rect(0.5 * (rec_w1 * 2), -0.01, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "RED")
BATT1_BOX_R.element_params = {"BATT1_SW_STATE"}
BATT1_BOX_R.controllers    = {{"parameter_in_range", 0, 0}}
local BATT1_TXT_R =  add_text(getLocale("BATT 1"), 0, 0 , BATT1_BOX_R, sdef2 , "FONT_RED" )
AddElement(BATT1_TXT_R)

-- Batt 2
local BATT2_BOX_G = create_rect(1.7 * (rec_w1 * 2), -0.01, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "DGREEN")
BATT2_BOX_G.element_params = {"BATT2_SW_STATE"}
BATT2_BOX_G.controllers    = {{"parameter_in_range", 0, 1}}
local BATT2_TXT_G =  add_text(getLocale("BATT 2"), 0, 0 , BATT2_BOX_G, sdef2)
AddElement(BATT2_TXT_G)

local BATT2_BOX_R = create_rect(1.7 * (rec_w1 * 2), -0.01, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "RED")
BATT2_BOX_R.element_params = {"BATT2_SW_STATE"}
BATT2_BOX_R.controllers    = {{"parameter_in_range", 0, 0}}
local BATT2_TXT_R =  add_text(getLocale("BATT 2"), 0, 0 , BATT2_BOX_R, sdef2 , "FONT_RED" )
AddElement(BATT2_TXT_R)

-- Generator 1
local ELEC_TXT_BOX1_G = create_rect(0.5 * (rec_w1 * 2), -0.25, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "DGREEN")
ELEC_TXT_BOX1_G.element_params = {"GEN1_STATE"}
ELEC_TXT_BOX1_G.controllers    = {{"parameter_in_range", 0, 1}}
local ELEC_FLOW_TXT_G =  add_text(getLocale("GEN 1"), 0, 0 , ELEC_TXT_BOX1_G, sdef2 )
AddElement(ELEC_FLOW_TXT_G)

local ELEC_TXT_BOX1_R = create_rect(0.5 * (rec_w1 * 2), -0.25, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "RED")
ELEC_TXT_BOX1_R.element_params = {"GEN1_STATE"}
ELEC_TXT_BOX1_R.controllers    = {{"parameter_in_range", 0, 0}}
local ELEC_FLOW_TXT_R =  add_text(getLocale("GEN 1"), 0, 0 , ELEC_TXT_BOX1_R, sdef2 , "FONT_RED" )
AddElement(ELEC_FLOW_TXT_R)

-- Generator 2
local ELEC_TXT_BOX2 = create_rect(1.7 * (rec_w1 * 2), -0.25, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "DGREEN")
ELEC_TXT_BOX2.element_params = {"GEN2_STATE"}
ELEC_TXT_BOX2.controllers    = {{"parameter_in_range", 0, 1}}
local ELEC_FLOW_TXT2 =  add_text(getLocale("GEN 2"), 0, 0 , ELEC_TXT_BOX2, sdef2 )
AddElement(ELEC_FLOW_TXT2)

local ELEC_TXT_BOX2 = create_rect(1.7 * (rec_w1 * 2), -0.25, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "RED")
ELEC_TXT_BOX2.element_params = {"GEN2_STATE"}
ELEC_TXT_BOX2.controllers    = {{"parameter_in_range", 0, 0}}
local ELEC_FLOW_TXT2 =  add_text(getLocale("GEN 2"), 0, 0 , ELEC_TXT_BOX2, sdef2 , "FONT_RED" )
AddElement(ELEC_FLOW_TXT2)

-- Inverter 1
local INV1_BOX_G = create_rect(0.5 * (rec_w1 * 2), -0.49, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "DGREEN")
INV1_BOX_G.element_params = {"INV1_STATE"}
INV1_BOX_G.controllers    = {{"parameter_in_range", 0, 1}}
local INV1_TXT_G =  add_text(getLocale("INV 1"), 0, 0 , INV1_BOX_G, sdef2)
AddElement(INV1_TXT_G)

local INV1_BOX_G1 = create_rect(0.5 * (rec_w1 * 2), -0.49, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "DGREEN")
INV1_BOX_G1.element_params = {"INV1_STATE"}
INV1_BOX_G1.controllers    = {{"parameter_in_range", 0, 2}}
local INV1_TXT_G1 =  add_text(getLocale("INV 1"), 0, 0 , INV1_BOX_G1, sdef2)
AddElement(INV1_TXT_G1)

local INV1_BOX_R = create_rect(0.5 * (rec_w1 * 2), -0.49, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "RED")
INV1_BOX_R.element_params = {"INV1_STATE"}
INV1_BOX_R.controllers    = {{"parameter_in_range", 0, 0}}
local INV1_TXT_R =  add_text(getLocale("INV 1"), 0, 0 , INV1_BOX_R, sdef2 , "FONT_RED" )
AddElement(INV1_TXT_R)

-- Inverter 2
local INV2_BOX_G = create_rect(1.7 * (rec_w1 * 2), -0.49, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "DGREEN")
INV2_BOX_G.element_params = {"INV2_STATE"}
INV2_BOX_G.controllers    = {{"parameter_in_range", 0, 1}}
local INV2_TXT_G =  add_text(getLocale("INV 2"), 0, 0 , INV2_BOX_G, sdef2)
AddElement(INV2_TXT_G)

local INV2_BOX_G1 = create_rect(1.7 * (rec_w1 * 2), -0.49, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "DGREEN")
INV2_BOX_G1.element_params = {"INV2_STATE"}
INV2_BOX_G1.controllers    = {{"parameter_in_range", 0, 2}}
local INV2_TXT_G1 =  add_text(getLocale("INV 2"), 0, 0 , INV2_BOX_G1, sdef2)
AddElement(INV2_TXT_G1)

local INV2_BOX_R = create_rect(1.7 * (rec_w1 * 2), -0.49, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "RED")
INV2_BOX_R.element_params = {"INV2_STATE"}
INV2_BOX_R.controllers    = {{"parameter_in_range", 0, 0}}
local INV2_TXT_R =  add_text(getLocale("INV 2"), 0, 0 , INV2_BOX_R, sdef2 , "FONT_RED" )
AddElement(INV2_TXT_R)

-- Hydro1
local HYDRO_TXT_BOX = create_rect(0.5 * (rec_w1 * 2), -0.73, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "RED")
HYDRO_TXT_BOX.element_params = {"HYDRO1STATE"}
HYDRO_TXT_BOX.controllers    = {{"parameter_in_range" ,0,0}}
local HYDRO_FLOW_TXT =  add_text(getLocale("HYDRO 1"), 0, 0 , HYDRO_TXT_BOX, sdef2, "FONT_RED" )
AddElement(HYDRO_FLOW_TXT)

local HYDRO_TXT_BOX = create_rect(0.5 * (rec_w1 * 2), -0.73, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "DGREEN")
HYDRO_TXT_BOX.element_params = {"HYDRO1STATE"}
HYDRO_TXT_BOX.controllers    = {{"parameter_in_range" ,0,1}}
local HYDRO_FLOW_TXT =  add_text(getLocale("HYDRO 1"), 0, 0 , HYDRO_TXT_BOX, sdef2)
AddElement(HYDRO_FLOW_TXT)

-- Hydro2
local HYDRO_TXT_BOX = create_rect(1.7 * (rec_w1 * 2), -0.73, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "RED")
HYDRO_TXT_BOX.element_params = {"HYDRO2STATE"}
HYDRO_TXT_BOX.controllers    = {{"parameter_in_range" , 0, 0}}
local HYDRO_FLOW_TXT =  add_text(getLocale("HYDRO 2"), 0, 0, HYDRO_TXT_BOX, sdef2, "FONT_RED" )
AddElement(HYDRO_FLOW_TXT)

local HYDRO_TXT_BOX = create_rect(1.7 * (rec_w1 * 2), -0.73, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "DGREEN")
HYDRO_TXT_BOX.element_params = {"HYDRO2STATE"}
HYDRO_TXT_BOX.controllers    = {{"parameter_in_range" , 0, 1}}
local HYDRO_FLOW_TXT =  add_text(getLocale("HYDRO 2"), 0, 0, HYDRO_TXT_BOX, sdef2)
AddElement(HYDRO_FLOW_TXT)

-- VHF 1 (УКВ 1)
local ELEC_TXT_BOX1_G = create_rect(0.5 * (rec_w1 * 2), -0.97, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "DGREEN")
ELEC_TXT_BOX1_G.element_params = {"VHF1POWER_STATE"}
ELEC_TXT_BOX1_G.controllers    = {{"parameter_in_range" ,0,1}}
local ELEC_FLOW_TXT_G =  add_text(getLocale("VHF 1"), 0, 0 , ELEC_TXT_BOX1_G, sdef2 )
AddElement(ELEC_FLOW_TXT_G)

local ELEC_TXT_BOX1_R = create_rect(0.5 * (rec_w1 * 2), -0.97, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "RED")
ELEC_TXT_BOX1_R.element_params = {"VHF1POWER_STATE"}
ELEC_TXT_BOX1_R.controllers    = {{"parameter_in_range" ,0,0}}
local ELEC_FLOW_TXT_R =  add_text(getLocale("VHF 1"), 0, 0 , ELEC_TXT_BOX1_R, sdef2 , "FONT_RED" )
AddElement(ELEC_FLOW_TXT_R)

-- VHF 2 (УКВ 2)
local ELEC_TXT_BOX1_G = create_rect(1.7 * (rec_w1 * 2), -0.97, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "DGREEN")
ELEC_TXT_BOX1_G.element_params = {"VHF2POWER_STATE"}
ELEC_TXT_BOX1_G.controllers    = {{"parameter_in_range" ,0,1}}
local ELEC_FLOW_TXT_G =  add_text(getLocale("VHF 2"), 0, 0 , ELEC_TXT_BOX1_G, sdef2 )
AddElement(ELEC_FLOW_TXT_G)

local ELEC_TXT_BOX1_R = create_rect(1.7 * (rec_w1 * 2), -0.97, rec_w1, rec_h1, 0.005, mfd_MFWS_SYS_P2, "RED")
ELEC_TXT_BOX1_R.element_params = {"VHF2POWER_STATE"}
ELEC_TXT_BOX1_R.controllers    = {{"parameter_in_range" ,0,0}}
local ELEC_FLOW_TXT_R =  add_text(getLocale("VHF 2"), 0, 0 , ELEC_TXT_BOX1_R, sdef2 , "FONT_RED" )
AddElement(ELEC_FLOW_TXT_R)


--------- MFWS - FAILURE (ОТКАЗЫ)
--**************************************

local FAILURE = add_text(getLocale("FAILURE"), 0, 0.7 , MFD_MFWS_ONOFF, nil, "FONT_RED", "CenterTop")
FAILURE.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "FAILURE_STATE"}
FAILURE.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(FAILURE)

--------HYDRO 1 FAILURE
local HYD1_FAILURE = add_text(getLocale("HYDRO   1"), -0.90, 0.55, MFD_MFWS_ONOFF, sdef2,"FONT_YELLOW", "LeftTop")
HYD1_FAILURE.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "HYDRO1STATE", "CONTROL_FBW_TXT"}
HYD1_FAILURE.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}, {"parameter_in_range", 2, 0}}
AddElement(HYD1_FAILURE)

---------HYDRO 2 FAILURE 
local HYD2_FAILURE = add_text(getLocale("HYDRO        2"), -0.90, 0.55 , MFD_MFWS_ONOFF, sdef2,"FONT_YELLOW", "LeftTop")
HYD2_FAILURE.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "HYDRO2STATE", "CONTROL_FBW_TXT"}
HYD2_FAILURE.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}, {"parameter_in_range", 2, 0}}
AddElement(HYD2_FAILURE)

---------INVERTER 1 FAILURE
local INV1_STATE = add_text(getLocale("INV   1"), -0.23, 0.55 , MFD_MFWS_ONOFF, sdef2,"FONT_YELLOW", "LeftTop")
INV1_STATE.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "INV1_STATE", "CONTROL_FBW_TXT"}
INV1_STATE.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 0, 0}, {"parameter_in_range", 1, 0}}
AddElement(INV1_STATE)

--------INVERTER 2 FAILURE
local INV2_STATE = add_text(getLocale("INV        2"), -0.23, 0.55, MFD_MFWS_ONOFF, sdef2,"FONT_YELLOW", "LeftTop")
INV2_STATE.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "INV2_STATE", "CONTROL_FBW_TXT"}
INV2_STATE.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}, {"parameter_in_range", 2, 0}}
AddElement(INV2_STATE)

--------GEN 1 FAILURE
local GEN1_STATE = add_text(getLocale("GEN   1"), 0.45, 0.55 , MFD_MFWS_ONOFF, sdef2,"FONT_YELLOW", "LeftTop")
GEN1_STATE.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "GEN1_STATE", "CONTROL_FBW_TXT"}
GEN1_STATE.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}, {"parameter_in_range", 2, 0}}
AddElement(GEN1_STATE)

--------GEN 2 FAILURE
local GEN2_STATE = add_text(getLocale("GEN      2"), 0.45, 0.55, MFD_MFWS_ONOFF, sdef2, "FONT_YELLOW", "LeftTop")
GEN2_STATE.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "GEN2_STATE", "CONTROL_FBW_TXT"}
GEN2_STATE.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}, {"parameter_in_range", 2, 0}}
AddElement(GEN2_STATE)

--------------------- RFL
mfd_MFWS_RFL            	 = CreateElement "ceSimple"
mfd_MFWS_RFL.name			 = create_guid_string()
mfd_MFWS_RFL.init_pos		 = {0, -0.1}
mfd_MFWS_RFL.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.RFL}
mfd_MFWS_RFL.controllers	 = {{"parameter_in_range", 0, 0.9, 1.1}}
mfd_MFWS_RFL.parent_element = MFD_MFWS_ONOFF.name
AddElement(mfd_MFWS_RFL)

AddElement(add_text(getLocale("RPM%"), -0.3, 0.25 , mfd_MFWS_RFL, sdef2 ))	--ШОА

--ШОА
mfd_MFWS_RFL_cbt1            	 = CreateElement "ceSimple"			
mfd_MFWS_RFL_cbt1.name			 = create_guid_string()		
mfd_MFWS_RFL_cbt1.init_pos		 = {-0.10, 0.38}			
mfd_MFWS_RFL_cbt1.element_params = {"ENGINE2_SPOOLING"}			
mfd_MFWS_RFL_cbt1.controllers	 = {{"parameter_in_range" ,0,-1,0.8}}		
mfd_MFWS_RFL_cbt1.parent_element = mfd_MFWS_RFL.name
AddElement(mfd_MFWS_RFL_cbt1)
add_text_param(0,0, "EN1-CBTMODE-TXT", "%s", mfd_MFWS_RFL_cbt1, sdef2)
create_rect(0,0, 0.09, 0.05, 0.005, mfd_MFWS_RFL_cbt1, "DGREEN")

--ШОА
mfd_MFWS_RFL_cbt2            	 = CreateElement "ceSimple"
mfd_MFWS_RFL_cbt2.name			 = create_guid_string()
mfd_MFWS_RFL_cbt2.init_pos		 = {-0.51, 0.38}
mfd_MFWS_RFL_cbt2.element_params = {"ENGINE1_SPOOLING"}
mfd_MFWS_RFL_cbt2.controllers	 = {{"parameter_in_range" ,0,-1,0.8}}
mfd_MFWS_RFL_cbt2.parent_element = mfd_MFWS_RFL.name
AddElement(mfd_MFWS_RFL_cbt2)
add_text_param(0,0, "EN2-CBTMODE-TXT", "%s", mfd_MFWS_RFL_cbt2, sdef2)
create_rect(0, 0, 0.09, 0.05, 0.005, mfd_MFWS_RFL_cbt2, "DGREEN")

---------- ENG1
local mfd_MFWS_eng1_rpm			 = create_mfd_tex1(MFWS_ELEMENTS, 235, 429, 518, 693)
mfd_MFWS_eng1_rpm.name			 = create_guid_string()
mfd_MFWS_eng1_rpm.init_pos		 = {-0.57, 0}
mfd_MFWS_eng1_rpm.parent_element = mfd_MFWS_RFL.name
AddElement(mfd_MFWS_eng1_rpm)

--local mfd_MFWS_eng1_gauge = AddArcCircle(0,0, 0.23, 270, 6, mfd_MFWS_eng1_rpm.name, false, "DGREEN" )
--mfd_MFWS_eng1_gauge.init_rot		= {-130, 0, 0}

ENGINE1_RPM          = CreateElement "ceSimple"
ENGINE1_RPM.name	 = create_guid_string()
ENGINE1_RPM.init_pos = {0, 0}
ENGINE1_RPM.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ENGINE_LEFT_RPM_VISIBLE"}
ENGINE1_RPM.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
ENGINE1_RPM.parent_element 	= mfd_MFWS_eng1_rpm.name
AddElement(ENGINE1_RPM)

add_text_param(0.16, 0.046, "RPM_ENG1", "%0.0f", ENGINE1_RPM, nil, "FONT_WHITE")

local mfd_MFWS_eng1_rpm_needl 			= create_line(0, 0, 0.3, 0.006, ENGINE1_RPM, "MWHITE", {{0, 0}, {0,0.23}})
mfd_MFWS_eng1_rpm_needl.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "RPM_ENG1"}
mfd_MFWS_eng1_rpm_needl.controllers	 	= {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(360)/100}} 
AddElement(mfd_MFWS_eng1_rpm_needl)

--шкала температуры двигателя №1 до запуска - OVEL
local mfd_MFWS_eng1_tmp				= create_mfd_tex1(MFWS_ELEMENTS, 5, 686, 192, 876)
mfd_MFWS_eng1_tmp.name				= create_guid_string()
mfd_MFWS_eng1_tmp.init_pos			= {-0.03, -0.55}
mfd_MFWS_eng1_tmp.parent_element	= mfd_MFWS_eng1_rpm.name
mfd_MFWS_eng1_tmp.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "ENGINE_LEFT_TEMP_VISIBLE"}
mfd_MFWS_eng1_tmp.controllers	 	= {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}} 
AddElement(mfd_MFWS_eng1_tmp)

AddElement(add_text(getLocale("T°"), 0.1, 0.23 , mfd_MFWS_eng1_tmp, sdef2, "FONT_CYAN")) --0.01, 0.23

local mfd_MFWS_eng1_tmp_needl 			= create_line(0, 0, 0.3, 0.006, mfd_MFWS_eng1_tmp, "CYAN", {{0, 0}, {0, 0.15}})
mfd_MFWS_eng1_tmp_needl.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "T4_L"}
mfd_MFWS_eng1_tmp_needl.init_rot		= {125, 0, 0}
mfd_MFWS_eng1_tmp_needl.controllers	 	= {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(270)/1000}} 
AddElement(mfd_MFWS_eng1_tmp_needl)

add_text_param(-0.01, -0.12, "T4_L", "%0.0f", mfd_MFWS_eng1_tmp, nil, "FONT_CYAN")		--OVEL

local mfd_MFWS_eng11_tmp				= create_mfd_tex1(MFWS_ELEMENTS, 5, 487, 192, 677)
mfd_MFWS_eng11_tmp.name				= create_guid_string()
mfd_MFWS_eng11_tmp.init_pos			= {-0.03, -0.55}
mfd_MFWS_eng11_tmp.parent_element	= mfd_MFWS_eng1_rpm.name
mfd_MFWS_eng11_tmp.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "ENGINE_LEFT_TEMP_VISIBLE"}
mfd_MFWS_eng11_tmp.controllers	 	= {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}} 
AddElement(mfd_MFWS_eng11_tmp)

local mfd_MFWS_eng1_tmp_needl 			= create_line(0, 0, 0.3, 0.006, mfd_MFWS_eng11_tmp, "CYAN", {{0, 0}, {0, 0.15}})
mfd_MFWS_eng1_tmp_needl.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "T4_L"}
mfd_MFWS_eng1_tmp_needl.init_rot		= {125, 0, 0}
mfd_MFWS_eng1_tmp_needl.controllers	 	= {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(270)/1000}} 
AddElement(mfd_MFWS_eng1_tmp_needl)

AddElement(add_text(getLocale("T°"), 0.1, 0.23 , mfd_MFWS_eng11_tmp, sdef2, "FONT_CYAN")) --0.01, 0.23
add_text_param(-0.01, -0.12, "T4_L", "%0.0f", mfd_MFWS_eng11_tmp, nil, "FONT_CYAN")		--OVEL

--шкала температуры двигателя №1 после запуска - OVEL
local mfd_MFWS_eng11_tmp				= create_mfd_tex1(MFWS_ELEMENTS, 5, 487, 192, 677)
mfd_MFWS_eng11_tmp.name				= create_guid_string()
mfd_MFWS_eng11_tmp.init_pos			= {-0.03, -0.55}
mfd_MFWS_eng11_tmp.parent_element	= mfd_MFWS_eng1_rpm.name
mfd_MFWS_eng11_tmp.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "ENGINE_LEFT_TEMP_VISIBLE"}
mfd_MFWS_eng11_tmp.controllers	 	= {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}} 
AddElement(mfd_MFWS_eng11_tmp)

if FLANKER_Cfg.UFC_TYPE == "MK" then
	local mfd_MFWS_eng11_tmp			= create_mfd_tex1(MFWS_ELEMENTS, 5, 686, 192, 876)
	mfd_MFWS_eng11_tmp.name				= create_guid_string()
	mfd_MFWS_eng11_tmp.init_pos			= {-0.03, -0.55}
	mfd_MFWS_eng11_tmp.parent_element	= mfd_MFWS_eng1_rpm.name
	AddElement(mfd_MFWS_eng11_tmp)
end

local mfd_MFWS_eng1_tmp_needl 			= create_line(0, 0, 0.3, 0.006, mfd_MFWS_eng11_tmp, "CYAN", {{0, 0}, {0, 0.15}})
mfd_MFWS_eng1_tmp_needl.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "T4_L"}
mfd_MFWS_eng1_tmp_needl.init_rot		= {125, 0, 0}
mfd_MFWS_eng1_tmp_needl.controllers	 	= {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(270)/1000}} 
AddElement(mfd_MFWS_eng1_tmp_needl)

AddElement(add_text(getLocale("T°"), 0.1, 0.23 , mfd_MFWS_eng11_tmp, sdef2, "FONT_CYAN")) --0.01, 0.23
add_text_param(-0.01, -0.12, "T4_L", "%0.0f", mfd_MFWS_eng11_tmp, nil, "FONT_CYAN")		--OVEL

---------- ENG2
mfd_MFWS_ENG2_rpm				= create_mfd_tex1(MFWS_ELEMENTS, 235, 429, 518, 693)
mfd_MFWS_ENG2_rpm.name				= create_guid_string()
mfd_MFWS_ENG2_rpm.init_pos			= {-0.01, 0}
mfd_MFWS_ENG2_rpm.parent_element	= mfd_MFWS_RFL.name
AddElement(mfd_MFWS_ENG2_rpm)

ENGINE2_RPM          = CreateElement "ceSimple"
ENGINE2_RPM.name	 = create_guid_string()
ENGINE2_RPM.init_pos = {0, 0}
ENGINE2_RPM.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ENGINE_RIGHT_RPM_VISIBLE"}
ENGINE2_RPM.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
ENGINE2_RPM.parent_element 	= mfd_MFWS_ENG2_rpm.name
AddElement(ENGINE2_RPM)

add_text_param(0.16, 0.046, "RPM_ENG2", "%0.0f", ENGINE2_RPM, nil, "FONT_WHITE")

mfd_MFWS_ENG2_rpm_needl 			= create_line(0, 0, 0.3, 0.006, ENGINE2_RPM, "MWHITE", {{0, 0}, {0,0.23}} )
mfd_MFWS_ENG2_rpm_needl.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "RPM_ENG2"}
mfd_MFWS_ENG2_rpm_needl.controllers	 	= {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(360)/100}} 
AddElement(mfd_MFWS_ENG2_rpm_needl)

--шкала температуры двигателя №2 до запуска - OVEL
mfd_MFWS_ENG2_tmp				= create_mfd_tex1(MFWS_ELEMENTS, 5, 686, 192, 876)
mfd_MFWS_ENG2_tmp.name				= create_guid_string()
mfd_MFWS_ENG2_tmp.init_pos			= {0.05, -0.55}
mfd_MFWS_ENG2_tmp.parent_element	= mfd_MFWS_ENG2_rpm.name
mfd_MFWS_ENG2_tmp.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "ENGINE_RIGHT_TEMP_VISIBLE"}
mfd_MFWS_ENG2_tmp.controllers	 	= {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}} 
AddElement(mfd_MFWS_ENG2_tmp)

add_text_param(-0.01, -0.12, "T4_R", "%0.0f", mfd_MFWS_ENG2_tmp, nil, "FONT_CYAN")
AddElement(add_text(getLocale("T°"), -0.1, 0.23 , mfd_MFWS_ENG2_tmp, sdef2, "FONT_CYAN")) --0.01, 0.23

mfd_MFWS_ENG2_tmp_needl 			= create_line(0, 0, 0.3, 0.006, mfd_MFWS_ENG2_tmp, "CYAN", {{0, 0}, {0, 0.15}} )
mfd_MFWS_ENG2_tmp_needl.init_rot		= {125, 0, 0}
mfd_MFWS_ENG2_tmp_needl.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "T4_R"}
mfd_MFWS_ENG2_tmp_needl.controllers	 	= {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(270)/1000}} 
AddElement(mfd_MFWS_ENG2_tmp_needl)

--шкала температуры двигателя №2 после запуска - OVEL
mfd_MFWS_eng22_tmp			= create_mfd_tex1(MFWS_ELEMENTS, 5, 487, 192, 677)
mfd_MFWS_eng22_tmp.name				= create_guid_string()
mfd_MFWS_eng22_tmp.init_pos			= {0.05, -0.55}
mfd_MFWS_eng22_tmp.parent_element	= mfd_MFWS_ENG2_rpm.name
mfd_MFWS_eng22_tmp.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "ENGINE_RIGHT_TEMP_VISIBLE"}
mfd_MFWS_eng22_tmp.controllers	 	= {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}} 
AddElement(mfd_MFWS_eng22_tmp)

if FLANKER_Cfg.UFC_TYPE == "MK" then
	local mfd_MFWS_ENG2_tmp				= create_mfd_tex1(MFWS_ELEMENTS, 5, 686, 192, 876)
	mfd_MFWS_ENG2_tmp.name				= create_guid_string()
	mfd_MFWS_ENG2_tmp.init_pos			= {0.05, -0.55}
	mfd_MFWS_ENG2_tmp.parent_element	= mfd_MFWS_ENG2_rpm.name
	AddElement(mfd_MFWS_ENG2_tmp)
end

mfd_MFWS_eng2_tmp_needl 			= create_line(0, 0, 0.3, 0.006, mfd_MFWS_eng22_tmp, "CYAN", {{0, 0}, {0, 0.15}})
mfd_MFWS_eng2_tmp_needl.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "T4_R"}
mfd_MFWS_eng2_tmp_needl.init_rot		= {125, 0, 0}
mfd_MFWS_eng2_tmp_needl.controllers	 	= {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(270)/1000}} 
AddElement(mfd_MFWS_eng2_tmp_needl)

AddElement(add_text(getLocale("T°"), -0.1, 0.23 , mfd_MFWS_eng22_tmp, sdef2, "FONT_CYAN")) --0.01, 0.23
add_text_param(-0.01, -0.12, "T4_R", "%0.0f", mfd_MFWS_eng22_tmp, nil, "FONT_CYAN")		--OVEL

---
 
local mfd_MFWS_aircraft_RFL				= create_mfd_tex1(MFWS_ELEMENTS, 1, 94, 255, 164)
mfd_MFWS_aircraft_RFL.name				= create_guid_string()
mfd_MFWS_aircraft_RFL.init_pos			= {0.50, -0.35}
mfd_MFWS_aircraft_RFL.parent_element	= mfd_MFWS_RFL.name
AddElement(mfd_MFWS_aircraft_RFL)

local mfd_MFWS_fuel_prob			= create_mfd_tex1(MFWS_ELEMENTS, 0, 0, 117, 86)
mfd_MFWS_fuel_prob.name				= create_guid_string()
mfd_MFWS_fuel_prob.init_pos			= {-0.23, 0.065}
mfd_MFWS_fuel_prob.parent_element	= mfd_MFWS_aircraft_RFL.name
mfd_MFWS_fuel_prob.element_params = {"RELEASEPROB_IND" }
mfd_MFWS_fuel_prob.controllers    = {{"parameter_in_range" ,0,0.9,1.1} }
AddElement(mfd_MFWS_fuel_prob) 

AddElement(add_text(getLocale("REFUEL FLOW")	, 0.25,0.63 , mfd_MFWS_fuel_prob, sdef2, nil,"CenterCenter"))		
 
local hud_RFM1 = add_text(getLocale("RFM\nAUTO"),0.50, -0.58, mfd_MFWS_RFL, sdef2)
hud_RFM1.element_params = { "SU30MFD"..(SU30MFDID).."BRIGHT", "FCS_Refuel_Mode" }
hud_RFM1.controllers = {{"opacity_using_parameter" ,0},{"parameter_in_range",1,2}}
AddElement(hud_RFM1)  
 
local hud_RFM1 = add_text(getLocale("RFM\nOFF"),0.50, -0.58, mfd_MFWS_RFL, sdef2)
hud_RFM1.element_params = { "SU30MFD"..(SU30MFDID).."BRIGHT", "FCS_Refuel_Mode" }
hud_RFM1.controllers = {{"opacity_using_parameter" ,0},{"parameter_in_range",1,0}}
AddElement(hud_RFM1) 

local hud_RFM1 = add_text(getLocale("RFM\nMAN ON"),0.50, -0.58, mfd_MFWS_RFL, sdef2)
hud_RFM1.element_params = { "SU30MFD"..(SU30MFDID).."BRIGHT", "FCS_Refuel_Mode" }
hud_RFM1.controllers = {{"opacity_using_parameter" ,0},{"parameter_in_range",1,1}}
AddElement(hud_RFM1) 

AddElement(add_text(getLocale("LOAD") , 0.05,0.52 , mfd_MFWS_aircraft_RFL, sdef2, nil,"RightCenter"))
AddElement(add_text(getLocale("TOTAL"), 0.05,0.28  , mfd_MFWS_aircraft_RFL, sdef2, nil,"RightCenter"))

add_text_boxed_param( 0.14, 0.5  , "LOAD_FUEL" , "%0.1f", mfd_MFWS_aircraft_RFL, sdef2, "FONT_WHITE")
add_text_boxed_param( 0.14, 0.26 , "TOTAL_FUEL", "%0.1f", mfd_MFWS_aircraft_RFL, sdef2, "FONT_WHITE")

local refuel_full_label = add_text(getLocale("TANKS FULL"), 0.02, -0.11 , mfd_MFWS_aircraft_RFL, sdef2,nil,"LeftCenter")
refuel_full_label.element_params = {"FULLTANK" }
refuel_full_label.controllers    = {{"parameter_in_range" ,0,0.9,1.1} }
AddElement(refuel_full_label)

--******** AC Page
mfd_MFWS_AC1            	 	= CreateElement "ceSimple"
mfd_MFWS_AC1.name			= create_guid_string()
mfd_MFWS_AC1.init_pos		= {0,0}
mfd_MFWS_AC1.element_params  = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.AC}
mfd_MFWS_AC1.controllers	 	= {{"parameter_in_range" ,0,0.9,1.1}}
mfd_MFWS_AC1.parent_element  = MFD_MFWS_ONOFF.name
AddElement(mfd_MFWS_AC1)

mfd_MFWS_AC            	 	= CreateElement "ceSimple"
mfd_MFWS_AC.name			= create_guid_string()
mfd_MFWS_AC.init_pos		= {-0.2, -0.2}
mfd_MFWS_AC.element_params  = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.AC}
mfd_MFWS_AC.controllers	 	= {{"parameter_in_range" ,0,0.9,1.1}}
mfd_MFWS_AC.parent_element  = MFD_MFWS_ONOFF.name
AddElement(mfd_MFWS_AC)

AddElement(add_text(getLocale("VOLTAGE"), -0.1, 0.51, mfd_MFWS_AC, sdef2, nil,"LeftCenter"))

local mfd_MFWS_AC_BG		= create_mfd_tex1(MFWS_ELEMENTS, 594, 0, 732, 418,6)
mfd_MFWS_AC_BG.name			= create_guid_string()
mfd_MFWS_AC_BG.init_pos		= {0.62, -0.16}
mfd_MFWS_AC_BG.parent_element	= mfd_MFWS_AC.name
AddElement(mfd_MFWS_AC_BG)

AddElement(add_text(getLocale("AC"), 0,0.57, mfd_MFWS_AC_BG, sdef2, nil,"CenterCenter"))
AddElement(add_text(getLocale("LEFT"), -0.28,0.48, mfd_MFWS_AC_BG, sdef2, nil,"LeftCenter"))
AddElement(add_text(getLocale("RIGHT"), 0.295,0.48, mfd_MFWS_AC_BG, sdef2, nil,"RightCenter"))

local AC_arrow_left			 = create_mfd_tex1(MFWS_ELEMENTS,123, 2, 199, 44)
AC_arrow_left.name			 = create_guid_string()
AC_arrow_left.init_pos		 = {-0.17,-0.422}
AC_arrow_left.init_rot		  = {180, 0}
AC_arrow_left.parent_element = mfd_MFWS_AC_BG.name
--AC_arrow_left.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "AC1_BUS_V"}
--AC_arrow_left.controllers    = {{"opacity_using_parameter", 0}, 
								    --{"move_up_down_using_parameter"		,1, -1/6000 },
									--}
AC_arrow_left.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "AC1_115V"}
AC_arrow_left.controllers     = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, -0.00025}, }	
AddElement(AC_arrow_left)

local AC_arrow_right		 = create_mfd_tex1(MFWS_ELEMENTS,123, 2, 199, 44)
AC_arrow_right.name			 = create_guid_string()
AC_arrow_right.init_pos		 = {0.17,-0.412}
AC_arrow_right.parent_element = mfd_MFWS_AC_BG.name
AC_arrow_right.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "AC2_BUS_V"}
--AC_arrow_right.controllers    = {{"opacity_using_parameter", 0},
								 --{"move_up_down_using_parameter"		,1, 1/6000 },
								--}
AC_arrow_right.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "AC2_115V"}
AC_arrow_right.controllers    = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, 0.00029}, }	

AddElement(AC_arrow_right)

--******** DC
local mfd_MFWS_DC_BG		= create_mfd_tex1(MFWS_ELEMENTS, 460, 0, 594, 418,6)
mfd_MFWS_DC_BG.name			= create_guid_string()
mfd_MFWS_DC_BG.init_pos		= {-0.28, -0.16}
mfd_MFWS_DC_BG.parent_element	= mfd_MFWS_AC.name
AddElement(mfd_MFWS_DC_BG)

AddElement(add_text(getLocale("DC"), 0,0.57, mfd_MFWS_DC_BG, sdef2, nil,"CenterCenter"))
AddElement(add_text(getLocale("LEFT"), -0.28,0.48, mfd_MFWS_DC_BG, sdef2, nil,"LeftCenter"))
AddElement(add_text(getLocale("RIGHT"), 0.295,0.48, mfd_MFWS_DC_BG, sdef2, nil,"RightCenter"))

local DC_arrow_left			 = create_mfd_tex1(MFWS_ELEMENTS,123, 2, 199, 44)
DC_arrow_left.name			 = create_guid_string()
DC_arrow_left.init_pos		 = {-0.17,-0.422}
DC_arrow_left.init_rot		  = {180, 0}
DC_arrow_left.parent_element = mfd_MFWS_DC_BG.name
--DC_arrow_left.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "DC1_BUS_V"}
DC_arrow_left.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "BATT1_27V"}
--DC_arrow_left.controllers    = {{"opacity_using_parameter", 0}, 
--								{"move_up_down_using_parameter"		,1, -1/800 },
								--}
DC_arrow_left.controllers    = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, -0.00042}, }	
AddElement(DC_arrow_left)

local DC_arrow_right		 = create_mfd_tex1(MFWS_ELEMENTS,123, 2, 199, 44)
DC_arrow_right.name			 = create_guid_string()
DC_arrow_right.init_pos		 = {0.17,-0.412}
DC_arrow_right.parent_element = mfd_MFWS_DC_BG.name
--DC_arrow_right.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "DC2_BUS_V"}
--DC_arrow_right.controllers    = {{"opacity_using_parameter", 0},
								--{ "move_up_down_using_parameter"		,1, 1/800 },
								--}
DC_arrow_right.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "BATT2_27V"}
DC_arrow_right.controllers    = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1,  0.00037}, }	
AddElement(DC_arrow_right)

-- MFWS - AEP Page_2 (СЭС - система электроснабжения самолета) - OVEL
--************************************************************************

mfd_MFWS_AEP_P2            	 = CreateElement "ceSimple"
mfd_MFWS_AEP_P2.name			 = create_guid_string()
mfd_MFWS_AEP_P2.init_pos		 = {0, 0}
mfd_MFWS_AEP_P2.element_params  = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.AC_P2}
mfd_MFWS_AEP_P2.controllers	 = {{"parameter_in_range", 0, 0.9, 1.1}}
mfd_MFWS_AEP_P2.parent_element  = MFD_MFWS_ONOFF.name
AddElement(mfd_MFWS_AEP_P2)

local mfd_MFWS_AEP_BG		    = create_mfd_tex1(MFWS_AEP, 8, 263, 947, 947)
mfd_MFWS_AEP_BG.name			= create_guid_string()
mfd_MFWS_AEP_BG.init_pos		= {0, -0.2}  
mfd_MFWS_AEP_BG.parent_element  = mfd_MFWS_AEP_P2.name
AddElement(mfd_MFWS_AEP_BG)
 
local AEP_BS_G = add_text(getLocale("P\nO\nW\nE\nR\n\nS\nU\nP\nP\nL\nY"), 0, -0.02 , mfd_MFWS_AEP_BG, sdef2)
AEP_BS_G.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "POWER_SUPPLY_STATE"}
AEP_BS_G.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(AEP_BS_G)

local AEP_BS_R = add_text(getLocale("P\nO\nW\nE\nR\n\nS\nU\nP\nP\nL\nY"), 0, -0.02 , mfd_MFWS_AEP_BG, sdef2, "FONT_RED")
AEP_BS_R.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "POWER_SUPPLY_STATE"}
AEP_BS_R.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}}
AddElement(AEP_BS_R)

local AEP_BATT1_G = add_text(getLocale("BATT 1"), -0.63, 0.36, mfd_MFWS_AEP_BG, sdef2)
AEP_BATT1_G.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "BATT1_SW_STATE"}
AEP_BATT1_G.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
local AEP_BATT1_27_G =  add_text(getLocale("27 V"), 0.37, 0.1, AEP_BATT1_G, sdef2)
AddElement(AEP_BATT1_G)
AddElement(AEP_BATT1_27_G)

local AEP_BATT1_R = add_text(getLocale("BATT 1"), -0.63, 0.36, mfd_MFWS_AEP_BG, sdef2, "FONT_RED")
AEP_BATT1_R.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "BATT1_SW_STATE"}
AEP_BATT1_R.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}}
local AEP_BATT1_27_R =  add_text(getLocale("27 V"), 0.37, 0.1, AEP_BATT1_R, sdef2, "FONT_RED")
AddElement(AEP_BATT1_R)
AddElement(AEP_BATT1_27_R)

local AEP_BATT2_G = add_text(getLocale("BATT 2"), 0.63, 0.36, mfd_MFWS_AEP_BG, sdef2)
AEP_BATT2_G.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "BATT2_SW_STATE"}
AEP_BATT2_G.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
local AEP_BATT2_27_G =  add_text(getLocale("27 V"), -0.37, 0.1, AEP_BATT2_G, sdef2)
AddElement(AEP_BATT2_G)
AddElement(AEP_BATT2_27_G)

local AEP_BATT2_R = add_text(getLocale("BATT 2"), 0.63, 0.36, mfd_MFWS_AEP_BG, sdef2, "FONT_RED")
AEP_BATT2_R.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "BATT2_SW_STATE"}
AEP_BATT2_R.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}}
local AEP_BATT2_27_R =  add_text(getLocale("27 V"), -0.37, 0.1, AEP_BATT2_R, sdef2, "FONT_RED")
AddElement(AEP_BATT2_R)
AddElement(AEP_BATT2_27_R)

local AEP_INV1_G = add_text(getLocale("INV 1"), -0.63, -0.04, mfd_MFWS_AEP_BG, sdef2)
AEP_INV1_G.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "INV1_STATE"}
AEP_INV1_G.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 2}}
local AEP_INV1_115_200_G =  add_text(getLocale("115 V\n200 V"), 0.37, 0.05, AEP_INV1_G, sdef2)
AddElement(AEP_INV1_G)
AddElement(AEP_INV1_115_200_G)

local AEP_INV1_Y = add_text(getLocale("INV 1"), -0.63, -0.04, mfd_MFWS_AEP_BG, sdef2, "FONT_YELLOW")
AEP_INV1_Y.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "INV1_STATE"}
AEP_INV1_Y.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
local AEP_INV1_115_200_Y =  add_text(getLocale("115 V\n200 V"), 0.37, 0.05, AEP_INV1_Y, sdef2, "FONT_YELLOW")
AddElement(AEP_INV1_Y)
AddElement(AEP_INV1_115_200_Y)

local AEP_INV1_R = add_text(getLocale("INV 1"), -0.63, -0.04, mfd_MFWS_AEP_BG, sdef2, "FONT_RED")
AEP_INV1_R.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "INV1_STATE"}
AEP_INV1_R.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}}
local AEP_INV1_115_200_R =  add_text(getLocale("115 V\n200 V"), 0.37, 0.05, AEP_INV1_R, sdef2, "FONT_RED")
AddElement(AEP_INV1_R)
AddElement(AEP_INV1_115_200_R)

local AEP_INV2_G = add_text(getLocale("INV 2"), 0.63, -0.04, mfd_MFWS_AEP_BG, sdef2)
AEP_INV2_G.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "INV2_STATE"}
AEP_INV2_G.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 2}}
local AEP_INV2_115_200_G =  add_text(getLocale("115 V\n200 V"), -0.37, 0.05, AEP_INV2_G, sdef2)
AddElement(AEP_INV2_G)
AddElement(AEP_INV2_115_200_G)

local AEP_INV2_Y = add_text(getLocale("INV 2"), 0.63, -0.04, mfd_MFWS_AEP_BG, sdef2, "FONT_YELLOW")
AEP_INV2_Y.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "INV2_STATE"}
AEP_INV2_Y.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
local AEP_INV2_115_200_Y =  add_text(getLocale("115 V\n200 V"), -0.37, 0.05, AEP_INV2_Y, sdef2, "FONT_YELLOW")
AddElement(AEP_INV2_Y)
AddElement(AEP_INV2_115_200_Y)

local AEP_INV2_R = add_text(getLocale("INV 2"), 0.63, -0.04, mfd_MFWS_AEP_BG, sdef2, "FONT_RED")
AEP_INV2_R.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "INV2_STATE"}
AEP_INV2_R.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}}
local AEP_INV2_115_200_R =  add_text(getLocale("115 V\n200 V"), -0.37, 0.05, AEP_INV2_R, sdef2, "FONT_RED")
AddElement(AEP_INV2_R)
AddElement(AEP_INV2_115_200_R)

local AEP_GEN1_G = add_text(getLocale("GEN 1"), -0.63, -0.47, mfd_MFWS_AEP_BG, sdef2)
AEP_GEN1_G.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "GEN1_STATE"}
AEP_GEN1_G.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
local AEP_GEN1_115_200_G =  add_text(getLocale("115 V\n200 V"), 0.37, 0.05, AEP_GEN1_G, sdef2)
AddElement(AEP_GEN1_G)
AddElement(AEP_GEN1_115_200_G)

local AEP_GEN1_R = add_text(getLocale("GEN 1"), -0.63, -0.47, mfd_MFWS_AEP_BG, sdef2, "FONT_RED")
AEP_GEN1_R.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "GEN1_STATE"}
AEP_GEN1_R.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}}
local AEP_GEN1_115_200_R =  add_text(getLocale("115 V\n200 V"), 0.37, 0.05, AEP_GEN1_R, sdef2, "FONT_RED")
AddElement(AEP_GEN1_R)
AddElement(AEP_GEN1_115_200_R)

local AEP_GEN2_G = add_text(getLocale("GEN 2"), 0.63, -0.47, mfd_MFWS_AEP_BG, sdef2)
AEP_GEN2_G.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "GEN2_STATE"}
AEP_GEN2_G.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
local AEP_GEN2_115_200_G =  add_text(getLocale("115 V\n200 V"), -0.37, 0.05, AEP_GEN2_G, sdef2)
AddElement(AEP_GEN2_G)
AddElement(AEP_GEN2_115_200_G)

local AEP_GEN2_R = add_text(getLocale("GEN 2"), 0.63, -0.47, mfd_MFWS_AEP_BG, sdef2, "FONT_RED")
AEP_GEN2_R.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "GEN2_STATE"}
AEP_GEN2_R.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0}}
local AEP_GEN2_115_200_R =  add_text(getLocale("115 V\n200 V"), -0.37, 0.05, AEP_GEN2_R, sdef2, "FONT_RED")
AddElement(AEP_GEN2_R)
AddElement(AEP_GEN2_115_200_R)

---- MFWS - FPS (СЖО - Система жизнеобеспечения)
--*************************************************

mfd_MFWS_FPS            	 = CreateElement "ceSimple"
mfd_MFWS_FPS.name			 = create_guid_string()
mfd_MFWS_FPS.init_pos		 = {0, -0.23}
mfd_MFWS_FPS.element_params  = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.FPS}
mfd_MFWS_FPS.controllers	 = {{"parameter_in_range", 0, 0.9, 1.1}}
mfd_MFWS_FPS.parent_element  = MFD_MFWS_ONOFF.name
AddElement(mfd_MFWS_FPS)

AddElement(add_text(getLocale("CABIN PRESS\nALT"), -0.48, 0.53, mfd_MFWS_FPS, sdef2, nil, "CenterCenter"))
--AddElement(add_text(getLocale("P"), 0.54, 0.53, mfd_MFWS_FPS, sdef1, nil, "CenterCenter"))
--AddElement(add_text(getLocale("CAB"), 0.67, 0.51, mfd_MFWS_FPS, sdef2, nil, "CenterCenter"))
AddElement(add_text(getLocale("P"), 0.57, 0.46, mfd_MFWS_FPS, sdef1, nil, "CenterCenter"))
AddElement(add_text(getLocale("CAB"), 0.70, 0.44, mfd_MFWS_FPS, sdef2, nil, "CenterCenter"))

if FLANKER_Cfg.UFC_TYPE == "MK" then
	mfd_MFWS_FPS_BG1		    = create_mfd_tex1(MFWS_FPS, 1, 1, 121, 556)
	mfd_MFWS_FPS_BG1.name			= create_guid_string()
	mfd_MFWS_FPS_BG1.init_pos		= {-0.5, -0.10}
	mfd_MFWS_FPS_BG1.parent_element  = mfd_MFWS_FPS.name
	AddElement(mfd_MFWS_FPS_BG1)

	Needle_Alt = create_mfd_tex1(MFWS_FPS, 371, 320, 456, 366)
	Needle_Alt.name		= create_guid_string()
	Needle_Alt.init_pos		= {-0.15, -0.471}    
	-- Needle_Alt.element_params   = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ALT_BARO"}
	-- Needle_Alt.controllers      = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, 0.000003}, }	
	Needle_Alt.parent_element  = mfd_MFWS_FPS_BG1.name
	AddElement(Needle_Alt)

	mfd_MFWS_FPS_BG2		    = create_mfd_tex1(MFWS_FPS, 121, 1, 273, 619)
	mfd_MFWS_FPS_BG2.name			= create_guid_string()
	mfd_MFWS_FPS_BG2.init_pos		= {0.5, -0.07}
	mfd_MFWS_FPS_BG2.parent_element  = mfd_MFWS_FPS.name
	AddElement(mfd_MFWS_FPS_BG2)

	Needle_Press_Cabin = create_mfd_tex1(MFWS_FPS, 279, 320, 367, 366)
	Needle_Press_Cabin.name		= create_guid_string()
	Needle_Press_Cabin.init_pos		= {0.15, -0.281}    
	Needle_Press_Cabin.element_params   = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ALT_BARO"}
	Needle_Press_Cabin.controllers      = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, 0.0000016}, }	
	Needle_Press_Cabin.parent_element  = mfd_MFWS_FPS_BG2.name
	AddElement(Needle_Press_Cabin)

	mfd_MFWS_FPS_BG3		    = create_mfd_tex1(MFWS_FPS, 296, 1, 475, 145)
	mfd_MFWS_FPS_BG3.name			= create_guid_string()
	mfd_MFWS_FPS_BG3.init_pos		= {0, 0.26}
	mfd_MFWS_FPS_BG3.parent_element  = mfd_MFWS_FPS.name
	AddElement(mfd_MFWS_FPS_BG3)
else
	AddElement(add_text(getLocale("75"), -0.04, 0.195, mfd_MFWS_FPS, sdef2, nil, "CenterCenter"))

	mfd_MFWS_FPS_BG1		    = create_mfd_tex1(MFWS_FPS, 478, 1, 592, 556)
	mfd_MFWS_FPS_BG1.name			= create_guid_string()
	mfd_MFWS_FPS_BG1.init_pos		= {-0.5, -0.10}
	mfd_MFWS_FPS_BG1.parent_element  = mfd_MFWS_FPS.name
	AddElement(mfd_MFWS_FPS_BG1)

	Needle_Alt = create_mfd_tex1(MFWS_FPS, 371, 320, 456, 366)
	Needle_Alt.name		= create_guid_string()
	Needle_Alt.init_pos		= {-0.15, -0.471}    
	Needle_Alt.element_params   = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ALT_BARO"}
	Needle_Alt.controllers      = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, 0.000003}, }	
	Needle_Alt.parent_element  = mfd_MFWS_FPS_BG1.name
	AddElement(Needle_Alt)

	--mfd_MFWS_FPS_BG2		    = create_mfd_tex1(MFWS_FPS, 592, 1, 740, 619)
	mfd_MFWS_FPS_BG2		    = create_mfd_tex1(MFWS_FPS, 598, 1, 748, 619)
	mfd_MFWS_FPS_BG2.name			= create_guid_string()
	mfd_MFWS_FPS_BG2.init_pos		= {0.5, -0.07}
	mfd_MFWS_FPS_BG2.parent_element  = mfd_MFWS_FPS.name
	AddElement(mfd_MFWS_FPS_BG2)

	Needle_Press_Cabin = create_mfd_tex1(MFWS_FPS, 279, 367, 367, 413)
	Needle_Press_Cabin.name		= create_guid_string()
	Needle_Press_Cabin.init_pos		= {0.15, -0.281}    
	Needle_Press_Cabin.element_params   = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ALT_BARO"}
	Needle_Press_Cabin.controllers      = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, 0.0000016}, }	
	Needle_Press_Cabin.parent_element  = mfd_MFWS_FPS_BG2.name
	AddElement(Needle_Press_Cabin)

	mfd_MFWS_FPS_BG3		    = create_mfd_tex1(MFWS_FPS, 296, 174, 475, 310)
	mfd_MFWS_FPS_BG3.name			= create_guid_string()
	mfd_MFWS_FPS_BG3.init_pos		= {0, 0.26}
	mfd_MFWS_FPS_BG3.parent_element  = mfd_MFWS_FPS.name
	AddElement(mfd_MFWS_FPS_BG3)

	-- ГРАФИЧЕСКАЯ ДИАГРАММА РАСХОД КИСЛОРОДА
	--****************************************
	mfd_MFWS_FPS_BG4		    	= create_mfd_tex1(MFWS_FPS, 763, 6, 1018, 293)
	mfd_MFWS_FPS_BG4.name			= create_guid_string()
	mfd_MFWS_FPS_BG4.init_pos		= {-0.015, -0.205}
	mfd_MFWS_FPS_BG4.parent_element = mfd_MFWS_FPS.name
	AddElement(mfd_MFWS_FPS_BG4)

	ConsumptionOxygen_MASK1         	    = create_line(0.140, -0.032, 0.8, 0.14, mfd_MFWS_FPS_BG4, "DGREEN", {{0, 0}, {0, 0.27}})       --верхний правый сектор маски
	ConsumptionOxygen_MASK1.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL 
	ConsumptionOxygen_MASK1.level  	        = MFD_DEFAULT_LEVEL  - 1
	ConsumptionOxygen_MASK1.isvisible	    = false
	AddElement(ConsumptionOxygen_MASK1)

	ConsumptionOxygen_MASK2     	        = create_line(-0.14, -0.302, 0.8, 0.14, mfd_MFWS_FPS_BG4, "DGREEN", {{0, 0}, {0, 0.27}})       --нижний левый сектор маски
	ConsumptionOxygen_MASK2.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL 
	ConsumptionOxygen_MASK2.level  	        = MFD_DEFAULT_LEVEL  - 1
	ConsumptionOxygen_MASK2.isvisible	    = false
	ConsumptionOxygen_MASK2.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "OXYGEN_LOW_MASK2"}
	ConsumptionOxygen_MASK2.controllers     = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
	AddElement(ConsumptionOxygen_MASK2)

	ConsumptionOxygen_MASK3          	    = create_line(0.140, -0.302, 0.8, 0.14, mfd_MFWS_FPS_BG4, "DGREEN", {{0, 0}, {0, 0.27}})       --нижний правый сектор маски
	ConsumptionOxygen_MASK3.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL 
	ConsumptionOxygen_MASK3.level  	        = MFD_DEFAULT_LEVEL  - 1
	ConsumptionOxygen_MASK3.isvisible	    = false
	ConsumptionOxygen_MASK3.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "OXYGEN_LOW_MASK3"}
	ConsumptionOxygen_MASK3.controllers     = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
	AddElement(ConsumptionOxygen_MASK3)

	ConsumptionOxygen 		          = create_mfd_tex1(MFWS_FPS, 768, 307, 1021, 559, nil, 895, 434)
	ConsumptionOxygen.name	  		  = create_guid_string()
	ConsumptionOxygen.init_pos		  = {0, -0.033}
	ConsumptionOxygen.init_rot		  = {-95, 0}
	ConsumptionOxygen.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL 
	ConsumptionOxygen.level  		  = MFD_DEFAULT_LEVEL + 1
	ConsumptionOxygen.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "TOTAL_FUEL"}
	ConsumptionOxygen.controllers     = {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(360)/13}, }
	ConsumptionOxygen.parent_element  = mfd_MFWS_FPS_BG4.name
	AddElement(ConsumptionOxygen)
		
end

--КОНТРОЛЬ СДУ
--*************
CONTROL_FBW_TXT 	           = CreateElement "ceSimple"
CONTROL_FBW_TXT.name		   = create_guid_string()
CONTROL_FBW_TXT.init_pos	   = {0, 0.5}
CONTROL_FBW_TXT.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CONTROL_FBW_TXT"}
CONTROL_FBW_TXT.controllers	   = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
CONTROL_FBW_TXT.parent_element = MFD_MFWS_ONOFF.name
AddElement(CONTROL_FBW_TXT)
AddElement(add_text(getLocale("CONTROL   F B W"), 0, 0, CONTROL_FBW_TXT, sdef7, "FONT_YELLOW", "CenterCenter"))

-- АНИМАЦИЯ ОРГАНОВ УПРАВЛЕНИЯ В РЕЖИМЕ "КОНТРОЛЬ СДУ"
--*******************************************************

NOZZEL_STAT_CONTROL_FBW 		   	   = create_mfd_tex1(MFWS_ELEMENTS, 258, 4, 388, 400, 6)
NOZZEL_STAT_CONTROL_FBW.name		   = create_guid_string()
NOZZEL_STAT_CONTROL_FBW.init_pos	   = {0.6, -0.3}
NOZZEL_STAT_CONTROL_FBW.parent_element = mfd_MFWS_engs.name
NOZZEL_STAT_CONTROL_FBW.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "TVC_STATE_CONTROL_FBW"}		--OVEL
NOZZEL_STAT_CONTROL_FBW.controllers	   = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}} 		--OVEL
AddElement(NOZZEL_STAT_CONTROL_FBW)

AddElement(add_text(getLocale("NOZZLE"), 0, 0.65, NOZZEL_STAT_CONTROL_FBW, sdef2 ))

NOZZEL_A			    = create_mfd_tex1(MFWS_ELEMENTS, 172, 197, 235, 244, 4)
NOZZEL_A.name			= create_guid_string()
NOZZEL_A.init_pos		= {0, 0.52}
NOZZEL_A.parent_element = NOZZEL_STAT_CONTROL_FBW.name
AddElement(NOZZEL_A)

NOZZEL_UD =  0.026
L_NOZZEL_ARROW_CONTROL_FBW		          = create_mfd_tex1(MFWS_ELEMENTS, 172, 46, 197, 78, 7)
L_NOZZEL_ARROW_CONTROL_FBW.name			  = create_guid_string()
L_NOZZEL_ARROW_CONTROL_FBW.init_pos		  = {-0.16, 0.01}
L_NOZZEL_ARROW_CONTROL_FBW.parent_element = NOZZEL_STAT_CONTROL_FBW.name
L_NOZZEL_ARROW_CONTROL_FBW.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "FBW_FCSLEFTNOZZLE"}
L_NOZZEL_ARROW_CONTROL_FBW.controllers	  = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, NOZZEL_UD}} 
AddElement(L_NOZZEL_ARROW_CONTROL_FBW)

R_NOZZEL_ARROW_CONTROL_FBW		          = create_mfd_tex1(MFWS_ELEMENTS, 172, 46, 197, 78, 7)
R_NOZZEL_ARROW_CONTROL_FBW.name			  = create_guid_string()
R_NOZZEL_ARROW_CONTROL_FBW.init_pos		  = {0.16, 0.01}
R_NOZZEL_ARROW_CONTROL_FBW.init_rot		  = {-180, 0, 0}
R_NOZZEL_ARROW_CONTROL_FBW.parent_element = NOZZEL_STAT_CONTROL_FBW.name
R_NOZZEL_ARROW_CONTROL_FBW.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "FBW_FCSRIGHTNOZZLE"}
R_NOZZEL_ARROW_CONTROL_FBW.controllers	  = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, -NOZZEL_UD}} 
AddElement(R_NOZZEL_ARROW_CONTROL_FBW)

----------------------------------------------------------------------------------
AddMenuOption(0, SUB_PAGE_NAME[SUB_PAGE_ID.VSD] , MFD_MFWS, SUB_PAGE_ID.VSD)
AddMenuOption(1, SUB_PAGE_NAME[SUB_PAGE_ID.TSD] , MFD_MFWS, SUB_PAGE_ID.TSD)
AddMenuOption(2, SUB_PAGE_NAME[SUB_PAGE_ID.RWR] , MFD_MFWS, SUB_PAGE_ID.RWR)
AddMenuOption(3, SUB_PAGE_NAME[SUB_PAGE_ID.MFWS], MFD_MFWS, SUB_PAGE_ID.MFWS)
AddMenuOption(4, SUB_PAGE_NAME[SUB_PAGE_ID.MASD], MFD_MFWS, SUB_PAGE_ID.MASD)
AddMenuOption(22, SUB_PAGE_NAME[SUB_PAGE_ID.HUD] , MFD_MFWS, SUB_PAGE_ID.HUD)

AddMenuOption(5, getLocale("P\nS") , MFD_MFWS, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.PS)
--AddMenuOption(7, getLocale("P\nG") , MFD_MFWS, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.PG)

--AddMenuOption(7, getLocale(""), MFD_MFWS, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.TECH)		--ТЕХН - OVEL

AddMenuOption(10, getLocale("SYS") , MFD_MFWS, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.SYS)
AddMenuOption(8, getLocale("<") , mfd_MFWS_SYS_P, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.SYS)
AddMenuOption(9, getLocale(">") , mfd_MFWS_SYS, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.SYS_P2)

AddMenuOption(12, getLocale("ENG") , MFD_MFWS, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.ENG)
AddMenuOption(13, getLocale("FUE") , MFD_MFWS, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.FUE)
AddMenuOption(14, getLocale("LG")  , MFD_MFWS, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.LG)

AddMenuOption(15, getLocale("H\nY\nD")  , MFD_MFWS, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.HYD)
AddMenuOption(8, getLocale("<") , mfd_MFWS_AEP_P2, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.AC)
AddMenuOption(9, getLocale(">") , mfd_MFWS_AC1, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.AC_P2)

AddMenuOption(16, getLocale("F\nP\nS") 	, MFD_MFWS, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.FPS)		--СЖО - OVEL
AddMenuOption(17, getLocale("A\nC")  , MFD_MFWS, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.AC)			--СЭС - OVEL
AddMenuOption(18, getLocale("R\nF\nL")  , MFD_MFWS, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.RFL)
AddMenuOption(19, getLocale("F\nR\nP")  , MFD_MFWS, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.FRP)