dofile(LockOn_Options.script_path.."command_defs.lua")
dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."tools.lua")

RADAR_SYSTEM 	    	= GetSelf()
debug_mode 				= false

range_scale 		  	= 1250000.0
TDC_range_carret_size 	= 10000
 
perfomance = 
{
	scan_volume_azimuth 	= math.rad(240),		--is left+right so 170 is -70,70+
	scan_volume_elevation	= math.rad(140),			--is up+down so 80 is -40,40+
}

update_time_step 	= 0.01666		--0.166 --once every 6 times a sec
device_timer_dt		= 0.01


make_default_activity(update_time_step) 

Target = 	{
				mode_h 		= get_param_handle("WS_TARGET_RANGE"),
				szoe_h 		= get_param_handle("SCAN_ZONE_ORIGIN_ELEVATION"),
				szoa_h 		= get_param_handle("SCAN_ZONE_ORIGIN_AZIMUTH"),
			}
Radar = 	{
				mode_h 		= get_param_handle("RADAR_MODE"),
				szoe_h 		= get_param_handle("SCAN_ZONE_ORIGIN_ELEVATION"),
				szoa_h 		= get_param_handle("SCAN_ZONE_ORIGIN_AZIMUTH"),
				
				opt_pb_stab_h 	= get_param_handle("RADAR_PITCH_BANK_STABILIZATION"),
				opt_bank_stab_h = get_param_handle("RADAR_BANK_STABILIZATION"),
				opt_pitch_stab_h= get_param_handle("RADAR_PITCH_STABILIZATION"),
				
				tdc_azi_h 		= get_param_handle("RADAR_TDC_AZIMUTH"),
				tdc_range_h 	= get_param_handle("RADAR_TDC_RANGE"),
				tdc_closet_h	= get_param_handle("CLOSEST_RANGE_RESPONSE"),
				
				tdc_rcsize_h	= get_param_handle("RADAR_TDC_RANGE_CARRET_SIZE"),
				tdc_acqzone_h   = get_param_handle("ACQUSITION_ZONE_VOLUME_AZIMUTH"),
				
				
				stt_azimuth_h 	= get_param_handle("RADAR_STT_AZIMUTH"),
				stt_elevation_h = get_param_handle("RADAR_STT_ELEVATION"),
				stt_range_h 	= get_param_handle("RADAR_STT_RANGE"),
				
				sz_azimuth_h 	= get_param_handle("SCAN_ZONE_ORIGIN_AZIMUTH"),
				sz_elevation_h 	= get_param_handle("SCAN_ZONE_ORIGIN_ELEVATION"),
				
				tdc_ele_up_h 	= get_param_handle("RADAR_TDC_ELEVATION_AT_RANGE_UPPER"),
				tdc_ele_down_h 	= get_param_handle("RADAR_TDC_ELEVATION_AT_RANGE_LOWER"),
				
				tdc_up_h 		= get_param_handle("CUR_RANGE_UPPER"),
				tdc_down_h 		= get_param_handle("CUR_RANGE_LOWER"),
				
				ws_ir_slave_azimuth_h	= get_param_handle("WS_IR_MISSILE_SEEKER_DESIRED_AZIMUTH"),
				ws_ir_slave_elevation_h	= get_param_handle("WS_IR_MISSILE_SEEKER_DESIRED_ELEVATION"),
				
				iff_status_h			= get_param_handle("IFF_INTERROGATOR_STATUS"),
				bit_h 					= get_param_handle("RADAR_BIT"),
			}

vRadar = 	{
	tdc_azi_h 		= get_param_handle("vRADAR_TDC_AZIMUTH"),
	tdc_range_h 	= get_param_handle("vRADAR_TDC_RANGE"),
}	

