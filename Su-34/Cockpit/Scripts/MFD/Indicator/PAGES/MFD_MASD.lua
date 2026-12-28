dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")

MFD_MASD 			    = CreateElement "ceSimple"
MFD_MASD.init_pos	    = {0.06,-0.05}
MFD_MASD.name		    = create_guid_string()
MFD_MASD.element_params = {"SU30MFD"..SU30MFDID.."MODE"}
MFD_MASD.controllers    = {{"parameter_compare_with_number",0 ,SUB_PAGE_ID.MASD}}
AddElement(MFD_MASD)

mfd_strdefs_sms_s = {0.0051, 0.001, 0, 0}
mfd_strdefs_sms   = {0.0041, 0.001, 0, 0}

--[[
sdef5 = {0.0035, 0.0008, 0.0, 0}
sdef6 = {0.0050, 0.0010, 0.0, 0}      --OVEL
sdef2 = {0.0060, 0.0015, 0.0, 0}
sdef4 = {0.0070, 0.0015, 0.0, 0}
sdef3 = {0.0098, 0.0020, 0.0, 0}
sdef1 = {0.0098, 0.0030, 0.0, 0}
]]

sdef5 = {0.0035, 0.0008, 0.000, 0}
sdef8 = {0.0048, 0.0012, 0.000, 0}
sdef6 = {0.0050, 0.0010, 0.000, 0}      --OVEL
sdef2 = {0.0060, 0.0015, 0.000, 0}
sdef4 = {0.0070, 0.0015, 0.000, 0}
sdef7 = {0.0070, 0.0019, 0.000, 0}
sdef3 = {0.0098, 0.0020, 0.000, 0}
sdef1 = {0.0098, 0.0030, 0.000, 0}
sdef9 = {0.0140, 0.0030, 0.002, 0}

-------------------------------------------

--[[
--  ПРИБОР НА ПАНЕЛИ - ОСТАТОК ТОПЛИВА - OVEL
--**********************************************

Panel_Total_Fuel 				= create_mfd_tex1(MFWS_VD_20, 595, 773, 1019, 1019, 6)
Panel_Total_Fuel.name		    = create_guid_string()
Panel_Total_Fuel.init_pos		= {-0.8, -2.0}     
Panel_Total_Fuel.controllers	= {{"opacity_using_parameter", 1}} 
Panel_Total_Fuel.parent_element = MFD_MASD.name
AddElement(Panel_Total_Fuel)
add_text_param(0.25, 0, "GAUGE_TOTAL_FUEL", "%0.0f", Panel_Total_Fuel, sdef9, nil, "RightCenter")		--OVEL

--  ПРИБОР ВД-20 НА ПАНЕЛИ - ВЫСОТОМЕР
--****************************************

Gauge_VD_20 			   = create_mfd_tex1(MFWS_VD_20, 16, 462, 571, 1012, 5.5)
Gauge_VD_20.name		   = create_guid_string()
Gauge_VD_20.init_pos	   = {-3.25, -0.15}     
Gauge_VD_20.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT"}
Gauge_VD_20.controllers	   = {{"opacity_using_parameter", 1}} 
Gauge_VD_20.parent_element = MFD_MASD.name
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
Gauge_VR.parent_element = MFD_MASD.name
AddElement(Gauge_VR)

Gauge_VR_arrow		          = create_mfd_tex1(MFWS_VR, 23, 430, 257, 463, 5.5, 201, 447)
Gauge_VR_arrow.name			  = create_guid_string()
Gauge_VR_arrow.init_pos		  = {0, 0}
Gauge_VR_arrow.element_params = {"PANEL_GAUGE_VR"}
Gauge_VR_arrow.controllers	  = {{"rotate_using_parameter", 0, -math.rad(90)/25}} 
Gauge_VR_arrow.parent_element = Gauge_VR.name
AddElement(Gauge_VR_arrow)
]]

--***************************************

local mfd_masd_aircraft			 = create_mfd_tex1(MASD_ELEMENTS, 0, 0, 912, 227,4)		-- OVEL - силуэт самолета
mfd_masd_aircraft.name			 = create_guid_string()
mfd_masd_aircraft.init_pos		 = {-0.2, 0.6, 0}
mfd_masd_aircraft.parent_element = MFD_MASD.name
mfd_masd_aircraft.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.SMS, "SU30MFD"..SU30MFDID.."BRIGHT"}
mfd_masd_aircraft.controllers	 = {{"parameter_in_range", 0, 0.9, 1.1}, {"opacity_using_parameter", 1}}
AddElement(mfd_masd_aircraft)

local mfd_masd_power		  = create_mfd_tex1(MASD_ELEMENTS, 598, 263, 892, 382)		-- OVEL - таблица ВКЛ/ОТКЛ питания "УР ВП"
mfd_masd_power.name			  = create_guid_string()
mfd_masd_power.init_pos		  = {0.47, -1.30}
mfd_masd_power.parent_element = mfd_masd_aircraft.name
AddElement(mfd_masd_power)

--add_text_param(0.1, -0.6 - 0.7 , "CURRENTWEAPONTXT", "%s", mfd_masd_aircraft, mfd_strdefs_sms_s, nil,"RightCenter")		-- тип выбранного вооружения

AddElement(add_text(getLocale("GUN 150"), 0.73, 0.01, mfd_masd_aircraft, mfd_strdefs_sms_s, nil, "LeftCenter"))			--OVEL
AddElement(add_text(getLocale("CARGO"), 0.07, -1.47, mfd_masd_aircraft, mfd_strdefs_sms_s, nil, "LeftCenter"))			--OVEL
AddElement(add_text(getLocale("POW\nGM AG"), 0.33, -1.30, mfd_masd_aircraft, mfd_strdefs_sms_s, nil, "CenterCenter"))	--OVEL


local POWER_FCS_OFF          = add_text(getLocale("FAILURE  FCS"), 1.0, 0.20, mfd_masd_aircraft, mfd_strdefs_sms_s, "FONT_RED", "RightCenter")		--OVEL
POWER_FCS_OFF.element_params = {"MASTERARM", "SU30MFD"..SU30MFDID.."BRIGHT"}
POWER_FCS_OFF.controllers    = {{"parameter_in_range", 0, 0}, {"opacity_using_parameter", 1}}
AddElement(POWER_FCS_OFF)
AddElement(add_text(getLocale("MASTER OFF"), -0.26, -1.46, POWER_FCS_OFF, mfd_strdefs_sms_s, "FONT_YELLOW", "LeftCenter"))	--OVEL
AddElement(add_text(getLocale("OFF\nOFF"), -0.46, -1.5, POWER_FCS_OFF, mfd_strdefs_sms_s, "FONT_YELLOW", "LeftCenter"))		--OVEL

local POWER_FCS_ON          = add_text(getLocale("ON\nON"), 0.55, -1.3, mfd_masd_aircraft, mfd_strdefs_sms_s, nil, "LeftCenter")	--OVEL
POWER_FCS_ON.element_params = {"MASTERARM", "SU30MFD"..SU30MFDID.."BRIGHT"}
POWER_FCS_ON.controllers    = {{"parameter_in_range", 0, 1}, {"opacity_using_parameter", 1}}
AddElement(POWER_FCS_ON)


setpx = 0.111
setpy = 0
line_l = 0
setptxt_x = -0.81


