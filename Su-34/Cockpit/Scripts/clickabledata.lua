dofile(LockOn_Options.script_path.."clickable_defs.lua")
dofile(LockOn_Options.script_path.."command_defs.lua")
dofile(LockOn_Options.script_path.."devices.lua")
  
local gettext = require("i_18n")
_ = gettext.translate

elements = {}

elements["LADDER-VIS"]  = default_button(_("LADDER Show/Hide") ,devices.ELECTRIC_SYSTEM, device_commands.Button_85, 3085) 
elements["STICK-VIS"]  = default_button(_("STICK Show/Hide") ,devices.ELECTRIC_SYSTEM, device_commands.Button_89, 3089) 
elements["THROTTLE-VIS"]  = default_button(_("THROTTLE Show/Hide") ,devices.ELECTRIC_SYSTEM, device_commands.Button_88, 3088) 

elements["MIRROR_1"] = {class = {class_type.TUMB, class_type.TUMB}, hint = _("Mirrors Fold/Unfold"), device = devices.SU34AV, action = {10030, 10030}, arg = {3990, 3990}, arg_value = {1, -1}, arg_lim = {{0, 1}, {0, 1}}, cycle = true, updatable = true, use_OBB = true}
elements["MIRROR_2"] = {class = {class_type.TUMB, class_type.TUMB}, hint = _("Mirrors Fold/Unfold"), device = devices.SU34AV, action = {10030, 10030}, arg = {3990, 3990}, arg_value = {1, -1}, arg_lim = {{0, 1}, {0, 1}}, cycle = true, updatable = true, use_OBB = true}

-- ************* Left Panel
elements["FLAPS-FLIGHT"] = multiposition_switch_limited(_("Flight FLAPS Auto/Flight/Landing"), devices.FCS_SYSTEM, device_commands.Button_92, 3092, 3, 0.1, true, 0)

elements["ACM-PWR"]   = default_2_position_tumb(_("Power ACM"), devices.ELECTRIC_SYSTEM,  device_commands.Button_45, 3047)
elements["COOL-73"]   = default_2_position_tumb(_("COOL R-73"), devices.ELECTRIC_SYSTEM,  device_commands.Button_44, 3048)
elements["COOL-27T"]   = default_2_position_tumb(_("COOL R-27T"), devices.ELECTRIC_SYSTEM,  device_commands.Button_49, 3049)
elements["IND-MSL-MODE"]   = default_2_position_tumb(_("MSL IND MODE"), devices.ELECTRIC_SYSTEM,  device_commands.Button_51, 3051)

-- elements["EMER-LAUNCH"] = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("Emergency Launch"), device = devices.WEAPON_SYSTEM, action = {device_commands.Button_46, device_commands.Button_46}, arg = {3046,3046}, arg_value = {0,1}, arg_lim = {{0,0},{0,1}},updatable = true}
elements["EMER-LAUNCH"] = default_2_position_tumb(_("Emergency Launch"), devices.WEAPON_SYSTEM,  device_commands.Button_46, 3046)

-- elements["NOSEWS-SW"]   = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("Nose Wheel Steering ON/OFF"), device = devices.ELECTRIC_SYSTEM, action = {device_commands.Button_41, device_commands.Button_41}, arg = {3041,3041}, arg_value = {0,1}, arg_lim = {{0,1},{0,1}},updatable = true}
elements["NOSEWS-SW"]   = default_2_position_tumb(_("Nose Wheel Steering ON/OFF"), devices.ELECTRIC_SYSTEM,  device_commands.Button_41, 3041)

elements["THV-CTRL"]   = default_2_position_tumb(_("Thrust Vectoring Control ON/OFF"), devices.FCS_SYSTEM,  device_commands.Button_58, 3058)
elements["THV-SW"]   = default_2_position_tumb(_("TVC-Maneuver Mode Switch"), devices.FCS_SYSTEM,  device_commands.Button_29, 3029)

-- elements["FBW-CHECK1"] = default_2_position_tumb(_("FBW CHECK"), devices.ELECTRIC_SYSTEM,  device_commands.Button_163, 3163)
-- elements["FBW-CHECK1-COVER1"] = default_2_position_tumb(_("FBW CHECK COVER"), devices.ELECTRIC_SYSTEM,  device_commands.Button_164, 3164)

elements["FBW-CHECK1-COVER"] = multiposition_switch_limited(_("FBW CHECK COVER1"), devices.FCS_SYSTEM, device_commands.Button_164, 3164, 3)

elements["CHUTE-DEPLOY"] = default_button(_("Dragging Chute deploy") ,devices.ELECTRIC_SYSTEM, device_commands.Button_86, 3086)
elements["CHUTE-RESET"]  = default_button(_("Dragging Chute release"),devices.ELECTRIC_SYSTEM, device_commands.Button_87, 3087)

elements["COMBAT-MODE"]  = default_2_position_tumb_small(_("Engines MODE Training/Combat"), devices.ELECTRIC_SYSTEM,  device_commands.Button_40, 3040)

elements["SW-POWER-I-1"]     = default_2_position_tumb(_("SW-POWER-I-1 ON/OFF"), devices.ELECTRIC_SYSTEM,  device_commands.Button_73, 3073)
elements["SW-POWER-II-1"]    = default_2_position_tumb(_("SW-POWER-II-1 ON/OFF"), devices.ELECTRIC_SYSTEM,  device_commands.Button_75, 3075)
elements["SW-AVIONIC-I-1"]   = default_2_position_tumb(_("SW-AVIONIC-I-1 ON/OFF"), devices.ELECTRIC_SYSTEM,  device_commands.Button_77, 3077)
elements["SW-AVIONIC-II-1"]  = default_2_position_tumb(_("SW-AVIONIC-II-1 ON/OFF"), devices.ELECTRIC_SYSTEM,  device_commands.Button_79, 3079)
elements["SW-WEAPON-I-1"]    = default_2_position_tumb(_("SW-WEAPON-I-1 ON/OFF"), devices.ELECTRIC_SYSTEM,  device_commands.Button_81, 3081)
elements["SW-WEAPON-II-1"]   = default_2_position_tumb(_("SW-WEAPON-II-1 ON/OFF"), devices.ELECTRIC_SYSTEM,  device_commands.Button_83, 3083)

