-- Side-console control panels: pages, cursor and keys (key list: Su34/Pult/felder.lua, picture: Su34/Pult/seite.lua).
-- Loaded by su34_avionics.lua after su34_keys.lua; uses the same actions as the display keys (SU34K.actions).
-- The key names are those painted on the panel. Which functions stand behind them in the real aircraft is not public;
-- the pages follow the meaning of the abbreviations as far as it is known.
dofile(LockOn_Options.script_path.."Su34/Pult/felder.lua")
local X, A = SU34AV_CTX, SU34K.actions

local handles = {}
local function h(name)
	if handles[name] == nil then handles[name] = get_param_handle(name) end
	return handles[name]
end
local function num(name) return tonumber(h(name):get()) or 0 end
local function is(name, v) return function() return math.abs(num(name) - (v or 1)) < 0.1 end end
local function val(name, fmt, k) return function() return string.format(fmt, num(name) * (k or 1)) end end
local function onoff(name) return function() return num(name) > 0.5 and "ON" or "OFF" end end
local function str(name) return function() local s = h(name):get() return type(s) == "string" and s or " " end end
local function send(cmd) return function() dispatch_action(nil, cmd) end end
local function ground(what, cmd)
	return function()
		if num("SU34FM_FM_WOW") > 0.5 then dispatch_action(nil, cmd) else print_message_to_user(what..": only on the ground", 3) end
	end
end

-- a field: {label, value, action, active}. Missing parts may be nil, an empty field is false.
local E = false
local function act(label, action, active, value) return {label, value, type(action) == "string" and A[action] or action, active} end
local function show(label, value) return {label, value} end

local AP = "SU34FM_FM_AP_MODE"
local HDG = val("SU34_HDG", "%03.0f")
local SPD, ALT = val("SU34_IAS", "%.0f"), val("SU34_ALT", "%.0f")
local FUEL = val("SU34_FUEL_T", "%.1f T")
local RADAR = function() return act("RADAR", "radar", is("SU34_RDR_ON"), onoff("SU34_RDR_ON")) end
local TV    = function() return act("TV", "tv", is("MFD_TV_ON"), onoff("MFD_TV_ON")) end
local LASER = function() return act("LASER", "laser", is("SU34_K_LAS"), onoff("SU34_K_LAS")) end
local STORE = show("STORE", str("SU34_SEL_ABR"))
local function flaps(n, cmd, pos) return act("FLAPS", send(cmd), is("SU34FM_FLAP_SET", pos), function() return n end) end
local function gear_text()
	local g = num("SU34FM_FM_GEAR")
	return g > 0.98 and "DOWN" or (g < 0.02 and "UP" or "MOVING")
end
local function chute_text() return ({[0] = "READY", "OPEN", "GONE"})[math.floor(num("SU34FM_FM_CHUTE") + 0.5)] or "-" end
local function check(name, min) return function() return num(name) > min and "OK" or "FAIL" end end