contacts = {}
MaxThreats = 15
for ia = 1, MaxThreats do	
	local i = string.format("_%02d_",ia)
	contacts[ia] = 	{
					ELEVATION 	= get_param_handle("vRADAR_CONTACT"..i.."ELEVATION"),
					AZIMUTH 	= get_param_handle("vRADAR_CONTACT"..i.."AZIMUTH"),
					RANGE 		= get_param_handle("vRADAR_CONTACT"..i.."RANGE"),
					TIME 		= get_param_handle("vRADAR_CONTACT"..i.."TIME"),
					FRIENDLY 	= get_param_handle("vRADAR_CONTACT"..i.."FRIENDLY"),
					RCS 		= get_param_handle("vRADAR_CONTACT"..i.."RCS"),
					HEADING		= get_param_handle("vRADAR_CONTACT"..i.."HEADING"),
					ID			= get_param_handle("vRADAR_CONTACT"..i.."ID"),
					
					TGT_ELEVATION = get_param_handle("TGT"..i.."ELEVATION"),
					TGT_AZIMUTH   = get_param_handle("TGT"..i.."AZIMUTH"),
				}
	contacts[ia].ID:set(ia)
end

			
local sensor_data  = get_base_data()
local RADARPOWER_STATE   = get_param_handle("RADARPOWER_STATE")
local RADARSTATE   = get_param_handle("RADARSTATE")
RADARSTATE:set(0)

CHECKIFF 			= get_param_handle("CHECK-IFF")
range_scale 		= get_param_handle("RANGE-SCALE")
range_scale_cur		= get_param_handle("RANGE-SCALE-CUR")

local TARGETRANGEPRC_PARM = get_param_handle("TARGETRANGEPRC")
 
RADAR_SYSTEM:listen_command(device_weapons.TDCSlewLR)
RADAR_SYSTEM:listen_command(device_weapons.TDCSlewUD) 

RADAR_SYSTEM:listen_command(Keys.PlaneRadarOnOff)
RADAR_SYSTEM:listen_command(Keys.IncreaseRadarScanArea)
RADAR_SYSTEM:listen_command(Keys.DecreaseRadarScanArea)
RADAR_SYSTEM:listen_command(Keys.PlaneChangeLock)

RADAR_SYSTEM:listen_command(Keys.PlaneRadarUp)		 
RADAR_SYSTEM:listen_command(Keys.PlaneRadarDown)		 
RADAR_SYSTEM:listen_command(Keys.PlaneRadarLeft)		 
RADAR_SYSTEM:listen_command(Keys.PlaneRadarRight)		 
RADAR_SYSTEM:listen_command(Keys.PlaneRadarCenter)		 
RADAR_SYSTEM:listen_command(Keys.PlaneRadarStop)		 

RADAR_SYSTEM:listen_command(Keys.PlaneZoomIn)
RADAR_SYSTEM:listen_command(Keys.PlaneZoomOut)

-- RADAR_SYSTEM:listen_command(90)		--scanzone up
-- RADAR_SYSTEM:listen_command(91)		--scanzone down
RADAR_SYSTEM:listen_command(100)

RADAR_SYSTEM:listen_command(139)		--scanzone left
RADAR_SYSTEM:listen_command(140)		--scanzone right

RADAR_SYSTEM:listen_command(Keys.PlaneChangeTarget)

RADAR_SYSTEM:listen_command(device_weapons.NextTarget)
RADAR_SYSTEM:listen_command(device_weapons.PrevTarget)

RADAR_SYSTEM:listen_command(141)		--scanzone up
RADAR_SYSTEM:listen_command(142)		--scanzone down

-- RADAR_SYSTEM:listen_command(Keys.PlaneChangeRadarPRF)		--change PRF (radar puls freqency)
-- RADAR_SYSTEM:listen_command(Keys.PlaneRadarChangeMode)		--Change radar mode RWS/TWS 

RADAR_SYSTEM:listen_command(2025)
RADAR_SYSTEM:listen_command(2026)
RADAR_SYSTEM:listen_command(2031)
RADAR_SYSTEM:listen_command(2032)

RADAR_SYSTEM:listen_command(78)
		
local radar_val = 0
local radar_cmd = 0
local iff_status_cmd = 0
local iff_status_time = 0