for payload_i=1, 12 do

	Pylon 			     = CreateElement "ceSimple"
	Pylon.init_pos	     = {-0.721 + ( setpx * payload_i), -0.33 - ( setpy),0}
	Pylon.name		     = create_guid_string()
	Pylon.parent_element = mfd_masd_aircraft.name
	AddElement(Pylon)

	-- ЗАГРУЖЕННОЕ ВООРУЖЕНИЕ - СИЛУЭТЫ ВООРУЖЕНИЯ (ЗЕЛЕНЫЕ)
	--********************************************************
	local mfd_pyloan_load_missile			= create_mfd_tex1(MASD_ELEMENTS, 935, 6, 1019, 103,4)		-- силуэт загруженного вообружения всех пилонов кроме №11 и №12(зеленый) - OVEL 
	mfd_pyloan_load_missile.name			= create_guid_string()
	mfd_pyloan_load_missile.init_pos		= {0, 0}
	mfd_pyloan_load_missile.parent_element	= Pylon.name
	mfd_pyloan_load_missile.element_params  = {"PYLON"..tostring(payload_i).."LOAD", "SU30MFD"..SU30MFDID.."BRIGHT"}
	mfd_pyloan_load_missile.controllers	    = {{"parameter_in_range", 0, 0.9, 1.1}, {"opacity_using_parameter", 1}}
	AddElement(mfd_pyloan_load_missile)

	AddElement(create_line(0, 0.057, 0.3, 0.004, mfd_pyloan_load_missile, "DGREEN", {{0, 0}, {0, 0.25 + line_l}} ))		-- вертикальная линия привязки к загруженным пилонам всех кроме №11 и №12

	local mfd_pyloan11_load_missile			 = create_mfd_tex1(MASD_ELEMENTS, 935, 6, 1019, 103, 4)		-- силуэт загруженного вообружения пилона №11 (зеленый) - OVEL 
	mfd_pyloan11_load_missile.name			 = create_guid_string()
	mfd_pyloan11_load_missile.init_pos		 = {-0.61, -0.34}
	mfd_pyloan11_load_missile.parent_element = mfd_masd_aircraft.name
	mfd_pyloan11_load_missile.element_params = {"PYLON"..tostring(payload_i).."LOAD", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_11_LOAD"}
	mfd_pyloan11_load_missile.controllers	 = {{"parameter_in_range", 0, 1}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pyloan11_load_missile)
	AddElement(create_line(0, 0.057, 0.3, 0.004, mfd_pyloan11_load_missile, "DGREEN", {{0, 0}, {0, 0.15}} ))		-- вертикальная линия привязки к загруженному пилону №11

	local mfd_pyloan12_load_missile			 = create_mfd_tex1(MASD_ELEMENTS, 935, 6, 1019, 103, 4)		-- силуэт загруженного вообружения пилона №12 (зеленый) - OVEL 
	mfd_pyloan12_load_missile.name			 = create_guid_string()
	mfd_pyloan12_load_missile.init_pos		 = {0.613, -0.34}
	mfd_pyloan12_load_missile.parent_element = mfd_masd_aircraft.name
	mfd_pyloan12_load_missile.element_params = {"PYLON"..tostring(payload_i).."LOAD", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_12_LOAD"}
	mfd_pyloan12_load_missile.controllers	 = {{"parameter_in_range", 0, 1}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pyloan12_load_missile)	
	AddElement(create_line(0, 0.057, 0.3, 0.004, mfd_pyloan12_load_missile, "DGREEN", {{0, 0}, {0, 0.15}} ))		-- вертикальная линия привязки к загруженому пилону №12

	
	-- ВЫБРАННОЕ ВООРУЖЕНИЕ - СИЛУЭТЫ ВООРУЖЕНИЯ (БЕЛЫЕ)
	--***************************************************
	--[[
	local mfd_pyloan_sel_missile		  = create_mfd_tex1(MASD_ELEMENTS, 935, 103, 1019, 103+104, 4)		-- силуэт выбранного вообружения (белый) - OVEL 
	mfd_pyloan_sel_missile.name			  = create_guid_string()
	mfd_pyloan_sel_missile.init_pos		  = {0, 0}
	mfd_pyloan_sel_missile.parent_element = Pylon.name
	mfd_pyloan_sel_missile.element_params = {"PYLON"..tostring(payload_i).."SELECT", "SU30MFD"..SU30MFDID.."BRIGHT"}
	mfd_pyloan_sel_missile.controllers	  = {{"parameter_in_range", 0, 0.9, 1.1}, {"opacity_using_parameter", 1}}
	AddElement(mfd_pyloan_sel_missile)

	AddElement(create_line(0, 0.057, 0.3, 0.004, mfd_pyloan_sel_missile , "DGREEN", {{0, 0}, {0,0.25 + line_l}} ))		-- вертикальная линия привязки к выбранному пилону
	]]

	mfd_pyloan11_sel_missile	            = create_mfd_tex1(MASD_ELEMENTS, 935, 103, 1019, 103+104, 4)		-- силуэт выбранного вообружения (белый) - OVEL 
	mfd_pyloan11_sel_missile.init_pos	    = {-0.61, -0.34}
	mfd_pyloan11_sel_missile.name		    = create_guid_string()
	mfd_pyloan11_sel_missile.parent_element = mfd_masd_aircraft.name
	mfd_pyloan11_sel_missile.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_11_LOAD"}
	mfd_pyloan11_sel_missile.controllers	= {{"parameter_in_range", 0, 0}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pyloan11_sel_missile)	

	mfd_pyloan9_sel_missile	               = create_mfd_tex1(MASD_ELEMENTS, 935, 103, 1019, 103+104, 4)		-- силуэт выбранного вообружения (белый) - OVEL 
	mfd_pyloan9_sel_missile.init_pos	   = {-0.5, -0.463}
	mfd_pyloan9_sel_missile.name		   = create_guid_string()
	mfd_pyloan9_sel_missile.parent_element = mfd_masd_aircraft.name
	mfd_pyloan9_sel_missile.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_9_LOAD"}
	mfd_pyloan9_sel_missile.controllers	   = {{"parameter_in_range", 0, 2}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pyloan9_sel_missile)	

	mfd_pyloan7_sel_missile	               = create_mfd_tex1(MASD_ELEMENTS, 935, 103, 1019, 103+104, 4)		-- силуэт выбранного вообружения (белый) - OVEL 
	mfd_pyloan7_sel_missile.init_pos	   = {-0.388, -0.6}
	mfd_pyloan7_sel_missile.name		   = create_guid_string()
	mfd_pyloan7_sel_missile.parent_element = mfd_masd_aircraft.name
	mfd_pyloan7_sel_missile.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_7_LOAD"}
	mfd_pyloan7_sel_missile.controllers	   = {{"parameter_in_range", 0, 4}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pyloan7_sel_missile)	

	mfd_pyloan5_sel_missile	               = create_mfd_tex1(MASD_ELEMENTS, 935, 103, 1019, 103+104, 4)		-- силуэт выбранного вообружения (белый) - OVEL 
	mfd_pyloan5_sel_missile.init_pos	   = {-0.275, -0.735}
	mfd_pyloan5_sel_missile.name		   = create_guid_string()
	mfd_pyloan5_sel_missile.parent_element = mfd_masd_aircraft.name
	mfd_pyloan5_sel_missile.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_5_LOAD"}
	mfd_pyloan5_sel_missile.controllers	   = {{"parameter_in_range", 0, 6}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pyloan5_sel_missile)	

	mfd_pyloan3_sel_missile	               = create_mfd_tex1(MASD_ELEMENTS, 935, 103, 1019, 103+104, 4)		-- силуэт выбранного вообружения (белый) - OVEL 
	mfd_pyloan3_sel_missile.init_pos	   = {-0.165, -0.87}
	mfd_pyloan3_sel_missile.name		   = create_guid_string()
	mfd_pyloan3_sel_missile.parent_element = mfd_masd_aircraft.name
	mfd_pyloan3_sel_missile.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_3_LOAD"}
	mfd_pyloan3_sel_missile.controllers	   = {{"parameter_in_range", 0, 8}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pyloan3_sel_missile)	

	mfd_pyloan1_sel_missile	               = create_mfd_tex1(MASD_ELEMENTS, 935, 103, 1019, 103+104, 4)		-- силуэт выбранного вообружения (белый) - OVEL 
	mfd_pyloan1_sel_missile.init_pos	   = {-0.055, -1.003}
	mfd_pyloan1_sel_missile.name		   = create_guid_string()
	mfd_pyloan1_sel_missile.parent_element = mfd_masd_aircraft.name
	mfd_pyloan1_sel_missile.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_1_LOAD"}
	mfd_pyloan1_sel_missile.controllers	   = {{"parameter_in_range", 0, 10}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pyloan1_sel_missile)	

	mfd_pyloan2_sel_missile	               = create_mfd_tex1(MASD_ELEMENTS, 935, 103, 1019, 103+104, 4)		-- силуэт выбранного вообружения (белый) - OVEL 
	mfd_pyloan2_sel_missile.init_pos	   = {0.055, -1.003}
	mfd_pyloan2_sel_missile.name		   = create_guid_string()
	mfd_pyloan2_sel_missile.parent_element = mfd_masd_aircraft.name
	mfd_pyloan2_sel_missile.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_2_LOAD"}
	mfd_pyloan2_sel_missile.controllers	   = {{"parameter_in_range", 0, 11}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pyloan2_sel_missile)		

	mfd_pyloan4_sel_missile	               = create_mfd_tex1(MASD_ELEMENTS, 935, 103, 1019, 103+104, 4)		-- силуэт выбранного вообружения (белый) - OVEL 
	mfd_pyloan4_sel_missile.init_pos	   = {0.168, -0.87}
	mfd_pyloan4_sel_missile.name		   = create_guid_string()
	mfd_pyloan4_sel_missile.parent_element = mfd_masd_aircraft.name
	mfd_pyloan4_sel_missile.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_4_LOAD"}
	mfd_pyloan4_sel_missile.controllers	   = {{"parameter_in_range", 0, 9}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pyloan4_sel_missile)	
	
	mfd_pyloan6_sel_missile	               = create_mfd_tex1(MASD_ELEMENTS, 935, 103, 1019, 103+104, 4)		-- силуэт выбранного вообружения (белый) - OVEL 
	mfd_pyloan6_sel_missile.init_pos	   = {0.278, -0.735}
	mfd_pyloan6_sel_missile.name		   = create_guid_string()
	mfd_pyloan6_sel_missile.parent_element = mfd_masd_aircraft.name
	mfd_pyloan6_sel_missile.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_6_LOAD"}
	mfd_pyloan6_sel_missile.controllers	   = {{"parameter_in_range", 0, 7}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pyloan6_sel_missile)	

	mfd_pyloan8_sel_missile	               = create_mfd_tex1(MASD_ELEMENTS, 935, 103, 1019, 103+104, 4)		-- силуэт выбранного вообружения (белый) - OVEL 
	mfd_pyloan8_sel_missile.init_pos	   = {0.388, -0.6}
	mfd_pyloan8_sel_missile.name		   = create_guid_string()
	mfd_pyloan8_sel_missile.parent_element = mfd_masd_aircraft.name
	mfd_pyloan8_sel_missile.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_8_LOAD"}
	mfd_pyloan8_sel_missile.controllers	   = {{"parameter_in_range", 0, 5}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pyloan8_sel_missile)		

	mfd_pyloan10_sel_missile	            = create_mfd_tex1(MASD_ELEMENTS, 935, 103, 1019, 103+104, 4)		-- силуэт выбранного вообружения (белый) - OVEL 
	mfd_pyloan10_sel_missile.init_pos	    = {0.5, -0.463}
	mfd_pyloan10_sel_missile.name		    = create_guid_string()
	mfd_pyloan10_sel_missile.parent_element = mfd_masd_aircraft.name
	mfd_pyloan10_sel_missile.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_10_LOAD"}
	mfd_pyloan10_sel_missile.controllers	= {{"parameter_in_range", 0, 3}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pyloan10_sel_missile)

	mfd_pyloan12_sel_missile	            = create_mfd_tex1(MASD_ELEMENTS, 935, 103, 1019, 103+104, 4)		-- силуэт выбранного вообружения (белый) - OVEL 
	mfd_pyloan12_sel_missile.init_pos	    = {0.613, -0.34}
	mfd_pyloan12_sel_missile.name		    = create_guid_string()
	mfd_pyloan12_sel_missile.parent_element = mfd_masd_aircraft.name
	mfd_pyloan12_sel_missile.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_12_LOAD"}
	mfd_pyloan12_sel_missile.controllers	= {{"parameter_in_range", 0, 1}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pyloan12_sel_missile)	

	-- ЗАГРУЖЕННОЕ ВООРУЖЕНИЕ - ЗЕЛЕНЫЙ ТЕКСТ
	--****************************************
	mfd_pylon_load	              = CreateElement "ceSimple"
	mfd_pylon_load.init_pos	      = {0, 0}
	mfd_pylon_load.name		      = create_guid_string()
	mfd_pylon_load.parent_element = mfd_masd_aircraft.name
	mfd_pylon_load.element_params = {"PYLON"..tostring(payload_i).."LOAD", "SU30MFD"..SU30MFDID.."BRIGHT"}
	mfd_pylon_load.controllers	  = {{"parameter_in_range", 0, 0.9, 1.1}, {"opacity_using_parameter", 1}}
	AddElement(mfd_pylon_load)

	add_text_param(setptxt_x, -0.33 - (setpy), "PYLON"..tostring(payload_i).."ABR", "%s", mfd_pylon_load, mfd_strdefs_sms, nil, "LeftCenter")		-- загруженное вооружение на пилонах (зеленое - текст)
	add_text_param(-0.81, -0.33, "PYLON"..tostring(1).."ABR", "%s", mfd_pylon_load, mfd_strdefs_sms, nil, "LeftCenter")		-- загруженное вооружение на пилонах (зеленое - текст)
	add_text_param(0.71, -0.33, "PYLON"..tostring(12).."ABR", "%s", mfd_pylon_load, mfd_strdefs_sms, nil, "LeftCenter")		-- загруженное вооружение на пилонах (зеленое - текст)
	

	-- ВЫБРАННОЕ ВООРУЖЕНИЕ - БЕЛЫЙ ТЕКСТ
	--************************************

	--[[
	mfd_pylon_sel	             = CreateElement "ceSimple"
	mfd_pylon_sel.init_pos	     = {0, 0}
	mfd_pylon_sel.name		     = create_guid_string()
	mfd_pylon_sel.parent_element = mfd_masd_aircraft.name
	mfd_pylon_sel.element_params = {"PYLON"..tostring(payload_i).."SELECT", "SU30MFD"..SU30MFDID.."BRIGHT"}
	mfd_pylon_sel.controllers	 = {{"parameter_in_range", 0, 0.9, 1.1}, {"opacity_using_parameter", 1}}
	AddElement(mfd_pylon_sel)

	add_text_param(setptxt_x, -0.33 - (setpy), "PYLON"..tostring(payload_i).."ABR", "%s", mfd_pylon_sel, mfd_strdefs_sms, "FONT_WHITE", "LeftCenter")		-- выбранное вооружение на пилонах (белое - текст)
	]]

	mfd_pylon11_sel	               = CreateElement "ceSimple"
	mfd_pylon11_sel.init_pos	   = {0, 0}
	mfd_pylon11_sel.name		   = create_guid_string()
	mfd_pylon11_sel.parent_element = mfd_masd_aircraft.name
	mfd_pylon11_sel.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_11_LOAD"}
	mfd_pylon11_sel.controllers	   = {{"parameter_in_range", 0, 0}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pylon11_sel)
	add_text_param(-0.81, -0.330, "PYLON"..tostring(1).."ABR", "%s", mfd_pylon11_sel, mfd_strdefs_sms, "FONT_WHITE", "LeftCenter")		-- выбранное вооружение на пилонах (белое - текст)	

	mfd_pylon9_sel	              = CreateElement "ceSimple"
	mfd_pylon9_sel.init_pos	      = {0, 0}
	mfd_pylon9_sel.name		      = create_guid_string()
	mfd_pylon9_sel.parent_element = mfd_masd_aircraft.name
	mfd_pylon9_sel.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_9_LOAD"}
	mfd_pylon9_sel.controllers	  = {{"parameter_in_range", 0, 2}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pylon9_sel)
	add_text_param(-0.81, -0.465, "PYLON"..tostring(2).."ABR", "%s", mfd_pylon9_sel, mfd_strdefs_sms, "FONT_WHITE", "LeftCenter")		-- выбранное вооружение на пилонах (белое - текст)	

	mfd_pylon7_sel	              = CreateElement "ceSimple"
	mfd_pylon7_sel.init_pos	      = {0, 0}
	mfd_pylon7_sel.name		      = create_guid_string()
	mfd_pylon7_sel.parent_element = mfd_masd_aircraft.name
	mfd_pylon7_sel.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_7_LOAD"}
	mfd_pylon7_sel.controllers	  = {{"parameter_in_range", 0, 4}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pylon7_sel)
	add_text_param(-0.81, -0.6, "PYLON"..tostring(3).."ABR", "%s", mfd_pylon7_sel, mfd_strdefs_sms, "FONT_WHITE", "LeftCenter")		-- выбранное вооружение на пилонах (белое - текст)	

	mfd_pylon5_sel	              = CreateElement "ceSimple"
	mfd_pylon5_sel.init_pos	      = {0, 0}
	mfd_pylon5_sel.name		      = create_guid_string()
	mfd_pylon5_sel.parent_element = mfd_masd_aircraft.name
	mfd_pylon5_sel.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_5_LOAD"}
	mfd_pylon5_sel.controllers	  = {{"parameter_in_range", 0, 6}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pylon5_sel)
	add_text_param(-0.81, -0.735, "PYLON"..tostring(4).."ABR", "%s", mfd_pylon5_sel, mfd_strdefs_sms, "FONT_WHITE", "LeftCenter")		-- выбранное вооружение на пилонах (белое - текст)	

	mfd_pylon3_sel	              = CreateElement "ceSimple"
	mfd_pylon3_sel.init_pos	      = {0, 0}
	mfd_pylon3_sel.name		      = create_guid_string()
	mfd_pylon3_sel.parent_element = mfd_masd_aircraft.name
	mfd_pylon3_sel.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_3_LOAD"}
	mfd_pylon3_sel.controllers	  = {{"parameter_in_range", 0, 8}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pylon3_sel)
	add_text_param(-0.81, -0.87, "PYLON"..tostring(5).."ABR", "%s", mfd_pylon3_sel, mfd_strdefs_sms, "FONT_WHITE", "LeftCenter")		-- выбранное вооружение на пилонах (белое - текст)	
	
	mfd_pylon1_sel	              = CreateElement "ceSimple"
	mfd_pylon1_sel.init_pos	      = {0, 0}
	mfd_pylon1_sel.name		      = create_guid_string()
	mfd_pylon1_sel.parent_element = mfd_masd_aircraft.name
	mfd_pylon1_sel.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_1_LOAD"}
	mfd_pylon1_sel.controllers	  = {{"parameter_in_range", 0, 10}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pylon1_sel)
	add_text_param(-0.81, -1.005, "PYLON"..tostring(6).."ABR", "%s", mfd_pylon1_sel, mfd_strdefs_sms, "FONT_WHITE", "LeftCenter")		-- выбранное вооружение на пилонах (белое - текст)	
	
	mfd_pylon2_sel	              = CreateElement "ceSimple"
	mfd_pylon2_sel.init_pos	      = {0, 0}
	mfd_pylon2_sel.name		      = create_guid_string()
	mfd_pylon2_sel.parent_element = mfd_masd_aircraft.name
	mfd_pylon2_sel.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_2_LOAD"}
	mfd_pylon2_sel.controllers	  = {{"parameter_in_range", 0, 11}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pylon2_sel)
	add_text_param(0.71, -1.005, "PYLON"..tostring(7).."ABR", "%s", mfd_pylon2_sel, mfd_strdefs_sms, "FONT_WHITE", "LeftCenter")		-- выбранное вооружение на пилонах (белое - текст)		
	
	mfd_pylon4_sel	              = CreateElement "ceSimple"
	mfd_pylon4_sel.init_pos	      = {0, 0}
	mfd_pylon4_sel.name		      = create_guid_string()
	mfd_pylon4_sel.parent_element = mfd_masd_aircraft.name
	mfd_pylon4_sel.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_4_LOAD"}
	mfd_pylon4_sel.controllers	  = {{"parameter_in_range", 0, 9}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pylon4_sel)
	add_text_param(0.71, -0.87, "PYLON"..tostring(8).."ABR", "%s", mfd_pylon4_sel, mfd_strdefs_sms, "FONT_WHITE", "LeftCenter")		-- выбранное вооружение на пилонах (белое - текст)		
	
	mfd_pylon6_sel	              = CreateElement "ceSimple"
	mfd_pylon6_sel.init_pos	      = {0, 0}
	mfd_pylon6_sel.name		      = create_guid_string()
	mfd_pylon6_sel.parent_element = mfd_masd_aircraft.name
	mfd_pylon6_sel.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_6_LOAD"}
	mfd_pylon6_sel.controllers	  = {{"parameter_in_range", 0, 7}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pylon6_sel)
	add_text_param(0.71, -0.735, "PYLON"..tostring(9).."ABR", "%s", mfd_pylon6_sel, mfd_strdefs_sms, "FONT_WHITE", "LeftCenter")		-- выбранное вооружение на пилонах (белое - текст)			
		
	mfd_pylon8_sel	              = CreateElement "ceSimple"
	mfd_pylon8_sel.init_pos	      = {0, 0}
	mfd_pylon8_sel.name		      = create_guid_string()
	mfd_pylon8_sel.parent_element = mfd_masd_aircraft.name
	mfd_pylon8_sel.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_8_LOAD"}
	mfd_pylon8_sel.controllers	  = {{"parameter_in_range", 0, 5}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pylon8_sel)
	add_text_param(0.71, -0.6, "PYLON"..tostring(10).."ABR", "%s", mfd_pylon8_sel, mfd_strdefs_sms, "FONT_WHITE", "LeftCenter")		-- выбранное вооружение на пилонах (белое - текст)			
	
	mfd_pylon10_sel	              = CreateElement "ceSimple"
	mfd_pylon10_sel.init_pos	      = {0, 0}
	mfd_pylon10_sel.name		      = create_guid_string()
	mfd_pylon10_sel.parent_element = mfd_masd_aircraft.name
	mfd_pylon10_sel.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_10_LOAD"}
	mfd_pylon10_sel.controllers	  = {{"parameter_in_range", 0, 3}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pylon10_sel)
	add_text_param(0.71, -0.465, "PYLON"..tostring(11).."ABR", "%s", mfd_pylon10_sel, mfd_strdefs_sms, "FONT_WHITE", "LeftCenter")		-- выбранное вооружение на пилонах (белое - текст)			
	
	mfd_pylon12_sel	               = CreateElement "ceSimple"
	mfd_pylon12_sel.init_pos	   = {0, 0}
	mfd_pylon12_sel.name		   = create_guid_string()
	mfd_pylon12_sel.parent_element = mfd_masd_aircraft.name
	mfd_pylon12_sel.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT", "PYLON_12_LOAD"}
	mfd_pylon12_sel.controllers	   = {{"parameter_in_range", 0, 1}, {"opacity_using_parameter", 1}, {"parameter_in_range", 2, 1}}
	AddElement(mfd_pylon12_sel)
	add_text_param(0.71, -0.330, "PYLON"..tostring(12).."ABR", "%s", mfd_pylon12_sel, mfd_strdefs_sms, "FONT_WHITE", "LeftCenter")		-- выбранное вооружение на пилонах (белое - текст)	
		
	
	-- ИНДЕКС ВЫБОРА ОРУЖИЯ - OVEL
	--******************************
	
	--[[
	local mfd_pylon_sel_cursor		    = create_mfd_tex1(MASD_ELEMENTS, 950, 410, 996, 427)		-- курсор выбора оружия (П-образная скоба)
	mfd_pylon_sel_cursor.name		    = create_guid_string()
	mfd_pylon_sel_cursor.init_pos	    = {-0.721 + (setpx * payload_i), 0.08}
	mfd_pylon_sel_cursor.parent_element = mfd_masd_aircraft.name
	mfd_pylon_sel_cursor.element_params = {"PYLON"..tostring(payload_i).."SELECT", "SU30MFD"..SU30MFDID.."BRIGHT"}
	mfd_pylon_sel_cursor.controllers    = {{"parameter_in_range", 0, 0.9, 1.1}, {"opacity_using_parameter", 1}}
	AddElement(mfd_pylon_sel_cursor)
	]]
	
	local mfd_pylon11_sel_cursor		  = create_mfd_tex1(MASD_ELEMENTS, 950, 410, 996, 427)		-- курсор выбора оружия (П-образная скоба)
	mfd_pylon11_sel_cursor.name		      = create_guid_string()
	mfd_pylon11_sel_cursor.init_pos	      = {-0.61, 0.12}
	mfd_pylon11_sel_cursor.parent_element = mfd_masd_aircraft.name
	mfd_pylon11_sel_cursor.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT"}
	mfd_pylon11_sel_cursor.controllers    = {{"parameter_in_range", 0, 0}, {"opacity_using_parameter", 1}}
	AddElement(mfd_pylon11_sel_cursor)	

	local mfd_pylon9_sel_cursor		     = create_mfd_tex1(MASD_ELEMENTS, 950, 410, 996, 427)		-- курсор выбора оружия (П-образная скоба)
	mfd_pylon9_sel_cursor.name		     = create_guid_string()
	mfd_pylon9_sel_cursor.init_pos	     = {-0.50, 0.12}
	mfd_pylon9_sel_cursor.parent_element = mfd_masd_aircraft.name
	mfd_pylon9_sel_cursor.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT"}
	mfd_pylon9_sel_cursor.controllers    = {{"parameter_in_range", 0, 2}, {"opacity_using_parameter", 1}}
	AddElement(mfd_pylon9_sel_cursor)	

	local mfd_pylon7_sel_cursor		     = create_mfd_tex1(MASD_ELEMENTS, 950, 410, 996, 427)		-- курсор выбора оружия (П-образная скоба)
	mfd_pylon7_sel_cursor.name		     = create_guid_string()
	mfd_pylon7_sel_cursor.init_pos	     = {-0.39, 0.12}
	mfd_pylon7_sel_cursor.parent_element = mfd_masd_aircraft.name
	mfd_pylon7_sel_cursor.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT"}
	mfd_pylon7_sel_cursor.controllers    = {{"parameter_in_range", 0, 4}, {"opacity_using_parameter", 1}}
	AddElement(mfd_pylon7_sel_cursor)	

	local mfd_pylon5_sel_cursor		     = create_mfd_tex1(MASD_ELEMENTS, 950, 410, 996, 427)		-- курсор выбора оружия (П-образная скоба)
	mfd_pylon5_sel_cursor.name		     = create_guid_string()
	mfd_pylon5_sel_cursor.init_pos	     = {-0.28, 0.12}
	mfd_pylon5_sel_cursor.parent_element = mfd_masd_aircraft.name
	mfd_pylon5_sel_cursor.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT"}
	mfd_pylon5_sel_cursor.controllers    = {{"parameter_in_range", 0, 6}, {"opacity_using_parameter", 1}}
	AddElement(mfd_pylon5_sel_cursor)	

	local mfd_pylon3_sel_cursor		     = create_mfd_tex1(MASD_ELEMENTS, 950, 410, 996, 427)		-- курсор выбора оружия (П-образная скоба)
	mfd_pylon3_sel_cursor.name		     = create_guid_string()
	mfd_pylon3_sel_cursor.init_pos	     = {-0.165, 0.12}
	mfd_pylon3_sel_cursor.parent_element = mfd_masd_aircraft.name
	mfd_pylon3_sel_cursor.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT"}
	mfd_pylon3_sel_cursor.controllers    = {{"parameter_in_range", 0, 8}, {"opacity_using_parameter", 1}}
	AddElement(mfd_pylon3_sel_cursor)	

	local mfd_pylon1_sel_cursor		     = create_mfd_tex1(MASD_ELEMENTS, 950, 410, 996, 427)		-- курсор выбора оружия (П-образная скоба)
	mfd_pylon1_sel_cursor.name		     = create_guid_string()
	mfd_pylon1_sel_cursor.init_pos	     = {-0.055, 0.12}
	mfd_pylon1_sel_cursor.parent_element = mfd_masd_aircraft.name
	mfd_pylon1_sel_cursor.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT"}
	mfd_pylon1_sel_cursor.controllers    = {{"parameter_in_range", 0, 10}, {"opacity_using_parameter", 1}}
	AddElement(mfd_pylon1_sel_cursor)	

	local mfd_pylon2_sel_cursor		     = create_mfd_tex1(MASD_ELEMENTS, 950, 410, 996, 427)		-- курсор выбора оружия (П-образная скоба)
	mfd_pylon2_sel_cursor.name		     = create_guid_string()
	mfd_pylon2_sel_cursor.init_pos	     = {0.055, 0.12}
	mfd_pylon2_sel_cursor.parent_element = mfd_masd_aircraft.name
	mfd_pylon2_sel_cursor.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT"}
	mfd_pylon2_sel_cursor.controllers    = {{"parameter_in_range", 0, 11}, {"opacity_using_parameter", 1}}
	AddElement(mfd_pylon2_sel_cursor)			
	
	local mfd_pylon4_sel_cursor		     = create_mfd_tex1(MASD_ELEMENTS, 950, 410, 996, 427)		-- курсор выбора оружия (П-образная скоба)
	mfd_pylon4_sel_cursor.name		     = create_guid_string()
	mfd_pylon4_sel_cursor.init_pos	     = {0.165, 0.12}
	mfd_pylon4_sel_cursor.parent_element = mfd_masd_aircraft.name
	mfd_pylon4_sel_cursor.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT"}
	mfd_pylon4_sel_cursor.controllers    = {{"parameter_in_range", 0, 9}, {"opacity_using_parameter", 1}}
	AddElement(mfd_pylon4_sel_cursor)			
	
	local mfd_pylon6_sel_cursor		     = create_mfd_tex1(MASD_ELEMENTS, 950, 410, 996, 427)		-- курсор выбора оружия (П-образная скоба)
	mfd_pylon6_sel_cursor.name		     = create_guid_string()
	mfd_pylon6_sel_cursor.init_pos	     = {0.275, 0.12}
	mfd_pylon6_sel_cursor.parent_element = mfd_masd_aircraft.name
	mfd_pylon6_sel_cursor.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT"}
	mfd_pylon6_sel_cursor.controllers    = {{"parameter_in_range", 0, 7}, {"opacity_using_parameter", 1}}
	AddElement(mfd_pylon6_sel_cursor)		

	local mfd_pylon8_sel_cursor		     = create_mfd_tex1(MASD_ELEMENTS, 950, 410, 996, 427)		-- курсор выбора оружия (П-образная скоба)
	mfd_pylon8_sel_cursor.name		     = create_guid_string()
	mfd_pylon8_sel_cursor.init_pos	     = {0.385, 0.12}
	mfd_pylon8_sel_cursor.parent_element = mfd_masd_aircraft.name
	mfd_pylon8_sel_cursor.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT"}
	mfd_pylon8_sel_cursor.controllers    = {{"parameter_in_range", 0, 5}, {"opacity_using_parameter", 1}}
	AddElement(mfd_pylon8_sel_cursor)		
	
	local mfd_pylon10_sel_cursor		  = create_mfd_tex1(MASD_ELEMENTS, 950, 410, 996, 427)		-- курсор выбора оружия (П-образная скоба)
	mfd_pylon10_sel_cursor.name		      = create_guid_string()
	mfd_pylon10_sel_cursor.init_pos	      = {0.495, 0.12}
	mfd_pylon10_sel_cursor.parent_element = mfd_masd_aircraft.name
	mfd_pylon10_sel_cursor.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT"}
	mfd_pylon10_sel_cursor.controllers    = {{"parameter_in_range", 0, 3}, {"opacity_using_parameter", 1}}
	AddElement(mfd_pylon10_sel_cursor)	
	
	local mfd_pylon12_sel_cursor		  = create_mfd_tex1(MASD_ELEMENTS, 950, 410, 996, 427)		-- курсор выбора оружия (П-образная скоба)
	mfd_pylon12_sel_cursor.name		      = create_guid_string()
	mfd_pylon12_sel_cursor.init_pos	      = {0.61, 0.12}
	mfd_pylon12_sel_cursor.parent_element = mfd_masd_aircraft.name
	mfd_pylon12_sel_cursor.element_params = {"CWS_SELECTED_PYLON", "SU30MFD"..SU30MFDID.."BRIGHT"}
	mfd_pylon12_sel_cursor.controllers    = {{"parameter_in_range", 0, 1}, {"opacity_using_parameter", 1}}
	AddElement(mfd_pylon12_sel_cursor)	


	-- ИНДИКАТОР ОХЛАЖДЕНИЯ РАКЕТ Р-73 на МФД-СУО - OVEL
	--****************************************************

	local mfd_cool_73_pylon11	       = create_mfd_tex1(MASD_ELEMENTS, 950, 435, 996, 643)		-- индикатор охлаждения ракеты Р-73
	mfd_cool_73_pylon11.name		   = create_guid_string()
	mfd_cool_73_pylon11.init_pos	   = {-0.61, -1.0}
	--mfd_cool_73_pylon11.parent_element = mfd_masd_aircraft.name
	mfd_cool_73_pylon11.parent_element = mfd_pylon_load.name	
	mfd_cool_73_pylon11.element_params = {"SU30MFD"..SU30MFDID.."BRIGHT", "COOL_73_PYLON_1"}
	mfd_cool_73_pylon11.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
	AddElement(mfd_cool_73_pylon11)
	
	local mfd_cool_73_pylon9	      = create_mfd_tex1(MASD_ELEMENTS, 950, 435, 996, 643)		-- индикатор охлаждения ракеты Р-73
	mfd_cool_73_pylon9.name		      = create_guid_string()
	mfd_cool_73_pylon9.init_pos	      = {-0.5, -1.0}
	mfd_cool_73_pylon9.parent_element = mfd_pylon_load.name
	mfd_cool_73_pylon9.element_params = {"SU30MFD"..SU30MFDID.."BRIGHT", "COOL_73_PYLON_2"}
	mfd_cool_73_pylon9.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
	AddElement(mfd_cool_73_pylon9)
		
	local mfd_cool_73_pylon7	      = create_mfd_tex1(MASD_ELEMENTS, 950, 435, 996, 643)		-- индикатор охлаждения ракеты Р-73
	mfd_cool_73_pylon7.name		      = create_guid_string()
	mfd_cool_73_pylon7.init_pos	      = {-0.39, -1.0}
	mfd_cool_73_pylon7.parent_element = mfd_pylon_load.name
	mfd_cool_73_pylon7.element_params = {"SU30MFD"..SU30MFDID.."BRIGHT", "COOL_73_PYLON_3"}
	mfd_cool_73_pylon7.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
	AddElement(mfd_cool_73_pylon7)

	local mfd_cool_73_pylon8	      = create_mfd_tex1(MASD_ELEMENTS, 950, 435, 996, 643)		-- индикатор охлаждения ракеты Р-73
	mfd_cool_73_pylon8.name		      = create_guid_string()
	mfd_cool_73_pylon8.init_pos	      = {0.39, -1.0}
	mfd_cool_73_pylon8.parent_element = mfd_pylon_load.name
	mfd_cool_73_pylon8.element_params = {"SU30MFD"..SU30MFDID.."BRIGHT", "COOL_73_PYLON_10"}
	mfd_cool_73_pylon8.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
	AddElement(mfd_cool_73_pylon8)

	local mfd_cool_73_pylon10	       = create_mfd_tex1(MASD_ELEMENTS, 950, 435, 996, 643)		-- индикатор охлаждения ракеты Р-73
	mfd_cool_73_pylon10.name		   = create_guid_string()
	mfd_cool_73_pylon10.init_pos	   = {0.5, -1.0}
	mfd_cool_73_pylon10.parent_element = mfd_pylon_load.name
	mfd_cool_73_pylon10.element_params = {"SU30MFD"..SU30MFDID.."BRIGHT", "COOL_73_PYLON_11"}
	mfd_cool_73_pylon10.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
	AddElement(mfd_cool_73_pylon10)

	local mfd_cool_73_pylon12	       = create_mfd_tex1(MASD_ELEMENTS, 950, 435, 996, 643)		-- индикатор охлаждения ракеты Р-73
	mfd_cool_73_pylon12.name		   = create_guid_string()
	mfd_cool_73_pylon12.init_pos	   = {0.61, -1.0}
	mfd_cool_73_pylon12.parent_element = mfd_pylon_load.name
	mfd_cool_73_pylon12.element_params = {"SU30MFD"..SU30MFDID.."BRIGHT", "COOL_73_PYLON_12"}
	mfd_cool_73_pylon12.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
	AddElement(mfd_cool_73_pylon12)


	-- local mfd_masd_bomb			= create_mfd_tex1(MASD_ELEMENTS, 928, 108, 1021, 204,4)
	-- mfd_masd_bomb.name			= create_guid_string()
	-- mfd_masd_bomb.init_pos		= {0, 0}
	-- mfd_masd_bomb.parent_element	= Pylon.name
	-- mfd_masd_bomb.element_params = {"RWR_CONTACT_"..tostring(number).."_UT", "SU30MFD"..SU30MFDID.."BRIGHT"}
	-- mfd_masd_bomb.controllers    = {{"text_using_parameter", 0, 0}, {"opacity_using_parameter", 1}}
	-- AddElement(mfd_masd_bomb)
	
	if payload_i > 6 then			
		setptxt_x = 0.71		
		setpy = setpy - 0.135		
		line_l = line_l - 0.150		
	elseif payload_i <= 5 then		
		setptxt_x = -0.81
		setpy = setpy + 0.135
		line_l = line_l + 0.110
	elseif payload_i <= 6 then
		setptxt_x = 0.71
		line_l = line_l + 0.070
	end		

end

-------------------------------------

--  РЕЖИМ "ДБВ" - OVEL
--**********************
MFD_MASD_RDR 			    = CreateElement "ceSimple"
MFD_MASD_RDR.init_pos	    = {0, 0}
MFD_MASD_RDR.name		    = create_guid_string()
MFD_MASD_RDR.parent_element = MFD_MASD.name
MFD_MASD_RDR.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.DTLK}
MFD_MASD_RDR.controllers	= {{"parameter_in_range", 0, 1}}
AddElement(MFD_MASD_RDR)

local MFD_RDR_RIGHT_SHKALA    	    = create_mfd_tex1(MASD_ELEMENTS1, 930, 11, 1013, 759)		--шкала диапазона углов радара по вертикали в режиме МФД-ДБВ (+40/0/-40 градусов)
MFD_RDR_RIGHT_SHKALA.name		    = create_guid_string()
MFD_RDR_RIGHT_SHKALA.init_pos	    = {0.79, 0.20}
MFD_RDR_RIGHT_SHKALA.parent_element = MFD_MASD_RDR.name
AddElement(MFD_RDR_RIGHT_SHKALA)

local MFD_RDR_DOWN_SHKALA    	   = create_mfd_tex1(MASD_ELEMENTS1, 0, 956, 906, 1016)		--шкала диапазона углов радара по горизонтали в режиме МФД-ДБВ (-40/0/+39 градусов)
MFD_RDR_DOWN_SHKALA.name		   = create_guid_string()
MFD_RDR_DOWN_SHKALA.init_pos	   = {-0.065, -0.49}
MFD_RDR_DOWN_SHKALA.parent_element = MFD_MASD_RDR.name
AddElement(MFD_RDR_DOWN_SHKALA)

local MFD_RDR_ZOOM_1    	  = create_mfd_tex1(MASD_ELEMENTS1, 2, 3, 100, 721)		--шкала режима МФД-ДБВ - 1% (0 до 8 км)
MFD_RDR_ZOOM_1.name		      = create_guid_string()
MFD_RDR_ZOOM_1.init_pos	      = {-0.89, 0.2}
MFD_RDR_ZOOM_1.parent_element = MFD_MASD_RDR.name
MFD_RDR_ZOOM_1.element_params = {"RDR_ZOOM", "SU30MFD"..(SU30MFDID).."BRIGHT"}
MFD_RDR_ZOOM_1.controllers    = {{"parameter_in_range", 0, 1}, {"opacity_using_parameter", 1}}		-- режима масштаба МФД-ДБВ - 1%
AddElement(MFD_RDR_ZOOM_1)

local MFD_RDR_ZOOM_2    	  = create_mfd_tex1(MASD_ELEMENTS1, 121, 3, 209, 721)		--шкала режима МФД-ДБВ - 2% (0 до 16 км)
MFD_RDR_ZOOM_2.name		      = create_guid_string()
MFD_RDR_ZOOM_2.init_pos	      = {-0.88, 0.2}
MFD_RDR_ZOOM_2.parent_element = MFD_MASD_RDR.name
MFD_RDR_ZOOM_2.element_params = {"RDR_ZOOM", "SU30MFD"..(SU30MFDID).."BRIGHT"}
MFD_RDR_ZOOM_2.controllers    = {{"parameter_in_range", 0, 2}, {"opacity_using_parameter", 1}}		-- режима масштаба МФД-ДБВ - 2%
AddElement(MFD_RDR_ZOOM_2)

local MFD_RDR_ZOOM_3    	  = create_mfd_tex1(MASD_ELEMENTS1, 236, 3, 324, 721)		--шкала режима МФД-ДБВ - 5% (0 до 40 км)
MFD_RDR_ZOOM_3.name		      = create_guid_string()
MFD_RDR_ZOOM_3.init_pos	      = {-0.88, 0.2}
MFD_RDR_ZOOM_3.parent_element = MFD_MASD_RDR.name
MFD_RDR_ZOOM_3.element_params = {"RDR_ZOOM", "SU30MFD"..(SU30MFDID).."BRIGHT"}
MFD_RDR_ZOOM_3.controllers    = {{"parameter_in_range", 0, 3}, {"opacity_using_parameter", 1}}		-- режима масштаба МФД-ДБВ - 5%
AddElement(MFD_RDR_ZOOM_3)

local MFD_RDR_ZOOM_4    	  = create_mfd_tex1(MASD_ELEMENTS1, 351, 3, 439, 721)		--шкала режима МФД-ДБВ - 10% (0 до 80 км)
MFD_RDR_ZOOM_4.name		      = create_guid_string()
MFD_RDR_ZOOM_4.init_pos	      = {-0.88, 0.2}
MFD_RDR_ZOOM_4.parent_element = MFD_MASD_RDR.name
MFD_RDR_ZOOM_4.element_params = {"RDR_ZOOM", "SU30MFD"..(SU30MFDID).."BRIGHT"}
MFD_RDR_ZOOM_4.controllers    = {{"parameter_in_range", 0, 4}, {"opacity_using_parameter", 1}}		-- режима масштаба МФД-ДБВ - 10%
AddElement(MFD_RDR_ZOOM_4)

local MFD_RDR_ZOOM_5    	  = create_mfd_tex1(MASD_ELEMENTS1, 460, 3, 548, 721)		--шкала режима МФД-ДБВ - 20% (0 до 160 км)
MFD_RDR_ZOOM_5.name		      = create_guid_string()
MFD_RDR_ZOOM_5.init_pos	      = {-0.88, 0.2}
MFD_RDR_ZOOM_5.parent_element = MFD_MASD_RDR.name
MFD_RDR_ZOOM_5.element_params = {"RDR_ZOOM", "SU30MFD"..(SU30MFDID).."BRIGHT"}
MFD_RDR_ZOOM_5.controllers    = {{"parameter_in_range", 0, 5}, {"opacity_using_parameter", 1}}		-- режима масштаба МФД-ДБВ - 20%
AddElement(MFD_RDR_ZOOM_5)

local MFD_RDR_ZOOM_6    	  = create_mfd_tex1(MASD_ELEMENTS1, 560, 3, 657, 721)		--шкала режима МФД-ДБВ - 50% (0 до 400 км)
MFD_RDR_ZOOM_6.name		      = create_guid_string()
MFD_RDR_ZOOM_6.init_pos	      = {-0.888, 0.2}
MFD_RDR_ZOOM_6.parent_element = MFD_MASD_RDR.name
MFD_RDR_ZOOM_6.element_params = {"RDR_ZOOM", "SU30MFD"..(SU30MFDID).."BRIGHT"}
MFD_RDR_ZOOM_6.controllers    = {{"parameter_in_range", 0, 6}, {"opacity_using_parameter", 1}}		-- режима масштаба МФД-ДБВ - 50%
AddElement(MFD_RDR_ZOOM_6)

local MFD_RDR_ZOOM_7    	  = create_mfd_tex1(MASD_ELEMENTS1, 674, 3, 769, 721)		--шкала режима МФД-ДБВ - 100% (0 до 800 км)
MFD_RDR_ZOOM_7.name		      = create_guid_string()
MFD_RDR_ZOOM_7.init_pos	      = {-0.886, 0.2}
MFD_RDR_ZOOM_7.parent_element = MFD_MASD_RDR.name
MFD_RDR_ZOOM_7.element_params = {"RDR_ZOOM", "SU30MFD"..(SU30MFDID).."BRIGHT"}
MFD_RDR_ZOOM_7.controllers    = {{"parameter_in_range", 0, 7}, {"opacity_using_parameter", 1}}		-- режима масштаба МФД-ДБВ - 100%
AddElement(MFD_RDR_ZOOM_7)

--  RDR_index Y
--****************
local mfd_RDR_index_Y          = create_mfd_tex1(MASD_ELEMENTS1, 941, 795, 976, 854, nil, nil, nil)
mfd_RDR_index_Y.name		   = create_guid_string()
mfd_RDR_index_Y.init_pos	   = {0.752, 0.205}
mfd_RDR_index_Y.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "RDR_INDEX_Y"}
mfd_RDR_index_Y.controllers	   = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, 0.00265}}
mfd_RDR_index_Y.parent_element = MFD_MASD_RDR.name
AddElement(mfd_RDR_index_Y)