--AFCS_SYSTEM
elements["AFCS-BRT"]  = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("AFCS_SYSTEM Day/Night Brightness") , device = devices.FCS_SYSTEM, action = {device_commands.Button_52, device_commands.Button_52}, arg = {3052,3052}, arg_value = {0,1}, arg_lim = {{0,1},{0,1}},updatable = true}
elements["AFCS-ESCAPE"]  = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("AFCS Ground Collision Escape OFF")			   , device = devices.FCS_SYSTEM, action = {device_commands.Button_53, device_commands.Button_53}, arg = {3053,3053}, arg_value = {0,1}, arg_lim = {{0,1},{0,1}},updatable = true}
elements["AFCS-ESCAPE-COVER"]  = default_red_cover(_("AFCS Ground Collision Escape Cover"), devices.FCS_SYSTEM, device_commands.Button_90, 3090)

-- ************* Right Panel
elements["ENGCRANKLEFT"]  = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("ENG CRANK LEFT"), device = devices.ELECTRIC_SYSTEM, action = {device_commands.Button_129, device_commands.Button_129}, arg = {3129,3129}, arg_value = {-1,1}, arg_lim = {{-1,1},{-1,1}},updatable = true}
elements["ENGCRANKRIGHT"]  = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("ENG CRANK RIGHT"), device = devices.ELECTRIC_SYSTEM, action = {device_commands.Button_130, device_commands.Button_130}, arg = {3130,3130}, arg_value = {-1,1}, arg_lim = {{-1,1},{-1,1}},updatable = true}
-- elements["ENGCRANKRIGHT"] = multiposition_switch_limited(_("ENG CRANK RIGHT"), devices.ELECTRIC_SYSTEM, device_commands.Button_130, 3130, 3, 0.3, true, 0)
-- elements["ENGCRANKLEFT"]  = multiposition_switch_limited(_("ENG CRANK LEFT") , devices.ELECTRIC_SYSTEM, device_commands.Button_129, 3129, 3, 0.3, true, 0)
-- elements["ENGCRANKRIGHT"] = multiposition_switch_limited(_("ENG CRANK RIGHT"), devices.ELECTRIC_SYSTEM, device_commands.Button_130, 3130, 3, 0.3, true, 0)

elements["MASTERWARN"] = default_button(_("MASTER Warning Reset") ,devices.ELECTRIC_SYSTEM, device_commands.Button_1, 3001) 

-- Avionics
elements["PANEL-AVIONICS-011"] = default_2_position_tumb(_("MFWS Power ON/OFF") , devices.ELECTRIC_SYSTEM,  device_commands.Button_102, 3102)
elements["PANEL-AVIONICS-010"] = default_2_position_tumb(_("RWR Power ON/OFF")  , devices.ELECTRIC_SYSTEM,  device_commands.Button_103, 3103)
elements["PANEL-AVIONICS-009"] = default_2_position_tumb(_("Radar Power ON/OFF"), devices.ELECTRIC_SYSTEM,  device_commands.Button_104, 3104)
elements["PANEL-AVIONICS-008"] = default_2_position_tumb(_("OLS Power ON/OFF")  , devices.ELECTRIC_SYSTEM,  device_commands.Button_105, 3105)
elements["PANEL-AVIONICS-007"] = default_2_position_tumb(_("RIF Power ON/OFF")  , devices.ELECTRIC_SYSTEM,  device_commands.Button_106, 3106)
elements["PANEL-AVIONICS-006"] = default_2_position_tumb(_("HMS Power ON/OFF")  , devices.ELECTRIC_SYSTEM,  device_commands.Button_107, 3107)
elements["PANEL-AVIONICS-005"] = default_2_position_tumb(_("IFF Power ON/OFF")  , devices.ELECTRIC_SYSTEM,  device_commands.Button_108, 3108)
elements["PANEL-AVIONICS-004"] = default_2_position_tumb(_("RDR IFF Power ON/OFF"), devices.ELECTRIC_SYSTEM,  device_commands.Button_109, 3109)
elements["PANEL-AVIONICS-003"] = default_2_position_tumb(_("INT COM Power ON/OFF"), devices.ELECTRIC_SYSTEM,  device_commands.Button_110, 3110)
elements["PANEL-AVIONICS-002"] = default_2_position_tumb(_("VFH1 Power ON/OFF")   , devices.ELECTRIC_SYSTEM,  device_commands.Button_111, 3111)
elements["PANEL-AVIONICS-001"] = default_2_position_tumb(_("HF VFH2 Power ON/OFF"), devices.ELECTRIC_SYSTEM,  device_commands.Button_112, 3112)

-- Power EMS
elements["PW-EMS"] = {class = {class_type.TUMB,class_type.TUMB} , hint  = _("Power EMS ON/OFF")  , device = devices.ELECTRIC_SYSTEM, action = {device_commands.Button_147, device_commands.Button_147}, arg = {3147,3147}, arg_value = {0,1}, arg_lim = {{0,1},{0,1}},updatable = true}
elements["PW-LINS"] = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("Power LINS ON/OFF")  , device = devices.ELECTRIC_SYSTEM, action = {device_commands.Button_148, device_commands.Button_148}, arg = {3148,3148}, arg_value = {0,1}, arg_lim = {{0,1},{0,1}},updatable = true}
elements["PW-AUTS"] = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("Power AUTS ON/OFF")  , device = devices.ELECTRIC_SYSTEM, action = {device_commands.Button_149, device_commands.Button_149}, arg = {3149,3149}, arg_value = {0,1}, arg_lim = {{0,1},{0,1}},updatable = true}
elements["PW-SPJ"] = {class = {class_type.TUMB,class_type.TUMB} , hint  = _("Power SPJ ON/OFF")  , device = devices.ELECTRIC_SYSTEM, action = {device_commands.Button_150, device_commands.Button_150}, arg = {3150,3150}, arg_value = {0,1}, arg_lim = {{0,1},{0,1}},updatable = true}
 
