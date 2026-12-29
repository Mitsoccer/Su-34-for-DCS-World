-- Takes the place of the Su-30 CMDS device: hands its commands to the Su-34 dispenser (su34_cmds.lua, device SU34AV).
dofile(LockOn_Options.script_path.."command_defs.lua")
dofile(LockOn_Options.script_path.."devices.lua")
local dev = GetSelf()
make_default_activity(1)
for i = 1, 4 do get_param_handle("CMDS1LINE"..i):set(" ") end
local MAP = {[device_CMDS.ECMStart] = 3801, [device_CMDS.ECMStOP] = 3802, [device_CMDS.ECMNextProgram] = 3803, [device_CMDS.ECMPrevProgram] = 3804,
	[5555] = 5555, [5556] = 5556}
for _, c in ipairs({device_CMDS.ECMStart, device_CMDS.ECMStOP, device_CMDS.ECMNextProgram, device_CMDS.ECMPrevProgram}) do dev:listen_command(c) end
function post_initialize() end
function update() end
function SetCommand(command, value)
	local av = GetDevice(devices.SU34AV)
	if MAP[command] and av then av:SetCommand(MAP[command], 1) end
end
need_to_be_closed = false