--  RDR_index X
--****************
local mfd_RDR_index_X          = create_mfd_tex1(MASD_ELEMENTS1, 963, 860, 1022, 894, nil, nil, nil)
mfd_RDR_index_X.name		   = create_guid_string()
mfd_RDR_index_X.init_pos	   = {-0.040, -0.47}
mfd_RDR_index_X.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "RDR_INDEX_X"}
mfd_RDR_index_X.controllers	   = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, 0.048}} 
mfd_RDR_index_X.parent_element = MFD_MASD_RDR.name
AddElement(mfd_RDR_index_X)


-- Mode AIR-GROUND-TV (режим МФД-ПЦК + ТВ) - OVEL
--*************************************************
MFD_MASD_AG 			   = CreateElement "ceSimple"
MFD_MASD_AG.init_pos	   = {0, 0}
MFD_MASD_AG.name		   = create_guid_string()
MFD_MASD_AG.parent_element = MFD_MASD.name
MFD_MASD_AG.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.AG}
MFD_MASD_AG.controllers	   = {{"parameter_in_range", 0, 0.9, 1.1}}
AddElement(MFD_MASD_AG)

MFD_MASD_AG_TV 			   	  = CreateElement "ceSimple"
MFD_MASD_AG_TV.init_pos	  	  = {0, 0}
MFD_MASD_AG_TV.name		 	  = create_guid_string()
MFD_MASD_AG_TV.parent_element = MFD_MASD_AG.name
MFD_MASD_AG_TV.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_TV_ON"}
MFD_MASD_AG_TV.controllers	  = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(MFD_MASD_AG_TV)

