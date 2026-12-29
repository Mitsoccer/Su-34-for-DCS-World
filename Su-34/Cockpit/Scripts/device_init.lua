local terrain_data = get_terrain_related_data("TAD_vfs_archives")
if terrain_data then
	mount_vfs_path_to_mount_point("/textures/tad/", terrain_data)
end

dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."materials.lua")
dofile(LockOn_Options.script_path.."CMDS/stores_config.lua")

local IS_SU34 = (aircraft == "Su-30MKM")
if IS_SU34 then
	mount_vfs_texture_archives("Bazar/Textures/AvionicsCommon")
end

local gettext = require("i_18n")
_ = gettext.translate

attributes = {
	"avNightVisionGoggles",
}

if FLANKER_Cfg.is_FC3 == true then
	attributes = {
		"support_for_cws",
		"avNightVisionGoggles" 
	}
end

CWS_enabled = true
 
-- show_param_handles_list()
layoutGeometry = {}

-- set panel
MainPanel = {"ccMainPanel", LockOn_Options.script_path.."mainpanel_init.lua",{},}

creators   = {}

-- CWS
if CWS_enabled == true then
	creators[devices.CWS] = {"avCWS"}
end

creators[devices.ELECTRIC_SYSTEM] = {"avSimpleElectricSystem",LockOn_Options.script_path.."Systems/ElectricSystem_efm.lua"}
creators[devices.ENGINE_SYSTEM] = {"avLuaDevice",LockOn_Options.script_path.."Systems/Engine_efm.lua"}
creators[devices.FCS_SYSTEM] = {"avLuaDevice",LockOn_Options.script_path.."Systems/FCS_efm.lua"}

if FLANKER_Cfg.is_CRDR == true then
	creators[devices.N011M] = {"avSimpleRadar" ,LockOn_Options.script_path.."RADAR/N-011M.lua", {devices.ELECTRIC_SYSTEM} }
	creators[devices.FCR]   = {"avLuaDevice" ,LockOn_Options.script_path.."RADAR/Radar_init.lua"}
	creators[devices.WEAPON_SYSTEM] = {"avSimpleWeaponSystem" ,LockOn_Options.script_path.."Systems/WeaponSystem_efm.lua"}	
else
	if FLANKER_Cfg.is_FC3 == true then
		creators[devices.WEAPON_SYSTEM] = {"avLuaDevice",LockOn_Options.script_path.."Systems/WeaponSystem.lua"}
	else
		creators[devices.WEAPON_SYSTEM] = {"avSimpleWeaponSystem" ,LockOn_Options.script_path.."Systems/WeaponSystem_efm.lua"}	
	end
end

if FLANKER_Cfg.is_FC3 == false then 
	creators[devices.INTERCOM] = {"avIntercom" ,LockOn_Options.script_path.."Radios/Intercom.lua" , {devices.UHF1_RADIO, devices.ELECTRIC_SYSTEM} }
	creators[devices.UHF1_RADIO] = {"avUHF_ARC_164" ,LockOn_Options.script_path.."Radios/uhf1_radio.lua", {devices.INTERCOM, devices.ELECTRIC_SYSTEM} }
	creators[devices.UHF2_RADIO] = {"avUHF_ARC_164" ,LockOn_Options.script_path.."Radios/uhf2_radio.lua", {devices.INTERCOM, devices.ELECTRIC_SYSTEM} }
end

creators[devices.RADIO1] = {"avLuaDevice", LockOn_Options.script_path.."RADIOS/Device/init.lua"}
creators[devices.RADIO2] = {"avLuaDevice", LockOn_Options.script_path.."RADIOS/Device/init.lua"}

creators[devices.RWR]  = {"avSimpleRWR" ,LockOn_Options.script_path.."RWR/RWR_init.lua"}
creators[devices.CMDS] = {"avLuaDevice", LockOn_Options.script_path.."Su34/Device/su34_cmds_device.lua"}
creators[devices.PS5]  = {"avLuaDevice", LockOn_Options.script_path.."PS5/Device/init.lua"}
creators[devices.HMCS] = {"avLuaDevice", LockOn_Options.script_path.."HMD/Device/init.lua"}