-- Lights 
elements["LEFTSIDELIGHT"]   = default_axis_limited(_("Left Side Light Front"), devices.ELECTRIC_SYSTEM, device_commands.Button_113, 3113, 1, 0.1, false, 0, {0, 1})
elements["INSTLIGHT"] 		= default_axis_limited(_("Instruments Light Front"), devices.ELECTRIC_SYSTEM, device_commands.Button_114, 3114, 1, 0.1, false, 0, {0, 1})
elements["RIGHTSIDELIGHT"]  = default_axis_limited(_("Right Side Light Front"), devices.ELECTRIC_SYSTEM, device_commands.Button_115, 3115, 1, 0.1, false, 0, {0, 1})
elements["FLOODLIGHT"] 		= default_axis_limited(_("Flood Light Front"), devices.ELECTRIC_SYSTEM, device_commands.Button_116, 3116, 1, 0.1, false, 0, {0, 1})
elements["LAMPSBRT"] 		= default_axis_limited(_("Lamps Bright Light Front"), devices.ELECTRIC_SYSTEM, device_commands.Button_117, 3117, 1, 0.1, false, 0, {0, 1})
elements["NAVLIGHT"] 		= multiposition_switch_limited(_("Navigation light 10%/30%/100% Front"), devices.ELECTRIC_SYSTEM, device_commands.Button_119, 3119, 5, 0.1, true, 0)
elements["SMDNIGHTDAY"] = default_2_position_tumb(_("MFI Day/Night Front"), devices.WEAPON_SYSTEM,  device_commands.Button_120, 3120)
elements["LAMPSTEST"]   = default_button(_("Lamps Test Front") ,devices.ELECTRIC_SYSTEM, device_commands.Button_118, 3118) 

elements["LEFTSIDELIGHTR"]   = default_axis_limited(_("Left Side Light Rear"), devices.ELECTRIC_SYSTEM, device_commands.Button_230, 4102, 1, 0.1, false, 0, {0, 1})
elements["INSTLIGHTR"] 		 = default_axis_limited(_("Instruments Light Rear"), devices.ELECTRIC_SYSTEM, device_commands.Button_231, 4103, 1, 0.1, false, 0, {0, 1})
elements["RIGHTSIDELIGHTR"]  = default_axis_limited(_("Right Side Light Rear"), devices.ELECTRIC_SYSTEM, device_commands.Button_232, 4104, 1, 0.1, false, 0, {0, 1})
elements["LAMPSBRTR"] 		= default_axis_limited(_("Lamps Bright Light Rear"), devices.ELECTRIC_SYSTEM, device_commands.Button_233, 4106, 1, 0.1, false, 0, {0, 1})
elements["LAMPSTESTR"]   = default_button(_("Lamps Test Rear") ,devices.ELECTRIC_SYSTEM, device_commands.Button_234, 4107) 
elements["NAVLIGHTR"] 		= multiposition_switch_limited(_("Navigation light 10%/30%/100% Rear"), devices.ELECTRIC_SYSTEM, device_commands.Button_235, 4108, 5, 0.1, true, 0)
-- elements["FLOODLIGHT"] 		= default_axis_limited(_("Flood Light Rear"), devices.ELECTRIC_SYSTEM, device_commands.Button_116, 3116, 1, 0.1, false, 0, {0, 1})
-- elements["SMDNIGHTDAYR"] = default_2_position_tumb(_("MFI Day/Night Rear"), devices.WEAPON_SYSTEM,  device_commands.Button_120, 3120)

-- elements["CARTRAGE-SW"] = default_animated_lever(_("Insert Data cartridge"), devices.ELECTRIC_SYSTEM, device_commands.Button_152, 3152, 1.0,{0,1})
-- elements["EJECT-CARTRAGE-SW"] = default_animated_lever(_("Eject Data cartridge "), devices.ELECTRIC_SYSTEM, device_commands.Button_156, 3152, 1.0,{0,1})

-- Power
elements["BATTERY1"]   = default_2_position_tumb(_("Battery 1"), devices.ELECTRIC_SYSTEM,  device_commands.Button_127, 3127)
elements["BATTERY2"]   = default_2_position_tumb(_("Battery 2"), devices.ELECTRIC_SYSTEM,  device_commands.Button_128, 3128)
elements["ACGENLEFT"]  = default_2_position_tumb(_("Left AC Generator Power") , devices.ELECTRIC_SYSTEM,  device_commands.Button_123, 3123)
elements["ACGENRIGHT"] = default_2_position_tumb(_("Right AC generator Power"), devices.ELECTRIC_SYSTEM,  device_commands.Button_124, 3124)
elements["INVERTER1"]  = default_2_position_tumb(_("AC Inverter 1"), devices.ELECTRIC_SYSTEM,  device_commands.Button_125, 3125)
elements["INVERTER2"]  = default_2_position_tumb(_("AC Inverter 2"), devices.ELECTRIC_SYSTEM,  device_commands.Button_126, 3126)

elements["EXTPOWER"]      = default_2_position_tumb(_("Ground Power"), devices.ELECTRIC_SYSTEM,  device_commands.Button_132, 3132)
elements["TEST-VOLTG-SW"] = default_3_position_tumb(_("Ground Power test LHE/RHE"), devices.ELECTRIC_SYSTEM,  device_commands.Button_151, 3151 )
						    
elements["BOTHENGSTART"]  = default_button(_("Both Engine Start") ,devices.ENGINE_SYSTEM, device_commands.Button_158, 3158) 
elements["LEFTENGSTART"]  = default_button(_("Engine Left Start") ,devices.ENGINE_SYSTEM, device_commands.Button_121, 3121) 
elements["RIGHTENGSTART"] = default_button(_("Engine Right Start"),devices.ENGINE_SYSTEM, device_commands.Button_122, 3122)
 