AddElement(create_line(-0.87,  0, 0.3, 0.004, MFD_MASD_AG_TV, "MWHITE", {{0, 0.89},  {0, -0.79}} ))		--вертикальная левая
AddElement(create_line( 0.77,  0, 0.3, 0.004, MFD_MASD_AG_TV, "MWHITE", {{0, 0.87},  {0, -0.80}} ))		--вертикальная правая
AddElement(create_line( 0,  0.83, 0.3, 0.004, MFD_MASD_AG_TV, "MWHITE", {{-0.92, 0.02}, {0.82, 0}} ))	--горизонтальная верхняя
AddElement(create_line( 0, -0.75, 0.3, 0.004, MFD_MASD_AG_TV, "MWHITE", {{-0.92, 0.01}, {0.82, 0}} ))	--горизонтальная нижняя

AddElement(create_line( -0.93, 0.09, 0.3, 0.004, MFD_MASD_AG_TV, "MWHITE", {{0, 0}, {0.1, 0}} ))		--левая средняя
AddElement(create_line(  0.84, 0.09, 0.3, 0.004, MFD_MASD_AG_TV, "MWHITE", {{-0.11, 0}, {0, 0}} ))		--правая средняя
AddElement(create_line( -0.01, 0.88, 0.3, 0.004, MFD_MASD_AG_TV, "MWHITE", {{0, 0}, {0, -0.08}} ))		--верхняя средняя
AddElement(create_line( -0.01, -0.81, 0.3, 0.004, MFD_MASD_AG_TV, "MWHITE", {{0, 0}, {0, 0.1}} ))		--нижняя средняя

add_text_param(-0.65, -0.81, "CUR_TAS", "%0.0f", MFD_MASD_AG_TV, sdef4, nil, "RightCenter")
AddElement(add_text(getLocale("Ts"), -0.59, -0.81, MFD_MASD_AG_TV, sdef4, nil, "RightCenter"))
AddElement(add_text(getLocale("<                  >"), -0.09, -0.87, MFD_MASD_AG, sdef3, nil, "LeftCenter"))
AddElement(add_text(getLocale("^"), 0.26, -0.88, MFD_MASD_AG, sdef1, nil, "CenterCenter"))
add_text_param(0.7, -0.68 , "CURRENTWEAPONTXT", "%s", MFD_MASD_AG_TV, sdef4, nil, "RightCenter")

--add_text_param(0.7, -0.48 , "MASDFLIRMODE", "%0.0f", MFD_MASD_AG_TV, sdef4, nil, "RightCenter")		--TEST
--add_text_param(0.7, -0.48 , "CWS_TARGET_0_TRACK_TYPE", "%0.0f", MFD_MASD_AG_TV, sdef4, nil, "RightCenter")		--TEST

local MFD_MASD_ZOOM 		 = CreateElement "ceSimple"
MFD_MASD_ZOOM.name		     = create_guid_string()
MFD_MASD_ZOOM.init_pos	     = {-0.78, 0}
MFD_MASD_ZOOM.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_ZOOM.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_ZOOM_VIS"}
MFD_MASD_ZOOM.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(MFD_MASD_ZOOM)
AddElement(add_text(getLocale("Z\nO\nO\nM"), -0.16, 0.4, MFD_MASD_ZOOM, sdef2, nil, "CenterCenter"))	--OVEL
add_text_param(0.6, -0.68, "MFD_AG_ZOOM", "%0.0fX", MFD_MASD_ZOOM, sdef4, nil, "RightCenter")

MFD_MASD_FLIR 			     = CreateElement "ceSimple"
MFD_MASD_FLIR.init_pos	     = {-0.43, -0.68}
MFD_MASD_FLIR.name		     = create_guid_string()
MFD_MASD_FLIR.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_FLIR.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MODE_NIGHT_TV_TXT"}
MFD_MASD_FLIR.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(MFD_MASD_FLIR)
AddElement(add_text(getLocale("IR"), 0, 0, MFD_MASD_FLIR, sdef2, nil, "CenterCenter"))	--OVEL

MFD_MASD_LASER 			     = CreateElement "ceSimple"
MFD_MASD_LASER.init_pos	     = {-0.78, 0}
MFD_MASD_LASER.name		     = create_guid_string()
MFD_MASD_LASER.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_LASER.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MODE_LASER_TXT"}
MFD_MASD_LASER.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(MFD_MASD_LASER)
AddElement(add_text(getLocale("L\nS\nR"), -0.16, -0.09, MFD_MASD_LASER, sdef2, nil, "CenterCenter"))	--OVEL

MFD_MASD_ELINT 			     = CreateElement "ceSimple"
MFD_MASD_ELINT.init_pos	     = {-0.78, 0}
MFD_MASD_ELINT.name		     = create_guid_string()
MFD_MASD_ELINT.parent_element = MFD_MASD_AG.name
MFD_MASD_ELINT.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MODE_ELINT_TXT"}
MFD_MASD_ELINT.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(MFD_MASD_ELINT)
AddElement(add_text(getLocale("E\nL\nI\nN\nT"), -0.16, -0.51, MFD_MASD_ELINT, sdef2, nil, "CenterCenter"))	--OVEL