creators[devices.UFCP] = {"avLuaDevice", LockOn_Options.script_path.."UFCP/Device/init_ufcp.lua"}
creators[devices.AFCS] = {"avLuaDevice", LockOn_Options.script_path.."AFCS/init_afcs.lua"}
creators[devices.MFD]  = {"avLuaDevice", LockOn_Options.script_path.."MFD/Device/MFD_init.lua"}

creators[devices.HELMET] = {"avNightVisionGogglesV2", LockOn_Options.script_path.."HELMET/HELMET.lua", {}, LockOn_Options.script_path.."HELMET/HELMET_commands.lua"}
creators[devices.SURA] = {"avLuaDevice" , LockOn_Options.script_path.."HELMET/device/init.lua"}  -- SUNGLASS

creators[devices.AVIONICS] = {"avLuaDevice" ,LockOn_Options.script_path.."Systems/Avionics.lua"}

creators[devices.MACROS] = {"avLuaDevice", LockOn_Options.script_path.."Macro_handler.lua"}

if IS_SU34 then
	creators[devices.SU34AV] = {"avLuaDevice", LockOn_Options.script_path.."Su34/Device/su34_avionics.lua"}
end

if IS_SU34 and FLANKER_Cfg.multirole == true then
	creators[devices.SU34_MODE_BRIDGE] = {"avLuaDevice", LockOn_Options.script_path.."Su34/Device/su34_mode_bridge.lua"}
end


indicators = {}
									
-- HUD
if IS_SU34 and SU34_SU30_HUD then
	-- eigenes HUD, Anker im Cockpit-Modell (PATCH_COCKPIT.bat)
	indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."HUD/Indicator_su34/init.lua", nil, {{"SU34-HUD-CENTER","SU34-HUD-DOWN","SU34-HUD-RIGHT"}} }
elseif IS_SU34 then
	-- DCS zeichnet das HUD selbst
elseif FLANKER_Cfg.UFC_TYPE == "SM" then
	indicators[#indicators + 1] = 	{
									"ccIndicator",
									LockOn_Options.script_path.."HUD/Indicator_sm/hud_init.lua",
									devices.HUD,
									{ {}, { sz_l = 0,sx_l = -0.22, sy_l =   -0.14  }, } -- -0.4
								}
	indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."UFCP/Indicator/init_sm.lua" , devices.UFCP,{{"UFCP-SM-CENTER","UFCP-SM-DOWN","UFCP-SM-RIGHT"}} }
else
	indicators[#indicators + 1] = 	{
									"ccIndicator",
									LockOn_Options.script_path.."HUD/Indicator_mk/hud_init.lua",
									devices.HUD,
									{ {}, { sz_l = 0,sx_l = -0.22, sy_l =   -0.14  }, } -- -0.4
								}

	indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."UFCP/Indicator/init_mk.lua" , devices.UFCP,{{"UFCP-CENTER","UFCP-DOWN","UFCP-RIGHT"}} }
end							  									

-- if FLANKER_Cfg.is_FC3 == false then 
	-- indicators[#indicators + 1] = {"ccControlsIndicatorBase", LockOn_Options.script_path.."ControlsIndicator/ControlsIndicator.lua", nil}
-- end
 
-- indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."CrewIndicator/crew_indicator_init.lua" , nil, nil }

-- SUNGLASS + HMD
if not IS_SU34 then
-- SUNGLASS
indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."HELMET/init.lua" , nil, nil }

--HMD
indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."HMD/Indicator/HMD_init.lua" , nil, nil }
end

-- Bedienpulte auf den Seitenkonsolen (Anker aus PATCH_COCKPIT.bat)
if IS_SU34 then
	indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."Su34/Pult/init_l.lua", nil, {{"SU34-PULTL-CENTER","SU34-PULTL-DOWN","SU34-PULTL-RIGHT"}} }
	indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."Su34/Pult/init_r.lua", nil, {{"SU34-PULTR-CENTER","SU34-PULTR-DOWN","SU34-PULTR-RIGHT"}} }
end

-- MFD
if IS_SU34 then
	indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."MFD/Indicator/MFD_init.lua", devices.MFD,{{"MFD-001-CENTER","MFD-001-DOWN","MFD-001-RIGHT"}} }
	indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."MFD/Indicator/MFD_init.lua", devices.MFD,{{"MFD-002-CENTER","MFD-002-DOWN","MFD-002-RIGHT"}} }
	indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."MFD/Indicator/MFD_init.lua", devices.MFD,{{"MFD-003-CENTER","MFD-003-DOWN","MFD-003-RIGHT"}} }
	indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."MFD/Indicator/MFD_init.lua", devices.MFD,{{"MFD-004-CENTER","MFD-004-DOWN","MFD-004-RIGHT"}} }
	indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."MFD/Indicator/MFD_init.lua", devices.MFD,{{"MFD-PLASHKA-CENTER","MFD-PLASHKA-DOWN","MFD-PLASHKA-RIGHT"}} }