-- elements["LTHROTTLEDETENT"]   = default_animated_lever(_("Left Engine IDEL Detente"), devices.ENGINE_SYSTEM, device_commands.Button_95, 2100, 1,{-1,0})
-- elements["RTHROTTLEDETENT"]   = default_animated_lever(_("Right Engine IDEL Detente"), devices.ENGINE_SYSTEM, device_commands.Button_96, 2043, 0,{-1,0})
-- elements["RTHROTTLEDETENT"]  = default_2_position_tumb(_("Right Engine IDEL Detente"), 1,  4007, 2043)
-- elements["LTHROTTLEDETENT"]  = default_2_position_tumb(_("Right Left IDEL Detente"), 1,  4006, 2044)

-- elements["LTHROTTLEDETENTAF"]   = default_animated_lever(_("Left Engine AfterBurne Detente"), devices.ELECTRIC_SYSTEM, device_commands.Button_97, 2104, 1,{0,1})
-- elements["RTHROTTLEDETENTAF"]   = default_animated_lever(_("Right Engine AfterBurne Detente"), devices.ELECTRIC_SYSTEM, device_commands.Button_98, 2106, 1,{0,1})

elements["FIRE-LPC-LEFT"]  = default_button(_("Left Engine Fire Extinguisher - not implemented ") ,devices.ENGINE_SYSTEM, device_commands.Button_59, 3059) 
elements["FIRE-LPC-RIGHT"]  = default_button(_("Right Engine Fire Extinguisher - not implemented") ,devices.ENGINE_SYSTEM, device_commands.Button_60, 3060) 

-- elements["FIRE-LPC-LEFT-COVER"] = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("Left Egnine Fire extinguish Cover"), device = devices.ELECTRIC_SYSTEM, action = {device_commands.Button_93, device_commands.Button_93}, arg = {3093,3093}, arg_value = {0,1}, arg_lim = {{0,1},{0,1}},updatable = true}
-- elements["FIRE-LPC-RIGHT-COVER"] = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("Right Egnine Fire extinguish Cover"), device = devices.ELECTRIC_SYSTEM, action = {device_commands.Button_94, device_commands.Button_94}, arg = {3094,3094}, arg_value = {0,1}, arg_lim = {{0,1},{0,1}},updatable = true}
elements["FIRE-LPC-LEFT-COVER"]  = default_red_cover(_("Left Engine Fire Suppression Cover"), devices.ENGINE_SYSTEM, device_commands.Button_93, 3093)
elements["FIRE-LPC-RIGHT-COVER"]  = default_red_cover(_("Right Engine Fire Suppression Cover"), devices.ENGINE_SYSTEM, device_commands.Button_94, 3094)

-- Radio 1
elements["RADIO1-COM1"] = multiposition_switch_limited(_("RADIO COM1"), devices.RADIO1, device_commands.Button_1, 3523, 5, 0.1, true, 0)
elements["RADIO1-COM2"] = multiposition_switch_limited(_("RADIO COM2"), devices.RADIO1, device_commands.Button_2, 3524, 4, 0.1, true, 0)
elements["RADIO1-VOL1"] = default_axis_limited(_("VOL 1 Control"), devices.RADIO1, device_commands.Button_3, 3525, 1, 0.1, false, 0, {0, 1})
elements["RADIO1-VOL2"] = default_axis_limited(_("VOL 2 Control"), devices.RADIO1, device_commands.Button_4, 3526, 1, 0.1, false, 0, {0, 1})
-- elements["RADIO1-GPM-SW"] 	= {class = {class_type.TUMB,class_type.TUMB}, hint  = _("GPM SW ON/OFF"), device = devices.RADIO1, action = {device_commands.Button_5, device_commands.Button_5}, arg = {3527,3527}, arg_value = {0,1}, arg_lim = {{0,1},{0,1}},updatable = true}
elements["RADIO1-SELECTOR-SW"] 	= {class = {class_type.TUMB,class_type.TUMB}, hint  = _("RADIO 1/2 Selector"), device = devices.RADIO1, action = {device_commands.Button_22, device_commands.Button_22}, arg = {3544,3544}, arg_value = {0,1}, arg_lim = {{0,1},{0,1}},updatable = true}
elements["RADIO1-SQLVHF1-SW"] 	= {class = {class_type.TUMB,class_type.TUMB}, hint  = _("SQLVHF1 SW ON/OFF"), device = devices.RADIO1, action = {device_commands.Button_7, device_commands.Button_7}, arg = {3529,3529}, arg_value = {0,1}, arg_lim = {{0,1},{0,1}},updatable = true}
elements["RADIO1-SQLVHF2-SW"] 	= {class = {class_type.TUMB,class_type.TUMB}, hint  = _("SQLVHF2 SW ON/OFF"), device = devices.RADIO1, action = {device_commands.Button_8, device_commands.Button_8}, arg = {3530,3530}, arg_value = {0,1}, arg_lim = {{0,1},{0,1}},updatable = true}
elements["RADIO1-CH-CYL"]  = default_button_2(_("Cycle Channels"),devices.RADIO1, device_commands.Button_6, device_commands.Button_6, 3528)

mfd_cmd = 3531
for btn=1, 9 do
elements["RADIO1-BTN-00"..tostring(btn)] = default_button(_("RADIO1-BTN-"..tostring(btn)),devices.RADIO1, 3008 + btn, mfd_cmd)
mfd_cmd = mfd_cmd + 1
end

elements["RADIO1-BTN-0"] = default_button(_("RADIO Digit 0")	,devices.RADIO1, 3018 , mfd_cmd )
-- elements["RADIO1-BTN-MODE"] = default_button(_("RADIO MODE")	,devices.RADIO1, 3019 , mfd_cmd + 1)
elements["RADIO1-BTN-CLR"] = default_button(_("RADIO CLEAR")	,devices.RADIO1, 3020 , mfd_cmd + 2)
elements["RADIO1-BTN-ENT"] = default_button(_("RADIO ENT")	    ,devices.RADIO1, 3021 , mfd_cmd + 3)

