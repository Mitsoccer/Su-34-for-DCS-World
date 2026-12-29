dofile(LockOn_Options.common_script_path..'Radio.lua')
dofile(LockOn_Options.common_script_path.."mission_prepare.lua")
dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."command_defs.lua")

local dev = GetSelf()

local gettext = require("i_18n")
_ = gettext.translate

local update_time_step = 0.2 --update will be called once per second
device_timer_dt = update_time_step

device_timer_dt = 0.2

innerNoise 			= getInnerNoise(2.5E-6, 10.0)--V/m (dB S+N/N)
frequency_accuracy 	= 500.0				--Hz
band_width			= 12E3				--Hz (6 dB selectivity)
power 				= 10.0				--Watts
goniometer = {isLagElement = true, T1 = 0.3, bias = {{valmin = math.rad(0), valmax = math.rad(360), bias = math.rad(1)}}}

agr = {
	input_signal_deviation		= rangeUtoDb(4E-6, 0.5), --Db
	output_signal_deviation		= 5 - (-4),  --Db
	input_signal_linear_zone 	= 10.0, --Db
	regulation_time				= 0.25, --sec
}
guard_receiver = {
	default_frequency = 243.0e6,
	modulation = 0,
}
staticNoises = {
    {
        effect = {"Aircrafts/Cockpits/Static"},
    },
    {
        filter = {1, 2, 2e6, 3e6},
        effect = {"Aircrafts/Cockpits/Atmospheric"},
    },
}

GUI = {
	range = {min = 30e6, max = 399.975E6, step = 1E3}, --Hz
	displayName = _('R-800'),
	AM = true,
	FM = true,
}


function post_initialize()
  str_ptr = string.sub(tostring(dev.link),10)
  get_param_handle("SU30_RADIO2_PTR"):set(str_ptr)
end

need_to_be_closed = false -- close lua state after initialization



