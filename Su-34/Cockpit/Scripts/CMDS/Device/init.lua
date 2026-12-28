dofile(LockOn_Options.script_path.."Su34/su34_carg_guard.lua")
dofile(LockOn_Options.script_path.."locale.lua")
dofile(LockOn_Options.script_path.."CMDS/stores_config.lua")
dofile(LockOn_Options.script_path.."command_defs.lua")
dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."systems/functions.lua")

SU30CMDS_ID = get_param_handle("SU30CMDSID")
SU30CMDSID = SU30CMDS_ID:get()
SU30CMDSID = 1
 
debug_mode = false

local CMDSDEV = GetSelf()  -- gives you a handle for calling built-in handler functions

local update_time_step = 0.2
make_default_activity(update_time_step)

local CMDS1POWER_STATE  = get_param_handle("ECM1POWER_STATE")

local CHAFRUN = get_param_handle("CHAFRUN")
local FLARRUN = get_param_handle("FLARRUN")

local MASTERARM = get_param_handle("MASTERARM")
local CMDS_BRT  = get_param_handle("CMDS"..SU30CMDSID.."BRT")
local CMDSMENU_MODE  = get_param_handle("CMDSMENU"..SU30CMDSID.."MODE")
CMDSMENU_MODE:set(0)
CHAFRUN:set(0)
FLARRUN:set(0)

local CMDSLINE1 = get_param_handle("CMDS"..SU30CMDSID.."LINE1")
local CMDSLINE2 = get_param_handle("CMDS"..SU30CMDSID.."LINE2")
local CMDSLINE3 = get_param_handle("CMDS"..SU30CMDSID.."LINE3")
local CMDSLINE4 = get_param_handle("CMDS"..SU30CMDSID.."LINE4")

-- countermeasure state
local chaff_count = 0
local flare_count = 0
local ChaffQTE = 0
local FlareQTE = 0
local cm_banksel = 0
local cm_auto = false
local cm_enabled = false
local CMDS_status = false
local flare_pos = 0
local chaff_pos = 0

local FLAR_COUNT  = get_param_handle("FLAR-COUNT") 
local CHAFF_COUNT = get_param_handle("CHAFF-COUNT") 
local CMDS_PROG    = get_param_handle("CMDS"..SU30CMDSID.."PROG") 
local CMDS_MODE   = get_param_handle("CMDS"..SU30CMDSID.."MODE") 
local MFD3AXE     = get_param_handle("MFD3AXE") 

local cmds_blink1 = get_param_handle('cmds_blink_line1')
local cmds_blink2 = get_param_handle('cmds_blink_line2')
local cmds_blink3 = get_param_handle('cmds_blink_line3')
local cmds_blink4 = get_param_handle('cmds_blink_line4')
local cmds_blinkt = get_param_handle('cmds_blinkt')

cmds_blink1:set(1)
cmds_blink2:set(1)
cmds_blink3:set(1)
cmds_blink4:set(1)
chaff_blink_counter = 0

function chaff_blink_func(line)
	local n = 0.33/update_time_step -- ze wzoru na okres
	chaff_blink_counter = chaff_blink_counter + 1
	cmds_blinkt:set(chaff_blink_counter)
		if chaff_blink_counter >= n then
			if  line == 1 then
				cmds_blink1:set(1-cmds_blink1:get())
			elseif  line == 2 then
				cmds_blink2:set(1-cmds_blink2:get())
			elseif  line == 3 then
				cmds_blink3:set(1-cmds_blink3:get())
			elseif  line == 4 then
				cmds_blink4:set(1-cmds_blink4:get())
			end			
			chaff_blink_counter = 0
		end
end
	
-- Commands
command_offset = 3523
local CMDS_menu 		    = command_offset + 1
local CMDS_mode 		    = command_offset + 2
local CMDS_start_dispens = command_offset + 3
local CMDS_stop_dispens  = command_offset + 4
local CMDS_brt_up 		= command_offset + 5
local CMDS_act_up  		= command_offset + 7
local CMDS_program_next  = command_offset + 9
local CMDS_program_prev  = command_offset + 10