radar_ranges_scale     = {5000,10000,25000,50000,100000,200000, 500000}
range_scale_cur:set(5)

vRadar.tdc_azi_h:set(0)

function getCurRange()
	return radar_ranges_scale[range_scale_cur:get()]
end

function getNewRange(range)
	if range <=0 or range == nil then
		return 0
	end
	local max_range = 100000
	local radar_steps = range / getCurRange()
	return max_range * radar_steps
end
	
function post_initialize()
	-- Radar.opt_pb_stab_h:set(1)
	-- Radar.opt_pitch_stab_h:set(1)
	-- Radar.opt_bank_stab_h:set(1)
	-- Radar.tdc_acqzone_h:set(1000)
	Radar.szoe_h:set(math.rad(-2))
	Radar.tdc_range_h:set(getCurRange() / 2)
	vRadar.tdc_range_h:set(getCurRange())
	range_scale:set((getCurRange() / 1000))
	--***********************
	RADAR_SYSTEM:performClickableAction(3009, -1, true)
	
end

v_step = 50
v_lstep = 0.0001
u_step = 1
IFFSAVESTATUS = 0
TDCTrackTarget = 0

function SetCommand(command,value)
	-- msgDebug(string.format("Radar SetCom: C %i   V%.4f",command, value))
	
	if RADARSTATE:get() == 1 then
		if command == 78   then
			msgDebug("PlaneRadarChangeMode On "..tostring(value))
			dispatch_action(true, Keys.PlaneChangeRadarPRF )
			TDCTrackTarget = 1 - TDCTrackTarget
			iff_status_cmd = 1

		elseif command == Keys.PlaneChangeTarget   then
			msgDebug("PlaneRadarChangeMode On "..tostring(value))
			
		elseif command == Keys.PlaneZoomIn   then
			if range_scale_cur:get() > 0 then
				local tmp_range = range_scale_cur:get() - 1
				range_scale_cur:set(tmp_range)
				Radar.tdc_rcsize_h:set(getCurRange())
				range_scale:set((getCurRange() / 1000))
				-- Radar.tdc_range_h:set(getCurRange())
			end
			msgDebug("PlaneZoomIn RadarZoom= "..tostring(range_scale:get()) )
		elseif command == Keys.PlaneZoomOut   then
			if range_scale_cur:get() < #radar_ranges_scale then
				local tmp_range = range_scale_cur:get() + 1
				range_scale_cur:set(tmp_range)
				Radar.tdc_rcsize_h:set(getCurRange())
				range_scale:set((getCurRange() / 1000))
				-- Radar.tdc_range_h:set(getCurRange())
			end
			msgDebug("PlaneZoomOut RadarZoom= "..tostring(range_scale:get()) )
	 
		elseif command == Keys.IncreaseRadarScanArea   then
			msgDebug("IncreaseRadarScanArea")
			-- Radar.sz_elevation_h:set(Radar.sz_elevation_h:get() + 0.3)
			Radar.tdc_closet_h:set(Radar.tdc_closet_h:get() + 1000)
		elseif command == Keys.DecreaseRadarScanArea   then
			msgDebug("DecreaseRadarScanArea")
			Radar.tdc_closet_h:set(Radar.tdc_closet_h:get() - 1000)
			-- Radar.sz_elevation_h:set(Radar.sz_elevation_h:get() - 0.3)
		-- elseif command == 141   then
			-- Radar.sz_elevation_h:set(Radar.sz_elevation_h:get() + 0.003)
		-- elseif command == 142   then
			-- Radar.sz_elevation_h:set(Radar.sz_elevation_h:get() - 0.003)
		end
		
		if command == device_weapons.TDCSlewUD     then
			msgDebug("TDCSlewUD")
			Radar.tdc_range_h:set(Radar.tdc_range_h:get() + (value / 100))
		-- end	if command == device_weapons.TDCSlewLR     then
			-- msgDebug("TDCSlewLR")
			-- Radar.tdc_azi_h:set(Radar.tdc_azi_h:get() + (value / 100))
		end	
		
		if command == Keys.PlaneRadarLeft  and Radar.tdc_azi_h:get() > -0.5  then
			Radar.tdc_azi_h:set(Radar.tdc_azi_h:get() - (u_step * v_lstep))
			u_step = u_step + 1
		elseif command == Keys.PlaneRadarRight and Radar.tdc_azi_h:get() < 0.5   then
			Radar.tdc_azi_h:set(Radar.tdc_azi_h:get() + (u_step * v_lstep))
			u_step = u_step + 1
		elseif command == Keys.PlaneRadarUp then
			-- and vRadar.tdc_range_h:get() < getCurRange() 
			 -- msgDebug(string.format("value: %.5f   V%.8f",value, Radar.tdc_range_h:get()))
			Radar.tdc_range_h:set(Radar.tdc_range_h:get() + (u_step * v_step) )
			u_step = u_step + 1
		elseif command == Keys.PlaneRadarDown and Radar.tdc_range_h:get() > 0  then
			 -- msgDebug(string.format("value: %.5f   V%.8f",value, Radar.tdc_range_h:get()))
			Radar.tdc_range_h:set(Radar.tdc_range_h:get() - (u_step * v_step))
			u_step = u_step + 1
		elseif command == Keys.PlaneRadarStop then
			 msgDebug("PlaneRadarStop"..u_step)
			u_step = 1
		end
 
	end
	
   if (command == device_commands.Button_9) then
		msgDebug("Radar ="..RADARSTATE:get().." value"..value )
		if value == 0 or value == -1 then
			if RADARSTATE:get() == 0 then
				if value == 0 then
					RADARSTATE:set(1)
				end
			else
				if value == -1 then
					RADARSTATE:set(0)
				end
			end
		end
   end	
