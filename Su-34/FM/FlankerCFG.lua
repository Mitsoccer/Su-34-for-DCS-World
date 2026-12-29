-- BEGIN -- this part of the file is not intended for an end-user editing
--[[ --------------------------------------------------------------- ]]--

-- damage_omega = 30.0, -- (deg?) speed threshold of jamming during impact of rotation limiter
-- state_angle_0 = 6.131341662, -- (deg?) designed angle of retracted gear with horizontal axis of plane
-- state_angle_1 = -2.995164152, -- (deg?) designed angle of released gear with vertical axis of plane
-- mount_pivot_x = -0.274, -- (m) X-coordinate of attachment to fuselage in body-axis system
-- mount_post_radius = 0.657, -- (m) distance from strut-axis to attachment point of piston to gear stand
-- mount_length = 0.604555117, -- (m) What is the difference between this and the post_radius? length of angle brace in retracted configuration
-- mount_angle_1 = -3.138548523, -- (deg?) length of Position (vector) from attaxhment point
-- post_length = 1.748, -- (m) distance from rotation-axis of strut to wheel-axis
-- wheel_axle_offset = 0.05, -- (m) displacement wheel axis relative to strut
-- self_attitude = false, -- true if gear is self-oriented (Alba or Yak-52 example)

-- amortizer_min_length = 0.0, -- (m) rate of (minimum spring lenght / minimum length of damper)
-- amortizer_max_length = 0.397, -- (m) same as previous but max length
-- amortizer_basic_length = 0.397, -- (m) rate of (spring length in free (without load) condition / damper length in free (without load) condition)
-- amortizer_spring_force_factor = 1.6e+13, -- (??) spring tension factor (see k Wik)
-- amortizer_spring_force_factor_rate = 20.0, -- (??) Степень probably not full comment
-- amortizer_static_force = 80000.0, -- (N?) static reaction force of damper
-- amortizer_reduce_length = 0.377, -- (m) total suspension compression distance in non-load condition
-- amortizer_direct_damper_force_factor = 45000.0, -- (??) damper of positive movement
-- amortizer_back_damper_force_factor = 15000.0, -- (??) damper of negative (reversed) movement

-- wheel_radius = 0.308, -- (m) Tire radius
-- wheel_static_friction_factor = 0.65 , -- (unitless) Static friction factor when wheel not moves
-- wheel_roll_friction_factor = 0.025, -- (unitless) Rolling friction factor when wheel not moves
-- wheel_damage_force_factor = 250.0, --wheel cover (tire) strength force (not sure)
-- wheel_brake_moment_max = 15000, -- (N-m) Max braking moment torque 

-- BEGIN -- this part of the file is not intended for an end-user editing
--[[ --------------------------------------------------------------- ]]--
 
 __count_cfg = 29900
function __counter_cfg()
	__count_cfg = __count_cfg + 1
	return __count_cfg
end

local KtsToMPS = 0.51444;
local FtToM = 0.3048;
local InToM = 0.0254;
local LbfToN = 4.44822;
local LbToKg = 0.453592;
 