cmd_CMDS_start_dispens = 0
cmd_CMDS_stop_dispens = 0
cmd_CMDS = 0

CMDSDEV:listen_command(device_CMDS.ECMStart)
CMDSDEV:listen_command(device_CMDS.ECMStOP)
CMDSDEV:listen_command(device_CMDS.ECMNextProgram)
CMDSDEV:listen_command(device_CMDS.ECMPrevProgram)
 
local cmd_CMDS_start_val = 0
local cmd_CMDS_seq  = 1
local cmd_CMDS_qty  = 1
local CMDS_mode_val = 0
local keypressed_cmd = 0

local cmd_CMDS_rept = 0
local cmd_CMDS_reot_iter = 0

function post_initialize()
	su30Chaff 	   = get_aircraft_property("su30Chaff")
	su30Flare 	   = get_aircraft_property("su30Flare")
	ChaffQTE = 96
	FlareQTE = 96
	
	if su30Chaff ~= nil then
		ChaffQTE = su30Chaff
	end
	if su30Flare ~= nil then
		FlareQTE = su30Flare
	end
	
	if FLANKER_Cfg.is_FC3 == false then
		WeaponSystem = GetDevice(devices.WEAPON_SYSTEM)  
		if WeaponSystem ~= nil then
			ChaffQTE = WeaponSystem:get_chaff_count()  
			FlareQTE = WeaponSystem:get_flare_count()  
		end
	end
	
	flare_count = 0
	CMDS_status = false
	smoke_state = false
    smoke_equipped = false
	pickle = false
	FLAR_COUNT:set(ChaffQTE)
	CHAFF_COUNT:set(FlareQTE)
	prog = 1
	CMDS_PROG:set(prog)
	CMDS_MODE:set(0.15)
	CMDS_BRT:set(1)
	
	local birth = LockOn_Options.init_conditions.birth_place
    if birth=="GROUND_HOT" or birth=="AIR_HOT" then	
		CMDSDEV:performClickableAction(device_commands.Button_2, 0.20, false)
	end
end

function SetLine(NBline,value)
	if NBline == 1 then
		CMDSLINE1:set(value)
	elseif NBline == 2 then
		CMDSLINE2:set(value)
	elseif NBline == 3 then
		CMDSLINE3:set(value)
	elseif NBline == 4 then
		CMDSLINE4:set(value)
	end
end
function ClearLine()
	CMDSLINE1:set(" ")
	CMDSLINE2:set(" ")
	CMDSLINE3:set(" ")
	CMDSLINE4:set(" ")
end

function SetCMDSValue(prog,cmd_CMDS_seq,section, value)
	CMDS_program[prog][cmd_CMDS_seq][section] = value
end

function GetCMDSValue(prog,cmd_CMDS_seq,section)
	return CMDS_program[prog][cmd_CMDS_seq][section]
end


function SetCommand(command,value)
  
 if track_is_reading() then
        return
