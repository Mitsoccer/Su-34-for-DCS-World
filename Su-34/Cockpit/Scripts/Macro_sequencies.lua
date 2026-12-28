dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."command_defs.lua")

local current_time=0.0
std_message = 10.0
std_dt = 0.5
local stop_current_time=0.0

function add_time(timeout)
	current_time = current_time + timeout
	return current_time
end

function add_stop_time(timeout)
	stop_current_time = stop_current_time + timeout
	return stop_current_time
end

start_sequence_full = {
{time = 0.0,message = _("AUTOSTART SEQUENCE IS RUNNING"),message_timeout = std_message},
-- Power Connector
-- {time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_132,value = 1.0,message = _("External Power SWITCH - ON"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_127,value = 1.0,message = _("BATTERY 1 SWITCH - ON"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_128,value = 1.0,message = _("BATTERY 2 SWITCH - ON"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_125,value = 1.0,message = _("INVERTER 1 SWITCH - ON"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_126,value = 1.0,message = _("INVERTER 2 SWITCH - ON"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_123,value = 1.0,message = _("GENERATOR 1 SWITCH - ON"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_124,value = 1.0,message = _("GENERATOR 2 SWITCH - ON"),message_timeout = std_message},
-- Junction BOX
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_73,value = 1.0,message = _("SW-POWER-I-1 ON"),message_timeout = std_message},
-- {time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_74,value = 1.0,message = _("SW-POWER-I-2 ON"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_75,value = 1.0,message = _("SW-POWER-II-1 ON"),message_timeout = std_message},
-- {time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_76,value = 1.0,message = _("SW-POWER-II-2 ON"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_77,value = 1.0,message = _("SW-AVIONIC-I-1 ON"),message_timeout = std_message},
-- {time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_78,value = 1.0,message = _("SW-AVIONIC-II-1 ON"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_79,value = 1.0,message = _("SW-AVIONIC-I-2 ON"),message_timeout = std_message},
-- {time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_80,value = 1.0,message = _("SW-AVIONIC-II-2 ON"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_81,value = 1.0,message = _("SW-SPECIAL-I-1 ON"),message_timeout = std_message},
-- {time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_82,value = 1.0,message = _("SW-SPECIAL-II-1 ON"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_83,value = 1.0,message = _("SW-SPECIAL-I-2 ON"),message_timeout = std_message},
-- {time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_84,value = 1.0,message = _("SW-SPECIAL-II-2 ON"),message_timeout = std_message},

-- Start Engings
{time = add_time(std_dt),device = devices.ENGINE_SYSTEM,action = device_commands.Button_122,value = 1.0,message = _("Starting Engine 1"),message_timeout = 50.0},
{time = add_time(std_dt+20),device = 1,action = 4007,value = 1,message = _("Throttle 1 IDLE detent"),message_timeout = std_message},
{time = add_time(std_dt+22),device = devices.ENGINE_SYSTEM,action = device_commands.Button_121,value = 0.0,message = _("Engine 1 Started"),message_timeout = std_message},
-- Avionic Power ON
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_112,value = 1.0,message = _("HF VFH2 Power ON/OFF"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_111,value = 1.0,message = _("VFH1 Power ON/OFF"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_110,value = 1.0,message = _("INT COM Power ON/OFF"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_109,value = 1.0,message = _("RDR IFF Power ON/OFF"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_108,value = 1.0,message = _("IFF Power ON/OFF"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_107,value = 1.0,message = _("HMS Power ON/OFF"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_106,value = 1.0,message = _("RIF Power ON/OFF"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_105,value = 1.0,message = _("OLS Power ON/OFF") ,message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_102,value = 1.0,message = _("MFWS Power ON"),message_timeout = std_message},
 
-- UFCP On
{time = add_time(std_dt),device = devices.UFCP,action = device_commands.Button_7 ,value = 1.0,message = _("UFCP Brightness UP"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.UFCP,action = device_commands.Button_8 ,value = 1.0,message = _("HUD Brightness UP"),message_timeout = std_message},
 
{time = add_time(std_dt),device = devices.ENGINE_SYSTEM,action = device_commands.Button_121,value = 1.0,message = _("Starting Engine 2"),message_timeout = 50.0},
{time = add_time(std_dt+20),device = 1,action = 4006,value = 1,message = _("Throttle 2 IDLE detent"),message_timeout = std_message},
{time = add_time(std_dt+22),device = devices.ENGINE_SYSTEM,action = device_commands.Button_122,value = 0.0,message = _("Engine 2 Started"),message_timeout = std_message},

-- RWR Power On
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_103,value = 1.0,message = _("RWR Power ON/OFF") ,message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_109,value = 1.0,message = _("RDR IFF Power ON/OFF") ,message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_108,value = 1.0,message = _("IFF Power ON/OFF"),message_timeout = std_message},

{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_119,value = 1.0,message = _("Navigation light set"),message_timeout = std_message},

{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_41,value = 1.0,message = _("Nose Wheel Steering ON"),message_timeout = std_message},
{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action = device_commands.Button_7,value = -1.0,message = _("Nose Wheel Light ON"),message_timeout = std_message},

{time = add_time(std_dt),device = devices.ELECTRIC_SYSTEM,action =   device_commands.Button_1, value = 1.0,message = _("MASTER Warning Reset"),message_timeout = std_message},
 
{time = add_time(std_dt+5),message = _("AUTOSTART COMPLETE"), message_timeout = 5.0},
}

stop_sequence_full = {
-- {time = 0.0,message = _("STOP SEQUENCE IS RUNNING"),message_timeout = std_message},

-- {time = add_stop_time(std_dt),message = _("AUTOSTOP COMPLETE"),message_timeout = 20.0},
}