local mainGear = {
	--amortizer_min_length					= 0.0,
	amortizer_max_length					= 0.3457,	-- absorber + tire, (0.642 + 0.06)
	amortizer_basic_length					= 0.3457,	-- absorber + tire, (0.642 + 0.06)
	amortizer_spring_force_factor			= 550000.0,
	amortizer_spring_force_factor_rate		= 6,
	amortizer_static_force					= 10000.0,
	amortizer_reduce_length					= 0.63,
	amortizer_direct_damper_force_factor	= 40000.0,
	amortizer_back_damper_force_factor		= 80000.0,
	allowable_hard_contact_length			= 0.1,
	
	--amortizer_spring2_min_length					= 0.0,
	amortizer_spring2_max_length					= 0.20565,
	amortizer_spring2_basic_length					= 0.20565,
	amortizer_spring2_spring_force_factor			= 3500000.0,
	amortizer_spring2_spring_force_factor_rate		= 1.5,
	amortizer_direct_damper2_force_factor			= 300000.0,
	amortizer_back_damper2_force_factor				= 120000.0,
	
	amortizer_direct_damper_smoothing_factor		= 1.0 / 0.75,
	amortizer_direct_damper2_smoothing_factor		= 1.0 / 0.75,

	anti_skid_installed = true,
	
	crossover_locked_wheel_protection = true,
	crossover_locked_wheel_protection_speed_min = 18.0,
	anti_skid_improved = true,
	anti_skid_gain = 200.0,
	
	wheel_radius					= 1.03,
	wheel_static_friction_factor	= 0.55  ,
	wheel_side_friction_factor		= 0.45 ,
	wheel_roll_friction_factor		= 0.035,
	wheel_glide_friction_factor		= 0.33 ,
	wheel_damage_force_factor		= 450.0,
	wheel_brake_moment_max			= 40000.0,
	wheel_kz_factor					= 0.52,
	noise_k							= 1,
	wheel_damage_speedX				= 115,
	wheel_damage_delta_speedX		= 11.5,
}

 
function getAicraftCFG(AIRCRAFT,vOld)
    local self_ID = "FlankerEx by Codename Flanker"
    local cfg_path = current_mod_path ..  "/FM/FlankerAA.lua"
	local FlankerCFG = {}
	FlankerCFG = {
	-- center_of_mass		= {0.838,0,0},--x,y,z
	center_of_mass		= { 0.8528, -0.131,0},--x,y,z
	moment_of_inertia 	= {53044.00, 388509.00, 431692.0, -12727.3},--Ix,Iy,Iz,Ixy
	zeroize_amortizers_before_collision_check = false,
	--moment_of_inertia 	= {25145.9, 173436.9, 155200.2, -8755.5},
	suspension 			= {
	{--Nose gear
		 mass = 70,
		 wheel_radius					= 22.0 * 0.5 * InToM, -- (m) Wheel + Tire Radius
		 wheel_moment_of_inertia 		= 7,
		 damage_element = 0, 
		 wheel_axle_offset = 0.14,
		 yaw_limit = math.rad(60.0),
		--damper_coeff					= 20.0,
		--amortizer_min_length					= 0.0,
		amortizer_max_length					= 0.2067,	-- absorber + tire, (0.642 + 0.06)
		amortizer_basic_length					= 0.2067,	-- absorber + tire, (0.642 + 0.06)
		amortizer_reduce_length					= 0.1067,
		
		amortizer_spring_force_factor			= 1200000,
		amortizer_spring_force_factor_rate		= 2,
		amortizer_static_force					= 1200.0 * LbfToN,
		amortizer_direct_damper_force_factor	= 160000 * 0.6,
		amortizer_back_damper_force_factor		= 160000 * 0.25,
		allowable_hard_contact_length			= 0.2,

		--amortizer_spring2_min_length					= 0.0,
		amortizer_spring2_max_length					= 0.22565,
		amortizer_spring2_basic_length					= 0.20565,
		amortizer_reduce2_length						= 0.1067,
		amortizer_spring2_spring_force_factor			= 1200000,
		amortizer_spring2_spring_force_factor_rate		= 1.5,
		amortizer_direct_damper2_force_factor			= 300000.0,
		amortizer_back_damper2_force_factor				= 150000.0,

		anti_skid_installed = true,

		crossover_locked_wheel_protection_speed_min = 50.0 * KtsToMPS,
		anti_skid_improved = true,
		anti_skid_gain = 12000.0,

		wheel_radius					= 0.6,
		wheel_static_friction_factor	= 0.75 ,
		wheel_side_friction_factor		= 0.85 ,
		wheel_roll_friction_factor		= 0.18 ,
		wheel_glide_friction_factor		= 0.65 ,
		wheel_damage_force_factor		= 450.0,
		wheel_brake_moment_max			= 20000.0,
		wheel_kz_factor					= 0.52,
		noise_k							= 0.4,
		wheel_damage_speedX				= 115,
		wheel_damage_delta_speedX		= 11.5,
		
		arg_post			  = 0,
		arg_amortizer		  = 1,
		arg_wheel_rotation    = 76,
		arg_wheel_yaw		  = 2,
		collision_shell_name  = "WHEEL_F",
		 arg_wheel_damage   = 135,
	},
	{--Left gear
		mass = 134,
		wheel_radius							= 3.3,	-- (m) Wheel + Tire Radius
		wheel_moment_of_inertia					= 9,		-- (kg*m^2) wheel/tire rotational inertia
		damage_element	    = 84,

		amortizer_max_length					= mainGear.amortizer_max_length,
		amortizer_basic_length					= mainGear.amortizer_basic_length,
		amortizer_spring_force_factor			= mainGear.amortizer_spring_force_factor, -- force = spring_force_factor * pow(reduce_length, amortizer_spring_force_factor_rate
		amortizer_spring_force_factor_rate		= mainGear.amortizer_spring_force_factor_rate,
		amortizer_static_force					= mainGear.amortizer_static_force,
		amortizer_reduce_length					= mainGear.amortizer_reduce_length,
		amortizer_direct_damper_force_factor	= mainGear.amortizer_direct_damper_force_factor, 
		amortizer_back_damper_force_factor		= mainGear.amortizer_back_damper_force_factor, 
		allowable_hard_contact_length			= mainGear.allowable_hard_contact_length,

		--amortizer_spring2_min_length					= mainGear.amortizer_spring2_min_length,
		amortizer_spring2_max_length					= mainGear.amortizer_spring2_max_length,
		amortizer_spring2_basic_length					= mainGear.amortizer_spring2_basic_length,
		amortizer_spring2_spring_force_factor			= mainGear.amortizer_spring2_spring_force_factor, -- force = spring_force_factor * pow(reduce_length, amortizer_spring_force_factor_rate
		amortizer_spring2_spring_force_factor_rate		= mainGear.amortizer_spring2_spring_force_factor_rate,
		amortizer_direct_damper2_force_factor			= mainGear.amortizer_direct_damper2_force_factor,
		amortizer_back_damper2_force_factor				= mainGear.amortizer_back_damper2_force_factor,

		anti_skid_installed = mainGear.anti_skid_installed,

		crossover_locked_wheel_protection			= mainGear.crossover_locked_wheel_protection,
		crossover_locked_wheel_protection_wheel		= 4,
		crossover_locked_wheel_protection_speed_min	= mainGear.crossover_locked_wheel_protection_speed_min,
		anti_skid_improved							= mainGear.anti_skid_improved;
		anti_skid_gain								= mainGear.anti_skid_gain,

		wheel_radius					= mainGear.wheel_radius,
		wheel_static_friction_factor	= mainGear.wheel_static_friction_factor,
		wheel_side_friction_factor		= mainGear.wheel_side_friction_factor,
		wheel_roll_friction_factor		= mainGear.wheel_roll_friction_factor,
		wheel_glide_friction_factor		= mainGear.wheel_glide_friction_factor,
		wheel_damage_force_factor		= mainGear.wheel_damage_force_factor,
		wheel_brake_moment_max			= mainGear.wheel_brake_moment_max,
		wheel_kz_factor					= mainGear.wheel_kz_factor,
		noise_k							= mainGear.noise_k,
		wheel_damage_speedX				= mainGear.wheel_damage_speedX,
		wheel_damage_delta_speedX		= mainGear.wheel_damage_delta_speedX,
			
		wheel_axle_offset 	= 0.0,
		self_attitude	    = false,
		
		arg_post			  = 5,
		arg_amortizer		  = 6,
		arg_wheel_rotation    = 77,
		arg_wheel_yaw		  = -1,
		collision_shell_name  = "WHEEL_L",
		arg_wheel_damage   = 137,
		},
		{-- Right gear
		mass = 134,
		wheel_radius							= 3.3,	-- (m) Wheel + Tire Radius
		wheel_moment_of_inertia					= 9,		-- (kg*m^2) wheel/tire rotational inertia
		damage_element	    = 85,

		amortizer_max_length					= mainGear.amortizer_max_length,
		amortizer_basic_length					= mainGear.amortizer_basic_length,
		amortizer_spring_force_factor			= mainGear.amortizer_spring_force_factor, -- force = spring_force_factor * pow(reduce_length, amortizer_spring_force_factor_rate
		amortizer_spring_force_factor_rate		= mainGear.amortizer_spring_force_factor_rate,
		amortizer_static_force					= mainGear.amortizer_static_force,
		amortizer_reduce_length					= mainGear.amortizer_reduce_length,
		amortizer_direct_damper_force_factor	= mainGear.amortizer_direct_damper_force_factor, 
		amortizer_back_damper_force_factor		= mainGear.amortizer_back_damper_force_factor, 
		allowable_hard_contact_length			= mainGear.allowable_hard_contact_length,

		--amortizer_spring2_min_length					= mainGear.amortizer_spring2_min_length,
		amortizer_spring2_max_length					= mainGear.amortizer_spring2_max_length,
		amortizer_spring2_basic_length					= mainGear.amortizer_spring2_basic_length,
		amortizer_spring2_spring_force_factor			= mainGear.amortizer_spring2_spring_force_factor, -- force = spring_force_factor * pow(reduce_length, amortizer_spring_force_factor_rate
		amortizer_spring2_spring_force_factor_rate		= mainGear.amortizer_spring2_spring_force_factor_rate,
		amortizer_direct_damper2_force_factor			= mainGear.amortizer_direct_damper2_force_factor,
		amortizer_back_damper2_force_factor				= mainGear.amortizer_back_damper2_force_factor,

		anti_skid_installed = mainGear.anti_skid_installed,

		crossover_locked_wheel_protection			= mainGear.crossover_locked_wheel_protection,
		crossover_locked_wheel_protection_wheel		= 5,
		crossover_locked_wheel_protection_speed_min	= mainGear.crossover_locked_wheel_protection_speed_min,
		anti_skid_improved							= mainGear.anti_skid_improved;
		anti_skid_gain								= mainGear.anti_skid_gain,

		wheel_radius					= mainGear.wheel_radius,
		wheel_static_friction_factor	= mainGear.wheel_static_friction_factor,
		wheel_side_friction_factor		= mainGear.wheel_side_friction_factor,
		wheel_roll_friction_factor		= mainGear.wheel_roll_friction_factor,
		wheel_glide_friction_factor		= mainGear.wheel_glide_friction_factor,
		wheel_damage_force_factor		= mainGear.wheel_damage_force_factor,
		wheel_brake_moment_max			= mainGear.wheel_brake_moment_max,
		wheel_kz_factor					= mainGear.wheel_kz_factor,
		noise_k							= mainGear.noise_k,
		wheel_damage_speedX				= mainGear.wheel_damage_speedX,
		wheel_damage_delta_speedX		= mainGear.wheel_damage_delta_speedX,
			
		wheel_axle_offset 	= 0.0,
		self_attitude	    = false,
				
		arg_post			  = 3,
		arg_amortizer		  = 4,
		arg_wheel_rotation    = 77,
		arg_wheel_yaw		  = -1,
		collision_shell_name  = "WHEEL_R",
		arg_wheel_damage   = 136,
	},
	}, -- gears
		disable_built_in_oxygen_system	= false,
		--[[ ------------------------------------------------------------- ]]--
		-- END -- this part of the file is not intended for an end-user editing

		-- view shake amplitude
		minor_shake_ampl = 0.21,
		major_shake_ampl = 0.5,
	}
	--*************************************************************
	FlankerCFG[1] 				= self_ID
	FlankerCFG[2] 				= 'SU30FM'
	FlankerCFG.config_path 		= cfg_path
	-- Use FC3 avionics or Standalone 
	if AIRCRAFT.is_FC3 == true then
		FlankerCFG.old = vOld
	end
 
	return FlankerCFG
end