end
	local cmd_offset = 523
	msgDebug("Cmd :"..tostring(command + cmd_offset))
	if CMDS1POWER_STATE:get() then	
		if  command + cmd_offset == CMDS_menu then
			msgDebug("CMDS_menu")
			if value == 1 then
				CMDSMENU_MODE:set(1 - CMDSMENU_MODE:get())
			end
		elseif  command + cmd_offset == CMDS_start_dispens then
			msgDebug("CMDS_start_dispens")
			if value	== 1 then
				if CMDSMENU_MODE:get() == 0 then 
					if CMDS_mode_val > 0.15 then
						cmd_CMDS_start_dispens = 1
						cmd_CMDS_rept = 0
						cmd_CMDS_seq  = 1
						cmd_CMDS_qty  = 1
						cmd_CMDS_start_val = CMDS_program[prog][cmd_CMDS_seq].interval
					end
				end
			end
		elseif  command == 5555 then
			if value == 1 and cmd_CMDS_start_dispens == 0 then
				if CMDS_MODE:get() == 3 then
					cmd_CMDS_start_dispens = 1
					cmd_CMDS_start_val = 0
					cmd_CMDS_rept = 0
					cmd_CMDS_seq  = 1
					cmd_CMDS_qty  = 1
				end
			end	
		elseif  command == 5556 then
			if value == 1 and cmd_CMDS_start_dispens == 0 then
				if CMDS_MODE:get() == 4 then
					cmd_CMDS_start_dispens = 1
					cmd_CMDS_start_val = 0
					cmd_CMDS_rept = 0
					cmd_CMDS_seq  = 1
					cmd_CMDS_qty  = 1
				end
			end	
		elseif  command + cmd_offset == CMDS_stop_dispens then
				msgDebug("CMDS_stop_dispens")
			if value	== 1 then
				if CMDSMENU_MODE:get() == 0 then 
					cmd_CMDS_start_dispens = 0
					cmd_CMDS = 1
					CHAFRUN:set(0)	
					FLARRUN:set(0)	
					cmds_blink1:set(1)
					cmds_blink2:set(1)
					cmds_blink3:set(1)
					cmds_blink4:set(1)						
				end
			end
		elseif  command + cmd_offset == CMDS_program_next then
			msgDebug("CMDS_program_next="..command.." value="..value)
			if FLARRUN:get() == 0 and CHAFRUN:get() == 0 then
				if value == -1 then 
					if CMDSMENU_MODE:get() == 0 then 
						cm_CMDS_start_dispens = 1
						prog = prog + 1
						if prog > CMDS_prod_count then
							prog = 1
						end	
						CMDS_PROG:set(prog)
					end	
				elseif value == 1 then	
					if CMDSMENU_MODE:get() == 0 then 
						cm_CMDS_start_dispens = 1
						prog = prog - 1
						if prog == 0 then
							prog = CMDS_prod_count
						end	
						CMDS_PROG:set(prog)
					end	
				end	
			end	
		elseif  command + cmd_offset == CMDS_brt_up    then
			if CMDSMENU_MODE:get() == 0 then 
				if value == -1 and  CMDS_BRT:get() < 1 then 
						brt = CMDS_BRT:get() + 0.1
						CMDS_BRT:set(brt)
				elseif  value == 1 and  CMDS_BRT:get() > 0  then
						brt = CMDS_BRT:get() - 0.1
						CMDS_BRT:set(brt)
				end		
			end		
	end
	--************************
	if  command + cmd_offset == CMDS_mode then
			CMDS_mode_val = value
			cmd_CMDS_start_dispens = 0
			cmd_CMDS = 1
			CHAFRUN:set(0)	
			FLARRUN:set(0)	
			cmds_blink1:set(1)
			cmds_blink2:set(1)
			cmds_blink3:set(1)
			cmds_blink4:set(1)					
		end
	end
	
	if command == device_CMDS.ECMStart then
		local tmp_value = value
		if get_carg_val(3526) == 1 then
			tmp_value = 0
		else
			tmp_value = 1
		end	
		CMDSDEV:performClickableAction(3003,  tmp_value, true)
	elseif command == device_CMDS.ECMStOP then
		if get_carg_val(3527) == 1 then
			tmp_value = 0
		else
			tmp_value = 1
		end	
		CMDSDEV:performClickableAction(3004,  tmp_value, true)
	elseif command == device_CMDS.ECMNextProgram then
		if get_carg_val(3523+9) == -1 then
			tmp_value = 0
		else
			tmp_value = -1
		end	
		CMDSDEV:performClickableAction(3009,  tmp_value, true)
	elseif command == device_CMDS.ECMPrevProgram then
		if get_carg_val(3523+9) == 1 then
			tmp_value = 0
		else
			tmp_value = 1
		end	
		CMDSDEV:performClickableAction(3009,  tmp_value, true)
	end
		
end

