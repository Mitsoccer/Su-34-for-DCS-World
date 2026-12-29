-- Su-34 flight model (bin/SU34_EFM.dll): mass, landing gear, struts.
-- Based on the MIT-licensed Su-57 EFM by IGServal (see LIZENZ_EFM.txt).
-- Coordinates: x forward, y up, z right, metres. "pos" is the upper end of the strut.
local function leg(o)
	return {
		mass = o.mass, pos = o.pos, damage_element = o.cell, moment_of_inertia = o.inertia,
		self_attitude = o.nose, wheel_axle_offset = o.nose and 0.12 or 0.0,
		yaw_limit = o.nose and math.rad(60.0) or 0.0, damper_coeff = 100.0,
		allowable_hard_contact_length = 0.30,
		amortizer_min_length = 0.0, amortizer_max_length = o.stroke,
		amortizer_basic_length = o.stroke, amortizer_reduce_length = o.stroke,
		amortizer_spring_force_factor = o.spring, amortizer_spring_force_factor_rate = o.rate,
		amortizer_static_force = o.static,
		amortizer_direct_damper_force_factor = o.damper * 0.75, amortizer_back_damper_force_factor = o.damper,
		anti_skid_installed = not o.nose,
		wheel_radius = o.radius,
		wheel_static_friction_factor = o.nose and 0.65 or 1.00,
		wheel_side_friction_factor   = o.nose and 0.55 or 0.43,
		wheel_roll_friction_factor   = o.nose and 0.05 or 0.04,
		wheel_glide_friction_factor  = o.nose and 0.60 or 0.20,
		-- Tyres: a burst at 340 km/h, 2.6 s after a soft touchdown, was logged with 450 / 650 and 200 (build 11).
		-- The main legs carry two wheels each, so their moment of inertia is that of a pair.
		wheel_damage_force_factor = o.nose and 3000.0 or 5000.0, wheel_damage_speed = 800.0,
		wheel_moment_of_inertia = o.nose and 1.5 or 20.0,
		wheel_brake_moment_max = o.nose and 0.0 or 42000.0,
		wheel_kz_factor = o.nose and 0.3 or 0.52, noise_k = o.nose and 1.0 or 0.4,
		arg_post = o.post, arg_amortizer = o.amort, arg_wheel_rotation = o.rot,
		arg_wheel_yaw = o.nose and 2 or -1, arg_wheel_damage = o.dmg,
		collision_shell_name = o.shell,
	}
end

SU34_FM = {
	center_of_mass    = { 0.45, 0.0, 0.0 },
	moment_of_inertia = { 62000, 390000, 340000, 0 },   -- roll, yaw, pitch (estimated)
	suspension = {
		leg{ nose = true, mass = 150, pos = { 6.78, -1.936, 0.0 }, cell = 83, inertia = { 12.0, 0.6, 12.0 },
		     stroke = 0.337, spring = 280000.0, rate = 1, static = 15000.0, damper = 60000.0, radius = 0.314,
		     post = 0, amort = 1, rot = 76, dmg = 134, shell = "WHEEL_F" },
		-- amort = -1: the DLL moves the main struts itself, together with the tandem beams (argument 79)
		leg{ mass = 320, pos = { -0.29, -1.912, -2.33 }, cell = 84, inertia = { 120.0, 12.0, 120.0 },
		     stroke = 0.402, spring = 65000.0, rate = 3, static = 290000.0, damper = 195000.0, radius = 0.505,
		     post = 5, amort = -1, rot = 77, dmg = 136, shell = "WHEEL_L" },
		leg{ mass = 320, pos = { -0.29, -1.912,  2.33 }, cell = 85, inertia = { 120.0, 12.0, 120.0 },
		     stroke = 0.402, spring = 65000.0, rate = 3, static = 290000.0, damper = 195000.0, radius = 0.505,
		     post = 3, amort = -1, rot = 77, dmg = 135, shell = "WHEEL_R" },
	},
	disable_built_in_oxygen_system = true,
	minor_shake_ampl = 0.21, major_shake_ampl = 0.5,
	debugLine = "{M}:%1.3f {IAS}:%4.1f {AoA}:%2.1f {ny}:%2.1f {nx}:%1.2f {mass}:%2.1f",
	record_enabled = false,
}
