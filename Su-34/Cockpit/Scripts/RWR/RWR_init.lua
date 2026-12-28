dofile(LockOn_Options.common_script_path.."devices_defs.lua")
dofile(LockOn_Options.script_path.."command_defs.lua")
dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."tools.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/device/func.lua")

dofile(LockOn_Options.script_path.."RWR/symboles.lua")

debug_mode = false


update_time_step = 0.0166		--0.0166 --once every 1/60 sec
make_default_activity(update_time_step) 

dev 	    = GetSelf()
sensor_data = get_base_data()

local RWRVOLARG = 3001
mfd_nbr = 7

local RWRPOWER_STATE  = get_param_handle("RWRPOWER_STATE")
local RWR_VOL  = get_param_handle("RWR_VOL")

local RWRAAA  = get_param_handle("RWRAAA")
local RWRSAM  = get_param_handle("RWRSAM")
local RWREWR  = get_param_handle("RWREWR")
local RWRSEA  = get_param_handle("RWRSEA")
local RWRAIR  = get_param_handle("RWRAIR")

local RWR_TXT  = get_param_handle("RWRTXT")
local RWR_COUNT_T  = get_param_handle("RWR_COUNT_T")

local MAPSCALE = get_param_handle("MAPSCALE-1")

RWRAAA:set(1)
RWRSAM:set(1)
RWREWR:set(1)
RWRSEA:set(1)
RWRAIR:set(1)

device_timer_dt     = 0.0166
MaxThreats          = 20
EmitterLiveTime     = 11
EmitterSoundTime    = 0.5
LaunchSoundDelay    = 15
 
DefaultType          = 100
RWR_detection_coeff = 0.85
 
RWR_SEARCHSIGNAL = 1
RWR_LOCKSIGNAL = 2
RWR_LAUNCHSIGNAL = 3

eyes ={}	
eyes[1] =
{
	position      = {x = 10.178,y = 0.612,z =  0},--2
	orientation   = {azimuth  = math.rad(45),elevation = math.rad(0.0)},
	field_of_view = math.rad(120) 
}
eyes[2] =
{
	position      = {x = 9.186,y = -0.739,z = 0},
	orientation   = {azimuth  = math.rad(-45),elevation = math.rad(0.0)},
	field_of_view = math.rad(120) 
}
eyes[3] =
{
	position      = {x = -5.145,y = 2.89,z =  2.156},
	orientation   = {azimuth  = math.rad(135),elevation = math.rad(0.0)},
	field_of_view = math.rad(120) 
}
eyes[4] =
{
	position      =  {x = -5.145,y = 2.89,z =  -2.156},
	orientation   = {azimuth  = math.rad(-135),elevation = math.rad(0.0)},
	field_of_view = math.rad(120) 
}

rwr = 	{}
for ia = 1,MaxThreats do	
	
	if ia  < 10 then
		i = "_0".. ia .."_"
	else
		i = "_".. ia .."_"
	end
		
	rwr[ia] = 	{
					elevation_h 	= get_param_handle("RWR_CONTACT" .. i .. "ELEVATION"),
					azimuth_h 		= get_param_handle("RWR_CONTACT" .. i .. "AZIMUTH"),
					power_h 		= get_param_handle("RWR_CONTACT" .. i .. "POWER"),
					
					unit_type_h		= get_param_handle("RWR_CONTACT" .. i .. "UNIT_TYPE"),
					
					general_type_h	= get_param_handle("RWR_CONTACT" .. i .. "GENERAL_TYPE"),
					priority_h		= get_param_handle("RWR_CONTACT" .. i .. "PRIORITY"),
					signal_h		= get_param_handle("RWR_CONTACT" .. i .. "SIGNAL"),
					time_h			= get_param_handle("RWR_CONTACT" .. i .. "TIME"),
					source_h		= get_param_handle("RWR_CONTACT" .. i .. "SOURCE"),
					
					unit_type_sym_h	= get_param_handle("RWR_CONTACT" .. i .. "UNIT_TYPE_SYM"),
					unit_type_syn_h	= get_param_handle("RWR_CONTACT" .. i .. "UNIT_TYPE_SYN"),
					
					power_sym_h 	= get_param_handle("RWR_CONTACT" .. i .. "POWER_SYM"),
					power_syn_h 	= get_param_handle("RWR_CONTACT" .. i .. "POWER_SYN"),
					lock_sym_h 		= get_param_handle("RWR_CONTACT" .. i .. "LOCK_SYM"),
					lock_sym 		= get_param_handle("RWR_CONTACT" .. i .. "LOCK"),
					cur_priority_h	= get_param_handle("RWR_CONTACT" .. i .. "CURPRIORITY"),
					
					is_num			= get_param_handle("RWR" .. i .. "ISNUM"),
					is_shown		= get_param_handle("RWR" .. i .. "SHOWN"),
					
					obj_type 		= get_param_handle("RWR" .. i .. "OBJ_TYPE"),
					
					unit_type_ut   = get_param_handle("RWR_CONTACT_" .. ia .. "_UT"),
					
					hdg			   = get_param_handle("RWR_CONTACT" .. i .. "HDG"),
					dist		   = get_param_handle("RWR_CONTACT" .. i .. "DIST"),

					elevation_hud 	= get_param_handle("RWR_CONTACT" .. i .. "ELEVATION_HUD"),
					azimuth_hud		= get_param_handle("RWR_CONTACT" .. i .. "AZIMUTH_HUD"),					
					power_mfd		= get_param_handle("RWR_CONTACT" .. i .. "POWER_MFD"),					
					
				}
				