-- Autopilot 
elements["H-BARO"]   = default_button(_("Hold Baro Altitude")  ,devices.FCS_SYSTEM, device_commands.Button_54, 3054)  
elements["FD-CTRL"]  = default_button(_("Hold Path Altitude - not implemented")  ,devices.FCS_SYSTEM, device_commands.Button_55, 3055)  
elements["AUTO-BTN"] = default_button(_("Autopilot On/Off")    ,devices.FCS_SYSTEM, device_commands.Button_56, 3056)  
elements["H-RADIO"]  = default_button(_("Hold Radar Altitude - not implemented") ,devices.FCS_SYSTEM, device_commands.Button_57, 3057)  

-- elements["STICK1-TRIM-RESET"] = default_button(_("Stick RESET TRIM") ,devices.FCS_SYSTEM, device_commands.Button_84, 4284) 
elements["STICK1-AP-RESET"] = default_button(_("Autopilot Reset") ,devices.FCS_SYSTEM, device_commands.Button_85, 4285) 

-- ************* Front Panel
elements["MASTERARM"]   = default_2_position_tumb(_("Master Arm"), devices.WEAPON_SYSTEM,  device_commands.Button_1, 3000)
elements["ARMED-SAFE"]  = default_2_position_tumb(_("ARMED/SAFE"), devices.WEAPON_SYSTEM,  device_commands.Button_1, 3050)

elements["BRAKE-LEV"]   = default_animated_lever(_("Parking Brake"), devices.ELECTRIC_SYSTEM, device_commands.Button_61, 3061, 1,{0,1})

elements["CANOPY-LEV"]   = default_animated_lever(_("Canopy Open/Close"), devices.ELECTRIC_SYSTEM, device_commands.Button_26, 3026, 1,{0,1})
elements["GEAR-LEV"]  	 = default_animated_lever(_("Gear Up/Down")	    , devices.ELECTRIC_SYSTEM, device_commands.Button_25, 3025, 1,{0,1})

elements["LANDINGLIGHT"] = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("LANDING / TAXI Light"), device = devices.ELECTRIC_SYSTEM, action = {device_commands.Button_7, device_commands.Button_7}, arg = {3007,3007}, arg_value = {-1,1}, arg_lim = {{-1,1},{-1,1}},updatable = true}
elements["JAMMERON"] 	 = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("Jammer ON/OFF"), device = devices.WEAPON_SYSTEM, action = {device_commands.Button_8, device_commands.Button_8}, arg = {3008,3008}, arg_value = {-1,1}, arg_lim = {{-1,1},{-1,1}},updatable = true}
elements["RADARILL"] 	 = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("RADAR ILL ON/OFF"), device = devices.WEAPON_SYSTEM, action = {device_commands.Button_9, device_commands.Button_9}, arg = {3009,3009}, arg_value = {-1,1}, arg_lim = {{-1,1},{-1,1}},updatable = true}
elements["CREWJOINTOPR"] = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("Second crew control"), device = devices.ELECTRIC_SYSTEM, action = {device_commands.Button_10, device_commands.Button_10}, arg = {3010,3010}, arg_value = {-1,1}, arg_lim = {{-1,1},{-1,1}},updatable = true}

elements["SPEED-BRAKE"] = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("SPEED BRAKE Extend/Retract"), device = devices.ELECTRIC_SYSTEM, action = {device_commands.Button_62, device_commands.Button_62}, arg = {3062,3062}, arg_value = {0,1}, arg_lim = {{0,1},{0,1}},updatable = true}

elements["CONTAIN-LEV"]   = default_animated_lever(_("CONTAIN Open/Close"), devices.ELECTRIC_SYSTEM, device_commands.Button_91, 3091, 1,{0,1})

elements["ALTIPRESSURE-KNOB"] = default_axis(_("Barometric Setting Knob"),devices.ELECTRIC_SYSTEM, device_commands.Button_32, 3032, 0.4, 0.6, true, true, true,{135,-45},{45,-45})		--OVEL

elements["ADI-LEVEL"]  = default_axis_limited(_("ADI LEVEL"), devices.ELECTRIC_SYSTEM, device_commands.Button_33, 3033, 1, 0.1, false, 0, {-1, 1})

elements["HMSBRT"]  = default_axis_limited(_("HMS Brightness"), devices.HMD, device_commands.Button_12, 3012, 1, 0.1, false, 0, {-1, 1})

--Air refueling
-- elements["FUELPROBEXTEND"] = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("Air Fuel PROB"),  device = devices.ELECTRIC_SYSTEM, action = {device_commands.Button_20, device_commands.Button_20}, arg = {3020,3020}, arg_value = {0,1}, arg_lim = {{0,1},{0,1}},updatable = true}
-- elements["FUELPROBLIGHT"]  = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("Air Refueling light"),  device = devices.ELECTRIC_SYSTEM, action = {device_commands.Button_21, device_commands.Button_21}, arg = {3021,3021}, arg_value = {0,1}, arg_lim = {{0,1},{0,1}},updatable = true}
elements["FUELPROBEXTEND"] = default_2_position_tumb(_("Refueling Probe Extend/Retract"),devices.ELECTRIC_SYSTEM, device_commands.Button_20, device_commands.Button_20,3020)
elements["FUELPROBLIGHT"]  = default_2_position_tumb(_("Air Refueling light"),devices.ELECTRIC_SYSTEM, device_commands.Button_21, device_commands.Button_21,3021)

-- elements["FUELDRAINCOVER"] = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("Fuel drain cover"),  device = devices.ELECTRIC_SYSTEM, action = {device_commands.Button_18, device_commands.Button_18}, arg = {3018,3018}, arg_value = {0,1}, arg_lim = {{0,1},{0,1}},updatable = true}
-- elements["FUELDRAIN"]  = default_button(_("Fuel drain"),devices.ELECTRIC_SYSTEM, device_commands.Button_19, 3019) 

elements["REFUEL-MODE-COV"]  = default_red_cover(_("FCS REFUEL MODE COVER"), devices.ELECTRIC_SYSTEM, device_commands.Button_69, 3069)
elements["REFUEL-MODE"] = default_3_position_tumb(_("FCS REFUEL MODE On/Off/AUTO"), devices.ELECTRIC_SYSTEM, device_commands.Button_70, 3070)

