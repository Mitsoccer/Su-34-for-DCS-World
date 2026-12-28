
dofile(LockOn_Options.script_path.."command_defs.lua")

local dev = GetSelf()
make_default_activity(0.1)

local CMD_NAV, CMD_AA, CMD_AG = 12001, 12002, 12003
local CWS_AA, CWS_AG = 6668, 6669

local K_NAV = Keys.PlaneModeNAV
local K_GND = Keys.PlaneModeGround
local K_BVR = Keys.PlaneModeBVR

local AA_KEYS = {}
for _, k in ipairs({Keys.PlaneModeBVR, Keys.PlaneModeVS, Keys.PlaneModeBore, Keys.PlaneModeHelmet, Keys.PlaneModeFI0, Keys.PlaneModeGrid}) do
	if k ~= nil then AA_KEYS[k] = true end
end

local CURMODE     = get_param_handle("CURMODE")
local COMBAT_MODE = get_param_handle("COMBAT_MODE")
local SU34_MODE   = get_param_handle("SU34_MODE")
local SU34_CWS_AA = get_param_handle("SU34_CWS_AA")

for _, c in ipairs({CMD_NAV, CMD_AA, CMD_AG, CWS_AA, CWS_AG, K_NAV, K_GND}) do
	if c ~= nil then dev:listen_command(c) end
end
for k in pairs(AA_KEYS) do dev:listen_command(k) end

local pending = {}
local pending_age = 0

local backend = nil

local function send(cmd)
	if cmd == nil then return end
	pending[cmd] = (pending[cmd] or 0) + 1
	pending_age = 0
	dispatch_action(nil, cmd)
end

local function set_mode(m)
	SU34_MODE:set(m)
	CURMODE:set(m)
	COMBAT_MODE:set(m == 1 and 0 or 1)
end

local function to_aa(key)
	set_mode(2)
	if backend ~= "AA" then
		send(K_GND)
		send(CWS_AA)
		backend = "AA"
		SU34_CWS_AA:set(1)
		send(key or K_BVR)
	elseif key == nil then
		send(K_BVR)
	end
end

local function to_ag(from_key)
	set_mode(3)
	if backend ~= "AG" then
		send(K_NAV)
		send(CWS_AG)
		backend = "AG"
		SU34_CWS_AA:set(0)
		send(K_GND)
	elseif not from_key then
		send(K_GND)
	end
end

local function to_nav(from_key)
	set_mode(1)
	if not from_key then send(K_NAV) end
end

function post_initialize()
	set_mode(1)
	SU34_CWS_AA:set(0)
end

function update()
	pending_age = pending_age + 0.1
	if pending_age > 0.5 then pending = {} end
end

function SetCommand(command, value)
	local n = pending[command]
	if n ~= nil and n > 0 then
		pending[command] = n - 1
		return
	end

	if command == CMD_NAV or command == CMD_AA or command == CMD_AG then
		if value ~= nil and value <= 0 then return end
		if command == CMD_NAV then to_nav(false)
		elseif command == CMD_AA then to_aa(nil)
		else to_ag(false) end
	elseif command == CWS_AA then
		backend = nil
		to_aa(nil)
	elseif command == CWS_AG then
		backend = nil
		to_ag(false)
	elseif command == K_NAV then
		to_nav(true)
	elseif command == K_GND then
		to_ag(true)
	elseif AA_KEYS[command] then
		to_aa(command)
	end
end

need_to_be_closed = false