-- lists that change in flight
local function rts()
	local t = {}
	local list = X.airfields(4)
	for i = 1, 4 do
		local a = list[i]
		if a then
			t[#t + 1] = act(string.upper(string.sub(a.name, 1, 8)), function() X.set_direct(a.af) end,
				function() local d = X.get_direct() return d ~= nil and d.name == a.name end, function() return "DCT" end)
			t[#t + 1] = show("BRG", function() return string.format("%03.0f", a.brg) end)
			t[#t + 1] = show("KM", function() return string.format("%.0f", a.dist) end)
		else t[#t + 1] = E t[#t + 1] = E t[#t + 1] = E end
	end
	t[13] = act("DCT", function() X.set_direct(nil) end, nil, function() return "CANCEL" end)
	t[14] = show("STEER", function() return string.format("%03.0f", num("SU34FM_AP_NAV_TRK")) end)
	t[15] = show("KM", val("SU34_WP_DIST", "%.1f"))
	return t
end
local KIND = {[0] = "NEW", [1] = "SEARCH", [2] = "LOCK", [3] = "LAUNCH"}
local function rek()
	local t = {}
	for k = 1, 20 do
		if #t < 15 and num("SU34_TH"..k.."_V") > 0.5 then
			local name = str("SU34_TH"..k.."_SYM")()
			if name == " " or num("SU34_TH"..k.."_ISNUM") > 0.5 then name = string.format("%.0f", num("SU34_TH"..k.."_NUM")) end
			local sig = math.floor(num("SU34_TH"..k.."_SIG") + 0.5)
			t[#t + 1] = show("TYPE", function() return name end)
			t[#t + 1] = show("BRG", function() return string.format("%03.0f", (num("SU34_HDG") - math.deg(num("SU34_TH"..k.."_AZ"))) % 360) end)
			t[#t + 1] = {"STATE", function() return KIND[sig] or "?" end, nil, function() return sig >= 2 end}
		end
	end
	if #t == 0 then t[1] = show("EMITTERS", function() return "NONE" end) end
	return t
end

-- dispenser fields (su34_cmds.lua). A program part that the selected type does not use shows "--".
local function cm_mode(m) return act(SU34CM.MODES[m], function() SU34CM.set_mode(m) end, function() return SU34CM.mode == m end) end
local function cm_edit(label, kind, field)
	return act(label, function() SU34CM.inc(kind, field) end, nil, function()
		if not SU34CM.uses(kind) then return "--" end
		local v = SU34CM.value(kind, field)
		return string.format(v % 1 == 0 and "%.0f" or "%.1f", v)
	end)
end
local function cm_total(label, kind)
	return show(label, function() return SU34CM.uses(kind) and string.format("%.0f", SU34CM.value(kind, "seq") * SU34CM.value(kind, "qty")) or "--" end)
end

local PAGES = {
	RTS = rts,
	KOR = {show("LAT", function() return string.sub((X.position()), 1, 7) end), E, show("LON", function() local _, lo = X.position() return string.sub(lo, 1, 8) end),
	       show("HDG", HDG), show("BARO M", ALT), show("RADAR M", val("SU34_RALT", "%.0f")),
	       show("WIND", val("SU34_WIND_DIR", "%03.0f")), show("M/S", val("SU34_WIND_SPD", "%.0f")), show("GS KMH", function() return string.format("%.0f", X.gs()) end),
	       act("WP", "wp_prev", nil, function() return "PREV" end), show("WP", val("SU34_WP_NUM", "%.0f")), act("WP", "wp_next", nil, function() return "NEXT" end)},
	NAV = {act("WP", "wp_prev", nil, function() return "PREV" end), show("WP", val("SU34_WP_NUM", "%.0f")), act("WP", "wp_next", nil, function() return "NEXT" end),
	       show("BRG", val("SU34FM_AP_NAV_TRK", "%03.0f")), show("KM", val("SU34_WP_DIST", "%.1f")), show("TTG", function() return string.format("%02.0f:%02.0f", num("SU34_ETA_H") * 60 + num("SU34_ETA_M"), num("SU34_ETA_S")) end),
	       act("ROUTE", "ap_route", is(AP, 4), onoff("SU34FM_AP_NAV_OK")), act("AUTO WP", "wp_auto", is("SU34_K_AUTO"), onoff("SU34_K_AUTO")), act("DIRECT", "direct_near", is("SU34_K_DCT"), str("SU34_K_DCT_NAME")),
	       show("HDG", HDG), show("IAS", SPD), show("ALT", ALT),
	       act("MAP", "map_dn", nil, function() return "ZOOM +" end), show("KM", val("SU34_MAP_KM", "%.0f")), act("MAP", "map_up", nil, function() return "ZOOM -" end)},
	GSV = {act("NAV LT", "lights"), act("LDG LT", send(328)), act("PROBE", "probe", is("SU34_PROBE"), function() return num("SU34_PROBE") > 0.5 and "OUT" or "IN" end),
	       show("IAS", SPD), show("ALT", ALT), show("FUEL", FUEL),
	       act("A/T", "at_dn", nil, function() return "- 10" end), act("A/T", "at", is("SU34FM_FM_AT"), onoff("SU34FM_FM_AT")), act("A/T", "at_up", nil, function() return "+ 10" end)},
	SAU = {act("ALT", "ap_alt", is(AP, 2), function() return "HOLD" end), act("ATT", "ap_att", is(AP, 1), function() return "HOLD" end), act("LEVEL", "ap_level", is(AP, 3)),
	       act("ROUTE", "ap_route", is(AP, 4)), act("OFF", "ap_off", is(AP, 0)), show("TRIM", function() return "AUTO" end),
	       act("A/T", "at_dn", nil, function() return "- 10" end), act("A/T", "at", is("SU34FM_FM_AT"), function() return num("SU34FM_FM_AT") > 0.5 and string.format("%.0f", num("SU34FM_FM_AT_SPD")) or "OFF" end), act("A/T", "at_up", nil, function() return "+ 10" end),
	       show("HDG", HDG), show("IAS", SPD), show("ALT", ALT),
	       show("G", val("SU34_G", "%.1f")), show("AOA", val("SU34_AOA", "%.0f")), show("AOA MAX", val("SU34FM_FM_ALPHA_LIM", "%.0f"))},
	BU  = {act("NAV", "mode_nav", is("SU34_MODE", 1)), act("A/A", "mode_aa", is("SU34_MODE", 2)), act("A/G", "mode_ag", is("SU34_MODE", 3)),
	       RADAR(), TV(), LASER(),
	       act("NEXT", "weapon", nil, function() return "STORE" end), STORE, act("GUN", "gun", nil, val("SU34_GUN", "%.0f")),
	       act("QTY", "ripple_n"), act("INTERVAL", "ripple_t"), act("JETTISON", "jettison", is("SU34_K_JETT"), function() return num("SU34_K_JETT") > 0.5 and "CONFIRM" or "SAFE" end)},
	KSS = {show("COM 1", val("COM1CURFREQ", "%.3f")), show("COM 2", val("COM2CURFREQ", "%.3f")), act("RADIO", send(179), nil, function() return "MENU" end)},
	NVD = {act("LOCK", "lock"), act("CENTER", "center"), LASER(),
	       act("ZONE", "scan_dn", nil, function() return "NARROW" end), act("ZONE", "scan_up", nil, function() return "WIDE" end), TV(),
	       act("ZOOM", "zoom_out", nil, function() return "OUT" end), act("ZOOM", "zoom_in", nil, function() return "IN" end), act("IR", "night_tv", is("MODE_NIGHT_TV_TXT")),
	       act("TGT 1", "target1", is("SU34_WP_NUM", 1)), act("TGT 2", "target2", is("SU34_WP_NUM", 2)), act("TGT 3", "target3", is("SU34_WP_NUM", 3)),
	       act("TGT 4", "target4", is("SU34_WP_NUM", 4)), act("TGT 5", "target5", is("SU34_WP_NUM", 5)), act("TGT 6", "target6", is("SU34_WP_NUM", 6))},
	PDG = {act("ENGINES", ground("Engine start", 309), nil, function() return "START" end), act("CANOPY", ground("Canopy", 71), is("SU34_ECS_CAN"), function() return num("SU34_ECS_CAN") > 0.5 and "OPEN" or "CLOSED" end), act("ENGINES", ground("Engine stop", 310), nil, function() return "STOP" end),
	       flaps("0", 21450, 0), flaps("50", 21451, 1), flaps("100", 21452, 2),
	       show("RPM L", val("SU34_RPM_L", "%.0f")), show("APU", val("SU34FM_FM_APU_RPM", "%.0f", 100)), show("RPM R", val("SU34_RPM_R", "%.0f")),
	       show("FUEL", FUEL), show("GEAR", gear_text), show("BOMBS", val("SU34_BOMBS", "%.0f")),
	       act("NAV LT", "lights"), act("LDG LT", send(328)), act("CHUTE", "chute", is("SU34FM_FM_CHUTE"), chute_text)},
	OBR = {RADAR(), act("LOCK", "lock"), act("CENTER", "center"),
	       act("ZONE", "scan_dn", nil, function() return "NARROW" end), act("ZONE", "scan_up", nil, function() return "WIDE" end), show("MODE", function() return ({"NAV", "A/A", "A/G"})[math.floor(num("SU34_MODE") + 0.5)] or "-" end),
	       act("RANGE", "zoom_out", nil, function() return "MORE" end), act("RANGE", "zoom_in", nil, function() return "LESS" end)},
	BZP = {act("A/G", "mode_ag", is("SU34_MODE", 3)), act("NEXT", "weapon", nil, function() return "STORE" end), STORE,
	       act("QTY", "ripple_n"), act("INTERVAL", "ripple_t"), LASER(),
	       act("TGT", "wp_prev", nil, function() return "PREV" end), show("TGT", val("SU34_WP_NUM", "%.0f")), act("TGT", "wp_next", nil, function() return "NEXT" end),
	       show("BRG", val("SU34FM_AP_NAV_TRK", "%03.0f")), show("KM", val("SU34_WP_DIST", "%.1f")), {"ZONE", function() return num("SU34_BMB_OK") > 0.5 and "IN" or "OUT" end, nil, is("SU34_BMB_OK")},
	       TV(), show("BOMBS", val("SU34_BOMBS", "%.0f")), act("GUN", "gun", nil, val("SU34_GUN", "%.0f"))},
	BZV = {act("A/A", "mode_aa", is("SU34_MODE", 2)), RADAR(), STORE,
	       act("BVR", "aa_bvr"), act("VERTICAL", "aa_vs"), act("BORE", "aa_bore"),
	       act("HELMET", "aa_hms"), act("LOCK", "lock"), act("NEXT", "weapon", nil, function() return "STORE" end),
	       show("IAS", SPD), show("MACH", val("SU34_MACH", "%.2f")), act("GUN", "gun", nil, val("SU34_GUN", "%.0f"))},
	-- three pages behind one key: press REP again for the next one
	REP = {
		{title = "CMDS", first = 8,      -- the cursor starts on START
			show("FLARES", val("SU34_CM_FL", "%.0f")), show("PROGRAM", val("SU34_CM_PRG", "%.0f")), show("CHAFF", val("SU34_CM_CF", "%.0f")),
			act("PROGRAM", "cm_prev", nil, function() return "PREV" end), show("KIND", function() return SU34CM.TYPES[SU34CM.prog[SU34CM.sel].type] end), act("PROGRAM", "cm_next", nil, function() return "NEXT" end),
			act("FLARE", "flare", nil, function() return "SINGLE" end), act("START", "cm_start", is("SU34_CM_RUN"), function() return num("SU34_CM_RUN") > 0.5 and "RUN" or "READY" end), act("CHAFF", "chaff", nil, function() return "SINGLE" end),
			cm_mode(1), act("STOP", "cm_stop"), cm_mode(2),
			cm_mode(3), cm_mode(4), cm_mode(5)},
		{title = "CMDS PROG",
			act("PROGRAM", "cm_next", nil, val("SU34_CM_PRG", "%.0f")), act("TYPE", function() SU34CM.inc("type") end, nil, function() return SU34CM.TYPES[SU34CM.prog[SU34CM.sel].type] end), act("START", "cm_start", is("SU34_CM_RUN")),
			cm_edit("CH SEQ", "ch", "seq"), cm_edit("SEQ INT", "ch", "si"), cm_total("CH ALL", "ch"),
			cm_edit("CH BURST", "ch", "qty"), cm_edit("BRST INT", "ch", "bi"), E,
			cm_edit("FL SEQ", "fl", "seq"), cm_edit("SEQ INT", "fl", "si"), cm_total("FL ALL", "fl"),
			cm_edit("FL BURST", "fl", "qty"), cm_edit("BRST INT", "fl", "bi"), E},
		{title = "ECM",
			act("JAMMER", "ecm", is("SU34_K_ECM"), function() return num("SU34_K_ECM") > 0.5 and "JAM" or "STBY" end), show("EMITTERS", val("SU34_EW_N", "%.0f")), {"LOCK", function() return num("SU34_RWR_LOCK") > 0.5 and "WARN" or "NO" end, nil, is("SU34_RWR_LOCK")},
			act("AIR", "rwr_air", is("RWRAIR"), onoff("RWRAIR")), act("SEA", "rwr_sea", is("RWRSEA"), onoff("RWRSEA")), act("SAM", "rwr_sam", is("RWRSAM"), onoff("RWRSAM")),
			act("EWR", "rwr_ewr", is("RWREWR"), onoff("RWREWR"))},
	},
	REK = rek,
	OVP = {TV(), act("IR", "night_tv", is("MODE_NIGHT_TV_TXT")), LASER(),
	       act("ZOOM", "zoom_out", nil, function() return "OUT" end), act("ZOOM", "zoom_in", nil, function() return "IN" end), act("LOCK", "lock"),
	       act("GATE", "scan_dn", nil, function() return "SMALL" end), act("GATE", "scan_up", nil, function() return "LARGE" end), act("CENTER", "center")},
	GO  = {show("SYS 1", val("SU34FM_FM_HYD1", "%.0f", 280)), show("KG/CM2"), show("SYS 2", val("SU34FM_FM_HYD2", "%.0f", 280)),
	       act("GEAR", send(68), is("SU34FM_FM_GEAR"), gear_text), act("AIRBRAKE", "airbrake", is("SU34FM_AIRBRAKE"), onoff("SU34FM_AIRBRAKE")), act("CHUTE", "chute", is("SU34FM_FM_CHUTE"), chute_text),
	       flaps("0", 21450, 0), flaps("50", 21451, 1), flaps("100", 21452, 2),
	       act("PROBE", "probe", is("SU34_PROBE"), function() return num("SU34_PROBE") > 0.5 and "OUT" or "IN" end), show("SLATS", val("SU34_FCS_SLAT", "%.0f %%")), show("FLAPS", val("SU34_FCS_FLAP", "%.0f %%"))},
	GD  = {show("RPM L", val("SU34_RPM_L", "%.0f %%")), E, show("RPM R", val("SU34_RPM_R", "%.0f %%")),
	       show("T4 L", val("SU34_T4_L", "%.0f")), E, show("T4 R", val("SU34_T4_R", "%.0f")),
	       show("KG/MIN", val("SU34_FF_L", "%.0f")), E, show("KG/MIN", val("SU34_FF_R", "%.0f")),
	       show("FUEL", FUEL), show("MIN", val("SU34_FUEL_MIN", "%.0f")), show("KM", val("SU34_RANGE_KM", "%.0f")),
	       act("ENGINES", ground("Engine start", 309), nil, function() return "START" end), show("APU", val("SU34FM_FM_APU_RPM", "%.0f %%", 100)), act("ENGINES", ground("Engine stop", 310), nil, function() return "STOP" end)},
	BKR = {show("ENG L", check("SU34_RPM_L", 55)), show("ENG R", check("SU34_RPM_R", 55)), show("APU", function() return num("SU34FM_FM_APU_RPM") > 0.9 and "RUN" or "OFF" end),
	       show("HYD 1", check("SU34FM_FM_HYD1", 0.6)), show("HYD 2", check("SU34FM_FM_HYD2", 0.6)), show("FCS", function() return num("SU34FM_FM_HYD1") + num("SU34FM_FM_HYD2") > 0.6 and "OK" or "FAIL" end),
	       show("GEN L", check("SU34_EL_GL", 0.5)), show("GEN R", check("SU34_EL_GR", 0.5)), show("DC BUS", val("SU34_EL_DC", "%.0f V")),
	       show("FUEL", function() return num("SU34_FUEL_T") > 1.5 and "OK" or "LOW" end), show("CANOPY", function() return num("SU34_ECS_CAN") > 0.5 and "OPEN" or "OK" end), show("G", val("SU34_G", "%.1f"))},
}

SU34PU = {L = {page = 5, cur = 1, brt = 1}, R = {page = 6, cur = 1, brt = 1}}
local OTHER = {L = "R", R = "L"}
local function fields(s)
	local f = PAGES[SU34_PULT_PAGES[s.page][1]]
	if type(f) == "function" then f = f() end
	if f[1] and f[1].title then               -- several pages behind one key
		local n = #f
		s.sub = ((s.sub or 1) - 1) % n + 1
		return f[s.sub], f[s.sub].title, string.format("%d/%d", s.sub, n)
	end
	return f
end
local function has_action(f) return f and f[3] ~= nil end
local function first(f) if f.first then return f.first end for k = 1, 15 do if has_action(f[k]) then return k end end return 0 end

local function set(name, v)          -- text only: never empty and never something DCS would read as a number
	if v == nil or v == "" then v = " " end
	if tonumber(v) ~= nil then v = "_"..v end
	h(name):set(v)
end
local function set_value(n, v)       -- a number goes to its own parameter, together with the matching format
	local q = tonumber(v)
	if q == nil or q ~= q or math.abs(q) > 1e6 then
		h(n.."F"):set(0)
		set(n.."B", q == nil and v or "---")
		return
	end
	local dec = #(string.match(v, "%.(%d+)$") or "")
	local f = math.min(dec, 3) + 1
	if dec == 0 and string.match(v, "^0%d%d$") then f = 5 end
	h(n.."N"):set(q)
	h(n.."F"):set(f)
end
for _, side in ipairs({"L", "R"}) do -- valid contents before the first picture is drawn
	local n = "SU34_PU_"..side.."_"
	for _, k in ipairs({"H1", "H2", "H3"}) do set(n..k, " ") end
	for k = 1, 15 do
		set(n..k.."_A", " ")
		set(n..k.."_B", " ")
		h(n..k.."_N"):set(0)
		h(n..k.."_F"):set(0)
		h(n..k.."_ON"):set(0)
		h(n..k.."_CUR"):set(0)
	end
end
h("SU34_CLOCK"):set("--:--:--")
h("SU34_K_DCT_NAME"):set(" ")
for k = 1, 12 do
	for _, x in ipairs({"_NAME", "_LAT", "_LON"}) do h("SU34_INF"..k..x):set(" ") end
end

local function draw(side)
	local s = SU34PU[side]
	local n = "SU34_PU_"..side.."_"
	local def, f, title, count = SU34_PULT_PAGES[s.page], fields(s)
	if not has_action(f[s.cur]) then s.cur = first(f) end
	set(n.."H1", count and (def[1].." "..count) or def[1])
	set(n.."H2", title or def[2])
	local c = f[s.cur]
	set(n.."H3", c and "> "..c[1] or " ")
	for k = 1, 15 do
		local x = f[k]
		set(n..k.."_A", x and x[1] or " ")
		set_value(n..k.."_", x and x[2] and x[2]() or " ")
		h(n..k.."_ON"):set(x and x[4] and x[4]() and 1 or 0)
		h(n..k.."_CUR"):set(k == s.cur and 1 or 0)
	end
	h("SU34_PULT_"..side.."_BRT"):set(s.brt)
end
local function move(s, d)
	local f = fields(s)
	for i = 1, 15 do
		local k = (s.cur - 1 + d * i) % 15 + 1
		if has_action(f[k]) then s.cur = k return end
	end
end

function SU34PU.key(side, k)
	local s = SU34PU[side]
	SU34K.msg = "P"..side..":"..k
	if k <= 18 then
		s.sub = (k == s.page) and (s.sub or 1) + 1 or 1
		s.page = k
		s.cur = first((fields(s)))
	elseif k == 19 then move(s, -1)
	elseif k == 21 then move(s, 1)
	elseif k == 20 then
		local f = fields(s)[s.cur]
		if has_action(f) then SU34K.msg = SU34K.msg.."/"..f[1] f[3](2) end
	elseif k == 22 then s.brt = math.max(0.2, s.brt - 0.15)
	elseif k == 23 then s.brt = math.min(1, s.brt + 0.15)
	elseif k == 24 then
		local o = SU34PU[OTHER[side]]
		o.page, o.cur, o.sub = s.page, s.cur, s.sub
	end
	draw("L") draw("R")
end

local timer = 0
function SU34PU.update(dt)
	timer = timer - dt
	if timer > 0 then return end
	timer = 0.2
	draw("L") draw("R")
end