elements["FLAPS-MODE-COV"]  = default_red_cover(_("FLAPS MODE COVER"), devices.ELECTRIC_SYSTEM, device_commands.Button_71, 3071)
elements["FLAPS-MODE"] = default_2_position_tumb(_("FLAPS MODE On/Off/AUTO"), devices.ELECTRIC_SYSTEM, device_commands.Button_72, 3072)

--FOE
elements["COMM-NET"] = multiposition_switch_limited(_("COMM NET ID"), devices.ELECTRIC_SYSTEM, device_commands.Button_46, 3160, 3, 0.1, true, 0)
elements["TEAM-ID"] = multiposition_switch_limited(_("Team ID"), devices.ELECTRIC_SYSTEM, device_commands.Button_47, 3161, 4, 0.1, true, 0)
elements["LEAD-SW"] = multiposition_switch_limited(_("Wingman/Lead"), devices.ELECTRIC_SYSTEM, device_commands.Button_48, 3162, 3, 0.1, true, 0)

-- Counter Measures Dispensing System
CMDS_arg = 3523
elements["ECM1-MENU"] = default_button(_("Countermeasures Menu"),devices.CMDS , device_commands.Button_1, CMDS_arg)
elements["ECM1-MODE"] = multiposition_switch_limited(_("Countermeasures Dispense Mode"), devices.CMDS, device_commands.Button_2, CMDS_arg + 2, 6, 0.1, true, 0)
elements["ECM1-DISP"] = default_button(_("Countermeasures Dispense START"),devices.CMDS, device_commands.Button_3, CMDS_arg + 3)
elements["ECM1-STOP"] = default_button(_("Countermeasures Dispense STOP"),devices.CMDS , device_commands.Button_4, CMDS_arg + 4)
elements["ECM1-BRT"]  = default_button_2(_("Brightness UP/Down"),devices.CMDS, device_commands.Button_5, device_commands.Button_5, CMDS_arg + 5)
elements["ECM1-ACT"]  = default_button_2(_("Action Next/Prev")  ,devices.CMDS, device_commands.Button_7, device_commands.Button_7, CMDS_arg + 7)
elements["ECM1-S"]    = default_button_2(_("Program Next/Prev") ,devices.CMDS, device_commands.Button_9, device_commands.Button_9, CMDS_arg + 9)
----------------------
elements["RWR-VOL"]  = default_axis_limited(_("RWR Volume"), devices.RWR, device_commands.Button_1, 3153, 1, 0.1, false, 0, {0, 1})

-- UFCP
if FLANKER_Cfg.UFC_TYPE == "SM" then
	elements["UFC1COMSM"] = default_button(_("UFCPCOM"),devices.UFCP, device_commands.Button_1, 3173) 
	elements["UFC1IFFSM"] = default_button(_("UFCPIFF"),devices.UFCP, device_commands.Button_2, 3174) 
	elements["UFC1NAVSM"] = default_button(_("UFCPNAV"),devices.UFCP, device_commands.Button_3, 3175) 
	elements["UFC1AASM"]  = default_button(_("UFCPAA") ,devices.UFCP, device_commands.Button_4, 3176) 
	elements["UFC1AGSM"]  = default_button(_("UFCPAG") ,devices.UFCP, device_commands.Button_5, 3177) 
	elements["UFC1BRTSM"] = default_axis_limited(_("UFCP brightness Control"), devices.UFCP, device_commands.Button_7, 3179, 1, 0.1, false, 0, {0, 1})
	elements["UFC1HUDBRTSM"] = default_axis_limited(_("UFCP HUD brightness Control"), devices.UFCP, device_commands.Button_8, 3180, 1, 0.1, false, 0, {0, 1})
	-- elements["UFC1HUDSWPSM"] = {class = {class_type.TUMB,class_type.TUMB}, hint  = _("UFCP FC3 HUD On/off"),  device = devices.UFCP, action = {device_commands.Button_37, device_commands.Button_37}, arg = {3209,3209}, arg_value = {0,1}, arg_lim = {{0,1},{0,1}},updatable = true}
	elements["UFC1HUDSWPSM"] = default_3_position_tumb(_("UFCP FC3 HUD On/off"), devices.UFCP, device_commands.Button_37, 3209)

	--default_axis_limited(_("UFCP HUD brightness Control"), devices.UFCP, device_commands.Button_8, 3180, 1, 0.1, false, 0, {0, 1})
	-- elements["UFC1CMDSM"]  = default_button(_("UFCPCMD") ,devices.UFCP, device_commands.Button_6, 3178) 
	elements["UFC1EXITSM"]  = default_button(_("UFCPEXIT") ,devices.UFCP, device_commands.Button_9, 3181) 
	elements["UFCPMRKSM"]  = default_button(_("UFC MARK") ,devices.UFCP, device_commands.Button_38, 3210) 
	
	for bdigit=0, 9 do
	elements["UFCSMDIGIT"..tostring(bdigit)]  = default_button(_("UFCPDIGIT"..tostring(bdigit)) ,devices.UFCP, 3010 + bdigit, 3182 + bdigit)
	end
	
	elements["UFCPUPSM"]  = default_button(_("UFCPUP") ,devices.UFCP, device_commands.Button_20, 3192)
	elements["UFCPDOWNSM"]  = default_button(_("UFCPDOWN") ,devices.UFCP, device_commands.Button_21, 3193) 

	-- elements["UFCPCMDUPSM"]  = default_button(_("UFCPCMDUP") ,devices.UFCP, device_commands.Button_22, 3194) 
	-- elements["UFCPCMDDOWNSM"]  = default_button(_("UFCPCMDDOWN") ,devices.UFCP, device_commands.Button_23, 3195) 
	-- elements["UFCPCMDLEFTSM"]  = default_button(_("UFCPCMDLEFT") ,devices.UFCP, device_commands.Button_24, 3196) 
	-- elements["UFCPCMDRIGHTSM"]  = default_button(_("UFCPCMDRIGHT") ,devices.UFCP, device_commands.Button_25, 3197) 

	elements["UFCPENTSM"]  = default_button(_("UFCPENT") ,devices.UFCP, device_commands.Button_26, 3198) 
	elements["UFCPCLRSM"]  = default_button(_("UFCPCLR") ,devices.UFCP, device_commands.Button_27, 3199) 
	elements["UFCPLCCSM"]  = default_button(_("UFCPLCC") ,devices.UFCP, device_commands.Button_31, 3203) 
	-- elements["UFCPDCLTSM"] = default_button(_("UFCPDCLT"),devices.UFCP, device_commands.Button_32, 3204) 
	elements["UFCPMRKSM"]  = default_button(_("UFCPMRK") ,devices.UFCP, device_commands.Button_33, 3205) 
	elements["UFCSML1"]  = default_button(_("Line 1") ,devices.UFCP, device_commands.Button_34, 3206) 
	elements["UFCSML2"]  = default_button(_("Line 2") ,devices.UFCP, device_commands.Button_35, 3207) 
	elements["UFCSML3"]  = default_button(_("Line 3") ,devices.UFCP, device_commands.Button_36, 3208) 
