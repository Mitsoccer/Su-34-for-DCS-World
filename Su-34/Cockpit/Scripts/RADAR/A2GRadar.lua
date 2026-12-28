dofile(LockOn_Options.script_path.."devices.lua")

update_time_step 	= 0.01666		--0.166 --once every 6 times a sec
device_timer_dt		= 0.01

A2GRadar_RADAR 	    	= GetSelf()

make_default_activity(update_time_step)

range_scale 		  	= 1250000.0
TDC_range_carret_size 	= 0

renderDebugInfo 		= false
render_debug_info 		= false
debug_mode 				= false
DEBUG_ACTIVE 			= false

local RADARSTATE = get_param_handle("RADARSTATE")

perfomance = 
{
	roll_compensation_limits	= {math.rad(-180.0), math.rad(180.0)},
	pitch_compensation_limits	= {math.rad(-45.0), math.rad(45.0)},
	
	tracking_azimuth   			= { -math.rad(70),math.rad(70)},
	tracking_elevation 			= { -math.rad(45),math.rad(45)},
	
	scan_volume_azimuth 	= math.rad(180),		--is left+right so 170 is -70,70+
	scan_volume_elevation	= math.rad(40),			--is up+down so 80 is -40,40+
	
	scan_beam				= math.rad(90),
	scan_speed				= math.rad(90*4),
	
	max_available_distance  = 400000.0,--200*60000.0,
	-- dead_zone 				= 300.0,
	
	-- ground_clutter =
	{-- spot RCS = A + B * random + C * random 
		sea		   	   = {0 ,0,0},
		land 	   	   = {0 ,3,3},		
		artificial 	   = {1 ,5,5},
		rays_density   = 0.1,
		max_distance   = 80000,
	}
}

 function update()
	-- A2GRadar_RADAR:set_power( (RADARSTATE:get() == 1) )
 end

need_to_be_closed = true
