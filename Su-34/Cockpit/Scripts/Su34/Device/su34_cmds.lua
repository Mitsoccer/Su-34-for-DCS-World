-- Countermeasures dispensing system, functions as on the Codename Flanker Su-30:
-- 5 programs (chaff and / or flares, sequences, sequence interval, burst quantity, burst interval), counters FL / CF,
-- modes OFF, STBY, MAN, SEMI (own weapon release starts the program), AUTO (radar lock or missile launch starts it),
-- start, stop, program next / previous. Operated on the side-console panels (key REP), the EW page and by key bindings.
-- Loaded by su34_avionics.lua. The release itself is done by the DCS commands 357 (flares) and 358 (chaff).
SU34CM = {}
local C = SU34CM

local handles = {}
local function h(name)
	if handles[name] == nil then handles[name] = get_param_handle(name) end
	return handles[name]
end

C.MODES = {"OFF", "STBY", "MAN", "SEMI", "AUTO"}
C.TYPES = {"CH/FL", "CH", "FL"}
C.SEQ_INT   = {0.2, 0.4, 1, 2, 3, 4, 5}
C.BURST_INT = {0, 0.2, 0.4, 0.8, 1.0}
local PER_RELEASE = 2                 -- one DCS release command drops a pair, as counted on the Su-30

-- type: index of C.TYPES. ch / fl: seq = sequences, si = index sequence interval, qty = burst, bi = index burst interval
C.prog = {
	{type = 3, ch = {seq = 1, si = 3, qty = 1, bi = 3}, fl = {seq = 1, si = 3, qty = 5, bi = 3}},   -- 5 flares
	{type = 2, ch = {seq = 1, si = 3, qty = 5, bi = 3}, fl = {seq = 1, si = 3, qty = 1, bi = 3}},   -- 5 chaff
	{type = 1, ch = {seq = 1, si = 3, qty = 3, bi = 3}, fl = {seq = 1, si = 3, qty = 3, bi = 3}},   -- 3 chaff + 3 flares
	{type = 3, ch = {seq = 1, si = 3, qty = 1, bi = 2}, fl = {seq = 4, si = 3, qty = 8, bi = 2}},   -- flares, long
	{type = 1, ch = {seq = 5, si = 4, qty = 1, bi = 3}, fl = {seq = 5, si = 4, qty = 1, bi = 3}},   -- alternating, long
}
C.mode, C.sel, C.flares, C.chaff = 3, 1, 64, 64
C.runs = nil                          -- running program: one entry per kind (chaff, flares)
local blink_t = 0

-- the keys of DCS (Insert / Delete) count too. pending: releases ordered here, their echo must not be counted twice
local pending, pending_t = {fl = 0, ch = 0}, 0
GetSelf():listen_command(357)
GetSelf():listen_command(358)
local function drop(kind)
	pending[kind], pending_t = pending[kind] + 1, 0.5
	if kind == "fl" then
		if C.flares <= 0 then pending.fl = 0 return false end
		dispatch_action(nil, 357)
		C.flares = math.max(0, C.flares - PER_RELEASE)
	else
		if C.chaff <= 0 then pending.ch = 0 return false end
		dispatch_action(nil, 358)
		C.chaff = math.max(0, C.chaff - PER_RELEASE)
	end
	return true
end