else
	elements["UFC1COM"] = default_button(_("UFCPCOM"),devices.UFCP, device_commands.Button_1, 3173) 
	elements["UFC1IFF"] = default_button(_("UFCPIFF"),devices.UFCP, device_commands.Button_2, 3174) 
	elements["UFC1NAV"] = default_button(_("UFCPNAV"),devices.UFCP, device_commands.Button_3, 3175) 
	elements["UFC1AA"]  = default_button(_("UFCPAA") ,devices.UFCP, device_commands.Button_4, 3176) 
	elements["UFC1AG"]  = default_button(_("UFCPAG") ,devices.UFCP, device_commands.Button_5, 3177) 
	elements["UFC1BRT"] = default_axis_limited(_("UFCP brightness Control"), devices.UFCP, device_commands.Button_7, 3179, 1, 0.1, false, 0, {0, 1})
	elements["UFC1HUDBRT"] = default_axis_limited(_("UFCP HUD brightness Control"), devices.UFCP, device_commands.Button_8, 3180, 1, 0.1, false, 0, {0, 1})
	-- elements["UFC1CMD"]  = default_button(_("UFCPCMD") ,devices.UFCP, device_commands.Button_6, 3178) 
	elements["UFCPEXIT"]  = default_button(_("UFCPEXIT") ,devices.UFCP, device_commands.Button_9, 3181) 
	for bdigit=0, 9 do
	elements["UFC1DIGIT"..tostring(bdigit)]  = default_button(_("UFCPDIGIT"..tostring(bdigit)) ,devices.UFCP, 3010 + bdigit, 458 + bdigit)
	-- elements["UFC1DIGITSM"..tostring(bdigit)]  = default_button(_("UFCPDIGIT"..tostring(bdigit)) ,devices.UFCP, 3010 + bdigit, 3182 + bdigit)
	end
	elements["UFCPUP"]  = default_button(_("UFCPUP") ,devices.UFCP, device_commands.Button_20, 3192)
	elements["UFCPDOWN"]  = default_button(_("UFCPDOWN") ,devices.UFCP, device_commands.Button_21, 3193) 

	elements["UFCPCMDUP"]  = default_button(_("UFCPCMDUP") ,devices.UFCP, device_commands.Button_22, 3194) 
	elements["UFCPCMDDOWN"]  = default_button(_("UFCPCMDDOWN") ,devices.UFCP, device_commands.Button_23, 3195) 
	elements["UFCPCMDLEFT"]  = default_button(_("UFCPCMDLEFT") ,devices.UFCP, device_commands.Button_24, 3196) 
	elements["UFCPCMDRIGHT"]  = default_button(_("UFCPCMDRIGHT") ,devices.UFCP, device_commands.Button_25, 3197) 
	
	elements["UFCPENT"]  = default_button(_("UFC ENTER") ,devices.UFCP, device_commands.Button_26, 3198) 
	elements["UFCPCLR"]  = default_button(_("UFC CLEAR") ,devices.UFCP, device_commands.Button_27, 3199) 
	elements["UFCPMRK"]  = default_button(_("UFC MARK") ,devices.UFCP, device_commands.Button_33, 3205) 

	elements["UFCVVMODE"] = default_3_position_tumb(_("VV/FXD Mode"), devices.UFCP, device_commands.Button_29, 3200)

	-- elements["UFCPENT"]  = default_button(_("UFCPENT") ,devices.UFCP, device_commands.Button_26, 3198) 
	-- elements["UFCPCLR"]  = default_button(_("UFCPCLR") ,devices.UFCP, device_commands.Button_27, 3199) 
	elements["UFCPLCC"]  = default_button(_("UFCPLCC") ,devices.UFCP, device_commands.Button_31, 3203) 
	elements["UFCPDCLT"] = default_button(_("UFCPDCLT"),devices.UFCP, device_commands.Button_32, 3204) 
	-- elements["UFCPMRK"]  = default_button(_("UFCPMRK") ,devices.UFCP, device_commands.Button_33, 3205) 
end

for MFDIDINDEX=1,6 do
	mfd_cmd = MFDOffsets[MFDIDINDEX]
	MFD = "00"..MFDIDINDEX
	for btn=1, 21 do
		elements[string.format("MFD-%s-BTN-%03d", MFD, btn)] = default_button(_("MFD "..MFDIDINDEX.." BTN-"..btn), devices.MFD, mfd_cmd, mfd_cmd)
		mfd_cmd = mfd_cmd + 1
	end
	elements[string.format("MFD-%s-BTN-022", MFD)] = default_axis_limited(_("MFD "..MFDIDINDEX.." CTNL"), devices.MFD, mfd_cmd, (mfd_cmd ), 1, 0.1, false, 0, {0, 1})
	elements[string.format("MFD-%s-BTN-023", MFD)] = default_axis_limited(_("MFD "..MFDIDINDEX.." Cursor brightness Control"), devices.MFD, mfd_cmd + 1 , (mfd_cmd + 1), 1, 0.1, false, 0, {0, 1})
	elements[string.format("MFD-%s-BTN-024", MFD)] = default_axis_limited(_("MFD "..MFDIDINDEX.." Brightness Control"), devices.MFD,  mfd_cmd + 2, (mfd_cmd + 2), 1, 0.1, false, 0, {0, 1})