local MFD_MASD_HORIZONTAL    	   = create_mfd_tex1(MASD_ELEMENTS, 149, 609, 189, 1011, nil)		--шкала горизонтальное перемещения целеуказателя МФД-ПЦК
MFD_MASD_HORIZONTAL.name		   = create_guid_string()
MFD_MASD_HORIZONTAL.init_pos	   = {0.1, 0.78}
MFD_MASD_HORIZONTAL.init_rot	   = {90, 0}
MFD_MASD_HORIZONTAL.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_HORIZONTAL.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT"}
MFD_MASD_HORIZONTAL.controllers    = {{"opacity_using_parameter", 0}}
AddElement(MFD_MASD_HORIZONTAL)

local MFD_INDEX_HORIZONTAL    	 	= create_mfd_tex1(MASD_ELEMENTS, 139, 507, 180, 543, nil)		--индекс горизонтального перемещения целеуказателя МФД-ПЦК
MFD_INDEX_HORIZONTAL.name		    = create_guid_string()
MFD_INDEX_HORIZONTAL.init_pos	    = {0.1, 0.79}
MFD_INDEX_HORIZONTAL.parent_element = MFD_MASD_AG_TV.name
MFD_INDEX_HORIZONTAL.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_AG_HORIZONTAL"}
MFD_INDEX_HORIZONTAL.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, 0.00265}}
AddElement(MFD_INDEX_HORIZONTAL)

local MFD_MASD_VERTICAL    	 	 = create_mfd_tex1(MASD_ELEMENTS, 95, 438, 114, 1011, 5.2)		--шкала вертикального перемещения целеискателя МФД-ПЦК
MFD_MASD_VERTICAL.name		     = create_guid_string()
MFD_MASD_VERTICAL.init_pos	     = {0.59, 0.1}
MFD_MASD_VERTICAL.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_VERTICAL.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT"}
MFD_MASD_VERTICAL.controllers    = {{"opacity_using_parameter", 0}}
AddElement(MFD_MASD_VERTICAL)

local MFD_INDEX_VERTICAL    	  = create_mfd_tex1(MASD_ELEMENTS, 136, 546, 172, 585, nil)		--шкала вертикального перемещения целеискателя МФД-ПЦК
MFD_INDEX_VERTICAL.name		      = create_guid_string()
MFD_INDEX_VERTICAL.init_pos	      = {0.61, 0.18}
MFD_INDEX_VERTICAL.parent_element = MFD_MASD_AG_TV.name
MFD_INDEX_VERTICAL.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_AG_VERTICAL"}
MFD_INDEX_VERTICAL.controllers    = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, 0.00265}}
AddElement(MFD_INDEX_VERTICAL)

local MFD_BASE_TARGET          = create_mfd_tex1(MASD_ELEMENTS, 203, 809, 244, 1012, nil)		--шкала в режиме МФД-ПЦК
MFD_BASE_TARGET.name	       = create_guid_string()
MFD_BASE_TARGET.init_pos       = {-0.5, 0.78}
MFD_BASE_TARGET.init_rot       = {90, 0}
MFD_BASE_TARGET.parent_element = MFD_MASD_AG_TV.name
MFD_BASE_TARGET.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT"}
MFD_BASE_TARGET.controllers    = {{"opacity_using_parameter", 0}}
AddElement(MFD_BASE_TARGET)
add_text_param(-0.72, 0.78, "MFD_BASE_TARGET", "%0.0f", MFD_MASD_AG_TV, sdef4, nil, "RightCenter")

local MFD_BASE_TARGET_INDEX    	     = create_mfd_tex1(MASD_ELEMENTS, 139, 507, 180, 543, nil)		--индекс горизонтального перемещения БАЗЫ ЦЕЛИ - МФД-ПЦК
MFD_BASE_TARGET_INDEX.name		     = create_guid_string()
MFD_BASE_TARGET_INDEX.init_pos	     = {-0.708, 0.79}
MFD_BASE_TARGET_INDEX.parent_element = MFD_MASD_AG_TV.name
MFD_BASE_TARGET_INDEX.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_BASE_TARGET"}
MFD_BASE_TARGET_INDEX.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, 0.000411}}
AddElement(MFD_BASE_TARGET_INDEX)

local MFD_MASD_PERMISSIONARM 		  = CreateElement "ceSimple"
MFD_MASD_PERMISSIONARM.name		      = create_guid_string()
MFD_MASD_PERMISSIONARM.init_pos	   	  = {-0.03, -0.4}
MFD_MASD_PERMISSIONARM.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_PERMISSIONARM.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "PERMISSIONARM"}
MFD_MASD_PERMISSIONARM.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(MFD_MASD_PERMISSIONARM)
AddElement(add_text(getLocale("LAUNCH"), 0, 0, MFD_MASD_PERMISSIONARM, sdef3, "FONT_YELLOW", "CenterCenter"))
AddElement(add_text(getLocale("ATK"), -0.4, -0.4, MFD_MASD_PERMISSIONARM, sdef6, "FONT_YELLOW", "CenterCenter"))

-- РЕЖИМ ЗАХВАТА КС/АС на МФД-ТВ
--********************************
local MFD_MASD_EscortControl	      = CreateElement "ceSimple"
MFD_MASD_EscortControl.name		      = create_guid_string()
MFD_MASD_EscortControl.init_pos	 	  = {0.63, 0.74}
MFD_MASD_EscortControl.parent_element = MFD_MASD_AG_TV.name
--MFD_MASD_EscortControl.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ESCORT_CONTROL"}
--MFD_MASD_EscortControl.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CWS_LO"}
MFD_MASD_EscortControl.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CWS_TARGET_0_TRACK_TYPE"}
MFD_MASD_EscortControl.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 64}}
AddElement(MFD_MASD_EscortControl)
AddElement(add_text(getLocale("EC"), 0, 0, MFD_MASD_EscortControl, sdef3, nil, "CenterCenter"))	
--add_text_param(-0.36, -1.29, "DEST_TEXT", "%0.1f", MFD_MASD_EscortControl, sdef4, nil, "RightCenter")
add_text_param(-0.36, -1.29, "DEST_GROUND_TARGET", "%0.1f", MFD_MASD_EscortControl, sdef4, nil, "RightCenter")
AddElement(add_text(getLocale("km"), -0.23, -1.29, MFD_MASD_EscortControl, sdef4, nil, "RightCenter"))	
--add_text_param(-0.03, -1.29, "DEST_TEXT_TIME", "%0.0f", MFD_MASD_EscortControl, sdef4, nil, "RightCenter")
add_text_param(-0.03, -1.29, "CWS_TIME_OF_IMPACT", "%0.0f", MFD_MASD_EscortControl, sdef4, nil, "RightCenter")
AddElement(add_text(getLocale("sec"), 0.12, -1.29, MFD_MASD_EscortControl, sdef4, nil, "RightCenter"))

local MFD_MASD_AutoEscort	       = CreateElement "ceSimple"
MFD_MASD_AutoEscort.name		   = create_guid_string()
MFD_MASD_AutoEscort.init_pos	   = {0.63, 0.74}
MFD_MASD_AutoEscort.parent_element = MFD_MASD_AG_TV.name
--MFD_MASD_AutoEscort.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ESCORT_CONTROL"}
MFD_MASD_AutoEscort.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CWS_TARGET_0_TRACK_TYPE"}
MFD_MASD_AutoEscort.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 8}}
AddElement(MFD_MASD_AutoEscort)
AddElement(add_text(getLocale("AE"), 0, 0, MFD_MASD_AutoEscort, sdef3, nil, "CenterCenter"))	
--add_text_param(-0.36, -1.29, "DEST_TEXT", "%0.1f", MFD_MASD_AutoEscort, sdef4, nil, "RightCenter")
add_text_param(-0.36, -1.29, "DEST_GROUND_TARGET", "%0.1f", MFD_MASD_AutoEscort, sdef4, nil, "RightCenter")
AddElement(add_text(getLocale("km"), -0.23, -1.29, MFD_MASD_AutoEscort, sdef4, nil, "RightCenter"))	
--add_text_param(-0.03, -1.29, "DEST_TEXT_TIME", "%0.0f", MFD_MASD_AutoEscort, sdef4, nil, "RightCenter")
add_text_param(-0.03, -1.29, "CWS_TIME_OF_IMPACT", "%0.0f", MFD_MASD_AutoEscort, sdef4, nil, "RightCenter")
AddElement(add_text(getLocale("sec"), 0.12, -1.29, MFD_MASD_AutoEscort, sdef4, nil, "RightCenter"))	

local MFD_MASD_LAUNCH		   = CreateElement "ceSimple"
MFD_MASD_LAUNCH.name		   = create_guid_string()
MFD_MASD_LAUNCH.init_pos	   = {-0.66, -1.14}
MFD_MASD_LAUNCH.parent_element = MFD_MASD_EscortControl.name
MFD_MASD_LAUNCH.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "LAUNCH"}
MFD_MASD_LAUNCH.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(MFD_MASD_LAUNCH)
AddElement(add_text(getLocale("LAUNCH"), 0, 0, MFD_MASD_LAUNCH, sdef3, "FONT_YELLOW", "CenterCenter"))

local MFD_MASD_LAUNCH_READY		   = CreateElement "ceSimple"
MFD_MASD_LAUNCH_READY.name		   = create_guid_string()
MFD_MASD_LAUNCH_READY.init_pos	   = {-0.66, -1.14}
MFD_MASD_LAUNCH_READY.parent_element = MFD_MASD_EscortControl.name
MFD_MASD_LAUNCH_READY.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CWS_LA"}
MFD_MASD_LAUNCH_READY.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(MFD_MASD_LAUNCH_READY)
AddElement(add_text(getLocale("LAUNCH"), 0, 0, MFD_MASD_LAUNCH_READY, sdef3, "FONT_YELLOW", "CenterCenter"))

local MFD_MASD_ATK_TXT			   = CreateElement "ceSimple"
MFD_MASD_ATK_TXT.name		   = create_guid_string()
MFD_MASD_ATK_TXT.init_pos	   = {-0.03, -0.4}
MFD_MASD_ATK_TXT.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_ATK_TXT.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ATK_TXT"}
MFD_MASD_ATK_TXT.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(MFD_MASD_ATK_TXT)
AddElement(add_text(getLocale("ATK"), -0.4, -0.4, MFD_MASD_ATK_TXT, sdef6, "FONT_YELLOW", "CenterCenter"))

local MFD_MASD_RANGE_0_5  	      = create_mfd_tex1(MASD_ELEMENTS, 461, 243, 502, 1023, 5.2)		-- шкала дальности МФД-ПЦК 0-5
MFD_MASD_RANGE_0_5.name		      = create_guid_string()
MFD_MASD_RANGE_0_5.init_pos	      = {-1.38, -0.74}
MFD_MASD_RANGE_0_5.parent_element = MFD_MASD_EscortControl.name
MFD_MASD_RANGE_0_5.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_MASD_RANGE_0_5"}
MFD_MASD_RANGE_0_5.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(MFD_MASD_RANGE_0_5)

local MFD_MASD_RANGE_0_5_ARROW  	    = create_mfd_tex1(MASD_ELEMENTS, 80, 271, 173, 318, nil)		--стрелка шкалы дальности МФД-ПЦК 0-5
MFD_MASD_RANGE_0_5_ARROW.name		    = create_guid_string()
MFD_MASD_RANGE_0_5_ARROW.init_pos	    = {0.13, -0.7}
MFD_MASD_RANGE_0_5_ARROW.parent_element = MFD_MASD_RANGE_0_5.name
MFD_MASD_RANGE_0_5_ARROW.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "DEST_GROUND_TARGET_ARROW"}
MFD_MASD_RANGE_0_5_ARROW.controllers    = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, 0.0178}}
AddElement(MFD_MASD_RANGE_0_5_ARROW)

--[[
local MFD_INDEX_MIN_RANGE_0_5          = create_mfd_tex1(MASD_ELEMENTS, 145, 410, 190, 426, nil)
MFD_INDEX_MIN_RANGE_0_5.name		   = create_guid_string()
MFD_INDEX_MIN_RANGE_0_5.init_pos	   = {0.07, -0.687}
MFD_INDEX_MIN_RANGE_0_5.parent_element = MFD_MASD_RANGE_0_5.name
MFD_INDEX_MIN_RANGE_0_5.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MIN_DISTANCE_WEAPON"}
MFD_INDEX_MIN_RANGE_0_5.controllers    = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, 0.0178}}
AddElement(MFD_INDEX_MIN_RANGE_0_5)

local MFD_INDEX_MAX_RANGE_0_5          = create_mfd_tex1(MASD_ELEMENTS, 145, 410, 190, 426, nil)		--индекс максимального расстояния для ПР на шкале дальности в режиме МФД-ТВ
MFD_INDEX_MAX_RANGE_0_5.name		   = create_guid_string()
MFD_INDEX_MAX_RANGE_0_5.init_pos	   = {0.07, -0.687}
MFD_INDEX_MAX_RANGE_0_5.parent_element = MFD_MASD_RANGE_0_5.name
MFD_INDEX_MAX_RANGE_0_5.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MAX_DISTANCE_WEAPON", "MAX_DISTANCE_WEAPON_VIS"}
MFD_INDEX_MAX_RANGE_0_5.controllers    = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, 0.0178}, {"parameter_in_range", 2, 1}}
AddElement(MFD_INDEX_MAX_RANGE_0_5)
]]

local MFD_MASD_RANGE_0_25  	       = create_mfd_tex1(MASD_ELEMENTS, 3, 241, 73, 1023, 5.2)		-- шкала дальности МФД-ПЦК 0-25
MFD_MASD_RANGE_0_25.name		   = create_guid_string()
MFD_MASD_RANGE_0_25.init_pos	   = {-1.39, -0.74}
MFD_MASD_RANGE_0_25.parent_element = MFD_MASD_EscortControl.name
MFD_MASD_RANGE_0_25.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_MASD_RANGE_0_25"}
MFD_MASD_RANGE_0_25.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(MFD_MASD_RANGE_0_25)

local MFD_MASD_RANGE_0_25_ARROW  	     = create_mfd_tex1(MASD_ELEMENTS, 80, 271, 173, 318, nil)		--стрелка шкалы дальности МФД-ПЦК 0-25
MFD_MASD_RANGE_0_25_ARROW.name		     = create_guid_string()
MFD_MASD_RANGE_0_25_ARROW.init_pos	     = {0.15, -0.7}
MFD_MASD_RANGE_0_25_ARROW.parent_element = MFD_MASD_RANGE_0_25.name
MFD_MASD_RANGE_0_25_ARROW.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "DEST_GROUND_TARGET_ARROW"}
MFD_MASD_RANGE_0_25_ARROW.controllers    = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, 0.00356}}
AddElement(MFD_MASD_RANGE_0_25_ARROW)