function C.start()
	if C.mode < 3 then print_message_to_user("CMDS: mode is "..C.MODES[C.mode], 3) return end
	if C.runs ~= nil then return end
	local p = C.prog[C.sel]
	C.runs = {}
	-- flares follow half a burst interval after the chaff, so both kinds alternate
	if p.type ~= 3 then C.runs[#C.runs + 1] = {kind = "ch", seq = 0, n = 0, t = 0} end
	if p.type ~= 2 then C.runs[#C.runs + 1] = {kind = "fl", seq = 0, n = 0, t = (p.type == 1) and 0.1 or 0} end
	C.cur = C.sel
end
function C.stop() C.runs = nil end
function C.trigger(mode)              -- automatic start in the given mode
	if C.mode == mode and C.runs == nil and (C.flares > 0 or C.chaff > 0) then C.start() end
end
function C.next_prog(step)
	if C.runs ~= nil then return end  -- as on the Su-30: no change while a program runs
	C.sel = (C.sel - 1 + step) % #C.prog + 1
end
function C.set_mode(m)
	C.mode = (m - 1) % #C.MODES + 1
	C.stop()
end
function C.single(kind)
	if C.mode == 1 then print_message_to_user("CMDS: mode is OFF", 3) return end
	drop(kind)
end

-- programming: every press goes to the next value and starts again after the last one
local LIMIT = {seq = 10, qty = 10, si = #C.SEQ_INT, bi = #C.BURST_INT}
function C.inc(kind, field)
	local p = C.prog[C.sel]
	if kind == "type" then p.type = p.type % #C.TYPES + 1
	else p[kind][field] = p[kind][field] % LIMIT[field] + 1 end
end
function C.value(kind, field)
	local v = C.prog[C.sel][kind][field]
	if field == "si" then return C.SEQ_INT[v] elseif field == "bi" then return C.BURST_INT[v] end
	return v
end
function C.uses(kind)
	local t = C.prog[C.sel].type
	return t == 1 or (t == 2 and kind == "ch") or (t == 3 and kind == "fl")
end

function C.update(dt)
	pending_t = pending_t - dt
	if pending_t <= 0 then pending.fl, pending.ch = 0, 0 end
	if C.runs ~= nil then
		local busy = false
		for _, r in ipairs(C.runs) do
			local q = C.prog[C.cur][r.kind]
			if r.seq < q.seq then
				busy = true
				r.t = r.t - dt
				-- burst interval 0: as fast as DCS takes single releases
				while r.seq < q.seq and r.t <= 1e-6 do
					if not drop(r.kind) then r.seq = q.seq break end
					r.n = r.n + 1
					if r.n >= q.qty then
						r.n, r.seq = 0, r.seq + 1
						r.t = r.t + math.max(C.SEQ_INT[q.si], 0.02)
					else r.t = r.t + math.max(C.BURST_INT[q.bi], 0.05) end
				end
			end
		end
		if not busy then C.runs = nil end
	end
	blink_t = (blink_t + dt) % 0.66
	h("SU34_CM_FL"):set(C.flares)
	h("SU34_CM_CF"):set(C.chaff)
	h("SU34_CM_PRG"):set(C.sel)
	h("SU34_CM_MODE"):set(C.mode)
	h("SU34_CM_RUN"):set(C.runs ~= nil and 1 or 0)
	h("SU34_CM_BLINK"):set((C.runs ~= nil and blink_t > 0.33) and 0 or 1)
	h("SU34_CM_LOW"):set((C.flares <= 16 or C.chaff <= 16) and 1 or 0)
end

-- commands: key bindings (Input/Su-34) and the CMDS commands of the Su-30 scripts
C.CMD = {START = 3801, STOP = 3802, NEXT = 3803, PREV = 3804, MODE = 3805, FLARE = 3806, CHAFF = 3807}
function C.command(command, value)
	if command == 357 or command == 358 then
		local kind = (command == 357) and "fl" or "ch"
		if pending[kind] > 0 then pending[kind] = pending[kind] - 1
		elseif kind == "fl" then C.flares = math.max(0, C.flares - PER_RELEASE)
		else C.chaff = math.max(0, C.chaff - PER_RELEASE) end
		return true
	end
	if command == 5555 then C.trigger(4) return true end      -- own weapon release
	if command == 5556 then C.trigger(5) return true end      -- lock or launch warning
	if command < 3801 or command > 3807 then return false end
	if (value or 1) <= 0 then return true end
	if command == C.CMD.START then C.start()
	elseif command == C.CMD.STOP then C.stop()
	elseif command == C.CMD.NEXT then C.next_prog(1)
	elseif command == C.CMD.PREV then C.next_prog(-1)
	elseif command == C.CMD.MODE then C.set_mode(C.mode + 1) print_message_to_user("CMDS "..C.MODES[C.mode], 2)
	elseif command == C.CMD.FLARE then C.single("fl")
	else C.single("ch") end
	return true
end
C.update(0)