end

MFDIDINDEX = 7
mfd_cmd = MFDOffsets[MFDIDINDEX]
MFD = "00"..MFDIDINDEX
for btn=1, 21 do
	elements[string.format("MFD-%s-BTN-%03d", MFD, btn)] = default_button(_("MFD "..MFDIDINDEX.." BTN-"..btn), devices.MFD, mfd_cmd, mfd_cmd)
	mfd_cmd = mfd_cmd + 1
end
elements[string.format("MFD-%s-BTN-022", MFD)] = default_axis_limited(_("MFD "..MFDIDINDEX.." CTNL"), devices.MFD, mfd_cmd, (mfd_cmd ), 1, 0.1, false, 0, {0, 1})
elements[string.format("MFD-%s-BTN-023", MFD)] = default_axis_limited(_("MFD "..MFDIDINDEX.." Cursor brightness Control"), devices.MFD, mfd_cmd + 1 , (mfd_cmd + 1), 1, 0.1, false, 0, {0, 1})
elements[string.format("MFD-%s-BTN-024", MFD)] = default_axis_limited(_("MFD "..MFDIDINDEX.." Brightness Control"), devices.MFD,  mfd_cmd + 2, (mfd_cmd + 2), 1, 0.1, false, 0, {0, 1})
elements[string.format("MFD-%s-BTN-025", MFD)] = default_button(_("MFD "..MFDIDINDEX.." BTN-25"), devices.MFD, mfd_cmd + 3, mfd_cmd + 3)
elements[string.format("MFD-%s-BTN-026", MFD)] = default_button(_("MFD "..MFDIDINDEX.." BTN-26"), devices.MFD, mfd_cmd + 4, mfd_cmd + 4)

--PS51
mfd_cmd = 3431
for btn=1, 9 do
elements["PS51-OP-00"..tostring(btn)] = default_button(_("PS51-OP-"..tostring(btn)),devices.PS5, 3000 + btn, mfd_cmd)
mfd_cmd = mfd_cmd + 1
end
btn = 10
elements["PS51-OP-0"..tostring(btn)] = default_button(_("PS51-OP-"..tostring(btn)),devices.PS5, 3000 + btn, mfd_cmd)

mfd_cmd = 3451
for btn=1, 9 do
elements["PS51-D00"..tostring(btn)] = default_button(_("PS51-"..tostring(btn)),devices.PS5, 3020 + btn, mfd_cmd)
mfd_cmd = mfd_cmd + 1
end

btn = 10
elements["PS51-D0"..tostring(btn)] = default_button(_("PS51-"..tostring(btn)),devices.PS5, 3020 + btn, mfd_cmd)

elements["PS51-LCC"] = default_button(_("PS5 LCC"), devices.PS5, 3011, 3011 + 430)
elements["PS51-MRK"] = default_button(_("PS5 MRK"), devices.PS5, 3012, 3012 + 430)
elements["PS51-NAV"] = default_button(_("PS5 NAV MODE"), devices.PS5, 3013, 3013 + 430)
elements["PS51-AA"]  = default_button(_("PS5 A/A MODE") , devices.PS5, 3014, 3014 + 430)
elements["PS51-AG"]  = default_button(_("PS5 A/G MODE") , devices.PS5, 3015, 3015 + 430)
elements["PS51-GRA"] = default_button(_("PS5 GRA MODE") , devices.PS5, 3016, 3016 + 430)

elements["PS51-SET"] = default_button(_("PS5 SET") , devices.PS5, 3017, 3017 + 430)
elements["PS51-EXT"] = default_button(_("PS5 Exit") , devices.PS5, 3018, 3018 + 430)
elements["PS51-BRT-UP"] = default_button(_("PS5 1 brightness UP"), devices.PS5, 3019, 3019 + 430)
elements["PS51-BRT-DN"] = default_button(_("PS5 1 brightness DOwn"), devices.PS5, 3020, 3020 + 430)
elements["PS51-ENT"]  = default_button(_("PS5 Enter"), devices.PS5, 3031, 3031 + 430)
elements["PS51-CLR"]  = default_button(_("PS5 Clear"), devices.PS5, 3032, 3032 + 430)
elements["PS51-BACK"] = default_button(_("PS5 BACK"), devices.PS5, 3033, 3033 + 430)

for n = 1, 25 do
	local id = string.format("%03d", n)
	elements["MFD-001-BTN-"..id] = default_button(_("MFD1 button "..n), devices.SU34AV, 3100 + n, 1000 + n)
	elements["MFD-002-BTN-"..id] = default_button(_("MFD2 button "..n), devices.SU34AV, 3200 + n, 2000 + n)
end

-- Side-console panels and the bezel keys of the three right displays. Set up exactly like the pilot's display keys
-- above (no use_OBB, commands in the 3xxx range): keys defined in another way were not clickable in DCS.
dofile(LockOn_Options.script_path.."Su34/Pult/felder.lua")
for side, base in pairs(SU34_PULT_CMD) do
	for n = 1, 24 do
		local hint = SU34_PULT_PAGES[n] and (SU34_PULT_PAGES[n][1].." - "..SU34_PULT_PAGES[n][2]) or SU34_PULT_BOTTOM[n]
		elements[string.format("SU34-PULT%s-K%02d", side, n)] = default_button(_(hint), devices.SU34AV, base + n, SU34_PULT_ARG[side] + n)
	end
end
for disp, base in pairs(SU34_MFD_KEYS) do
	for n = 1, 25 do
		elements[string.format("SU34-MFD%d-BTN-%03d", disp, n)] = default_button(_("MFD"..(disp + 1).." button "..n), devices.SU34AV, base + n, 900 + 100 * disp + n)
	end
end