else
	indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."MFD/Indicator/MFD_init.lua", devices.MFD,{{"MFD-CENTER-001","MFD-DOWN-001","MFD-RIGHT-001"}} }
	indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."MFD/Indicator/MFD_init.lua", devices.MFD,{{"MFD-CENTER-002","MFD-DOWN-002","MFD-RIGHT-002"}} }			
	indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."MFD/Indicator/MFD_init.lua", devices.MFD,{{"MFD-CENTER-003","MFD-DOWN-003","MFD-RIGHT-003"}} }
	indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."MFD/Indicator/MFD_init.lua", devices.MFD,{{"MFD-CENTER-004","MFD-DOWN-004","MFD-RIGHT-004"}} }
	indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."MFD/Indicator/MFD_init.lua", devices.MFD,{{"MFD-CENTER-005","MFD-DOWN-005","MFD-RIGHT-005"}} }
	indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."MFD/Indicator/MFD_init.lua", devices.MFD,{{"MFD-CENTER-006","MFD-DOWN-006","MFD-RIGHT-006"}} }
	indicators[#indicators + 1] = {"ccIndicator", LockOn_Options.script_path.."MFD/Indicator/MFD_init.lua", devices.MFD,{{"MFD-CENTER-007","MFD-DOWN-007","MFD-RIGHT-007"}} }
end

if not IS_SU34 then
indicators[#indicators + 1] = { "ccIndicator", LockOn_Options.script_path.."CMDS/Indicator/init.lua", --init script
  nil,--id of parent device
  {	
	{"ECM-CENTER-001","ECM-DOWN-001","ECM-RIGHT-001"}, -- initial geometry anchor , triple of connector names 
	{sx_l =  0,  -- center position correction in meters (forward , backward)
	 sy_l =  0,  -- center position correction in meters (up , down)
	 sz_l =  0,  -- center position correction in meters (left , right)
	 sh   =  0,  -- half height correction 
	 sw   =  0,  -- half width correction 
	 rz_l =  0,  -- rotation corrections  
	 rx_l =  0,
	 ry_l =  0}
  }
} -- CMDS

indicators[#indicators + 1] = { "ccIndicator", LockOn_Options.script_path.."PS5/Indicator/init.lua", --init script
  nil,--id of parent device
  {	
	{"PS5-CENTER-001","PS5-DOWN-001","PS5-RIGHT-001"}, -- initial geometry anchor , triple of connector names 
	{sx_l =  0.0005,  -- center position correction in meters (forward , backward)
	 sy_l = -0.01,  -- center position correction in meters (up , down)
	 sz_l =  0,  -- center position correction in meters (left , right)
	 sh   =  0,  -- half height correction 
	 sw   =  0,  -- half width correction 
	 rz_l =  -0.5,  -- rotation corrections  
	 rx_l =  0,
	 ry_l =  0.1}
  }
} -- PS51

indicators[#indicators + 1] = { "ccIndicator", LockOn_Options.script_path.."RADIOS/Indicator/init.lua", --init script
  nil,--id of parent device
  {	
	{"RADIO-CENTER-001","RADIO-DOWN-001","RADIO-RIGHT-001"}, -- initial geometry anchor , triple of connector names 
	{sx_l =  0,  -- center position correction in meters (forward , backward)
	 sy_l =  0,  -- center position correction in meters (up , down)
	 sz_l =  0,  -- center position correction in meters (left , right)
	 sh   =  0,  -- half height correction 
	 sw   =  0,  -- half width correction 
	 rz_l =  0,  -- rotation corrections  
	 rx_l =  0,
	 ry_l =  0}
  }
} -- RADIO1
end

---------------------------------------------
dofile(LockOn_Options.common_script_path.."KNEEBOARD/declare_kneeboard_device.lua")
dofile(LockOn_Options.common_script_path.."PADLOCK/PADLOCK_declare.lua")
