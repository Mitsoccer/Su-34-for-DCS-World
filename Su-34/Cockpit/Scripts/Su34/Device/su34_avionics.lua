
dofile(LockOn_Options.script_path.."command_defs.lua")
dofile(LockOn_Options.script_path.."devices.lua")

local dev = GetSelf()
local sensor_data = get_base_data()
local update_time_step = 0.02
make_default_activity(update_time_step)

local RAD = 57.29577951308232

local NAV_KEYS  = { Keys.PlaneModeNAV }
local OTHER_KEYS = { Keys.PlaneModeBVR, Keys.PlaneModeVS, Keys.PlaneModeBore, Keys.PlaneModeHelmet,
                     Keys.PlaneModeFI0, Keys.PlaneModeGround, Keys.PlaneModeCannon }
for _, k in ipairs(NAV_KEYS)   do if k then dev:listen_command(k) end end
for _, k in ipairs(OTHER_KEYS) do if k then dev:listen_command(k) end end

local SU34_NAV = get_param_handle("SU34_NAV")
SU34_NAV:set(1)
local nav_wanted  = 1
local start_timer = 0

local routes = nil
if get_mission_route ~= nil then routes = get_mission_route() end
local wp_index = 2

local function wrap360(a)
	a = a % 360
	if a < 0 then a = a + 360 end
	return a
end
local function wrap180(a)
	a = wrap360(a)
	if a > 180 then a = a - 360 end
	return a
end
local function clamp(v, lo, hi)
	if v < lo then return lo elseif v > hi then return hi end
	return v
end

local P = {}
local function p(name) if P[name] == nil then P[name] = get_param_handle(name) end return P[name] end
local PK = {}
local function pk(a, k, b)
	local t = PK[a]
	if t == nil then t = {} PK[a] = t end
	local u = t[b]
	if u == nil then u = {} t[b] = u end
	local h = u[k]
	if h == nil then h = get_param_handle(a..k..b) u[k] = h end
	return h
end
local RWR_IDX = {}
for k = 1, 20 do RWR_IDX[k] = string.format("_%02d_", k) end

dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")

local MFD_CODE_INDEX = {1, 5, 2, 3, 4}
local SU34_CWS_AA = get_param_handle("SU34_CWS_AA")
local function is_aa() return SU34_CWS_AA:get() > 0.5 end
local AA_MODE_KEYS = {}
for _, k in ipairs({Keys.PlaneModeBVR, Keys.PlaneModeVS, Keys.PlaneModeBore, Keys.PlaneModeHelmet, Keys.PlaneModeFI0}) do
	if k then AA_MODE_KEYS[k] = true end
end
local PICTURE_CODE = 5

local function picture_page(code)
	if code ~= PICTURE_CODE then return -1 end
	return is_aa() and SUB_PAGE_ID.SU34RDR or SUB_PAGE_ID.SU34TV
end
local PAGE_CYCLE = {SUB_PAGE_ID.SU34ADI, SUB_PAGE_ID.SU34HSI, SUB_PAGE_ID.SU34MAP, SUB_PAGE_ID.SU34SYS, SUB_PAGE_ID.SU34RWR, SUB_PAGE_ID.SU34BMB, SUB_PAGE_ID.SU34SMS, -1}
local PAGE_CMD_BASE = 10000
for n = 1, 5 do dev:listen_command(PAGE_CMD_BASE + n) end

local function next_page(n)
	local code = MFD_CODE_INDEX[n]
	if code == nil then return end
	local h = get_param_handle("SU30MFD"..code.."MODE")
	local cur = h:get()
	if math.abs(cur - SUB_PAGE_ID.SU34RDR) < 0.1 or math.abs(cur - SUB_PAGE_ID.SU34TV) < 0.1 then cur = -1 end
	local idx = 0
	for i, id in ipairs(PAGE_CYCLE) do
		if math.abs(cur - id) < 0.1 then idx = i end
	end
	idx = idx + 1
	if idx > #PAGE_CYCLE then idx = 1 end
	local id = PAGE_CYCLE[idx]
	if id == -1 then id = picture_page(code) end
	h:set(id)
end

local HSI_RANGES = {25000, 50000, 100000, 200000, 400000}
local hsi_range_i = 3
dev:listen_command(10011)

local MAP_RANGES = {10000, 25000, 50000, 100000, 200000, 400000}
local MAP_GRID   = { 2000,  5000, 10000,  25000,  50000, 100000}
local map_range_i = 4

local BMB = {K = 0.232 / 25000, HW = 0.695, UP = 1.228, DN = 0.232, DMIN = 17000, DMAX = 72000, HA = math.deg(math.asin(25 / 72))}

local function is_page(cur, id) return math.abs(cur - id) < 0.1 end

local bezel_seq = 0

local inf_tab = 1
local hyd1, hyd2 = 0, 0
local FUEL_MAX = 12100
local fuel_start = 0

local function bezel_press(code, btn) if SU34K then SU34K.press(code, btn) end end

dofile(LockOn_Options.script_path.."Su34/su34_charts.lua")
local chart_id = su34_chart_for(get_terrain_related_data and get_terrain_related_data("name"))
local chart = chart_id and SU34_CHARTS[chart_id]
local chart_checked = chart ~= nil
local chart_named = false

local SUN_DAY, SUN_NIGHT = 3, -6
local SUN_CLOCK_OFFSET = 0
local SUN_DECL
do
	local d = LockOn_Options.date or {month = 6, day = 21}
	local cum = {0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334}
	local doy = (cum[d.month or 6] or 151) + (d.day or 21)
	SUN_DECL = math.rad(-23.44) * math.cos(2 * math.pi / 365 * (doy + 10))
end
local sun_lat, sun_lon = 43, 41
local function sun_elevation(hours)
	local tz = math.floor(sun_lon / 15 + 0.5)
	local solar = hours - tz - SUN_CLOCK_OFFSET + sun_lon / 15
	local ha = math.rad((solar - 12) * 15)
	local la = math.rad(sun_lat)
	local s = math.sin(la) * math.sin(SUN_DECL) + math.cos(la) * math.cos(SUN_DECL) * math.cos(ha)
	return math.deg(math.asin(math.max(-1, math.min(1, s))))
end
dev:listen_command(10013)
dev:listen_command(10014)

local wbrk_l, wbrk_r = false, false
local wbrk_ax_l, wbrk_ax_r = 0, 0
for _, k in ipairs({74, 75, 961, 962, 963, 964, 2101, 2112, 2113}) do dev:listen_command(k) end
local range_f = nil
dev:listen_command(10012)
local AF_NAME, MAP_AF_NAME = {}, {}
for k = 1, 10 do
	AF_NAME[k] = get_param_handle("SU34_A"..k.."_NAME")
	AF_NAME[k]:set(" ")
	MAP_AF_NAME[k] = get_param_handle("SU34_MA"..k.."_NAME")
	MAP_AF_NAME[k]:set(" ")
end
local RWR_SYM = {}
for k = 1, 20 do
	RWR_SYM[k] = get_param_handle("SU34_TH"..k.."_SYM")
	RWR_SYM[k]:set(" ")
