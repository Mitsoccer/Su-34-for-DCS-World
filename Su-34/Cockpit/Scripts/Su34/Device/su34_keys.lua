-- Actions behind the display keys (labels: Su34/mfd_keys.lua). Loaded by su34_avionics.lua, which hands over its
-- state through SU34AV_CTX. Kept in its own file because of the Lua limit on locals per function.
dofile(LockOn_Options.script_path.."Su34/mfd_keys.lua")
local X  = SU34AV_CTX
local ID = SUB_PAGE_ID
local dev = GetSelf()

local handles = {}
local function h(name)
	if handles[name] == nil then handles[name] = get_param_handle(name) end
	return handles[name]
end
local function on(name) return (tonumber(h(name):get()) or 0) > 0.5 end

SU34K = {tab = {}, inf_cur = 1, auto = true, msg = "-"}
local K = SU34K
for d = 1, 5 do
	K.tab[d] = 5
	h("SU34_SYS_TAB"..d):set(5)
	h("SU34_K_FUEL"..d):set(0)
end

local PAGE = {[ID.SU34ADI] = "PFD", [ID.SU34BMB] = "ATK", [ID.SU34RDR] = "RDR", [ID.SU34TV] = "TV", [ID.SU34SYS] = "SYS",
	[ID.SU34HSI] = "HSI", [ID.SU34MAP] = "MAP", [ID.SU34INF] = "INF", [ID.SU34RWR] = "EW", [ID.SU34SMS] = "WPN"}
local TOP = {ID.SU34ADI, ID.SU34BMB, ID.SU34SYS, ID.SU34HSI, ID.SU34RWR, ID.SU34SMS}

local function send(cmd) return function() dispatch_action(nil, cmd) end end
local function show(id)  return function(d) h("SU30MFD"..d.."MODE"):set(id) end end
local function tab(t)    return function(d) K.tab[d] = t end end
local function mode(cmd)
	return function() local b = GetDevice(devices.SU34_MODE_BRIDGE) if b then b:SetCommand(cmd, 1) end end
end
local function toggle(name) return function() h(name):set(on(name) and 0 or 1) end end
local function bright(step)
	return function(d)
		local b = h("SU30MFD"..d.."BRIGHT")
		b:set(math.max(0.15, math.min(1, (tonumber(b:get()) or 1) + step)))
	end
end
local function target(n)
	return function()
		if n + 1 > X.route_count() then print_message_to_user("T"..n..": not in the route", 3) return end
		X.set_direct(nil) X.set_wp(n + 1)
	end
end
local function step_wp(s) return function() X.set_direct(nil) X.set_wp(X.get_wp() + s) end end

local jett_t = 0
local A = {
	page_hsi = show(ID.SU34HSI), page_map = show(ID.SU34MAP), page_inf = show(ID.SU34INF),
	ap_alt = send(59), ap_att = send(62), ap_level = send(388), ap_route = send(429), ap_off = send(408),
	at = send(63), at_up = send(21460), at_dn = send(21461),
	brt_up = bright(0.12), brt_dn = bright(-0.12),
	mode_nav = mode(12001), mode_aa = mode(12002), mode_ag = mode(12003),
	radar = send(Keys.PlaneRadarOnOff), tv = send(device_weapons.TVOnOff), laser = send(device_weapons.LaserOnOff),
	night_tv = send(Keys.PlaneNightTVOnOff), lock = send(Keys.PlaneChangeLock), center = send(92),
	scan_up = send(263), scan_dn = send(262), zoom_in = send(device_weapons.TV_expend_in), zoom_out = send(device_weapons.TV_expend_out),
	aa_bvr = send(Keys.PlaneModeBVR), aa_vs = send(Keys.PlaneModeVS), aa_bore = send(Keys.PlaneModeBore), aa_hms = send(Keys.PlaneModeHelmet),
	tab2 = tab(2), tab3 = tab(3), tab4 = tab(4), tab5 = tab(5), tab7 = tab(7), tab8 = tab(8),
	tab_fuel = function(d) K.tab[d] = (K.tab[d] == 1) and 6 or 1 end,
	probe = send(155), flap_dn = send(145), flap_up = send(146), airbrake = send(73), lights = send(175),
	chute = function() if on("SU34FM_FM_WOW") then dispatch_action(nil, 76) else print_message_to_user("Drag chute: only on the ground", 3) end end,
	hsi_up = function() X.hsi_range(1) end, hsi_dn = function() X.hsi_range(-1) end,
	map_up = function() X.map_range(1) end, map_dn = function() X.map_range(-1) end,
	wp_next = step_wp(1), wp_prev = step_wp(-1), wp_auto = function() K.auto = not K.auto end,
	direct_near = function()
		if X.get_direct() then X.set_direct(nil) return end
		local a = X.airfield(1)
		if a then X.set_direct(a) print_message_to_user("Direct to "..a.name, 3) end
	end,
	inf_wpt = function() X.set_inf_tab(1) end, inf_apt = function() X.set_inf_tab(2) K.inf_cur = 1 end,
	inf_up = function() if X.get_inf_tab() == 2 then K.inf_cur = math.max(1, K.inf_cur - 1) else step_wp(-1)() end end,
	inf_dn = function() if X.get_inf_tab() == 2 then K.inf_cur = math.min(math.max(1, X.inf_rows()), K.inf_cur + 1) else step_wp(1)() end end,
	inf_sel = function()
		if X.get_inf_tab() ~= 2 then X.set_direct(nil) return end
		local a = X.airfield(K.inf_cur)
		if a then X.set_direct(a) print_message_to_user("Direct to "..a.name, 3) end
	end,
	ecm = send(Keys.ActiveJamming),
	chaff = function() SU34CM.single("ch") end, flare = function() SU34CM.single("fl") end,
	cm_start = function() SU34CM.start() end, cm_stop = function() SU34CM.stop() end,
	cm_next = function() SU34CM.next_prog(1) end, cm_prev = function() SU34CM.next_prog(-1) end,
	cm_mode = function() SU34CM.set_mode(SU34CM.mode + 1) end,
	rwr_air = toggle("RWRAIR"), rwr_sea = toggle("RWRSEA"), rwr_sam = toggle("RWRSAM"), rwr_ewr = toggle("RWREWR"),
	weapon = send(Keys.PlaneChangeWeapon), gun = send(Keys.PlaneModeCannon), ripple_n = send(281), ripple_t = send(282),
	jettison = function()
		if on("SU34FM_FM_WOW") then print_message_to_user("Jettison: only in flight", 3) return end
		if jett_t > 0 then jett_t = 0 dispatch_action(nil, Keys.PlaneJettisonWeapons) else jett_t = 4 end
	end,
}
for n = 1, 6 do A["target"..n] = target(n) end
K.actions = A