--[[
local MFD_INDEX_MIN_RANGE_0_25          = create_mfd_tex1(MASD_ELEMENTS, 145, 410, 190, 426, nil)
MFD_INDEX_MIN_RANGE_0_25.name		    = create_guid_string()
MFD_INDEX_MIN_RANGE_0_25.init_pos	    = {0.09, -0.687}
MFD_INDEX_MIN_RANGE_0_25.parent_element = MFD_MASD_RANGE_0_25.name
MFD_INDEX_MIN_RANGE_0_25.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MIN_DISTANCE_WEAPON"}
MFD_INDEX_MIN_RANGE_0_25.controllers    = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, 0.00356}}
AddElement(MFD_INDEX_MIN_RANGE_0_25)

local MFD_INDEX_MAX_RANGE_0_25          = create_mfd_tex1(MASD_ELEMENTS, 145, 410, 190, 426, nil)		--индекс максимального расстояния для ПР на шкале дальности в режиме МФД-ТВ
MFD_INDEX_MAX_RANGE_0_25.name		    = create_guid_string()
MFD_INDEX_MAX_RANGE_0_25.init_pos	    = {0.09, -0.687}
MFD_INDEX_MAX_RANGE_0_25.parent_element = MFD_MASD_RANGE_0_25.name
MFD_INDEX_MAX_RANGE_0_25.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MAX_DISTANCE_WEAPON", "MAX_DISTANCE_WEAPON_VIS"}
MFD_INDEX_MAX_RANGE_0_25.controllers    = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, 0.00356}, {"parameter_in_range", 2, 1}}
AddElement(MFD_INDEX_MAX_RANGE_0_25)
]]

local MFD_MASD_RANGE_0_125 	        = create_mfd_tex1(MASD_ELEMENTS, 272, 242, 352, 1023, 5.2)		-- шкала дальности МФД-ПЦК 0-125
MFD_MASD_RANGE_0_125.name		    = create_guid_string()
MFD_MASD_RANGE_0_125.init_pos	    = {-1.41, -0.74}
MFD_MASD_RANGE_0_125.parent_element = MFD_MASD_EscortControl.name
MFD_MASD_RANGE_0_125.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_MASD_RANGE_0_125"}
MFD_MASD_RANGE_0_125.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElement(MFD_MASD_RANGE_0_125)

local MFD_MASD_RANGE_0_125_ARROW          = create_mfd_tex1(MASD_ELEMENTS, 80, 271, 173, 318, nil)		--стрелка шкалы дальности МФД-ПЦК 0-125
MFD_MASD_RANGE_0_125_ARROW.name		      = create_guid_string()
MFD_MASD_RANGE_0_125_ARROW.init_pos	      = {0.16, -0.7}
MFD_MASD_RANGE_0_125_ARROW.parent_element = MFD_MASD_RANGE_0_125.name
MFD_MASD_RANGE_0_125_ARROW.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "DEST_GROUND_TARGET_ARROW"}
MFD_MASD_RANGE_0_125_ARROW.controllers    = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, 0.000719}}
AddElement(MFD_MASD_RANGE_0_125_ARROW)

--[[
local MFD_INDEX_MIN_RANGE_0_125          = create_mfd_tex1(MASD_ELEMENTS, 145, 410, 190, 426, nil)		--индекс минимального расстояния для ПР на шкале дальности в режиме МФД-ТВ
MFD_INDEX_MIN_RANGE_0_125.name		     = create_guid_string()
MFD_INDEX_MIN_RANGE_0_125.init_pos	     = {0.11, -0.687}
MFD_INDEX_MIN_RANGE_0_125.parent_element = MFD_MASD_RANGE_0_125.name
MFD_INDEX_MIN_RANGE_0_125.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MIN_DISTANCE_WEAPON"}
MFD_INDEX_MIN_RANGE_0_125.controllers    = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, 0.000719}}
AddElement(MFD_INDEX_MIN_RANGE_0_125)

local MFD_INDEX_MAX_RANGE_0_125          = create_mfd_tex1(MASD_ELEMENTS, 145, 410, 190, 426, nil)		--индекс максимального расстояния для ПР на шкале дальности в режиме МФД-ТВ
MFD_INDEX_MAX_RANGE_0_125.name		     = create_guid_string()
MFD_INDEX_MAX_RANGE_0_125.init_pos	     = {0.11, -0.687}
MFD_INDEX_MAX_RANGE_0_125.parent_element = MFD_MASD_RANGE_0_125.name
MFD_INDEX_MAX_RANGE_0_125.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MAX_DISTANCE_WEAPON", "MAX_DISTANCE_WEAPON_VIS"}
MFD_INDEX_MAX_RANGE_0_125.controllers    = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, 0.000719}, {"parameter_in_range", 2, 1}}
AddElement(MFD_INDEX_MAX_RANGE_0_125)
]]

-- ЦЕЛЕУКАЗАТЕЛЬ - OVEL
--************************
MFD_MASD_BOX      	 	    = create_mfd_tex1(MASD_ELEMENTS, 136, 443, 171, 478, nil)
MFD_MASD_BOX.name		    = create_guid_string()
MFD_MASD_BOX.init_pos	    = {-0.05, 0.06}
MFD_MASD_BOX.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_BOX.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT"}
MFD_MASD_BOX.controllers    = {{"opacity_using_parameter", 0}}
AddElement(MFD_MASD_BOX)

MFD_MASD_BOX_LEFT  	 	         = create_mfd_tex1(MASD_ELEMENTS, 131, 438, 135, 483, nil)
MFD_MASD_BOX_LEFT.name		     = create_guid_string()
MFD_MASD_BOX_LEFT.init_pos	     = {-0.07, 0.06}
MFD_MASD_BOX_LEFT.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_BOX_LEFT.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_BASE_TARGET"}
MFD_MASD_BOX_LEFT.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, -0.000209}}
AddElement(MFD_MASD_BOX_LEFT)

MFD_MASD_BOX_RIGHT  	 	      = create_mfd_tex1(MASD_ELEMENTS, 131, 438, 135, 483, nil)
MFD_MASD_BOX_RIGHT.name		      = create_guid_string()
MFD_MASD_BOX_RIGHT.init_pos	      = {-0.03, 0.06}
MFD_MASD_BOX_RIGHT.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_BOX_RIGHT.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_BASE_TARGET"}
MFD_MASD_BOX_RIGHT.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, 0.000209}}
AddElement(MFD_MASD_BOX_RIGHT)

MFD_MASD_BOX_UP  	 	       = create_mfd_tex1(MASD_ELEMENTS, 131, 438, 135, 483, nil)
MFD_MASD_BOX_UP.name		   = create_guid_string()
MFD_MASD_BOX_UP.init_pos	   = {-0.05, 0.08}
MFD_MASD_BOX_UP.init_rot       = {90, 0}
MFD_MASD_BOX_UP.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_BOX_UP.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_BASE_TARGET"}
MFD_MASD_BOX_UP.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, 0.000209}}
AddElement(MFD_MASD_BOX_UP)

MFD_MASD_BOX_DOWN  	 	         = create_mfd_tex1(MASD_ELEMENTS, 131, 438, 135, 483, nil)
MFD_MASD_BOX_DOWN.name		     = create_guid_string()
MFD_MASD_BOX_DOWN.init_pos	     = {-0.05, 0.04}
MFD_MASD_BOX_DOWN.init_rot       = {90, 0}
MFD_MASD_BOX_DOWN.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_BOX_DOWN.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_BASE_TARGET"}
MFD_MASD_BOX_DOWN.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, -0.000209}}
AddElement(MFD_MASD_BOX_DOWN)

MFD_MASD_BOX_LEFT_DOWN  	 	      = create_mfd_tex1(MASD_ELEMENTS, 200, 427, 232, 490, nil)
MFD_MASD_BOX_LEFT_DOWN.name		      = create_guid_string()
MFD_MASD_BOX_LEFT_DOWN.init_pos	      = {-0.055, 0.055}
MFD_MASD_BOX_LEFT_DOWN.init_rot       = {45, 0}
MFD_MASD_BOX_LEFT_DOWN.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_BOX_LEFT_DOWN.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_BASE_TARGET"}
MFD_MASD_BOX_LEFT_DOWN.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, -0.00029}}
AddElement(MFD_MASD_BOX_LEFT_DOWN)

MFD_MASD_BOX_LEFT_UP  	 	        = create_mfd_tex1(MASD_ELEMENTS, 200, 427, 232, 490, nil)
MFD_MASD_BOX_LEFT_UP.name		    = create_guid_string()
MFD_MASD_BOX_LEFT_UP.init_pos	    = {-0.055, 0.065}
MFD_MASD_BOX_LEFT_UP.init_rot       = {-45, 0}
MFD_MASD_BOX_LEFT_UP.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_BOX_LEFT_UP.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_BASE_TARGET"}
MFD_MASD_BOX_LEFT_UP.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, -0.00029}}
AddElement(MFD_MASD_BOX_LEFT_UP)

MFD_MASD_BOX_RIGHT_UP  	 	         = create_mfd_tex1(MASD_ELEMENTS, 200, 427, 232, 490, nil)
MFD_MASD_BOX_RIGHT_UP.name		     = create_guid_string()
MFD_MASD_BOX_RIGHT_UP.init_pos	     = {-0.045, 0.065}
MFD_MASD_BOX_RIGHT_UP.init_rot       = {-135, 0}
MFD_MASD_BOX_RIGHT_UP.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_BOX_RIGHT_UP.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_BASE_TARGET"}
MFD_MASD_BOX_RIGHT_UP.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, -0.00029}}
AddElement(MFD_MASD_BOX_RIGHT_UP)

MFD_MASD_BOX_RIGHT_DOWN  	 	       = create_mfd_tex1(MASD_ELEMENTS, 200, 427, 232, 490, nil)
MFD_MASD_BOX_RIGHT_DOWN.name		   = create_guid_string()
MFD_MASD_BOX_RIGHT_DOWN.init_pos	   = {-0.045, 0.055}
MFD_MASD_BOX_RIGHT_DOWN.init_rot       = {-225, 0}
MFD_MASD_BOX_RIGHT_DOWN.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_BOX_RIGHT_DOWN.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_BASE_TARGET"}
MFD_MASD_BOX_RIGHT_DOWN.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, -0.00029}}
AddElement(MFD_MASD_BOX_RIGHT_DOWN)

MFD_MASD_CENTER_DOWN  	 	        = create_mfd_tex1(MASD_ELEMENTS, 151, 458, 156, 474, nil)
MFD_MASD_CENTER_DOWN.name		    = create_guid_string()
MFD_MASD_CENTER_DOWN.init_pos	    = {-0.05, 0.055}
MFD_MASD_CENTER_DOWN.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_CENTER_DOWN.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_BASE_TARGET"}
MFD_MASD_CENTER_DOWN.controllers    = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, -0.000059}}
AddElement(MFD_MASD_CENTER_DOWN)

MFD_MASD_CENTER_DOWN1  	 	         = create_mfd_tex1(MASD_ELEMENTS, 151, 458, 156, 474, nil)
MFD_MASD_CENTER_DOWN1.name		     = create_guid_string()
MFD_MASD_CENTER_DOWN1.init_pos	     = {-0.05, 0.06}
MFD_MASD_CENTER_DOWN1.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_CENTER_DOWN1.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_BASE_TARGET"}
MFD_MASD_CENTER_DOWN1.controllers    = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, -0.000124}}
AddElement(MFD_MASD_CENTER_DOWN1)

MFD_MASD_CENTER_DOWN2  	 	         = create_mfd_tex1(MASD_ELEMENTS, 151, 458, 156, 474, nil)
MFD_MASD_CENTER_DOWN2.name		     = create_guid_string()
MFD_MASD_CENTER_DOWN2.init_pos	     = {-0.05, 0.06}
MFD_MASD_CENTER_DOWN2.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_CENTER_DOWN2.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_BASE_TARGET"}
MFD_MASD_CENTER_DOWN2.controllers    = {{"opacity_using_parameter", 0}, {"move_up_down_using_parameter", 1, -0.000189}}
AddElement(MFD_MASD_CENTER_DOWN2)

MFD_MASD_CENTER_RIGHT1  	 	      = create_mfd_tex1(MASD_ELEMENTS, 151, 458, 167, 463, nil)
MFD_MASD_CENTER_RIGHT1.name		      = create_guid_string()
MFD_MASD_CENTER_RIGHT1.init_pos	      = {-0.05, 0.06}
MFD_MASD_CENTER_RIGHT1.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_CENTER_RIGHT1.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_BASE_TARGET"}
MFD_MASD_CENTER_RIGHT1.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, 0.000069}}
AddElement(MFD_MASD_CENTER_RIGHT1)

MFD_MASD_CENTER_RIGHT2  	 	      = create_mfd_tex1(MASD_ELEMENTS, 151, 458, 167, 463, nil)
MFD_MASD_CENTER_RIGHT2.name		      = create_guid_string()
MFD_MASD_CENTER_RIGHT2.init_pos	      = {-0.055, 0.06}
MFD_MASD_CENTER_RIGHT2.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_CENTER_RIGHT2.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_BASE_TARGET"}
MFD_MASD_CENTER_RIGHT2.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, 0.000134}}
AddElement(MFD_MASD_CENTER_RIGHT2)

MFD_MASD_CENTER_RIGHT3  	 	      = create_mfd_tex1(MASD_ELEMENTS, 151, 458, 167, 463, nil)
MFD_MASD_CENTER_RIGHT3.name		      = create_guid_string()
MFD_MASD_CENTER_RIGHT3.init_pos	      = {-0.055, 0.06}
MFD_MASD_CENTER_RIGHT3.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_CENTER_RIGHT3.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_BASE_TARGET"}
MFD_MASD_CENTER_RIGHT3.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, 0.000189}}
AddElement(MFD_MASD_CENTER_RIGHT3)

MFD_MASD_CENTER_LEFT1  	 	         = create_mfd_tex1(MASD_ELEMENTS, 140, 458, 156, 463, nil)
MFD_MASD_CENTER_LEFT1.name		     = create_guid_string()
MFD_MASD_CENTER_LEFT1.init_pos	     = {-0.05, 0.06}
MFD_MASD_CENTER_LEFT1.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_CENTER_LEFT1.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_BASE_TARGET"}
MFD_MASD_CENTER_LEFT1.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, -0.000069}}
AddElement(MFD_MASD_CENTER_LEFT1)

MFD_MASD_CENTER_LEFT2  	 	         = create_mfd_tex1(MASD_ELEMENTS, 140, 458, 156, 463, nil)
MFD_MASD_CENTER_LEFT2.name		     = create_guid_string()
MFD_MASD_CENTER_LEFT2.init_pos	     = {-0.045, 0.06}
MFD_MASD_CENTER_LEFT2.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_CENTER_LEFT2.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_BASE_TARGET"}
MFD_MASD_CENTER_LEFT2.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, -0.000134}}
AddElement(MFD_MASD_CENTER_LEFT2)

MFD_MASD_CENTER_LEFT3  	 	         = create_mfd_tex1(MASD_ELEMENTS, 140, 458, 156, 463, nil)
MFD_MASD_CENTER_LEFT3.name		     = create_guid_string()
MFD_MASD_CENTER_LEFT3.init_pos	     = {-0.045, 0.06}
MFD_MASD_CENTER_LEFT3.parent_element = MFD_MASD_AG_TV.name
MFD_MASD_CENTER_LEFT3.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_BASE_TARGET"}
MFD_MASD_CENTER_LEFT3.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, -0.000189}}
AddElement(MFD_MASD_CENTER_LEFT3)