CMDS_program_rept = 1
function contremeuse_process()
	if cmd_CMDS_start_dispens == 1   then 
		prog = CMDS_PROG:get()
		if cmd_CMDS_rept > CMDS_program_rept then
			cmd_CMDS_rept = 0
			cmd_CMDS_start_dispens = 0
		else
			if cmd_CMDS_seq <= CMDS_program[prog].seq then
				if cmd_CMDS_qty <= CMDS_program[prog][cmd_CMDS_seq].qty then
					if cmd_CMDS_start_val >= CMDS_program[prog][cmd_CMDS_seq].interval then
						if CMDS_program[prog][cmd_CMDS_seq].etype == 'F' and FLAR_COUNT:get() > 0 then
						FLARRUN:set(1)
						CHAFRUN:set(0)
							if FLANKER_Cfg.is_FC3 == false then
								WeaponSystem:drop_flare(1, flare_pos)
								FLAR_COUNT:set(WeaponSystem:get_flare_count())
							else
								dispatch_action(nil, 357)
								FLAR_COUNT:set(FLAR_COUNT:get() - 2)
							end
						elseif CMDS_program[prog][cmd_CMDS_seq].etype == 'C' and CHAFF_COUNT:get() > 0 then
							CHAFRUN:set(1)
							FLARRUN:set(0)
							if FLANKER_Cfg.is_FC3 == false then
								WeaponSystem:drop_chaff(1, chaff_pos)
								FLAR_COUNT:set(WeaponSystem:get_chaff_count())
							else
								dispatch_action(nil,358)
								CHAFF_COUNT:set(CHAFF_COUNT:get() - 2)
							end
						end
						
						if cmd_CMDS_qty == CMDS_program[prog][cmd_CMDS_seq].qty then
							sqinter = CMDS_program[prog][cmd_CMDS_seq].sqinter
							CMDS_program_rept = CMDS_program[prog][cmd_CMDS_seq].rept
							cmd_CMDS_seq = cmd_CMDS_seq + 1
							cmd_CMDS_qty = 1
							cmd_CMDS_start_val = 0
							cmd_CMDS_reot_iter = 0
							--********************
							CHAFRUN:set(0)	
							FLARRUN:set(0)	
							cmds_blink1:set(1)
							cmds_blink2:set(1)
							cmds_blink3:set(1)
							cmds_blink4:set(1)							
						else
							cmd_CMDS_qty = cmd_CMDS_qty + 1
						end
						if FLANKER_Cfg.is_FC3 == false then
							FLAR_COUNT:set(WeaponSystem:get_flare_count())
							CHAFF_COUNT:set(WeaponSystem:get_chaff_count())
						end
						cmd_CMDS_dispens_s = 0
						cmd_CMDS_start_val = 0
					end
					cmd_CMDS_start_val = cmd_CMDS_start_val + update_time_step
				else
					cmd_CMDS_qty = 1
					cmd_CMDS_start_val = 0
				
				end
			else
				if cmd_CMDS_reot_iter >= sqinter then 
					cmd_CMDS_seq = 1
					cmd_CMDS_qty = 1
					cmd_CMDS_start_val = 0
					cmd_CMDS_rept = cmd_CMDS_rept + 1
					cmd_CMDS_reot_iter = 0
				else
					cmd_CMDS_reot_iter = cmd_CMDS_reot_iter + update_time_step
				end
			end
		end
	end
end

function update()
	
	CMDS_MODE:set(math.floor(get_cockpit_draw_argument_value(3525) * 10) )
	if CMDSMENU_MODE:get() == 0 then
		ClearLine()
		SetLine(1, string.format("%s%03d", getLocale("FL"),FLAR_COUNT:get())  )
		SetLine(2, string.format("%s%03d", getLocale("CF"),CHAFF_COUNT:get()) )
		SetLine(3, string.format("%s%d"  , getLocale("PRG-"),CMDS_PROG:get()) )
		SetLine(4, " ")
		contremeuse_process()	
	elseif CMDSMENU_MODE:get() == 1 then
		ClearLine()
		SetLine(1, getLocale("MENU"))
	end
	
	if FLARRUN:get() == 1 then
		chaff_blink_func(1)
	end
	if CHAFRUN:get() == 1 then
		chaff_blink_func(2)
	end	
end

need_to_be_closed = false