function K.press(d, btn)
	local m = h("SU30MFD"..d.."MODE")
	if btn >= 1 and btn <= 6 then
		local id = TOP[btn]
		if btn == 2 then
			local pic = X.picture_page(d)
			if pic ~= -1 then id = pic end
		end
		m:set(id)
		K.msg = d..":"..SU34_TOP_KEYS[btn]
		return
	end
	local page
	for id, name in pairs(PAGE) do if math.abs(m:get() - id) < 0.1 then page = name end end
	if page == nil and X.picture_page(d) ~= -1 then page = X.is_aa() and "RDR" or "TV" end
	local f = page and SU34_KEYS[page][btn]
	if f == nil then K.msg = d..":"..btn.." unused" return end
	K.msg = d..":"..page.."/"..f[1]
	A[f[2]](d)
end

for _, c in ipairs({Keys.ActiveJamming, Keys.PlaneLaserRangerOnOff}) do dev:listen_command(c) end
function K.command(command)
	if command == Keys.ActiveJamming then toggle("SU34_K_ECM")() return true end
	if command == Keys.PlaneLaserRangerOnOff then toggle("SU34_K_LAS")() return true end
	return false
end

-- values for the SYS, PFD and WPN pages
local function arg(n) return get_aircraft_draw_argument_value(n) or 0 end
local cab = nil
function K.update(dt)
	jett_t = math.max(0, jett_t - dt)
	h("SU34_K_JETT"):set(jett_t > 0 and 1 or 0)
	h("SU34_K_AUTO"):set(K.auto and 1 or 0)
	local direct = X.get_direct()
	h("SU34_K_DCT"):set(direct and 1 or 0)
	h("SU34_K_DCT_NAME"):set(direct and direct.name or " ")
	for d = 1, 5 do
		h("SU34_SYS_TAB"..d):set(K.tab[d])
		h("SU34_K_FUEL"..d):set((K.tab[d] == 1 or K.tab[d] == 6) and 1 or 0)
	end
	-- FCS tab: real surface positions, -1 .. 1 (trailing edge up / left positive)
	local v = {SL = arg(16), SR = arg(15), FL = arg(10) - arg(12), FR = arg(9) - arg(11), RL = arg(18), RR = arg(17)}
	local full = {SL = 20, SR = 20, FL = 20, FR = 20, RL = 25, RR = 25}
	for k, x in pairs(v) do
		h("SU34_FCS_"..k):set(x * full[k])
		h("SU34_FCS_"..k.."_X"):set(x * 0.11)
	end
	h("SU34_FCS_SLAT"):set(arg(13) * 100)
	h("SU34_FCS_FLAP"):set(h("SU34FM_FM_FLAP"):get() * 100)
	h("SU34_FCS_ALIM"):set(h("SU34FM_FM_ALPHA_LIM"):get())
	-- cabin: sea level pressure altitude up to 2 km, then a constant pressure difference (0.4 kg/cm2)
	local alt = X.alt()
	local open = arg(38) > 0.05
	local want = alt
	if not open and alt > 2000 then
		local pa = 1.0332 * (1 - 2.25577e-5 * math.min(alt, 11000)) ^ 5.2559 * math.exp(-math.max(0, alt - 11000) / 6341.6)
		want = math.max(2000, (1 - ((pa + 0.40) / 1.0332) ^ (1 / 5.2559)) / 2.25577e-5)
	end
	if cab == nil then cab = want end
	cab = cab + math.max(-20 * dt, math.min(20 * dt, want - cab))
	if open then cab = alt end
	h("SU34_ECS_ALT"):set(cab)
	h("SU34_ECS_CAN"):set(open and 1 or 0)
	-- electrics follow the engines and the APU
	local gl, gr = h("SU34_RPM_L"):get() > 55, h("SU34_RPM_R"):get() > 55
	local apu = h("SU34FM_FM_APU_RPM"):get() > 0.9
	h("SU34_EL_GL"):set(gl and 1 or 0)
	h("SU34_EL_GR"):set(gr and 1 or 0)
	h("SU34_EL_APU"):set(apu and 1 or 0)
	h("SU34_EL_AC"):set((gl or gr or apu) and 115 or 0)
	h("SU34_EL_DC"):set((gl or gr or apu) and 28 or 24)
end