end


function polarToCartesian(range, azimuth, elevation)
    local azimuthRad =  (azimuth)
    local elevationRad =  (elevation)

    local x = range * math.sin(azimuthRad)
    local y = range * math.cos(elevationRad) * math.cos(azimuthRad)
    local z = range * math.cos(elevationRad) * math.sin(azimuthRad)

    return x, y, z
end

screenDistance = 1
 
function update()
	RADARSTATE:set(RADARSTATE:get() * RADARPOWER_STATE:get())
	--******************************
	Sensor_Data_Raw = get_base_data()
	if RADARSTATE:get() == 1 then
		Radar.tdc_rcsize_h:set(getCurRange())
		for ia = 1, MaxThreats do	
			local i = string.format("_%02d_", ia)
			ELEVATION 	= get_param_handle("RADAR_CONTACT"..i.."ELEVATION")
			AZIMUTH 	= get_param_handle("RADAR_CONTACT"..i.."AZIMUTH")
			RANGE 		= get_param_handle("RADAR_CONTACT"..i.."RANGE")
			TIME 		= get_param_handle("RADAR_CONTACT"..i.."TIME")
			FRIENDLY 	= get_param_handle("RADAR_CONTACT"..i.."FRIENDLY")
			RCS 		= get_param_handle("RADAR_CONTACT"..i.."RCS")
			-- *******************
			local xScreen = 0
			local yScreen = 0
			if ia == 1 then
				if RANGE ~= nil then
					x,y,z = polarToCartesian(RANGE:get(), AZIMUTH:get(), ELEVATION:get())
					xScreen = (x * screenDistance) / (z + screenDistance)
					yScreen = (y * screenDistance) / (z + screenDistance)			
				end
				get_param_handle("RADAR_CONTACT1XS"):set(xScreen)
				get_param_handle("RADAR_CONTACT1YS"):set(yScreen)
			end
			-- *******************
			if TDCTrackTarget == 1 and  ia == 1 and RCS:get() == 10 then
				Radar.tdc_azi_h:set(AZIMUTH:get())
				Radar.tdc_range_h:set(RANGE:get())
			end
			get_param_handle("RADAR_TDC_RANGE_VAL"):set(Radar.tdc_range_h:get() / 1000)
			Radar.opt_pitch_stab_h:set(Sensor_Data_Raw.getPitch())
			Radar.opt_bank_stab_h:set(Sensor_Data_Raw.getRoll())
			-- *******************
			if RANGE ~= nil then
				local xV = get_param_handle("RADAR_CONTACT"..i.."VX")
				local yV = get_param_handle("RADAR_CONTACT"..i.."VZ")
				aDeg = 180 * math.atan2(yV:get(), xV:get()) / math.pi
				aDeg = math.modf(aDeg, 360)
				contacts[ia].RANGE:set(getNewRange(RANGE:get()) )
				contacts[ia].AZIMUTH:set(AZIMUTH:get())
				if IFFSAVESTATUS == 1 then
					contacts[ia].FRIENDLY:set(FRIENDLY:get())
					-- msgDebug("IFFSAVESTATUS")
				end
				contacts[ia].ELEVATION:set(ELEVATION:get())
				contacts[ia].TIME:set(TIME:get())
				contacts[ia].RCS:set(RCS:get())
				contacts[ia].HEADING:set(aDeg)
				contacts[ia].ID:set(ia)
				--*******************
				local pitch_param = sensor_data.getPitch() * 57.2958
				contacts[ia].TGT_ELEVATION:set( ELEVATION:get() - (pitch_param / 10) )
				contacts[ia].TGT_AZIMUTH:set(AZIMUTH:get())
			end
		end
		
		if IFFSAVESTATUS == 1 then
			IFFSAVESTATUS = 0
		end
		
		if CHECKIFF:get() == 1 and iff_status_cmd == 0 then
			iff_status_cmd = 1
			iff_status_time = 0
		end
		
		if iff_status_cmd == 1 and iff_status_time <= 500 then 
			Radar.iff_status_h:set(1)
			iff_status_time = iff_status_time + 1

		elseif iff_status_cmd == 1 then 
			iff_status_cmd = 0
			Radar.iff_status_h:set(0)
			CHECKIFF:set(0)
			IFFSAVESTATUS = 1
		end
		
		Radar.tdc_ele_up_h:set(((Sensor_Data_Raw.getBarometricAltitude() + math.tan(Radar.sz_elevation_h:get() + (perfomance.scan_volume_elevation/2)  ) * Radar.tdc_range_h:get())))
		Radar.tdc_ele_down_h:set(((Sensor_Data_Raw.getBarometricAltitude() + math.tan(Radar.sz_elevation_h:get() - (perfomance.scan_volume_elevation/2)  ) * Radar.tdc_range_h:get())))
		
		tdc_ele_up_h   = math.tan(Radar.sz_elevation_h:get() + (perfomance.scan_volume_elevation/2))
		tdc_ele_down_h = math.tan(Radar.sz_elevation_h:get() - (perfomance.scan_volume_elevation/2)) 
		
		Radar.tdc_ele_up_h:set  ( Sensor_Data_Raw.getBarometricAltitude() +  tdc_ele_up_h   * getCurRange())
		Radar.tdc_ele_down_h:set( Sensor_Data_Raw.getBarometricAltitude() +  tdc_ele_down_h * getCurRange())
		
		Radar.tdc_up_h:set(( Sensor_Data_Raw.getBarometricAltitude() +  tdc_ele_up_h   * Radar.tdc_range_h:get()) / 1000)
		Radar.tdc_down_h:set(( Sensor_Data_Raw.getBarometricAltitude() +  tdc_ele_down_h * Radar.tdc_range_h:get()) / 1000)
		
		local max_range = 50000
		local stt_range = Radar.stt_range_h:get()
		
		if stt_range >= max_range then 
			TARGETRANGEPRC_PARM:set(100)
		elseif stt_range <= 0 then 
			TARGETRANGEPRC_PARM:set(0)
		else
			TARGETRANGEPRC_PARM:set((100 * stt_range ) / max_range)
		end
	end

end

need_to_be_closed = false
