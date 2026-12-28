dofile(LockOn_Options.script_path.."Su34/su34_carg_guard.lua")
dofile(LockOn_Options.script_path.."command_defs.lua")
dofile(LockOn_Options.script_path .. "devices.lua")

dev = GetSelf()

local update_time_step = 0.01 --update will be called 100 times per second
make_default_activity(update_time_step)
local sensor_data = get_base_data()

-- Conversions
dev:listen_command(2142) -- -162 to 162 degrees
dev:listen_command(2143) -- -90 to 110
dev:listen_command(3012) --  

-- dev:listen_command(device_commands.HMDTOGGLE)

local HORIZONTAL_VIEW_HMD = get_param_handle("HORIZONTAL_VIEW_HMD")
local HORIZONTAL_VIEW_HMD_OFFSET = get_param_handle("HORIZONTAL_VIEW_HMD_OFFSET")
local VERTICAL_VIEW_HMD = get_param_handle("VERTICAL_VIEW_HMD")

local HMDTOGGLE = get_param_handle("HMDTOGGLE")
local HMD_BRIGHTNESS = get_param_handle("HMD_BRIGHTNESS")

local RAD_TO_DEGREE  = 57.29577951308233

function post_initialize()
    HORIZONTAL_VIEW_HMD:set(0)
    VERTICAL_VIEW_HMD:set(0)
    HMDTOGGLE:set(1)
    HMD_BRIGHTNESS:set(0)
end

function SetCommand(command,value)
 -- print_message_to_user("command="..command.." Value="..value)
    if command == 2142 then

		HORIZONTAL_VIEW_HMD_OFFSET:set(value)
       if VERTICAL_VIEW_HMD:get() < 60 then
            HORIZONTAL_VIEW_HMD:set(math.abs(value))
       else
            HORIZONTAL_VIEW_HMD:set(25)
       end
    end

    if command == 3012 then
		HMD_BRIGHTNESS:set(value)
	end
	
    if command == 2143 then
        if HORIZONTAL_VIEW_HMD:get() < 45 then
             VERTICAL_VIEW_HMD:set(value*2)
        else
            VERTICAL_VIEW_HMD:set(value)
        end
    end
end 

function update()
	 HMD_BRIGHTNESS:set(get_cockpit_draw_argument_value(3012))	
end

need_to_be_closed = false

