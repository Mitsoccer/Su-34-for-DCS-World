dofile(LockOn_Options.common_script_path..'Radio.lua')
dofile(LockOn_Options.common_script_path.."mission_prepare.lua")
dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."command_defs.lua")

local gettext = require("i_18n")
_ = gettext.translate

local dev = GetSelf()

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

GUI = {
	range = {min = 30e6, max = 399.975E6, step = 1E3}, --Hz
	displayName = _('R-800'),
	AM = true,
	FM = true,
}

guard_receiver = {
	default_frequency = 121.5e6,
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

function post_initialize()
  str_ptr = string.sub(tostring(dev.link),10)
  get_param_handle("SU30_RADIO1_PTR"):set(str_ptr)

    dev:set_frequency(256E6) -- Sochi
    dev:set_modulation(MODULATION_AM)
    local intercom = GetDevice(devices.INTERCOM)
    intercom:set_communicator(devices.UHF_RADIO)  
end

need_to_be_closed = false -- close lua state after initialization