end

function post_initialize()

	infile = io.open(LockOn_Options.script_path.."RWR/symboles.csv", "r")

	if infile then
		instr = infile:read()
		while instr ~= nil do
			data = strsplit(",", instr)
			symbols[string.upper(data[1])] = {name=data[2], sym=data[3]}
			instr = infile:read()
		end
	 infile:close()
	end

	sndhost = create_sound_host("COCKPIT_RADAR_WARN", "HEADPHONES",0,0,0)
	
	rwrLock 			= sndhost:create_sound("Cockpit/RWR/Lock") 
	rwrLaunch 			= sndhost:create_sound("Cockpit/RWR/Launch") 
	
	rwrScan 			= sndhost:create_sound("Cockpit/RWR/Scan") 
	rwrSearchWarning	= sndhost:create_sound("Cockpit/RWR/SearchWarning") 
	rwrEsamSearch		= sndhost:create_sound("Cockpit/RWR/SearchWarning") 	 
	rwrEsamLock			= sndhost:create_sound("Cockpit/RWR/Lock") 				 
	
	rwrAAASearch	= sndhost:create_sound("Cockpit/RWR/SearchWarning")							 
	rwrAAALock		= sndhost:create_sound("Cockpit/RWR/Lock")
	
	
	dev:performClickableAction(3001, 1)		
	RWR_VOL:set(1)
	
end
---------------------------------

function check_search_played(rwrtyp, snd, rwr_signal)

	if rwrtyp == true then
		if rwr_signal == 1 and not snd:is_playing() then
			snd:play_once()
		end	
	else
		snd:stop()
	end

end

function rwr_player_sound(tmp_rwr_signal)
	if (tmp_rwr_signal == RWR_LOCKSIGNAL or tmp_rwr_signal == RWR_LAUNCHSIGNAL ) then 	
		if not rwrEsamLock:is_playing() then
			rwrEsamLock:play_continue()
		end
		if rwrEsamSearch:is_playing() then
			rwrEsamSearch:stop()
		end
		if rwrAAALock:is_playing() then
			rwrAAALock:stop()
		end
	end
	if (tmp_rwr_signal == RWR_LOCKSIGNAL or tmp_rwr_signal == RWR_LAUNCHSIGNAL ) then 	
		if not rwrAAALock:is_playing() then
			rwrAAALock:play_continue()
		end
		if rwrAAASearch:is_playing() then
			rwrAAASearch:stop()
		end
		if rwrEsamLock:is_playing() then
			rwrEsamLock:stop()
		end
	end
	
	if tmp_rwr_signal < RWR_LOCKSIGNAL then
		if rwrEsamLock:is_playing() then
			rwrEsamLock:stop()
		end
		if rwrAAALock:is_playing() then
			rwrAAALock:stop()
		end
		
		if rwrLock:is_playing() and tmp_rwr_signal == 0 then
			rwrLock:stop()
		end
	
	end
	
end

rwr_master_volume = 1
rwr_launch_volume = 1
rwr_audio = RWR_VOL:get()

function SetCommand(command,value)
 if track_is_reading() then
        return
    end
	if command == RWRVOLARG  then
		RWR_VOL:set(value)
	end
end

function update()

	GetDevice(devices.RWR):set_power(true)
	rwr_audio = (RWR_VOL:get() / 20) * RWRPOWER_STATE:get()	

	prep_contacts()	

	if RWRPOWER_STATE:get() == 0 then
		if rwrEsamSearch:is_playing() then
			rwrEsamSearch:stop()
		end
		if rwrEsamLock:is_playing() then
			rwrEsamLock:stop()
		end
		if rwrAAASearch:is_playing() then
			rwrAAASearch:stop()
		end
		if rwrAAALock:is_playing() then
			rwrAAALock:stop()
		end
		if rwrSearchWarning:is_playing() then
			rwrSearchWarning:stop()
		end
		--******************
		if rwrLaunch:is_playing() then
			rwrLaunch:stop()
		end
		if rwrLock:is_playing() then
			rwrLock:stop()
		end
		if rwrScan:is_playing() then
			rwrScan:stop()
		end
	end