--************************************

--local frame_tgp_box              = create_rect(-0.022, 0.01, 0.88, 0.85, 0.004, MFD_AG_TV, "DGREEN")
--target_exp_box.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.EXP}
--target_exp_box.controllers	 = {{"parameter_in_range", 0, 0}}

MFD_MASD_TV 			   = CreateElement "ceSimple"
MFD_MASD_TV.init_pos	   = {0, 0}
MFD_MASD_TV.name		   = create_guid_string()
MFD_MASD_TV.parent_element = MFD_MASD_AG.name
MFD_MASD_TV.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.FLIR}
MFD_MASD_TV.controllers	   = {{"parameter_in_range", 0, 0}}
AddElement(MFD_MASD_TV)

MFD_MASD_TV_ON 			      = CreateElement "ceSimple"
MFD_MASD_TV_ON.init_pos	      = {0,0}
MFD_MASD_TV_ON.name		      = create_guid_string()
MFD_MASD_TV_ON.parent_element = MFD_MASD_AG.name
MFD_MASD_TV_ON.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.TV}
MFD_MASD_TV_ON.controllers	  = {{"parameter_in_range", 0, 1}}
AddElement(MFD_MASD_TV_ON)

-- AddElement(create_line(-0.011, 0.05, 0.3, 0.004, MFD_MASD_TV_ON , "MWHITE", {{0, 0}, {0, 0.85}} ))
-- AddElement(create_line(-0.011,-0.01, 0.3, 0.004, MFD_MASD_TV_ON , "MWHITE", {{0, 0}, {0,-0.85}} ))
-- AddElement(create_line(-0.04, 0.032, 0.3, 0.004, MFD_MASD_TV_ON , "MWHITE", {{0, 0}, {-0.85,0}} ))
-- AddElement(create_line( 0.014,0.032, 0.3, 0.004, MFD_MASD_TV_ON , "MWHITE", {{0, 0}, { 0.85,0}} ))

--local target_exp_box          = create_rect(-0.011, 0.035, 0.35, 0.35, 0.004, MFD_MASD_TV_ON, "MWHITE")
--target_exp_box.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.EXP}
--target_exp_box.controllers	 = {{"parameter_in_range" ,0,0}}

--MFD_MASD_ELINT 			      = CreateElement "ceSimple"
--MFD_MASD_ELINT.init_pos	      = {0, 0}
--MFD_MASD_ELINT.name		      = create_guid_string()
--MFD_MASD_ELINT.parent_element = MFD_MASD_AG.name
--MFD_MASD_ELINT.element_params = {"ELINTATTACHED"}
--MFD_MASD_ELINT.controllers    = {{"parameter_in_range", 0, 1}}
--AddElement(MFD_MASD_ELINT)

--******************* SubMenus
																  
AddMenuOption(0,  SUB_PAGE_NAME[SUB_PAGE_ID.VSD] , MFD_MASD, SUB_PAGE_ID.VSD)
AddMenuOption(1,  SUB_PAGE_NAME[SUB_PAGE_ID.TSD] , MFD_MASD, SUB_PAGE_ID.TSD)
AddMenuOption(2,  SUB_PAGE_NAME[SUB_PAGE_ID.RWR] , MFD_MASD, SUB_PAGE_ID.RWR)
AddMenuOption(3,  SUB_PAGE_NAME[SUB_PAGE_ID.MFWS], MFD_MASD, SUB_PAGE_ID.MFWS)
AddMenuOption(4,  SUB_PAGE_NAME[SUB_PAGE_ID.MASD], MFD_MASD, SUB_PAGE_ID.MASD)
AddMenuOption(22, SUB_PAGE_NAME[SUB_PAGE_ID.HUD],  MFD_MASD, SUB_PAGE_ID.HUD)

AddMenuOption(5, getLocale("S\nM\nS"), MFD_MASD, SUB_PAGE_ID.MASD, SUB_PAGE_ID.SMS)
AddMenuOption(7, getLocale("R\nD\nR"), MFD_MASD, SUB_PAGE_ID.MASD, SUB_PAGE_ID.DTLK)
AddMenuOption(8, getLocale("T\nG\nP"), MFD_MASD, SUB_PAGE_ID.MASD, SUB_PAGE_ID.AG)

AddMenuOption(10, getLocale("AA"), MFD_MASD_RDR, SUB_PAGE_ID.MASD, SUB_PAGE_ID.RDRAA)
AddMenuOption(11, getLocale("AS"), MFD_MASD_RDR, SUB_PAGE_ID.MASD, SUB_PAGE_ID.RDRAS)
--AddMenuOption(10, getLocale("TV"), MFD_MASD_TV, SUB_PAGE_ID.MASD, SUB_PAGE_ID.TV)
--AddMenuOption(11, getLocale("FLIR"), MFD_MASD_FLIR, SUB_PAGE_ID.MASD, SUB_PAGE_ID.FLIR)
--AddMenuOption(12, getLocale("ELINT"), MFD_MASD_ELINT, SUB_PAGE_ID.MASD, SUB_PAGE_ID.ELINT)
--AddMenuOption(17, getLocale("C\nO\nR"), MFD_MASD_AG, SUB_PAGE_ID.MASD, SUB_PAGE_ID.COLOR)
--AddMenuOption(18, getLocale("L\nS\nR"), MFD_MASD_AG, SUB_PAGE_ID.MASD, SUB_PAGE_ID.LASER)
--AddMenuOption(19, getLocale("E\nX\nP"), MFD_MASD_AG, SUB_PAGE_ID.MASD, SUB_PAGE_ID.EXP)

--*************** AA Sub Page

MFD_MASD_AA 			    = CreateElement "ceSimple"
MFD_MASD_AA.init_pos	    = {0,0}
MFD_MASD_AA.name		    = create_guid_string()
MFD_MASD_AA.parent_element  = MFD_MASD.name
MFD_MASD_AA.element_params 	= {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.AA}
MFD_MASD_AA.controllers	 	= {{"parameter_in_range" ,0,0.9,1.1}}
AddElement(MFD_MASD_AA)

MFD_RADAR_OFF 			     = CreateElement "ceSimple"
MFD_RADAR_OFF.init_pos     	 = {0.06,-0.05}
MFD_RADAR_OFF.name		     = create_guid_string()
MFD_RADAR_OFF.parent_element = MFD_MASD_AA.name
MFD_RADAR_OFF.element_params = {"RADARSTATE"}
MFD_RADAR_OFF.controllers    = {{"parameter_in_range" ,0,0}}
AddElement(MFD_RADAR_OFF)

AddElement(add_text("RADAR Off"  , 0,0 , MFD_RADAR_OFF))

MFD_RADAR_ON 			     = CreateElement "ceSimple"
MFD_RADAR_ON.init_pos	     = {0,0}
MFD_RADAR_ON.name		     = create_guid_string()
MFD_RADAR_ON.parent_element  = MFD_MASD_AA.name
MFD_RADAR_ON.element_params  = {"RADARSTATE"}
MFD_RADAR_ON.controllers     = {{"parameter_in_range" ,0,1}}
MFD_RADAR_ON.h_clip_relation = h_clip_relations.REWRITE_LEVEL 
MFD_RADAR_ON.level  		 = MFD_DEFAULT_LEVEL + 1	
AddElement(MFD_RADAR_ON)

MFD_RADAR_BG                   = CreateElement "ceMeshPoly"
MFD_RADAR_BG.parent_element    = MFD_RADAR_ON.name
MFD_RADAR_BG.init_pos          = {0, 0, 0}
MFD_RADAR_BG.material          = MakeMaterial(nil,{242, 235, 179,255})
MFD_RADAR_BG.primitivetype     = "triangles"
MFD_RADAR_BG.vertices          = { {-1, 1}, {1,1}, {1,-1}, {-1, -1} }
MFD_RADAR_BG.indices           = default_box_indices
MFD_RADAR_BG.isvisible         = false
MFD_RADAR_BG.h_clip_relation   = h_clip_relations.INCREASE_IF_LEVEL
MFD_RADAR_BG.level  		   = MFD_DEFAULT_LEVEL  - 1
AddElement(MFD_RADAR_BG)

--**********
-- add_text_param(-0.8, 0.7 	, "RADAR_TDC_RANGE", "RDR:%0.0f", MFD_RADAR_ON, mfd_strdefs_sms_s, nil,"RightCenter")
-- add_text_param(-0.8, 0.5 	, "RANGE-SCALE", "%02.0f", MFD_RADAR_ON, mfd_strdefs_sms_s, nil,"RightCenter")


--******* SCALE
local scale_txt = add_text_param(-0.50, -0.9 , "RANGE-SCALE", "%02.0f", MFD_RADAR_ON, mfd_strdefs_text, nil,"CenterCenter")

local box_vsd_uparrow		    = create_mfd_tex1( VSD_ELEMENTS, 1, 925, 27, 948)
box_vsd_uparrow.name			= create_guid_string()
box_vsd_uparrow.init_rot		= {90, 0, 0}
box_vsd_uparrow.init_pos		= {0.15, 0} 
box_vsd_uparrow.parent_element  = scale_txt.name
box_vsd_uparrow.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT"}
box_vsd_uparrow.controllers     = {{"opacity_using_parameter", 0}} 
AddElement(box_vsd_uparrow)

box_vsd_downarrow 			= Copy(box_vsd_uparrow)
box_vsd_downarrow.init_rot	= {-90, 0, 0}
box_vsd_downarrow.init_pos	= {-0.15, 0}  
AddElement(box_vsd_downarrow)

--**********
if FLANKER_Cfg.is_CRDR == true then
-- local scale_txt = add_text_param(-0.50, -0.6 , "SCAN_ZONE_ORIGIN_ELEVATION", "%0.5f", MFD_RADAR_ON, mfd_strdefs_text, nil,"CenterCenter")
-- local scale_txt = add_text_param(-0.50, -0.7 , "CLOSEST_RANGE_RESPONSE", "%0.5f", MFD_RADAR_ON, mfd_strdefs_text, nil,"CenterCenter")

local MaxThreats = 15

RS = 1

ud_scale 	= 0.00000129 
lr_scale 	= 0.095	  * 0.9	* 2	

life_time 	  = 10			--1
life_time_low = 9.0

 
--********** RADAR Grid
function showGrid()
	local x_size = 0.004
	local y_size = 0.9 * RS
	for i = -2,2 do
	local   radar_grid_v 				= CreateElement "ceMeshPoly"
			radar_grid_v.name 			= create_guid_string()
			radar_grid_v.primitivetype 	= "triangles"
			radar_grid_v.vertices 		= {	{-x_size, -y_size},
											{-x_size,  y_size},	
											{ x_size,  y_size},	
											{ x_size, -y_size}
										  }
			radar_grid_v.indices  		= default_box_indices
			radar_grid_v.init_pos 		= {i * 0.45 * RS,0,0}
			radar_grid_v.material 		= materials["BLUE"]
			radar_grid_v.isdraw		 	= true
			radar_grid_v.parent_element = MFD_RADAR_ON.name
			AddElement(radar_grid_v)

	end

	x_size = 0.9 * RS
	y_size = 0.004
	for i = -2,2 do
	local   radar_grid_h 				= CreateElement "ceMeshPoly"
			radar_grid_h.name 			= create_guid_string()
			radar_grid_h.primitivetype 	= "triangles"
			radar_grid_h.vertices 		= {	{-x_size, -y_size},
											{-x_size,  y_size},
											{ x_size,  y_size},	
											{ x_size, -y_size}
										  }
			radar_grid_h.indices  		= default_box_indices
			radar_grid_h.init_pos 		= {0,i*0.45*RS,0}
			radar_grid_h.material 		= materials["BLUE"]
			radar_grid_h.isdraw		 	= true
			radar_grid_h.parent_element = MFD_RADAR_ON.name
			AddElement(radar_grid_h)

	end
end

-- showGrid()

MFCD_RED		= MakeMaterial(nil,{255, 0, 5, 255})
MFCD_GREEN		= MakeMaterial(nil,{0, 255, 5, 255})
MFCD_GREEN_SOFT	= MakeMaterial(nil,{25, 255, 25, 128})
HUD_RED_FONT 	= MakeFont({used_DXUnicodeFontData = "font_arial_17"}, {255, 0, 5, 255})		--5 "font_arial_17"  is good 
HUD_FONT 		= MakeFont({used_DXUnicodeFontData = "font_arial_17"}, {0, 255, 5, 255})		--5 "font_arial_17"  is good 
txt_m_stringdefs  = {0.007,0.002, 0, 0}

local x_size = 0.01 * 2
local y_size = 0.01 * 2

for ia = 1,MaxThreats do

	if ia  < 10 then
		i = "_0".. ia .."_"
	else
		i = "_".. ia .."_"
	end
		
	radar_contact 					= CreateElement "ceSimple"
	radar_contact.init_pos			= {0, -0.90 * RS, 0}
	radar_contact.name				= create_guid_string()
	radar_contact.parent_element	= MFD_RADAR_ON.name
	radar_contact.controllers     	= {
										{"move_left_right_using_parameter"	,1,lr_scale},
										{"move_up_down_using_parameter"		,2,ud_scale},
										{"parameter_in_range"				,3,life_time_low,life_time},
										{"rotate_using_parameter" 			,6,  -math.rad(360)/360},
									  }
	radar_contact.element_params  	= {	
										"vRADAR_CONTACT"..i.."ELEVATION",
										"vRADAR_CONTACT"..i.."AZIMUTH",
										"vRADAR_CONTACT"..i.."RANGE",
										"vRADAR_CONTACT"..i.."TIME",
										"vRADAR_CONTACT"..i.."FRIENDLY",
										"vRADAR_CONTACT"..i.."RCS",
										"vRADAR_CONTACT"..i.."HEADING"
									  }
	AddElementClip2(radar_contact)
			
	unknown_contact					= create_mfd_tex1( TSD_COMPASS, 864, 288, 895, 332)
	unknown_contact.name			= create_guid_string()
	unknown_contact.init_pos		= {0,0,0}
	unknown_contact.parent_element	= radar_contact.name
	unknown_contact.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "vRADAR_CONTACT"..i.."FRIENDLY",}
	unknown_contact.controllers     = {{"opacity_using_parameter", 0},{"parameter_in_range", 1, -1},} 
	AddElementClip2(unknown_contact)
 
 	hostil_contact		   		   = create_mfd_tex1( TSD_COMPASS, 790, 288, 826, 332)
	hostil_contact.name			   = create_guid_string()
	hostil_contact.init_pos		   = {0,0,0}
	hostil_contact.parent_element  = radar_contact.name
	hostil_contact.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT","vRADAR_CONTACT"..i.."FRIENDLY",}
	hostil_contact.controllers     = {{"opacity_using_parameter", 0},{"parameter_in_range", 1, 0},} 
	AddElementClip2(hostil_contact)

	friend_contact		   = create_mfd_tex1( TSD_COMPASS, 827, 288, 863, 332)
	friend_contact.name			   = create_guid_string()
	friend_contact.init_pos		   = {0,0,0}
	friend_contact.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL 
	friend_contact.level  		   = MFD_DEFAULT_LEVEL + 1		
	friend_contact.parent_element  = radar_contact.name
	friend_contact.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT","vRADAR_CONTACT"..i.."FRIENDLY",}
	friend_contact.controllers     = {{"opacity_using_parameter", 0},{"parameter_in_range", 1, 1},} 
	AddElementClip2(friend_contact)

	local 	radar_contact_number	 		= CreateElement "ceStringPoly"
	radar_contact_number.name			  	= create_guid_string()
	radar_contact_number.material        	= HUD_RED_FONT
	radar_contact_number.init_pos		  	= {0,-0.08} 
	radar_contact_number.h_clip_relation 	= h_clip_relations.DECREASE_IF_LEVEL 
	radar_contact_number.level  		 	= MFD_DEFAULT_LEVEL + 1	
	radar_contact_number.stringdefs      	= mfd_strdefs_sms_s
	radar_contact_number.parent_element  	= radar_contact.name
	radar_contact_number.formats		  	= {"%.0f"}
	radar_contact_number.element_params  	= {"vRADAR_CONTACT"..i.."ID", "vRADAR_CONTACT"..i.."FRIENDLY", "vRADAR_CONTACT"..i.."HEADING"}
	radar_contact_number.controllers     	= {{"text_using_parameter", 0},
											{"change_color_when_parameter_equal_to_number", 1, 0, 1.0,0.0,0.0},
											{"change_color_when_parameter_equal_to_number", 1, -1, 1.0,1.0,1.0},
											{"change_color_when_parameter_equal_to_number", 1, 1, 0.0,1.0,0.0},
											{"rotate_using_parameter" 					  , 2,  math.rad(360)/360},
										} 
	
	AddElementClip2(radar_contact_number)
	