end

local ST_ABR = {}
for k = 1, 12 do
	ST_ABR[k] = get_param_handle("SU34_ST"..k.."_ABR")
	ST_ABR[k]:set(" ")
end

for k = 1, 12 do
	pk("SU34_ST", k, "_LD"):set(0)
	pk("SU34_ST", k, "_SEL"):set(0)
	pk("SU34_ST", k, "_RACK"):set(0)
	pk("SU34_ST", k, "_TYPE"):set(1)
end
p("SU34_SEL_ABR"):set(" ")
p("SU34_LOAD_ABR"):set(" ")
local ADAPTER = {
	{0.05, "BMB/RKT",   "bomb"},
	{0.10, "KAB-1500", "bomb"},
	{0.15, "FAB-1500", "bomb"},
	{0.25, "R-77",     "aa"},
	{0.30, "R-27",     "aa"},
	{0.35, "R-27",     "aa"},
	{0.45, "Kh-29/31",  "ag"},
	{0.55, "R-73",     "aa"},
	{1.00, "Kh-58/59",  "ag"},
}
local function adapter_of(v)
	if v == nil or v < 0.02 then return nil end
	for _, a in ipairs(ADAPTER) do
		if math.abs(v - a[1]) < 0.02 then return a end
	end
	return {v, "?", "other"}
end
local lamps_alive = false
local gun_rounds = 150
local gun_mode, gun_firing = false, false
dev:listen_command(84)
dev:listen_command(85)
local SU34_MFD5_FLIP = get_param_handle("SU34_MFD5_FLIP")
SU34_MFD5_FLIP:set(1)
dev:listen_command(10021)
dev:listen_command(10030)
dev:listen_command(Keys.PlaneRadarOnOff)
local SU34_RDR_ON = get_param_handle("SU34_RDR_ON")
local SU34_CLOCK = get_param_handle("SU34_CLOCK")