end

tmp_timeer = 0
local tmp_timeer_scan = 650
PRORITY = 0

function prep_contacts()
	local tmp_rwr_signal 	= 0
	local tmp_rwr_type		= 0
	local tmp_rwr_power		= 0
	local tmp_nb_contacts	= 0
    
	local esam_search			= false
	local aaa_search			= 0

	-- ***************************
	for i = 1, MaxThreats do
		rwr[i].cur_priority_h:set(0)
		if i == 1 then
			rwr[i].cur_priority_h:set(1)
		end
		tmp_rwr_type 	= rwr[i].unit_type_h:get()
		tmp_gen_type 	= rwr[i].general_type_h:get()
		
		rwr[i].unit_type_ut:set("")
		tmp_rwr_signal = rwr[i].signal_h:get()
		
		if  tmp_rwr_type and tmp_rwr_type ~= nil and tmp_rwr_type ~= 0 and tmp_rwr_signal > 0 then
            tmp_nb_contacts = tmp_nb_contacts + 1
			--*********
			vtmp_rwr_type = get_threat_type(tmp_rwr_type, 1)
 			rwr[i].unit_type_ut:set(vtmp_rwr_type)
			--*********
			if tmp_rwr_signal == RWR_LOCKSIGNAL then				-- 2 Lock  RWR_LOCKSIGNAL = 2
				rwr[i].lock_sym_h:set(1)
				rwr[i].lock_sym:set(1)
				if sequencer(0.2) == 1 then
					if  RWRAIR:get() == 1 and tmp_gen_type == 1 then
							rwrLock:play_once()
					elseif  RWREWR:get() == 1 and tmp_gen_type == 0 then
							rwrLock:play_once()						
					elseif  RWRSAM:get() == 1 and tmp_gen_type == 2 then
							rwrLock:play_once()				
					elseif  RWRSEA:get() == 1 and tmp_gen_type == 3 then
							rwrLock:play_once()						
					elseif  RWRAAA:get() == 1 and tmp_gen_type == 4 then
							rwrLock:play_once()						
					end
				else
					if rwrLaunch:is_playing() then
						rwrLaunch:stop()
					end
					if rwrScan:is_playing() then
						rwrScan:stop()
					end		
					if rwrSearchWarning:is_playing() then
						rwrSearchWarning:stop()
					end	
					if rwrEsamSearch:is_playing() then
						rwrEsamSearch:stop()
					end		
				end		
				--********* Run EFM Program
				GetDevice(devices.ECM_1):SetCommand(5556, 1)				
			elseif tmp_rwr_signal == RWR_LAUNCHSIGNAL then			-- 3 Launch RWR_LAUNCHSIGNAL = 3
				GetDevice(devices.ECM_1):SetCommand(5556, 1)	
				tmp_timeer = tmp_timeer + 1
				a = rwr[i].lock_sym:get()
				if a == 1 then
					rwr[i].lock_sym:set(0)
					else
					rwr[i].lock_sym:set(1)
				end
					
				if sequencer(0.3) == 1 then
					if  RWRAIR:get() == 1 and tmp_gen_type == 1 then
							rwrLaunch:play_once()
					elseif  RWREWR:get() == 1 and tmp_gen_type == 0 then
							rwrLaunch:play_once()						
					elseif  RWRSAM:get() == 1 and tmp_gen_type == 2 then
							rwrLaunch:play_once()				
					elseif  RWRSEA:get() == 1 and tmp_gen_type == 3 then
							rwrLaunch:play_once()						
					elseif  RWRAAA:get() == 1 and tmp_gen_type == 4 then
							rwrLaunch:play_once()						
					end
				
					if rwrLock:is_playing() then
						rwrLock:stop()
					end
				end
				
				if rwr[i].lock_sym_h:get() == 1 then
					rwr[i].lock_sym_h:set(0)
				else
					rwr[i].lock_sym_h:set(1)
				end
				
				if rwrScan:is_playing() then
					rwrScan:stop()
				end		
				if rwrSearchWarning:is_playing() then
					rwrSearchWarning:stop()
				end	
				if rwrEsamSearch:is_playing() then
					rwrEsamSearch:stop()
				end					
			else								--else 1 - Search RWR_SEARCHSIGNAL = 1
				rwr[i].lock_sym_h:set(0)
				rwr[i].lock_sym:set(0)
				
				tmp_timeer_scan = tmp_timeer_scan + 1
				if tmp_timeer_scan >= 200 then
					if  RWRAIR:get() == 1 and tmp_gen_type == 1 then
							rwrScan:play_once()
					end
					if  RWREWR:get() == 1 and tmp_gen_type == 0 then
							rwrSearchWarning:play_once()						
										end
					if  RWRSAM:get() == 1 and tmp_gen_type == 2 then
							rwrEsamSearch:play_once()				
										end
					if  RWRSEA:get() == 1 and tmp_gen_type == 3 then
							rwrEsamSearch:play_once()						
										end
					if  RWRAAA:get() == 1 and tmp_gen_type == 4 then
							rwrEsamSearch:play_once()						
					end
					tmp_timeer_scan = 0
					if rwrLaunch:is_playing() then
						rwrLaunch:stop()
					end
					if rwrLock:is_playing() then
						rwrLock:stop()
					end
				end
				
			end

			vtmp_rwr_type = get_threat_type(tmp_rwr_type, 2)			
			if tonumber(vtmp_rwr_type) ~= nil then
				rwr[i].unit_type_syn_h:set(vtmp_rwr_type)
				rwr[i].is_num:set(1)
			else
				rwr[i].unit_type_sym_h:set(vtmp_rwr_type)
				rwr[i].is_num:set(0.2)	
			end
			
			esam_search = true
			if tmp_gen_type == 1 then			--Plane
					rwr[i].obj_type:set(TYPEPlane)
					rwr[i].is_shown:set(RWRAIR:get())
			elseif tmp_gen_type == 2 then		--SearchRadar
					rwr[i].obj_type:set(TYPESearchRadar)
					rwr[i].is_shown:set(RWRSAM:get())
			elseif tmp_gen_type == 0  then		--EWR
					rwr[i].obj_type:set(TYPEEWR)
					rwr[i].is_shown:set(RWREWR:get())
			elseif tmp_gen_type == 3  then		--SEA
					rwr[i].obj_type:set(TYPESEA)
					rwr[i].is_shown:set(RWRSEA:get())
			elseif tmp_gen_type == 4  then		--Missil
					rwr[i].obj_type:set(TYPEMissile)
					rwr[i].is_shown:set(1)
			end
			
		end
		
		tmp_pitch = -(math.deg(sensor_data.getPitch()))
		tmp_roll  = sensor_data.getRoll()
		tmp_power = rwr[i].power_h:get()
		tmp_elevation = rwr[i].elevation_h:get()
		tmp_azimuth = rwr[i].azimuth_h:get()
		
		rwr[i].elevation_hud:set( rwr[i].elevation_h:get() - tmp_roll )
		rwr[i].azimuth_hud:set( rwr[i].azimuth_h:get() - tmp_pitch)
		
		local myhdg = math.deg(sensor_data.getHeading())
		local hdg = (360 / tmp_azimuth) + myhdg
		if hdg < 0 then hdg = 360 + hdg end
		hdg = hdg % 360		
		 rwr[i].hdg:set(hdg)
		
		local mfd_id_i = 1
		rwr[i].power_mfd:set((tmp_power * 12) / MAPSCALE:get() )
 		
		tmp = 1 - rwr[i].power_h:get() + 0.1
		rwr[i].power_sym_h:set(tmp)
		
		if tmp >= 0.82 and tmp_rwr_signal == 1 then
			rwr[i].power_syn_h:set(0.82)
		else
			rwr[i].power_syn_h:set(tmp)
		end

		if rwrEsamSearch:is_playing() then
			rwrEsamSearch:update(nil,rwr_audio ,nil)
		end
		if rwrEsamLock:is_playing() then
			rwrEsamLock:update(nil,rwr_audio ,nil)
		end
		if rwrAAASearch:is_playing() then
			rwrAAASearch:update(nil,rwr_audio ,nil)
		end
		if rwrAAALock:is_playing() then
			rwrAAALock:update(nil,rwr_audio ,nil)
		end
		if rwrSearchWarning:is_playing() then
			rwrSearchWarning:update(nil,rwr_audio ,nil)
		end
		--******************
		if rwrLaunch:is_playing() then
			rwrLaunch:update(nil,rwr_audio ,nil)
		end
		if rwrLock:is_playing() then
			rwrLock:update(nil,rwr_audio ,nil)
		end
		if rwrScan:is_playing() then
			rwrScan:update(nil,rwr_audio ,nil)
		end
		
	end
    
    if tmp_nb_contacts == 0 then
        if rwrLaunch:is_playing() then
			rwrLaunch:stop()
		end
		if rwrLock:is_playing() then
			rwrLock:stop()
		end
		if rwrScan:is_playing() then
			rwrScan:stop()
		end
		if rwrSearchWarning:is_playing() then
			rwrSearchWarning:stop()
		end
		if rwrAAALock:is_playing() then
			rwrAAALock:stop()
		end		
		if rwrAAASearch:is_playing() then
			rwrAAASearch:stop()
		end			
		if rwrEsamLock:is_playing() then
			rwrEsamLock:stop()
		end				
		if rwrEsamSearch:is_playing() then
			rwrEsamSearch:stop()
		end		
    end
		
end