end


--------------------------------------------------------------------------
local x_size = 0.006
local y_size = 0.05

	local radar_cursor			 = create_mfd_tex1(TSD_COMPASS, 832, 334, 931, 433)
	radar_cursor.name			 = create_guid_string()
	radar_cursor.init_pos		 = {0, -0.90*RS, 0} 
	radar_cursor.parent_element  = MFD_RADAR_ON.name
	radar_cursor.controllers     	= {
										{"move_up_down_using_parameter"		,0,ud_scale},
										{"move_left_right_using_parameter"	,1,lr_scale},
										{"parameter_in_range",2,-0.1,2.1},	
									  } 
	radar_cursor.element_params  	= {	
										"RADAR_TDC_RANGE",
										"RADAR_TDC_AZIMUTH",
										"RADAR_MODE",
									  }
	AddElementClip2(radar_cursor)

	local 	radar_cursor_range	 				= CreateElement "ceStringPoly"
			radar_cursor_range.name			  	= create_guid_string()
			radar_cursor_range.material        	= HUD_FONT
			radar_cursor_range.init_pos		  	= {-0.1,0.1} 
			radar_cursor_range.stringdefs      	= mfd_strdefs_mdf_data
			radar_cursor_range.alignment       	= "RightCenter"--"LeftTop"
			radar_cursor_range.value			= "test"
			radar_cursor_range.formats		  	= {"%.0f"}
			radar_cursor_range.element_params  	= {"RADAR_TDC_RANGE_VAL"}
			radar_cursor_range.controllers     	= {{"text_using_parameter",0,1/100}}
			radar_cursor_range.parent_element 	= radar_cursor.name
		AddElementClip2(radar_cursor_range)		

	-- local 	radar_cursor_lower_alt 					= Copy(radar_cursor_range)
			-- radar_cursor_lower_alt.name				= "radar_cursor_lower_alt"
			-- radar_cursor_lower_alt.init_pos			= {0.25,-0.05,0} 		--{0.15,-0.05,0} 		
			-- radar_cursor_lower_alt.element_params  	= {"CLOSEST_RANGE_RESPONSE"}
			-- radar_cursor_lower_alt.controllers     	= {{"text_using_parameter",0,0}}	
		-- AddElementClip2(radar_cursor_lower_alt)	
		
 x_size = 0.03
 y_size = 0.03


local	radar_STT			   		= CreateElement "ceMeshPoly"
		radar_STT.name		   		= "radar_STT" 
		radar_STT.primitivetype		= "triangles"	--"lines"--
		radar_STT.parent_element	= MFD_RADAR_ON.name
		radar_STT.isvisible			= false
		radar_STT.vertices	   		= {	
										{-x_size , -y_size},
										{-x_size , y_size},
										{ x_size , y_size},
										{ x_size ,-y_size},	
									  }
		radar_STT.indices	   		= { 0,1,2,	0,2,3}--{0, 1, 2, 0, 2, 3} 
		radar_STT.init_pos	   		= {0, -0.90*RS, 0}
		radar_STT.material    	 	= MFCD_GREEN--MakeMaterial(nil,{10,10,255,150})
		radar_STT.controllers     	= {
										{"move_up_down_using_parameter"		,0,ud_scale},
										{"move_left_right_using_parameter"	,1,lr_scale},
										{"parameter_in_range",3,2.9,3.1},	
									  } 
		radar_STT.element_params  	= {	
										"RADAR_STT_RANGE",
										"RADAR_STT_AZIMUTH",
										"RADAR_STT_ELEVATION",
										"RADAR_MODE",
									  }
	AddElementClip2(radar_STT)


	
	radar_STT_contact 			= CreateElement "ceSimple"
	radar_STT_contact.init_pos	= {0.042,-0.05}
	radar_STT_contact.name		= create_guid_string()
	radar_STT_contact.isvisible = false
	radar_STT_contact.parent_element = radar_STT.name
	radar_STT_contact.element_params = {"SU30MFD"..SU30MFDID.."MODE"}
	radar_STT_contact.controllers    = {
										{"rotate_using_parameter", 0,  -math.rad(360)/360},
									  }
	radar_STT_contact.element_params = {	
										"vRADAR_CONTACT"..i.."HEADING"
									  }	
	AddElementClip2(radar_STT_contact)

	unknown_contact					= create_mfd_tex1( TSD_COMPASS, 864, 288, 895, 332)
	unknown_contact.name			= create_guid_string()
	unknown_contact.init_pos		= {0,0,0}
	unknown_contact.parent_element	= radar_STT_contact.name
	unknown_contact.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "vRADAR_CONTACT"..i.."FRIENDLY",}
	unknown_contact.controllers     = {{"opacity_using_parameter", 0},{"parameter_in_range", 1, -1},} 
	AddElementClip2(unknown_contact)
 
 	hostil_contact		   		   = create_mfd_tex1( TSD_COMPASS, 790, 288, 826, 332)
	hostil_contact.name			   = create_guid_string()
	hostil_contact.init_pos		   = {0,0,0}
	hostil_contact.parent_element  = radar_STT_contact.name
	hostil_contact.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL 
	hostil_contact.level  		   = MFD_DEFAULT_LEVEL + 1		
	hostil_contact.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT","vRADAR_CONTACT"..i.."FRIENDLY",}
	hostil_contact.controllers     = {{"opacity_using_parameter", 0},{"parameter_in_range", 1, 0},} 
	AddElementClip2(hostil_contact)

	friend_contact		   		   = create_mfd_tex1( TSD_COMPASS, 827, 288, 863, 332)
	friend_contact.name			   = create_guid_string()
	friend_contact.init_pos		   = {0,0,0}
	friend_contact.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL 
	friend_contact.level  		   = MFD_DEFAULT_LEVEL + 1		
	friend_contact.parent_element  = radar_STT_contact.name
	friend_contact.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT","vRADAR_CONTACT"..i.."FRIENDLY",}
	friend_contact.controllers     = {{"opacity_using_parameter", 0},{"parameter_in_range", 1, 1},} 
	AddElementClip2(friend_contact)
 
 	-- local hostil_contact_STT		   = Copy(hostil_contact)
	-- hostil_contact_STT.parent_element  = radar_STT_contact.name
	-- AddElementClip2(hostil_contact_STT) 
	
 	-- local friend_contact_STT		   = Copy(friend_contact)
	-- friend_contact_STT.parent_element  = radar_STT_contact.name
	-- AddElementClip2(friend_contact_STT)
	
x_size = 0.004
y_size = 0.09	

local target_cross				 = create_mfd_tex1(TSD_COMPASS, 832, 334, 931, 433)
	target_cross.name			 = create_guid_string()
	target_cross.init_pos		 = {0, 0}  
	target_cross.parent_element  = MFD_RADAR_ON.name
	target_cross.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL 
	target_cross.level  		 = MFD_DEFAULT_LEVEL + 1
	target_cross.controllers     	= {
										{"move_left_right_using_parameter"	,1,lr_scale},
										{"move_up_down_using_parameter"		,2,ud_scale},
										{"parameter_in_range",3,2.9,3.1},	
									  } 
	target_cross.element_params  	= {	
										"RADAR_STT_RANGE",
										"RADAR_STT_AZIMUTH",
										"RADAR_STT_ELEVATION",
										"RADAR_MODE",
									  }
	AddElementClip2(target_cross)
	
	x_size = 0.004
	y_size = 0.08	
	
local	radar_STT_iff			   		= CreateElement "ceMeshPoly"
		radar_STT_iff.name		   		= "radar_STT_iff" 
		radar_STT_iff.primitivetype		= "triangles"	--"lines"--
		radar_STT_iff.vertices	   		= {	
										{-x_size ,-y_size},
										{-x_size , y_size},
										{ x_size , y_size},
										{ x_size ,-y_size},	
									  }
		radar_STT_iff.indices	   		= { 0,1,2,	0,2,3}--{0, 1, 2, 0, 2, 3} 
		radar_STT_iff.init_pos	   		= {0, 0, 0}
		radar_STT_iff.material    	 	= MFCD_GREEN--MakeMaterial(nil,{10,10,255,150})
		radar_STT_iff.parent_element	= radar_STT.name
		radar_STT_iff.controllers     	= {
											{"parameter_in_range"	,0,0.9,1.1},
											{"change_color_when_parameter_equal_to_number", 0, 1, 1.0,1.0,0.0},
											} 
		-- radar_STT_iff.element_params  	= {"RADAR_STT_FRIENDLY",}
	-- AddElementClip2(radar_STT_iff)	
	
	

--***************
	radar_cone 			= CreateElement "ceSimple"
	radar_cone.init_pos	= {0,0}
	radar_cone.name		= create_guid_string()
	radar_cone.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL 
	radar_cone.level  		 = MFD_DEFAULT_LEVEL + 1	
	radar_cone.parent_element = MFD_RADAR_ON.name
	radar_cone.element_params = {"SU30MFD"..SU30MFDID.."MODE"}
	-- radar_cone.controllers    = { {"rotate_using_parameter", 0,  -math.rad(360)/360}, }
	AddElementClip2(radar_cone)
	
	local radar_cone_top_arc    = ellipse(1.80, 1.60, -math.rad(30), math.rad(30))
	radar_cone_top_arc.init_pos	= {0,-0.9}
	-- radar_cone_top_arc.init_rot	= {180, 0} 
	radar_cone_top_arc.h_clip_relation   = h_clip_relations.DECREASE_IF_LEVEL 
	radar_cone_top_arc.level  		 	 = MFD_DEFAULT_LEVEL + 1		
	radar_cone_top_arc.parent_element    = radar_cone.name
	-- AddElementClip2(radar_cone_top_arc)
	 
	 local LndPath = 1
	local radar_cone_left_line = create_line(0, 0, -0.3, 0.01, radar_cone, "MWHITE", {{0, LndPath}, {0,0}} )
	radar_cone_left_line.init_pos	= {0,-0.9}
	radar_cone_left_line.init_rot	= {45, 0} 
	radar_cone_left_line.parent_element  = radar_cone.name
	radar_cone_left_line.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL 
	radar_cone_left_line.level  		 = MFD_DEFAULT_LEVEL + 1	
	-- AddElementClip2(radar_cone_left_line)


--****************************************************************************
ia = 1
i = "_0".. ia .."_"

local 	radar_contact_inrange	 		= CreateElement "ceStringPoly"
radar_contact_inrange.name			  	= "radar_contact_inrange"
radar_contact_inrange.material        	= HUD_RED_FONT
radar_contact_inrange.init_pos		  	= {-0.8,-0.1} 
radar_contact_inrange.stringdefs      	= mfd_strdefs_menu
radar_contact_inrange.alignment       	= "LeftCenter" 
radar_contact_inrange.formats		  	= {"%.4f\n","%s\n"}
radar_contact_inrange.UseBackground	= false
radar_contact_inrange.element_params  	= {
										"RADAR_CONTACT"..i.."TIME",
										-- "RADAR_CONTACT"..i.."AZIMUTH",
										-- "vRADAR_CONTACT"..i.."RANGE",
										-- "RADAR_CONTACT"..i.."RANGE",
										-- "RADAR_CONTACT"..i.."TIME",
										-- "RADAR_CONTACT"..i.."FRIENDLY",
										-- "RADAR_CONTACT"..i.."RCS",
										-- "RADAR_STT_RANGE",
										-- "RADAR_STT_AZIMUTH",	
										"RADAR_TDC_RANGE",
										-- "CLOSEST_RANGE_RESPONSE",
										"RADAR_TDC_RANGE_CARRET_SIZE",
										"ACQUSITION_ZONE_VOLUME_AZIMUTH",
										-- "RADAR_TDC_AZIMUTH",
										-- "vRADAR_TDC_RANGE",
										-- "vRADAR_TDC_AZIMUTH",
										-- "RADAR_STT_ELEVATION",
										-- "RADAR_MODE",
										-- "WS_TARGET_RANGE",
										-- "SCAN_ZONE_ORIGIN_ELEVATION",
										-- "SCAN_ZONE_ORIGIN_AZIMUTH",
										-- "IFF_INTERROGATOR_STATUS",
										-- "RADAR_BIT",
										-- "RADAR_CONTACT"..i.."VX",
										-- "RADAR_CONTACT"..i.."VY",
										-- "RADAR_CONTACT"..i.."VZ",
										-- "RADAR_CONTACT"..i.."NOISE",
										"RADAR_CONTACT"..i.."RND",
										"RADAR_CONTACT"..i.."RCS_COEFF",
										"RADAR_CONTACT"..i.."RCS",
										"RADAR_CONTACT"..i.."NCTR",
											}
radar_contact_inrange.controllers     	= {
{"text_using_parameter",0},
{"text_using_parameter",1},
{"text_using_parameter",2},
{"text_using_parameter",3},
{"text_using_parameter",4},
{"text_using_parameter",5},
{"text_using_parameter",6},
{"text_using_parameter",7},
{"text_using_parameter",8},
{"text_using_parameter",9},
{"text_using_parameter",10},
{"text_using_parameter",11},
{"text_using_parameter",12},
{"text_using_parameter",13},
{"text_using_parameter",14},
{"text_using_parameter",15},
{"text_using_parameter",16},
{"text_using_parameter",17},
{"text_using_parameter",18},
}

AddElementClip2(radar_contact_inrange)
end										