local airfields = {}
if get_terrain_related_data ~= nil then
	local t = get_terrain_related_data("Airdromes") or {}
	for _, a in pairs(t) do
		if a.reference_point ~= nil then
			local nm = " "
			if a.names ~= nil and type(a.names.en) == "string" then nm = string.sub(a.names.en, 1, 15) end
			if tonumber(nm) ~= nil then nm = "_"..nm end
			local rwy = 0
			if a.runwayName ~= nil and a.runwayName[0] ~= nil then
				rwy = (tonumber((string.gsub(tostring(a.runwayName[0]), "[^0-9]", ""))) or 0) * 10
			end
			airfields[#airfields + 1] = {x = a.reference_point.x, y = a.reference_point.y, name = nm, rwy = rwy}
		end
	end
end
for k = 1, #airfields do airfields[k].id = k end

local SU34_MODE = get_param_handle("SU34_MODE")
local function follow_mode()
	local h = pk("SU30MFD", PICTURE_CODE, "MODE")
	local cur = h:get()
	local tv, rdr = SUB_PAGE_ID.SU34TV, SUB_PAGE_ID.SU34RDR
	if not (is_page(cur, -1) or is_page(cur, tv) or is_page(cur, rdr)) then return end
	local mode = math.floor(SU34_MODE:get() + 0.5)
	local want = cur
	if mode == 3 then want = tv
	elseif mode == 2 then want = rdr
	elseif mode == 1 and is_page(cur, rdr) then want = tv end
	if not is_page(cur, want) then h:set(want) end
end

function post_initialize()
	SU34_NAV:set(1)
end

local function su34_command(command, value)
	if command == 10030 then
		dispatch_action(nil, Keys.ToggleMirrors)
		return
	end
	if command == Keys.PlaneRadarOnOff then
		SU34_RDR_ON:set(1 - math.floor(SU34_RDR_ON:get() + 0.5))
		return
	end
	if command == 10021 then
		local v = (math.floor(SU34_MFD5_FLIP:get() + 0.5) + 1) % 3
		SU34_MFD5_FLIP:set(v)
		local what = {[0] = "0 (as drawn)", [1] = "1 (turn A)", [2] = "2 (turn B)"}
		print_message_to_user("MFD5 mirror fix: setting "..what[v])
		return
	end
	if command == 84 then
		gun_firing = true
		if not gun_mode and SU34_MODE:get() > 1.5 then SU34CM.trigger(4) end      -- SEMI: own weapon release
		return
	end
	if command == 85 then gun_firing = false return end
	if command == Keys.PlaneModeCannon then
		gun_mode = true
	else
		for _, k in ipairs(NAV_KEYS) do if command == k then gun_mode = false end end
		for _, k in ipairs(OTHER_KEYS) do if command == k then gun_mode = false end end
	end
	if command > 3100 and command < 3300 then
		if value <= 0 then return end
		local base = (command >= 3200) and 3200 or 3100
		bezel_press((base == 3200) and 5 or 1, command - base)
		return
	end
	if command == 74 then wbrk_l, wbrk_r = true, true return end
	if command == 75 then wbrk_l, wbrk_r = false, false return end
	if command == 961 then wbrk_l = true return end
	if command == 962 then wbrk_l = false return end
	if command == 963 then wbrk_r = true return end
	if command == 964 then wbrk_r = false return end
	if command == 2101 then wbrk_ax_l = (value + 1) / 2 wbrk_ax_r = wbrk_ax_l return end
	if command == 2112 then wbrk_ax_l = (value + 1) / 2 return end
	if command == 2113 then wbrk_ax_r = (value + 1) / 2 return end
	if command == 10013 then map_range_i = math.max(map_range_i - 1, 1) return end
	if command == 10014 then map_range_i = math.min(map_range_i + 1, #MAP_RANGES) return end
	if command == 10011 then hsi_range_i = math.min(hsi_range_i + 1, #HSI_RANGES) return end
	if command == 10012 then hsi_range_i = math.max(hsi_range_i - 1, 1) return end
	if command > PAGE_CMD_BASE and command <= PAGE_CMD_BASE + 5 then
		next_page(command - PAGE_CMD_BASE)
		return
	end
	for _, k in ipairs(NAV_KEYS) do
		if command == k then nav_wanted = 1 return end
	end
	if AA_MODE_KEYS[command] then
		get_param_handle("SU30MFD"..PICTURE_CODE.."MODE"):set(SUB_PAGE_ID.SU34RDR)
	end
	for _, k in ipairs(OTHER_KEYS) do
		if command == k then nav_wanted = 0 return end
	end
end

local INF_ROWS = 12
local inf_timer = 0

local function dms(v, width)
	local t = math.floor(math.abs(v) * 3600 + 0.5)
	return string.format("%0"..width.."d:%02d:%02d", math.floor(t / 3600), math.floor(t / 60) % 60, t % 60)
end

local geo_warned = false
local function geo(x, z)
	if lo_to_geo_coords == nil then return end
	local la, lo = lo_to_geo_coords(x, z)
	if type(la) == "table" then
		local t = la
		la = t.lat or t.latitude or t.Lat or t[1]
		lo = t.lon or t.long or t.longitude or t.Lon or t[2]
		if (type(la) ~= "number" or type(lo) ~= "number") and not geo_warned and log ~= nil and log.write ~= nil then
			geo_warned = true
			local keys = {}
			for k, v in pairs(t) do keys[#keys + 1] = tostring(k).."="..tostring(v) end
			log.write("SU34AV", log.WARNING, "lo_to_geo_coords returned: "..table.concat(keys, ", "))
		end
	end
	if type(la) == "number" and type(lo) == "number" then return la, lo end
end

local function geo_text(x, z)
	local la, lo = geo(x, z)
	if la == nil then return "--", "--" end
	return ((la >= 0) and "N " or "S ")..dms(la, 2), ((lo >= 0) and "E " or "W ")..dms(lo, 3)
end

local function inf_row(k, num, name, x, z, cur)
	local lat, lon = geo_text(x, z)
	if tonumber(name) ~= nil then name = "_"..name end
	pk("SU34_INF", k, "_NUM"):set(num)
	pk("SU34_INF", k, "_NAME"):set(name)
	pk("SU34_INF", k, "_LAT"):set(lat)
	pk("SU34_INF", k, "_LON"):set(lon)
	pk("SU34_INF", k, "_CUR"):set(cur and 1 or 0)
	pk("SU34_INF", k, "_V"):set(1)
end

local function inf_update(sx, sz)
	local n = 0
	p("SU34_INF_TAB"):set(inf_tab)
	if inf_tab == 1 and routes ~= nil then
		local first = math.max(1, math.min(wp_index - 2, #routes - INF_ROWS + 1))
		for i = first, math.min(#routes, first + INF_ROWS - 1) do
			local wp = routes[i]
			if wp ~= nil and wp.x ~= nil and wp.y ~= nil then
				n = n + 1
				local name = (type(wp.name) == "string" and wp.name ~= "") and string.sub(wp.name, 1, 12) or "-------"
				inf_row(n, i - 1, name, wp.x, wp.y, i == wp_index)
			end
		end
	elseif inf_tab == 2 then
		local list = {}
		for _, af in ipairs(airfields) do
			local dx, dz = af.x - sx, af.y - sz
			list[#list + 1] = {af = af, d = dx * dx + dz * dz}
		end
		table.sort(list, function(u, v) return u.d < v.d end)
		SU34K.airfields = list
		for i = 1, math.min(#list, INF_ROWS) do
			n = n + 1
			inf_row(n, i, string.sub(list[i].af.name or " ", 1, 12), list[i].af.x, list[i].af.y, i == SU34K.inf_cur)
		end
	end
	SU34K.rows = n
	for k = n + 1, INF_ROWS do pk("SU34_INF", k, "_V"):set(0) end
end

local st = {clock_s = -1, near_n = 0, near_timer = 0, sun_timer = 0,
	wpx = {}, wpy = {}, mwx = {}, mwy = {}, near = {}, near_ids = {}, scratch = {}, rwr_idx = RWR_IDX}
for k = 1, 10 do st.near[k] = {} end
function st.pick_near(sx, sz)
	local n = #airfields
	local sc = st.scratch
	for i = 1, n do
		local a = airfields[i]
		local s = sc[i]
		if s == nil then s = {} sc[i] = s end
		local dx, dz = a.x - sx, a.y - sz
		s.i, s.d = i, dx * dx + dz * dz
	end
	for i = n + 1, #sc do sc[i] = nil end
	table.sort(sc, function(u, v) return u.d < v.d end)
	st.near_n = math.min(10, n)
	for k = 1, st.near_n do st.near_ids[k] = sc[k].i end
end

-- STEUERKNUEPPEL. Der Knueppel folgt direkt den Eingabe-Achsen (2001 = Nicken,
-- 2002 = Rollen). Ohne Achsen (Tastatur) dienen die DCS-Sensorwerte, die in
-- diesem Flugmodell vertauscht ankommen. Vorzeichen: -1 dreht die Richtung um.
local STICK_PITCH_SIGN = 1
local STICK_ROLL_SIGN  = 1
local axis_pitch, axis_roll = nil, nil
dev:listen_command(2001)
dev:listen_command(2002)

local function sensor(name)
	local f = sensor_data[name]
	if f == nil then return 0 end
	return f() or 0
end

local function update_stick()
	local pitch = axis_pitch or sensor("getStickRollPosition") / 100
	local roll  = axis_roll  or sensor("getStickPitchPosition") / 100
	p("SU34_STICK_PITCH"):set(clamp(STICK_PITCH_SIGN * pitch, -1, 1))
	p("SU34_STICK_ROLL"):set(clamp(STICK_ROLL_SIGN * roll, -1, 1))
end

-- FAHRWERK. Das einfache Flugmodell kennt nur "umschalten" (68). Die Befehle
-- "einfahren" (430) und "ausfahren" (431) werden hier uebersetzt, aber nur,
-- wenn sich das Fahrwerk nach einer Sekunde nicht von selbst bewegt.
local GEAR_TOGGLE, GEAR_UP, GEAR_DOWN = 68, 430, 431
local gear_req, gear_note = nil, "-"
dev:listen_command(GEAR_TOGGLE)
dev:listen_command(GEAR_UP)
dev:listen_command(GEAR_DOWN)

local function gear_command(command)
	if command == GEAR_TOGGLE then gear_note = "68" return end
	local want = (command == GEAR_DOWN) and 1 or 0
	local now  = get_aircraft_draw_argument_value(0)
	gear_note = tostring(command)
	if math.abs(now - want) < 0.02 then gear_req = nil return end
	if gear_req ~= nil and gear_req.want == want then return end
	gear_req = {want = want, start = now, t = 0}
end

local function update_gear()
	if gear_req == nil then return end
	gear_req.t = gear_req.t + update_time_step
	if gear_req.t < 1.0 then return end
	local moved = math.abs(get_aircraft_draw_argument_value(0) - gear_req.start) > 0.005
	local on_ground = sensor("getWOW_LeftMainLandingGear") > 0
	if not moved and not (gear_req.want == 0 and on_ground) then
		gear_note = "translated_68"
		dispatch_action(nil, GEAR_TOGGLE)
	end
	gear_req = nil
end

-- HUD-UMSCHALTUNG: in NAV zeigt die Su-34 das Su-30-HUD, das DCS-HUD wird dafuer
-- abgedunkelt (747). In den Kampfmodi kommt das DCS-HUD zurueck (746).
local hud_dcs, hud_t = nil, 0
local function update_hud()
	if not SU34_SU30_HUD then return end
	hud_t = hud_t + update_time_step
	if hud_t < 4 then return end
	local want = p("CURMODE"):get() ~= 1
	if want == hud_dcs then return end
	hud_dcs = want
	for i = 1, 1200 do dispatch_action(nil, want and 746 or 747) end
end

-- KEYS of the side-console panels (Su34/Device/su34_pult.lua) and of the three right displays
dofile(LockOn_Options.script_path.."Su34/Pult/felder.lua")
local function panel_key(command, value)
	for side, base in pairs(SU34_PULT_CMD) do
		local k = command - base
		if k >= 1 and k <= 24 then
			if value > 0 then SU34PU.key(side, k) end
			return true
		end
	end
	for disp, base in pairs(SU34_MFD_KEYS) do
		local k = command - base
		if k >= 1 and k <= 25 then
			if value > 0 then bezel_press(disp, k) end
			return true
		end
	end
	return false
end

local FLAP_TXT = {[0] = "0 %", [1] = "50 %", [2] = "100 %"}
local flap_seen = nil
local function update_flap_text()
	local set = math.floor(p("SU34FM_FLAP_SET"):get() + 0.5)
	if flap_seen ~= nil and set ~= flap_seen then print_message_to_user("Flaps "..(FLAP_TXT[set] or "?"), 2) end
	flap_seen = set
end

-- TESTLOG: Saved Games/DCS/Logs/su34_test.csv (Schalter SU34_TESTLOG in config.lua)
local tl = {t = 0, n = 0}
local function update_testlog()
	if not SU34_TESTLOG or tl.off then return end
	tl.t = tl.t + update_time_step
	if tl.t < 0.25 then return end
	tl.t = 0
	local ok = pcall(function()
		if tl.f == nil then
			tl.f = io.open(lfs.writedir().."Logs/su34_test.csv", "w")
			tl.f:write("t;ias_ms;tas_ms;mach;alt_m;ralt_m;vv_ms;pitch_deg;roll_deg;hdg_deg;aoa_deg;g;fuel_kg;thr_l;thr_r;rpm_l;wow;gear0;gear3;gear5;gear_cmd;flap;sens_pitch;sens_roll;axis_pitch;axis_roll;arg71;arg74;ap;at;mfd_key\n")
		end
		local r = {get_model_time(), sensor("getIndicatedAirSpeed"), sensor("getTrueAirSpeed"), sensor("getMachNumber"),
			sensor("getBarometricAltitude"), sensor("getRadarAltitude"), sensor("getVerticalVelocity"),
			sensor("getPitch") * RAD, sensor("getRoll") * RAD, sensor("getHeading") * RAD, sensor("getAngleOfAttack") * RAD,
			sensor("getVerticalAcceleration"), sensor("getTotalFuelWeight"), sensor("getThrottleLeftPosition"),
			sensor("getThrottleRightPosition"), sensor("getEngineLeftRPM"), sensor("getWOW_LeftMainLandingGear"),
			get_aircraft_draw_argument_value(0), get_aircraft_draw_argument_value(3), get_aircraft_draw_argument_value(5),
			gear_note, p("SU34FM_FM_FLAP"):get(), sensor("getStickPitchPosition"), sensor("getStickRollPosition"),
			axis_pitch or "-", axis_roll or "-",
			get_cockpit_draw_argument_value(71), get_cockpit_draw_argument_value(74),
			p("SU34FM_FM_AP_MODE"):get(), p("SU34FM_FM_AT"):get(), SU34K.msg}
		for i = 1, #r do if type(r[i]) == "number" then r[i] = string.format("%.3f", r[i]) end end
		tl.f:write(table.concat(r, ";").."\n")
		tl.n = tl.n + 1
		if tl.n % 8 == 0 then tl.f:flush() end
	end)
	if not ok then tl.off = true end
end

-- DISPLAY KEYS: labels in Su34/mfd_keys.lua, actions in Su34/Device/su34_keys.lua
SU34AV_CTX = {
	picture_page = picture_page, is_aa = is_aa,
	route_count = function() return routes and #routes or 0 end,
	get_wp = function() return wp_index end,
	set_wp = function(i) wp_index = clamp(i, math.min(2, math.max(1, routes and #routes or 1)), math.max(1, routes and #routes or 1)) end,
	get_direct = function() return st.direct end,
	set_direct = function(a) st.direct = a end,
	airfield = function(i)
		if inf_tab ~= 2 or SU34K.airfields == nil then      -- the list is only sorted while it is on a display
			local x, _, z = sensor_data.getSelfCoordinates()
			local keep = inf_tab
			inf_tab = 2 inf_update(x, z) inf_tab = keep inf_timer = 0
		end
		return SU34K.airfields and SU34K.airfields[i] and SU34K.airfields[i].af
	end,
	hsi_range = function(s) hsi_range_i = clamp(hsi_range_i + s, 1, #HSI_RANGES) end,
	map_range = function(s) map_range_i = clamp(map_range_i + s, 1, #MAP_RANGES) end,
	get_inf_tab = function() return inf_tab end,
	set_inf_tab = function(t) inf_tab = t inf_timer = 0 end,
	inf_rows = function() return SU34K.rows or 0 end,
	alt = function() return sensor("getBarometricAltitude") end,
}
local near4, near4_t = {}, -1
function SU34AV_CTX.airfields(n)             -- the nearest n airfields, sorted at most once per second
	local now = math.floor(start_timer)
	if now ~= near4_t then
		near4_t = now
		local x, _, z = sensor_data.getSelfCoordinates()
		near4 = {}
		for _, af in ipairs(airfields) do
			local dn, de = af.x - x, af.y - z
			near4[#near4 + 1] = {af = af, name = af.name, dist = math.sqrt(dn * dn + de * de) / 1000, brg = wrap360(math.atan2(de, dn) * RAD)}
		end
		table.sort(near4, function(u, v) return u.dist < v.dist end)
	end
	return near4
end
function SU34AV_CTX.position()
	local x, _, z = sensor_data.getSelfCoordinates()
	return geo_text(x, z)
end
function SU34AV_CTX.gs()
	local vx, _, vz = sensor_data.getSelfVelocity()
	return math.sqrt(vx * vx + vz * vz) * 3.6
end
dofile(LockOn_Options.script_path.."Su34/Device/su34_cmds.lua")
dofile(LockOn_Options.script_path.."Su34/Device/su34_keys.lua")
dofile(LockOn_Options.script_path.."Su34/Device/su34_pult.lua")

local function update_extras()
	SU34CM.update(update_time_step)
	SU34K.update(update_time_step)
	update_stick()
	update_gear()
	update_hud()
	update_flap_text()
	SU34PU.update(update_time_step)
	update_testlog()
end

function SetCommand(command, value)
	if command == 2001 then axis_pitch = value return end
	if command == 2002 then axis_roll  = value return end
	if command == GEAR_TOGGLE or command == GEAR_UP or command == GEAR_DOWN then gear_command(command) return end
	if panel_key(command, value) then return end
	if SU34CM.command(command, value) then return end
	if SU34K.command(command) then return end
	su34_command(command, value)
end

function update()
	update_extras()
	follow_mode()
	local t = math.floor(get_absolute_model_time()) % 86400
	if t ~= st.clock_s then
		st.clock_s = t
		SU34_CLOCK:set(string.format("%02d:%02d:%02d", math.floor(t / 3600), math.floor(t / 60) % 60, t % 60))
	end
	inf_timer = inf_timer - update_time_step
	if inf_timer <= 0 then
		inf_timer = 0.5
		local ix, _, iz = sensor_data.getSelfCoordinates()
		inf_update(ix, iz)
	end
	local seq = p("SU34_BEZEL_SEQ"):get()
	if seq ~= bezel_seq then
		bezel_seq = seq
		local k = math.floor(p("SU34_BEZEL_KEY"):get() + 0.5)
		bezel_press(math.floor(k / 100), k % 100)
	end
	start_timer = start_timer + update_time_step
	SU34_NAV:set(nav_wanted)

	local pitch = sensor_data.getPitch() * RAD
	local roll  = sensor_data.getRoll()
	local hdg   = wrap360(-sensor_data.getHeading() * RAD)
	local ias   = sensor_data.getIndicatedAirSpeed() * 3.6
	local vx, vy, vz = sensor_data.getSelfVelocity()
	local gs    = math.sqrt(vx * vx + vz * vz) * 3.6
	local alt   = sensor_data.getBarometricAltitude()
	local ralt  = sensor_data.getRadarAltitude()
	local vvi   = sensor_data.getVerticalVelocity()
	local aoa   = sensor_data.getAngleOfAttack() * RAD
	local g     = 1
	if sensor_data.getVerticalAcceleration ~= nil then g = sensor_data.getVerticalAcceleration() end
	local mach  = sensor_data.getMachNumber()
	local slide = 0
	if sensor_data.getAngleOfSlide ~= nil then slide = sensor_data.getAngleOfSlide() end

	p("SU34_ROLL"):set(roll)
	p("SU34_ROLL_DEG"):set(roll * RAD)
	p("SU34_HDG"):set(hdg)
	p("SU34_IAS"):set(ias)
	p("SU34_ALT"):set(alt)
	p("SU34_RALT"):set(ralt)
	p("SU34_RALT_VIS"):set(ralt < 1500 and 1 or 0)
	p("SU34_VVI"):set(vvi)
	p("SU34_AOA"):set(aoa)
	p("SU34_AOA_CLAMP"):set(clamp(aoa, 0, 30))
	p("SU34_G"):set(g)
	p("SU34_MACH"):set(mach)

	p("SU34_HDG_RAD"):set(math.rad(hdg))
	p("SU34_AOA_ARC"):set(math.rad(-25 + clamp(aoa, 0, 30) * 50 / 30))
	p("SU34_ALT_NEEDLE"):set(math.rad(-(alt % 1000) / 1000 * 360))

	local wp_dist, wp_rel, wp_brg = 0, 0, 0
	if st.direct ~= nil or (routes ~= nil and #routes >= 1) then
		if routes ~= nil and wp_index > #routes then wp_index = math.max(1, #routes) end
		local wp = st.direct or routes[wp_index]
		if wp ~= nil and wp.x ~= nil and wp.y ~= nil then
			local sx, sa, sz = sensor_data.getSelfCoordinates()
			local dn, de = wp.x - sx, wp.y - sz
			wp_dist = math.sqrt(dn * dn + de * de)
			wp_brg  = wrap360(math.atan2(de, dn) * RAD)
			wp_rel  = wrap180(wp_brg - hdg)
			if st.direct == nil and SU34K.auto and wp_dist < 1500 and wp_index < #routes then wp_index = wp_index + 1 end
		end
		p("SU34_WP_VIS"):set(1)
		p("SU34FM_AP_NAV_OK"):set(wp_dist > 1000 and 1 or 0)
		p("SU34FM_AP_NAV_TRK"):set(wp_brg)
	else
		p("SU34_WP_VIS"):set(0)
		p("SU34FM_AP_NAV_OK"):set(0)
	end
	p("SU34_WP_NUM"):set(st.direct and 0 or wp_index - 1)
	p("SU34_WP_DIST"):set(wp_dist / 1000)
	local eta = 0
	if gs > 50 then eta = wp_dist / (gs / 3.6) end
	do
		local d = wp_dist * BMB.K
		local bx, by = d * math.sin(math.rad(wp_rel)), d * math.cos(math.rad(wp_rel))
		local s = 1
		if bx >  BMB.HW then s = math.min(s,  BMB.HW / bx) end
		if bx < -BMB.HW then s = math.min(s, -BMB.HW / bx) end
		if by >  BMB.UP then s = math.min(s,  BMB.UP / by) end
		if by < -BMB.DN then s = math.min(s, -BMB.DN / by) end
		p("SU34_BMB_X"):set(bx * s)
		p("SU34_BMB_Y"):set(by * s)
		p("SU34_BMB_V"):set((s >= 1 and wp_dist > 0) and 1 or 0)
		p("SU34_BMB_OK"):set((wp_dist >= BMB.DMIN and wp_dist <= BMB.DMAX and math.abs(wp_rel) <= BMB.HA) and 1 or 0)
		p("SU34_BMB_LAD"):set(clamp(wp_dist / 1000, 0, 100) * BMB.K * 1000)
		p("SU34_BMB_T"):set(eta)
	end

	local gn = get_aircraft_draw_argument_value(0)
	local gl = get_aircraft_draw_argument_value(5)
	local gr = get_aircraft_draw_argument_value(3)
	local function gear_state(v)
		if v > 0.98 then return 2 elseif v > 0.02 then return 1 end
		return 0
	end
	p("SU34_GEAR_N"):set(gear_state(gn))
	p("SU34_GEAR_L"):set(gear_state(gl))
	p("SU34_GEAR_R"):set(gear_state(gr))
	local ns = gear_state(gn)
	local function main_box(m) if m == 0 then return 0 end return math.min(m, math.max(ns, 1)) end
	local flaps = 0
	if sensor_data.getFlapsPos ~= nil then flaps = sensor_data.getFlapsPos() end
	if flaps > 1.5 then flaps = flaps / 100 end
	local fr = math.max(clamp(flaps, 0, 1), get_aircraft_draw_argument_value(9))
	local fl = math.max(clamp(flaps, 0, 1), get_aircraft_draw_argument_value(10))
	p("SU34_FLAP_L"):set(fl > 0.1 and 1 or 0)
	p("SU34_FLAP_R"):set(fr > 0.1 and 1 or 0)
	local brake = 0
	if sensor_data.getSpeedBrakePos ~= nil then brake = sensor_data.getSpeedBrakePos() end
	local fuel = 0
	if sensor_data.getTotalFuelWeight ~= nil then fuel = sensor_data.getTotalFuelWeight() end
	p("SU34_FUEL_T"):set(fuel / 1000)
	fuel_start = math.max(fuel_start, fuel / 1000)
	p("SU34_FUEL_P"):set(fuel_start)
	local ff_ = clamp(fuel / FUEL_MAX, 0, 1)
	p("SU34_TANK6"):set(clamp((ff_ - 0.75) / 0.25, 0, 1))
	p("SU34_TANKS"):set(clamp(ff_ / 0.75, 0, 1))
	p("SU34_PROBE"):set(get_aircraft_draw_argument_value(22) > 0.5 and 1 or 0)

	local HSI_R = 0.62
	local HSI_RANGE = HSI_RANGES[hsi_range_i]
	p("SU34_HSI_RANGE_KM"):set(HSI_RANGE / 1000)
	local sx, sa, sz = sensor_data.getSelfCoordinates()
	local function map_xy(px, pz)
		local dn, de = px - sx, pz - sz
		local d = math.sqrt(dn * dn + de * de)
		local rel = math.rad(wrap180(math.atan2(de, dn) * RAD - hdg))
		local r = d / HSI_RANGE * HSI_R
		return r * math.sin(rel), r * math.cos(rel), r, d, wrap360(math.atan2(de, dn) * RAD)
	end
	local function clip(ax, ay, bx, by, R)
		local dx, dy = bx - ax, by - ay
		local A = dx * dx + dy * dy
		local B = 2 * (ax * dx + ay * dy)
		local C = ax * ax + ay * ay - R * R
		if A < 1e-12 then return C <= 0, ax, ay, bx, by end
		local disc = B * B - 4 * A * C
		if disc <= 0 then return false, 0, 0, 0, 0 end
		local sq = math.sqrt(disc)
		local t1, t2 = (-B - sq) / (2 * A), (-B + sq) / (2 * A)
		local u1, u2 = math.max(t1, 0), math.min(t2, 1)
		if u1 >= u2 then return false, 0, 0, 0, 0 end
		return true, ax + dx * u1, ay + dy * u1, ax + dx * u2, ay + dy * u2
	end
	local nwp = 0
	local wpx, wpy, mwx, mwy, near = st.wpx, st.wpy, st.mwx, st.mwy, st.near
	for k = 1, 20 do wpx[k], wpy[k], mwx[k], mwy[k] = nil, nil, nil, nil end
	if routes ~= nil then nwp = math.min(#routes, 20) end
	for k = 1, 20 do
		local vis = 0
		if k <= nwp and routes[k] ~= nil and routes[k].x ~= nil then
			local x, y, r = map_xy(routes[k].x, routes[k].y)
			wpx[k], wpy[k] = x, y
			if r <= HSI_R - 0.03 then vis = 1 end
			pk("SU34_R", k, "_X"):set(x)
			pk("SU34_R", k, "_Y"):set(y)
		end
		pk("SU34_R", k, "_V"):set(vis)
		pk("SU34_R", k, "_N"):set(k - 1)
		pk("SU34_R", k, "_CUR"):set((k == wp_index) and 1 or 0)
	end
	for k = 1, 19 do
		local vis = 0
		if wpx[k] ~= nil and wpx[k + 1] ~= nil then
			local ok, x1, y1, x2, y2 = clip(wpx[k], wpy[k], wpx[k + 1], wpy[k + 1], HSI_R)
			if ok then
				vis = 1
				pk("SU34_LG", k, "_X1"):set(x1); pk("SU34_LG", k, "_Y1"):set(y1)
				pk("SU34_LG", k, "_X2"):set(x2); pk("SU34_LG", k, "_Y2"):set(y2)
			end
		end
		pk("SU34_LG", k, "_V"):set(vis)
	end
	do
		local vis = 0
		if wpx[wp_index] ~= nil then
			local ok, x1, y1, x2, y2 = clip(0, 0, wpx[wp_index], wpy[wp_index], HSI_R)
			if ok then vis = 1; p("SU34_CW_X"):set(x2); p("SU34_CW_Y"):set(y2) end
		end
		p("SU34_CW_V"):set(vis)
	end
	st.near_timer = st.near_timer - update_time_step
	if st.near_timer <= 0 then
		st.near_timer = 1
		st.pick_near(sx, sz)
	end
	local near_n = st.near_n
	for k = 1, near_n do
		local af = airfields[st.near_ids[k]]
		local a = near[k]
		a.x, a.y, a.r, a.d, a.brg = map_xy(af.x, af.y)
		a.name, a.rwy, a.px, a.pz = af.name, af.rwy, af.x, af.y
	end
	for k = 1, 10 do
		local a = (k <= near_n) and near[k] or nil
		if a and a.r <= HSI_R - 0.03 then
			pk("SU34_A", k, "_X"):set(a.x)
			pk("SU34_A", k, "_Y"):set(a.y)
			pk("SU34_A", k, "_N"):set(k)
			pk("SU34_A", k, "_V"):set(1)
			pk("SU34_A", k, "_RWY"):set(-math.rad(wrap180(a.rwy - hdg)))
			AF_NAME[k]:set(a.name or " ")
		else
			pk("SU34_A", k, "_V"):set(0)
			AF_NAME[k]:set(" ")
		end
	end
	if near_n > 0 then
		p("SU34_BCN_BRG"):set(near[1].brg)
		p("SU34_BCN_DIST"):set(near[1].d / 1000)
	end
	local eta_s = 0
	if gs > 50 then eta_s = wp_dist / (gs / 3.6) end
	p("SU34_ETA_H"):set(math.floor(eta_s / 3600))
	p("SU34_ETA_M"):set(math.floor(eta_s / 60) % 60)
	p("SU34_ETA_S"):set(math.floor(eta_s) % 60)
	do
		local ax, ay, az = 0, 0, 0
		if sensor_data.getSelfAirspeed ~= nil then ax, ay, az = sensor_data.getSelfAirspeed() end
		local wx, wz = vx - ax, vz - az
		local ws = math.sqrt(wx * wx + wz * wz)
		local wdir = 0
		if ws > 0.5 then wdir = wrap360(math.atan2(-wz, -wx) * RAD) else ws = 0 end
		p("SU34_WIND_DIR"):set(wdir)
		p("SU34_WIND_SPD"):set(ws)
	end

	local any_lock, any_launch = 0, 0
	local emitters = 0
	local blink = (math.floor(start_timer * 3) % 2)
	for k = 1, 20 do
		local i = st.rwr_idx[k]
		local sig = pk("RWR_CONTACT", i, "SIGNAL"):get() or 0
		local shown = pk("RWR", i, "SHOWN"):get() or 0
		local vis = (type(sig) == "number" and sig > 0 and shown == 1) and 1 or 0
		pk("SU34_TH", k, "_V"):set(vis)
		emitters = emitters + vis
		if vis == 1 then
			local az = pk("RWR_CONTACT", i, "AZIMUTH"):get() or 0
			local pw = pk("RWR_CONTACT", i, "POWER_SYN"):get() or 1
			pk("SU34_TH", k, "_AZ"):set(az)
			pk("SU34_TH", k, "_R"):set(clamp(pw, 0.12, 1.0) * 0.55)
			pk("SU34_TH", k, "_T"):set(pk("RWR", i, "OBJ_TYPE"):get() or 0)
			pk("SU34_TH", k, "_SIG"):set(sig)
			pk("SU34_TH", k, "_BL"):set((sig >= 3 and blink == 1) and 0 or 1)
			local isnum = pk("RWR", i, "ISNUM"):get() or 0
			pk("SU34_TH", k, "_ISNUM"):set(isnum)
			pk("SU34_TH", k, "_NUM"):set(tonumber(pk("RWR_CONTACT", i, "UNIT_TYPE_SYN"):get()) or 0)
			local sym = pk("RWR_CONTACT", i, "UNIT_TYPE_SYM"):get()
			if type(sym) == "string" and sym ~= "" then RWR_SYM[k]:set(sym) else RWR_SYM[k]:set(" ") end
			pk("SU34_TH", k, "_PRI"):set(pk("RWR_CONTACT", i, "CURPRIORITY"):get() or 0)
			if sig >= 2 then any_lock = 1 end
			if sig >= 3 then any_launch = 1 end
		end
	end
	p("SU34_RWR_LOCK"):set(any_lock)
	if any_lock == 1 then SU34CM.trigger(5) end      -- AUTO: radar lock or launch
	p("SU34_EW_N"):set(emitters)
	p("SU34_RWR_LAUNCH"):set((any_launch == 1 and blink == 1) and 1 or 0)

	local rpm_l, rpm_r = 0, 0
	if sensor_data.getEngineLeftRPM  ~= nil then rpm_l = sensor_data.getEngineLeftRPM()  or 0 end
	if sensor_data.getEngineRightRPM ~= nil then rpm_r = sensor_data.getEngineRightRPM() or 0 end
	p("SU34_RPM_L"):set(rpm_l)
	p("SU34_RPM_R"):set(rpm_r)
	local function rpm_y(v)
		v = clamp(v, 58, 110)
		if v < 80 then return (v - 60) * 0.0089 end
		if v <= 100 then return 0.178 + (v - 80) * 0.0136 end
		return 0.450 + (v - 100) * 0.0189
	end
	p("SU34_RPM_L_Y"):set(rpm_y(rpm_l))
	p("SU34_RPM_R_Y"):set(rpm_y(rpm_r))
	local hk = math.min(1, update_time_step / 1.5)
	hyd1 = hyd1 + (0.92 * clamp(rpm_l / 50, 0, 1) - hyd1) * hk
	hyd2 = hyd2 + (0.86 * clamp(rpm_r / 50, 0, 1) - hyd2) * hk
	p("SU34_HYD1"):set(hyd1 * 0.53)
	p("SU34_HYD2"):set(hyd2 * 0.53)
	local t4l, t4r = 0, 0
	if sensor_data.getEngineLeftTemperatureBeforeTurbine  ~= nil then t4l = (sensor_data.getEngineLeftTemperatureBeforeTurbine()  or 273) - 273 end
	if sensor_data.getEngineRightTemperatureBeforeTurbine ~= nil then t4r = (sensor_data.getEngineRightTemperatureBeforeTurbine() or 273) - 273 end
	p("SU34_T4_L"):set(t4l)
	p("SU34_T4_R"):set(t4r)
	p("SU34_WBRK_L"):set((wbrk_l or wbrk_ax_l > 0.1) and 1 or 0)
	p("SU34_WBRK_R"):set((wbrk_r or wbrk_ax_r > 0.1) and 1 or 0)
	local ff = 0
	if sensor_data.getEngineLeftFuelConsumption  ~= nil then ff = ff + (sensor_data.getEngineLeftFuelConsumption()  or 0) end
	if sensor_data.getEngineRightFuelConsumption ~= nil then ff = ff + (sensor_data.getEngineRightFuelConsumption() or 0) end
	local range_km = math.max(0, fuel - 800) * 0.2
	if gs > 250 and ff > 0.001 then range_km = math.max(0, fuel - 800) / ff * (gs / 3.6) / 1000 end
	if range_f == nil then range_f = range_km end
	range_f = range_f + (range_km - range_f) * math.min(1, update_time_step / 5)
	p("SU34_RANGE_KM"):set(clamp(range_f, 0, 9999))
	p("SU34_RANGE_CR"):set(math.max(0, fuel - 800) * 0.2)
	local ffl, ffr = 0, 0
	if sensor_data.getEngineLeftFuelConsumption  ~= nil then ffl = sensor_data.getEngineLeftFuelConsumption()  or 0 end
	if sensor_data.getEngineRightFuelConsumption ~= nil then ffr = sensor_data.getEngineRightFuelConsumption() or 0 end
	p("SU34_FF_L"):set(ffl * 60)
	p("SU34_FF_R"):set(ffr * 60)
	p("SU34_FUEL_MIN"):set((ff > 0.001) and math.min(999, fuel / ff / 60) or 0)
	p("SU34_FUEL_Y"):set(clamp(fuel / FUEL_MAX, 0, 1) * 0.72)
	local on_ground = 0
	if sensor_data.getWOW_LeftMainLandingGear ~= nil then on_ground = sensor_data.getWOW_LeftMainLandingGear() or 0 end
	p("SU34_AIRBORNE"):set((on_ground > 0 or gs < 150) and 0 or 1)

	local bombs = 0
	local sel_abr, load_abr = " ", {}
	for k = 1, 12 do
		local lamp = pk("PYLON", k, "LOAD"):get() or 0
		local sel  = pk("PYLON", k, "SELECT"):get() or 0
		if type(lamp) ~= "number" then lamp = 0 end
		if type(sel)  ~= "number" then sel  = 0 end
		if lamp > 0.5 then lamps_alive = true end
		local a = adapter_of(get_aircraft_draw_argument_value(307 + k))
		local loaded
		if lamps_alive and k ~= 1 and k ~= 12 then loaded = (lamp > 0.5) else loaded = (a ~= nil) end
		local txt, kind = " ", "bomb"
		if a ~= nil then kind = a[3] end
		if loaded then
			if a ~= nil then txt = a[2] else txt = "MER" end
			if kind == "bomb" then bombs = bombs + 1 end
		end
		ST_ABR[k]:set(txt)
		local selected = (loaded and sel > 0.5)
		pk("SU34_ST", k, "_LD"):set(loaded and 1 or 0)
		pk("SU34_ST", k, "_SEL"):set(selected and 1 or 0)
		pk("SU34_ST", k, "_RACK"):set((a ~= nil or loaded) and 1 or 0)
		pk("SU34_ST", k, "_TYPE"):set((kind == "bomb") and 2 or 1)
		if loaded then
			if selected then
				sel_abr = txt
			else
				local seen = false
				for _, t in ipairs(load_abr) do if t == txt then seen = true end end
				if not seen and #load_abr < 3 then load_abr[#load_abr + 1] = txt end
			end
		end
	end
	p("SU34_BOMBS"):set(bombs)
	p("SU34_SEL_ABR"):set(sel_abr)
	p("SU34_LOAD_ABR"):set((#load_abr > 0) and table.concat(load_abr, " ") or " ")
	if gun_firing and gun_mode and gun_rounds > 0 then
		gun_rounds = math.max(0, gun_rounds - 25 * update_time_step)
	end
	p("SU34_GUN"):set(math.floor(gun_rounds + 0.5))

	local MAP_H = 0.98
	local MAP_RANGE = MAP_RANGES[map_range_i]
	local MAP_K = 1.0 / MAP_RANGE
	local hr = math.rad(hdg)
	local ch, sh = math.cos(hr), math.sin(hr)
	p("SU34_MAP_KM"):set(MAP_RANGE / 1000)
	p("SU34_MAP_BARKM"):set(0.30 / MAP_K / 1000)
	p("SU34_MAP_ZI"):set(map_range_i)
	if not chart_checked and lo_to_geo_coords ~= nil then
		chart_checked = true
		chart_id = su34_chart_at(geo(0, 0))
		chart = chart_id and SU34_CHARTS[chart_id]
	end
	if not chart and not chart_named then
		chart_named = true
		local names = {}
		for _, a in ipairs(airfields) do names[#names + 1] = a.name end
		chart_id = su34_chart_by_airfields(names)
		chart = chart_id and SU34_CHARTS[chart_id]
	end
	p("SU34_MAP_CHART"):set(chart and 1 or 0)
	if chart then
		p("SU34_MAP_TH"):set(chart_id)
		for t, q in ipairs(chart.quads) do
			pk("SU34_MAPC", t, "_DZ"):set(q[2] - sz)
			pk("SU34_MAPC", t, "_DX"):set(q[3] - sx)
		end
		p("SU34_MAPBG_DZ"):set(chart.bg[2] - sz)
		p("SU34_MAPBG_DX"):set(chart.bg[3] - sx)
	end
	do
		local g = MAP_GRID[map_range_i]
		local gs = g * MAP_K
		local ox, oy = (sz % g) * MAP_K, (sx % g) * MAP_K
		for i = 1, 15 do
			local x = (i - 8) * gs - ox
			pk("SU34_MGV", i, "_X"):set(x)
			pk("SU34_MGV", i, "_V"):set((not chart and math.abs(x) <= 1.45) and 1 or 0)
			local y = (i - 8) * gs - oy
			pk("SU34_MGH", i, "_Y"):set(y)
			pk("SU34_MGH", i, "_V"):set((not chart and math.abs(y) <= 1.45) and 1 or 0)
		end
	end
	local function map_pt(px, pz)
		local e, n = (pz - sz) * MAP_K, (px - sx) * MAP_K
		return e * ch - n * sh, e * sh + n * ch
	end
	local function box_clip(x1, y1, x2, y2)
		local t0, t1 = 0, 1
		local dx, dy = x2 - x1, y2 - y1
		local function edge(pp, qq)
			if pp == 0 then return qq >= 0 end
			local r = qq / pp
			if pp < 0 then
				if r > t1 then return false elseif r > t0 then t0 = r end
			else
				if r < t0 then return false elseif r < t1 then t1 = r end
			end
			return true
		end
		if edge(-dx, x1 + MAP_H) and edge(dx, MAP_H - x1)
			and edge(-dy, y1 + MAP_H) and edge(dy, MAP_H - y1) then
			return true, x1 + t0 * dx, y1 + t0 * dy, x1 + t1 * dx, y1 + t1 * dy
		end
		return false, 0, 0, 0, 0
	end
	for k = 1, 20 do
		local vis = 0
		if k <= nwp and routes[k] ~= nil and routes[k].x ~= nil then
			local x, y = map_pt(routes[k].x, routes[k].y)
			mwx[k], mwy[k] = x, y
			if math.abs(x) <= MAP_H - 0.03 and math.abs(y) <= MAP_H - 0.03 then vis = 1 end
			pk("SU34_MW", k, "_X"):set(x)
			pk("SU34_MW", k, "_Y"):set(y)
		end
		pk("SU34_MW", k, "_V"):set(vis)
		pk("SU34_MW", k, "_N"):set(k - 1)
		pk("SU34_MW", k, "_CUR"):set((k == wp_index) and 1 or 0)
	end
	for k = 1, 19 do
		local vis = 0
		if mwx[k] ~= nil and mwx[k + 1] ~= nil then
			local ok, x1, y1, x2, y2 = box_clip(mwx[k], mwy[k], mwx[k + 1], mwy[k + 1])
			if ok then
				vis = 1
				pk("SU34_ML", k, "_X1"):set(x1); pk("SU34_ML", k, "_Y1"):set(y1)
				pk("SU34_ML", k, "_X2"):set(x2); pk("SU34_ML", k, "_Y2"):set(y2)
			end
		end
		pk("SU34_ML", k, "_V"):set(vis)
	end
	for k = 1, 10 do
		local a = (k <= near_n) and near[k] or nil
		local vis = 0
		if a ~= nil then
			local x, y = map_pt(a.px, a.pz)
			if math.abs(x) <= MAP_H - 0.04 and math.abs(y) <= MAP_H - 0.04 then
				vis = 1
				pk("SU34_MA", k, "_X"):set(x)
				pk("SU34_MA", k, "_Y"):set(y)
				pk("SU34_MA", k, "_RWY"):set(-math.rad(a.rwy - hdg))
				MAP_AF_NAME[k]:set(a.name or " ")
			end
		end
		if vis == 0 then MAP_AF_NAME[k]:set(" ") end
		pk("SU34_MA", k, "_V"):set(vis)
	end

	st.sun_timer = st.sun_timer - update_time_step
	if st.sun_timer <= 0 then
		st.sun_timer = 1
		local la, lo = geo(sx, sz)
		if la ~= nil then sun_lat, sun_lon = la, lo end
		local e = sun_elevation((get_absolute_model_time() / 3600) % 24)
		local night = (SUN_DAY - e) / (SUN_DAY - SUN_NIGHT)
		p("SU34_MFD_DIM"):set(math.max(0, math.min(1, night)))
	end

	local tas = ias
	if sensor_data.getTrueAirSpeed ~= nil then tas = (sensor_data.getTrueAirSpeed() or 0) * 3.6 end
	p("SU34_TAS"):set(tas)
	p("SU34_ADI_IAS_N"):set(-math.rad((ias % 1000) / 1000 * 360))
	p("SU34_ADI_TAS_N"):set(-math.rad((tas % 1000) / 1000 * 360))
	p("SU34_ADI_VVI_N"):set(math.rad(clamp(vvi, -10, 10) * 8))
	p("SU34_ADI_AOA_N"):set(math.rad(18 - clamp(aoa, -5, 25) * 2.55))
	p("SU34_ADI_G_Y"):set(clamp(g, 0, 5.5) * 0.08)

	p("SU34_ADI_ALT10_N"):set(-math.rad((alt % 10000) / 10000 * 360))
	local segs = 36
	if ralt < 1000 then segs = math.floor(clamp(ralt, 0, 1000) / 1000 * 36 + 0.5) end
	p("SU34_ADI_RALT_SEGS"):set(segs)
	local av = math.abs(vvi)
	local vdeg = (av <= 10) and av * 6 or (60 + (math.min(av, 30) - 10) * 1.5)
	if vvi < 0 then vdeg = -vdeg end
	p("SU34_ADI_VVI_L"):set(-math.rad(vdeg))
	p("SU34_ILS_X"):set(clamp(p("MFD_GPATH_H"):get() or 0, -12, 12) * 0.0105)
	p("SU34_ILS_Y"):set(clamp(p("MFD_GPATH_V"):get() or 0, -12, 12) * 0.0105)
	p("SU34_SLIP_X"):set(clamp(slide, -10, 10) * 0.012)
	local qfe = p("QFE_mmGh"):get()
	if type(qfe) ~= "number" or qfe < 500 then qfe = 760 end
	p("SU34_QFE"):set(qfe)

	p("SU34_ADI_PITCH_Y"):set(clamp(-pitch * 0.019, -0.45, 0.45))

end

need_to_be_closed = false
