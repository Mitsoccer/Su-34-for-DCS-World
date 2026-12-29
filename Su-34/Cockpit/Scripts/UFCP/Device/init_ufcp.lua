dofile(LockOn_Options.script_path.."Su34/su34_carg_guard.lua")
dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."command_defs.lua")
dofile(LockOn_Options.script_path.."tools.lua")
dofile(LockOn_Options.script_path.."locale.lua")

dofile(LockOn_Options.script_path.."MFD/device/func.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."UFCP/Device/functions.lua")

dofile(LockOn_Options.script_path.."MFD/device/smsdata.lua")
dofile(LockOn_Options.script_path.."PS5/Device/PS5-API.lua")

local IS_SU34 = (aircraft == "Su-30MKM")


local ufc_dev = GetSelf()
local sensor_data = get_base_data()

local Terrain			= require('terrain')
debug_mode = false

local update_time_step = 0.02
make_default_activity(update_time_step)

mapscales_txt = {5 ,25 ,50 ,100,200 ,400 ,500}
mapscales     = {27,125	,247,490,1080,2160,2700}

range_scale 		  = 60000.0
TDC_range_carret_size = 2000.0

local hud_limit_x = math.rad(16)
local hud_limit_y = math.rad(16)


local magnetic_HDG_compass_param = get_param_handle("MAGNATICHEADINGCOMPASS") 

local RFPOWER_STATE  	 = get_param_handle("RFPOWER_STATE")

ded_modes = {}
ded_modes['CURRENTMODE_ID'] = get_param_handle("CURRENTMODE_ID")
ded_modes['CURRENTMODE'] = get_param_handle("CURRENTMODE")
ded_modes['NORMAL'] = get_param_handle("NORMALMODE")
ded_modes['INPUT']  = get_param_handle("INPUTMODE")

local CURRENTRADIO  = get_param_handle("CURRENTRADIO")  
local ALIGN_READY  = get_param_handle("ALIGN_READY")

INPUTLINE = get_param_handle("INPUTLINE")
INPUTTEXT = get_param_handle("INPUTTEXT")
INPUTTMPTEXT = get_param_handle("INPUTTMPTEXT")

local TARGET_GPS_XDIV  = get_param_handle("TARGET_GPS_XDIV")
local TARGET_GPS_YDIV  = get_param_handle("TARGET_GPS_YDIV")

PFMH = get_param_handle("PFMH")
PFMV = get_param_handle("PFMV")

DESTTYPE = get_param_handle("DESTTYPE")
DESTTYPETXT = get_param_handle("DESTTYPETXT")			--МРШ, ВЗВ, ПОС
CURRENTDESTTEXT = get_param_handle("CURRENTDESTTEXT")	--МРШ, ППМ, КМ

CWS_HIDE_HUD = get_param_handle("CWS_HIDE_HUD")		--включает(0)/выключает(1) отображение символов FC3 - на HUD
CWS_HIDE_HDD = get_param_handle("CWS_HIDE_HDD")		--включает(0)/выключает(1) отображение символов FC3 - на МФД-РДР и МФД-ПЦК

DEST_TEXT = get_param_handle("DEST_TEXT")	--дальность - OVEL

ACTIVEMODE 	= get_param_handle("ACTIVEMODE") 
CURMODE 	= get_param_handle("CURMODE") 			--режимы: 1 - НАВ, 2 - В/В, 3 - В/П
NAVMODE 	= get_param_handle("NAVMODE") 			
MODETXT 	= get_param_handle("MODETXT") 			--НВГ, В/В, В/П
MODENAVTXT 	= get_param_handle("MODENAVTXT") 		--МРШ/ВЗВ/ПОС
VVMODE 		= get_param_handle("VVMODE")
PARAM_QFE_MODE  = get_param_handle("PARAM_QFE_MODE") 																								
PARAM_QFE_MODE:set(1)

local HNoseLandingGear = get_param_handle("HNoseLandingGear") 
local HRightMainLandingGear = get_param_handle("HRightMainLandingGear") 
local HLeftMainLandingGear  = get_param_handle("HLeftMainLandingGear")

local STRD_GPS_CORD_N  = get_param_handle("STRD_GPS_CORD_N")
local STRD_GPS_CORD_E  = get_param_handle("STRD_GPS_CORD_E")
---------------------------------------
local SHOWIAS = get_param_handle("HUDCSHOWIAS") 
local HUD_VCR_TXT = get_param_handle("HUD_VCR_TXT")
local HUD_VCR = get_param_handle("HUD_VCR")
local HUD_VAC = get_param_handle("HUD_VAC")
local HUD_VCR_VISIBLE = get_param_handle("HUD_VCR_VISIBLE")		--OVEL
local GFORCE_0_5 = get_param_handle("GFORCE_0_5")		--OVEL
local GFORCE_5_10 = get_param_handle("GFORCE_5_10")		--OVEL
local GFORCE_0 = get_param_handle("GFORCE_0")			--OVEL
local HUD_AOS = get_param_handle("HUD_AOS")
local HUD_AOA = get_param_handle("HUD_AOA")
local HUD_AOA360 = get_param_handle("HUD_AOA360")
local HUD_AOA_DELTA = get_param_handle("HUD_AOA_DELTA")
local TVC_STATE = get_param_handle("TVC_STATE")
local acc_on_v = get_param_handle("acc_on_v")
local acc_blink = get_param_handle('acc_blink')
local aoa_blink = get_param_handle('aoa_blink')
local leftBurnerState = get_param_handle('leftBurnerState')
local rightBurnerState = get_param_handle('rightBurnerState')
local COMBAT_MODE = get_param_handle('COMBAT_MODE') -- by Jay; for hud declutter in guns, BVR, A2G; remove when redundant
local GUNMODE = get_param_handle('GUNMODE') -- will toggle pitchladder and a few other HUD elements to clear view
local FPM_cross = get_param_handle('FPM_cross')-- will switch off the cross part of FPM when it overlaps bank indicator
local FPM_hor_projection_slide = get_param_handle('FPM_hor_projection_slide') --for pitch ladder to track FPM horizontally
local FPM_hor_projection_vert = get_param_handle('FPM_hor_projection_vert') --same

local ALT_BARO = get_param_handle("ALT_BARO")
local HUD_PITCH = get_param_handle("HUD_PITCH")
local LINE_HORIZ_VIS = get_param_handle("LINE_HORIZ_VIS")		--OVEL
local INDEX_FLY_VIS = get_param_handle("INDEX_FLY_VIS")		--OVEL
local MFD_ZOOM = get_param_handle("MFD_ZOOM")		--переменная проверяет условия для масштабирования в режиме МФД-ПЦК
local MFD_ZOOM_VIS = get_param_handle("MFD_ZOOM_VIS")		--переменная отображения шкалы масштабирования в режиме МФД-ПЦК

local HUD_ROLL = get_param_handle("HUD_ROLL")
local HUD_PL_GHOST = get_param_handle("HUD_PL_GHOST")
local HUD_IAS = get_param_handle("HUD_IAS")
local HUD_MACH = get_param_handle("HUD_MACH")
local HUD_HDG = get_param_handle("HUD_HDG")
local HUD_ALT = get_param_handle("HUD_ALT")
local HUD_ALT_K = get_param_handle("HUD_ALT_K")
local HUD_ALT_N = get_param_handle("HUD_ALT_N")
local HUD_ALT_R = get_param_handle("HUD_ALT_R")
local HUD_ALT_R_K = get_param_handle("HUD_ALT_R_K")
local HUD_ALT_R_N = get_param_handle("HUD_ALT_R_N")
local HUD_ALT_R_VIS = get_param_handle("HUD_ALT_R_VIS")

local HUD_FPM_SLIDE = get_param_handle("HUD_FPM_SLIDE")
local HUD_FPM_VERT = get_param_handle("HUD_FPM_VERT")

local HUD_FPM_OOR = get_param_handle("HUD_FPM_OOR")
local HUD_FPM_CROSS = get_param_handle("HUD_FPM_CROSS")
local HUD_PL_SLIDE = get_param_handle("HUD_PL_SLIDE")
local HUD_RI_ROLL = get_param_handle("HUD_RI_ROLL")

local hud_point_vis		 = get_param_handle("HUD_POINT_VIS")	 
local hud_point_ud		 = get_param_handle("HUD_POINT_UD")	 
local hud_point_lr		 = get_param_handle("HUD_POINT_LR")	 
local hud_point_overflow = get_param_handle("HUD_POINT_OF")	 
		
---------------------------------------
ded_modes['DEST'] = get_param_handle("DESTMODE")
ded_modes['VOR']  = get_param_handle("VORMODE")
ded_modes['FPL']  = get_param_handle("FPLMODE")
ded_modes['GPS']  = get_param_handle("GPSMODE")
ded_modes['MRK']  = get_param_handle("MRKMODE")

local ILSCURRENT  = get_param_handle("ILSCURRENT")
local MRKCURRENT  = get_param_handle("MRKCURRENT")
local MRKCURRENT_NAME  = get_param_handle("MRKCURRENT-NAME")
local MRKCURRENT_DIST  = get_param_handle("MRKCURRENT-DIST")
MRKCURRENT_NAME:set('')
local MRKLAST = get_param_handle("MRKLAST")
local WPLAST  = get_param_handle("WPLAST")
local WPMODE  = get_param_handle("WPMODE")
local ELECSYS_STATE  	 = get_param_handle("ELECSYS_STATE")

--local NAVMODE_FC3  	     = get_param_handle("NAVMODE_FC3")		--OVEL - нужно для отладки
--local BIRTHPLACE_lua  	 = get_param_handle("BIRTHPLACE_lua")	--OVEL - нужно для отладки
local RDR_ZOOM = get_param_handle("RDR_ZOOM")		--параметр для установки масштаба шкалы радара на МФД в режиме ДБВ - OVEL


ded_lines = {}
ded_lines_sm = {}
for i=1, 5 do
	ded_lines[i] = get_param_handle("LINE"..i)
	ded_lines[i]:set(" ")
	ded_lines_sm[i] = get_param_handle("LINE"..i.."SM")
	ded_lines_sm[i]:set(" ")	
end

-- CURMODE 1/NAV 2/AA 3/AG
SHOWIAS:set(1)
WPMODE:set(1)
CURMODE:set(1)
NAVMODE:set(1)
VVMODE:set(1)
if IS_SU34 and SU34_SU30_HUD then VVMODE:set(2) end

--NAVMODE_LST = {getLocale("ENR"), getLocale("RTN"), getLocale("LNDG"),""}
NAVMODE_LST = {getLocale("ENR"), getLocale("RTN"), getLocale("LNDG"),""}	-- МРШ, ВЗВ, ПОС - OVEL
--MODETXT_LST = {getLocale("NAV"), getLocale("A/A"), getLocale("A/G")}
MODETXT_LST = {getLocale(""), getLocale("A/A"), getLocale("A/G")}		-- 1 - NAV, 2 - A/A, 3 - A/G - OVEL

presets1 = {}
presets2 = {}

local SALT_BARO  = get_param_handle("SALT_BARO")
local SSPEED  	 = get_param_handle("SSPEED")

local RADIO1POWER_STATE  = get_param_handle("VHF1POWER_STATE")
local RADIO2POWER_STATE  = get_param_handle("VHF2POWER_STATE")
local COM1CURPRESET  = get_param_handle("COM1CURPRESET")  
local COM2CURPRESET  = get_param_handle("COM2CURPRESET")  
local radio1curfreq  = get_param_handle("COM1CURFREQ")  
local radio2curfreq  = get_param_handle("COM2CURFREQ") 

local Current_WP  	 	  = get_param_handle("CURRENT-WP")
local Current_WP_distance = get_param_handle("CURRENT-WP-DIST")
local Current_WP_fuel = get_param_handle("CURRENT-WP-FUEL")
local Current_WP_eta = get_param_handle("CURRENT-WP-ETA")
local Current_WP_distance_txt = get_param_handle("CURRENT-WP-DIST-TXT")
local Current_WP_dist_mfd = get_param_handle("CURRENT-WP-DIST-MFD")
local CURRENT_WAYPOINT_N = get_param_handle("CURRENT_WAYPOINT_N")

local CURRENT_WP_HDG      = get_param_handle("CURRENT-WP-HDG") 
local CURRENT_WP_DECAL    = get_param_handle("CURRENT-WP-DECAL") 
--local CURRENT_WP_DECAL1    = get_param_handle("CURRENT-WP-DECAL1") 		--OVEL - нужно для отладки

local CURRENT_WP_DECAL_VIS= get_param_handle("CURRENT-WP-DECAL-VIS") 
local CURRENT_WP_RECC_ALT = get_param_handle("CURRENT-WP-REC-ALT") 
local CURRENT_WP_RECC_SPEED= get_param_handle("CURRENT-WP-REC-SPEED") 

local CURRENT_ILS_NAME = get_param_handle("CURRENT-ILS-NAME")
local CURRENT_ILS_DATA = get_param_handle("CURRENT-ILS-DATA")
local CURRENT_ILS_DIST = get_param_handle("CURRENT-ILS-DIST")
local CURRENT_ILS_HDG  = get_param_handle("CURRENT-ILS-HDG") 
local CURRENT_ILS_ELV  = get_param_handle("CURRENT-ILS-ELV") 

local current_PITCH  	 = get_param_handle("D_PITCH")
local current_ROLL  	 = get_param_handle("D_ROLL")

local accel_cur_param = get_param_handle("accel_cur")

local ETAWPTIME = get_param_handle("ETAWPTIME") 
local NOWTIMEFULL = get_param_handle("NOWTIMEFULL") 

local ELECREADY  = get_param_handle("ELECREADY")
local UFCP1POWER_STATE  = get_param_handle("UFCP1POWER_STATE")

local hudbrightness  = get_param_handle("UFC1HUDBRT")
local ufcbrightness  = get_param_handle("UFC1BRT")
local HUDPAGE1_PARM  = get_param_handle("HUDPAGE1")
local HUDPAGE2_PARM  = get_param_handle("HUDPAGE2")
local HUDPAGE3_PARM  = get_param_handle("HUDPAGE3")

local UFC1HUDSWPSM  = get_param_handle("UFC1HUDSWPSM")
local UFC1HUDSMMODE  = get_param_handle("UFC1HUDSMMODE")
-- ***********************
local RADARILL_STATE = get_param_handle("RADARILL") 
local JAMMERON_STATE = get_param_handle("JAMMERON") 
--************************
local CUR_TAS  = get_param_handle("CUR_TAS")
local ALT_WARN = get_param_handle("ALT_WARN") 
local ALT_RADIO_WARN = get_param_handle("ALT_RADIO_WARN") 

local LASTAF = get_param_handle("LASTAF") 

local start_command = 3173
local iUFC1COM = start_command 
local iUFC1IFF = start_command + 1
local iUFC1NAV = start_command + 2
local iUFC1AA  = start_command + 3
local iUFC1AG  = start_command + 4

local UFC1BRT  	  = start_command + 6
local UFC1HUDBRT  = start_command + 7
local UFC1EXIT    = start_command + 8

local UFC1VVMOD   = start_command + 28

local UFC1HUDSWPSM_cmd    = start_command + 36
local UFCSML1_cmd    = start_command + 33
local UFCSML2_cmd    = start_command + 34
local UFCSML3_cmd    = start_command + 35

local UFC1DIGTS = {}
vbdigit = 0
digit_command = 659
for bdigit=0, 27 do
	ufc_dev:listen_command(digit_command + bdigit)
	if bdigit >=9 and bdigit <=18 then
		UFC1DIGTS[vbdigit] = start_command + bdigit
		vbdigit = vbdigit + 1
	end
end

ufc_dev:listen_command(device_weapons.NextTarget)
ufc_dev:listen_command(device_weapons.PrevTarget)

local UFC1UP  		= start_command + 19
local UFC1DOWN  	= start_command + 20
local UFC1CMDUP  	= start_command + 21
local UFC1CMDDOWN   = start_command + 22
local UFC1CMDLEFT   = start_command + 23
local UFC1CMDRIGHT  = start_command + 24
local UFC1ENT  		= start_command + 25
local UFC1CLR  		= start_command + 26

local UFC1LCC  		= start_command + 30
local UFC1DCLT  	= start_command + 31
local UFC1MRK  		= start_command + 32

local UFC1SML1 		= start_command + 33
local UFC1SML2 		= start_command + 34
local UFC1SML3 		= start_command + 35

hudbrightness:set(0)
ufcbrightness:set(1)

HUDPAGE1_PARM:set(1)
HUDPAGE2_PARM:set(0)
HUDPAGE3_PARM:set(0)

UFC1HUDSMMODE:set(0)

local cmd_hudbrightness = 0
local cmd_UFC1UP = 0
local txt_UFCLINE1 = ""

local Current_WP_val = 0

function getPayload(varg)
	local tmp_arg = get_aircraft_draw_argument_value(varg)
	if tmp_arg <= 0.001 then
		return 0
	end
	if tmp_arg > 0.7 then
		return  tonumber(string.sub(tostring(get_aircraft_draw_argument_value(varg)),1,5)) * 100
	end
	return ( tonumber(string.sub(tostring(get_aircraft_draw_argument_value(varg) + 0.001),1,5)) * 1000 ) 
end

if get_aircraft_mission_data ~= nil then
  local  radio_from_mission = get_aircraft_mission_data("Radio") or {}
  local  uvhf_radio = radio_from_mission[1]
  if uvhf_radio and uvhf_radio.channels then
   for i = 1,20 do
	   presets1[i] = (uvhf_radio.channels[i] or 131 )
   end
  end
  local  uvhf_radio = radio_from_mission[2]
  if uvhf_radio and uvhf_radio.channels then
   for i = 1,20 do
	   presets2[i] = (uvhf_radio.channels[i] or 131 )
   end
  end
  
end

local function dotproduct(a,b)
	return a[1] * b[1] + a[2] * b[2] + a[3] * b[3]	
end

local function VecNorm(a)
	return math.sqrt(dotproduct(a, a))
end

local function VecAngle(a, b)

	local cosalpha = dotproduct(a,b)/(VecNorm(a)*VecNorm(b))
  
	local alpha=0
	if cosalpha>=0.9999999999 then
	  alpha=0
	elseif cosalpha<=-0.999999999 then
	  alpha=math.pi
	else
	  alpha=math.acos(cosalpha)
	end
  
	return alpha
  end

local function a_to_b_projection(a,b) --output format is table (vector)
	local proj = dotproduct(a,b)/math.sqrt(b[1]^2 + b[2]^2 + b[3]^2)^2
	return {proj * b[1], proj * b[2], proj * b[3]}
end

acc_blink_counter = 0
aoa_blink_counter = 0

route = get_mission_route()

local routes = get_mission_route()

local asn41_d1_lat = 0
local asn41_d1_lon = 0
local asn41_d1_lat_offset = 0
local asn41_d1_lon_offset = 0

function write2ded(line, text)
	ded_lines[line]:set(text)
end

function write2dedsm(line, text)
	ded_lines_sm[line]:set(text)
end

function select_wp(CURWP_VAL)
	for wp_i = 1, #routes do
		local vCURWP   = get_param_handle("CUR-WP-"..tostring(wp_i))
		if wp_i == CURWP_VAL then
			vCURWP:set(1)
		else
			vCURWP:set(0)
		end
	end
end	

line_txt = {}
line_input_txt = {}
line_tmp_txt = {}

function acticvated_mode(vmode)
	for k,v in pairs(ded_modes) do
		if vmode == k then
			ded_modes[k]:set(1)
		else
			ded_modes[k]:set(0)
		end
		msgDebug('k='..tostring(k)..' v='..tostring(v:get()))
	end
end

INPUTTMPTEXT:set("")
INPUTTEXT:set("")
INPUTLINE:set(1)
cursor = "*"
cur_max_line = 5

DESTTYPE:set(1)
DESTTYPE_val = {getLocale("FPL"), getLocale("MRK"), getLocale("ILS")}
DESTTYPETXT:set(DESTTYPE_val[DESTTYPE:get()])

function inputdata(input_val)
	linenb = INPUTTMPTEXT:get()
	val = line_txt[linenb]
	return val..input_val..cursor
end


markers_pos = {}
MRKLAST:get(0)
WPLAST:get(0)

function addmark()
	MRKLAST  = get_param_handle("MRKLAST")
	if MRKLAST:get() == 99 then
		return 99
	end
	imrk = MRKLAST:get() + 1
	MRKLAST:set(imrk)
	return imrk
end

function edit_mrk(i)
	CURMRK = {
				id		= get_param_handle("MRKID"..tostring(i)),
				name	= get_param_handle("MRKNAME"..tostring(i)),
				lon		= get_param_handle("MRKLON"..tostring(i)),
				lat		= get_param_handle("MRKLAT"..tostring(i)),
				x 		= get_param_handle("MRKX"..tostring(i)),
				y 		= get_param_handle("MRKY"..tostring(i)),				
				px		= get_param_handle("MRKPX"..tostring(i)),
				py		= get_param_handle("MRKPY"..tostring(i)),
				alt		= get_param_handle("MRKALT"..tostring(i)),
				hdg		= get_param_handle("MRKHDG"..tostring(i)),
				vis		= get_param_handle("MRKVIS"..tostring(i)),
				typ		= get_param_handle("MRKTYP"..tostring(i)),
				eta		= get_param_handle("MRKETA"..tostring(i)),
			}
	return CURMRK
end		

function intmark(i)
	if markers_pos[i] == nil then
		markers_pos[i] = edit_mrk(i)
		for mfd_id_i=1,7 do
			for mrk_i = 1, #markers_pos do
				ATK_LIST[mfd_id_i][mrk_i] = {}
				ATK_LIST[mfd_id_i][mrk_i] = {
						VISMKR = get_param_handle("MFD"..mfd_id_i.."-VISMKR"..tostring(mrk_i)),	
						IDMKR = get_param_handle("MFD"..mfd_id_i.."-IDMKR"..tostring(mrk_i)),	
						MRKX = get_param_handle("MFD"..mfd_id_i.."-MRKX"..tostring(mrk_i)),
						MRKY = get_param_handle("MFD"..mfd_id_i.."-MRKY"..tostring(mrk_i))
					}
			end			
		end			
	end
end

function creatmark(vlat, vlon, valt)
	i = addmark()
	markers_pos[i] = edit_mrk(i)
	name = getLocale("MRK")..string.format("%02d", i)
	markers_pos[i].id:set(i)
	markers_pos[i].name:set(name)
	markers_pos[i].lon:set(vlon)
	markers_pos[i].lat:set(vlat)
	markers_pos[i].alt:set(valt)
	markers_pos[i].vis:set(1)
	markers_pos[i].typ:set(1)
	-- *******************
	local lat = str2geo(vlat)
	local lon = str2geo(vlon)
	lo = geo_to_lo_coords(lat, lon)
	markers_pos[i].px:set(lo.x)
	markers_pos[i].py:set(lo.z)	
	-- *******************
	marker = geotoxy_lola(lat, lon)
	markers_pos[i].x:set(marker.x)
	markers_pos[i].y:set(marker.y)	
	MRKCURRENT:set(i)
	MRKCURRENT_NAME:set(name)
	get_param_handle("NBRMRK"):set(#markers_pos)
return i
end

function updatemark(i, name, vlat, vlon, valt)
	markers_pos[i] = edit_mrk(i)
	markers_pos[i].id:set(i)
	markers_pos[i].name:set(name)
	markers_pos[i].lon:set(vlon)
	markers_pos[i].lat:set(vlat)
	markers_pos[i].alt:set(valt)
	markers_pos[i].vis:set(1)
	markers_pos[i].typ:set(1)
	-- *******************
	local lat = str2geo(vlat)
	local lon = str2geo(vlon)
	lo = geo_to_lo_coords(lat, lon)
	markers_pos[i].px:set(lo.x)
	markers_pos[i].py:set(lo.z)	
	-- *******************
	marker = geotoxy_lola(lat, lon)
	markers_pos[i].x:set(marker.x)
	markers_pos[i].y:set(marker.y)	
end

MAP_SCALE = 10000
MAP_RANGE = 200
MAP_RANGE_text = MAP_RANGE .. " km"

function gen_space(nbr_space)
	txt = ""
	for i=1,nbr_space do
		txt = txt + " "
	end
	return txt
end
 
get_param_handle("Radio_range_Cpp"):set(0)
get_param_handle("Baro_range_Cpp"):set(0)

function update_wp(Current_WP_v)
 
	local Current_WP_val = routes[Current_WP_v]	
	local Current_MRK_val = {x=0,y=0}
	if #markers_pos > 0 then
		Current_MRK_val = {x=markers_pos[MRKCURRENT:get()].px:get(), y=markers_pos[MRKCURRENT:get()].py:get()}	
	end
	local destalt = 0
		if Current_WP_val ~= nil then
		-- ******************************		
			for line_i=1,10 do
				if ded_modes['INPUT']:get() == 0 then
					line_txt[line_i] = ""
				else
					line_txt[line_i] = line_tmp_txt[line_i]..line_input_txt[line_i]
				end
		end
		-- end
		SALT_BARO:set(Current_WP_val.alt)
		local wp_speed = Current_WP_val.speed or 0  -- Fallback to 0 if nil; adjust default as needed
		SSPEED:set(wp_speed * 3.6)
		-- *******************************
		local lx, ly, lz = sensor_data.getSelfCoordinates()
		local point1 = lo_to_geo_coords(lx, lz)
		dest_data = get_dest_data(lx, lz, Current_WP_val.x, Current_WP_val.y)
		get_param_handle("TERRAINHEIGHT"):set( Terrain.GetHeight(lx, lz))
		-- *******************************
		
		get_param_handle("MAGNETICHEADING"):set(sensor_data.getMagneticHeading()*(180/math.pi))		

		cur_txt = "* "
		R_txt = "--"
		if CURRENTRADIO:get() == 1 and RADIO1POWER_STATE:get() == 1 then
			part1 = tonumber(radio1curfreq:get())
			part2 =  (math.fmod(part1,1) * 100)
			R_txt = string.format("%s1 %s%02d %03d.%02d",getLocale("COM"), getLocale("CH"), COM1CURPRESET:get(),part1, part2)			
			-- R_txt =  getLocale("COM").."1 "..getLocale("CH")..tostring( COM1CURPRESET:get())
		elseif CURRENTRADIO:get() == 2 and RADIO2POWER_STATE:get() == 1 then
			part1 = tonumber(radio2curfreq:get())
			part2 =  (math.fmod(part1,1) * 100)
			R_txt = string.format("%s2 %s%02d %03d.%02d",getLocale("COM"), getLocale("CH"), COM2CURPRESET:get(),part1, part2)			
			-- R_txt =   getLocale("COM").."2 "..getLocale("CH")..tostring( COM2CURPRESET:get())
		end
		-- *******************************		
		local ias = sensor_data.getIndicatedAirSpeed() * 3.6 -- km/h
		local iasx, iasy, iasz = sensor_data.getSelfAirspeed()
		if ias == 0 then ias = math.sqrt(iasx * iasx + iasy * iasy + iasz * iasz )    end	
		--*********
		local fuel_total = sensor_data.getTotalFuelWeight()  
		local fuel_low   = sensor_data.getEngineLeftFuelConsumption() 
		local delta_time = 0
		--if ias >= 1 then delta_time = ((dest_data.distance / ias) * 60) / 60 end
		
		delta_time = calculateETA(dest_data.distance, ias)
		remain_hours = 0
		remain_mintues = 0
		if ias > 10 then
			remain_hours   =  math.floor(delta_time)  
			remain_mintues =  math.abs(delta_time - remain_hours)
		end
		
		local remain_fuel_at_wp = delta_time * fuel_low		
		-- *******************************		
		if ded_modes['CURRENTMODE']:get() == 'NORMAL' then
			pos_txt = string.format("%s %s %s", string.format(getLocale("WP").."%02d", Current_WP_v - 1), string.format("%02d", dest_data.hdg), string.format("%02.1fK", dest_data.distance))		--OVEL
			-- ***********
			line_txt[1] = R_txt
			line_txt[2] = ""
			if #routes == 0 then
				line_txt[5] = ""
				line_txt[3] = getLocale("No Flight Plan")
			else
				line_txt[3] = pos_txt
				line_txt[5] = getLocale("NAV-DNAV ")..string.format(getLocale("WP").."%02d", Current_WP_v - 1)		--OVEL
			end
			-- msgDebug("hdg="..dest_data.hdg)

		CURRENT_WAYPOINT_N:set(Current_WP_v - 1)		--OVEL

		elseif ded_modes['CURRENTMODE']:get() == 'COM' then
			cur_txt = "* "
			R_txt = "--"		
			Freq_txt = ""		
			Preset_txt = getLocale("PRE: "	)	
			Preset_freq_txt = getLocale("PRE: "	)	
			if CURRENTRADIO:get() == 1 and RADIO1POWER_STATE:get() == 1 then
				R_txt =  getLocale("COM").."1"
				Freq_txt = ": "..radio1curfreq:get()
				Preset_txt = string.format("%s%02d", getLocale("PRE: "), COM1CURPRESET:get()) 
				part1 = tonumber(radio1curfreq:get())
				part2 =  (math.fmod(part1,1) * 100)
				Preset_freq_txt = string.format("/ %03d.%02d", part1, part2) 		
			elseif CURRENTRADIO:get() == 2 and RADIO2POWER_STATE:get() == 1 then
				R_txt =  getLocale("COM").."2"
				Freq_txt = ": "..tostring(radio2curfreq:get())
				Preset_txt = string.format("%s%02d", getLocale("PRE: "), COM2CURPRESET:get()) 
				part1 = tonumber(radio2curfreq:get())
				part2 =  (math.fmod(part1,1) * 100)				
				Preset_freq_txt = string.format("/ %03d.%02d", part1, part2) 		
			end
			line_txt[1] = R_txt
			line_txt[2] = Preset_txt
			line_txt[3] = Preset_freq_txt
		elseif ded_modes['CURRENTMODE']:get() == 'GPS' then
			R_txt = getLocale("INS Not Rdy")
			line_txt[1] = getLocale("INS No RDY")
			if ALIGN_READY:get() == 1 then
				line_txt[1] = getLocale("INS RDY")
				line_txt[2] = geo2lonstr(lx, lz)
				line_txt[3] = geo2latstr(lx, lz)
				line_txt[5] = " "..getLocale("TIME")..": "..NOWTIMEFULL:get() 
				-- line_txt[4] = getLocale(" WALT: ").. string.format("%04d", ALT_RADIO_WARN:get())
				-- line_txt[5] = getLocale(" SLALT: ").. string.format("%04d", ALT_WARN:get())
				-- line_txt[10] = getLocale(" G/S: ").. string.format("%03d", CUR_TAS:get())
			end

		elseif ded_modes['CURRENTMODE']:get() == 'DEST' then
			line_txt[1] = getLocale("DEST ")..DESTTYPE_val[DESTTYPE:get()]
			local name = ""
			if DESTTYPE:get() == 1 then 
				if #routes == 0 then
					line_txt[2]  = ""
					line_txt[10] = ""
					line_txt[3]  = getLocale("No Flight Plan")
				else
					destalt  = Current_WP_val.alt
					currentX = Current_WP_val.x
					currentY = Current_WP_val.y
					hdg = true_bearing_deg_from_xz(lx, lz,currentX,currentY) + (180)
					line_txt[2] = geo2latstr(currentX, currentY)
					line_txt[3] = geo2lonstr(currentX, currentY)
					-- line_txt[5] = string.format(getLocale("HDG:").." %02d", dest_data.hdg) dest_data.distance
					name = string.format(getLocale("WP").."%02d", Current_WP_v)
					-- line_txt[5] = string.format("ETA: %02.0f", remain_hours)..":"..string.format("%02.0f", remain_mintues) 
					line_txt[4] = string.format("%03d ", dest_data.hdg)..string.format("%03.1fKM", dest_data.distance).." "
					line_txt[5] = getLocale("ETA:")..string.format("%02.0f", remain_hours)..string.format(":%02.0f ", remain_mintues)..string.format(getLocale("ELEV")..":%02.0f", destalt)
					line_txt[1] = getLocale("DEST ")..DESTTYPE_val[DESTTYPE:get()].." "..name
				end
			elseif DESTTYPE:get() == 2 then 
				if #markers_pos == 0 then
					line_txt[3] = getLocale("        NO MARKER")
				else
					dest_data = get_dest_data(lx, lz, Current_MRK_val.x, Current_MRK_val.y)
					local lat = geo2latstr(Current_MRK_val.x, Current_MRK_val.y)
					local lon = geo2lonstr(Current_MRK_val.x, Current_MRK_val.y)
					name = markers_pos[MRKCURRENT:get()].name:get()
					
					line_txt[2] = lat
					line_txt[3] = lon
					-- line_txt[5] = name.." "..string.format(getLocale("HDG:").." %02d", dest_data.hdg)
					line_txt[4] = string.format("%03d ", dest_data.hdg)..string.format("%03.1fKM", dest_data.distance)
					destalt = markers_pos[MRKCURRENT:get()].alt:get()
					MRKCURRENT_DIST:set(dest_data.distance)
					delta_time = calculateETA(dest_data.distance, ias)
					remain_hours = 0
					remain_mintues = 0
					if ias > 10 then
						remain_hours   =  math.floor(delta_time)  
						remain_mintues =  math.abs(delta_time - remain_hours)
					end
					line_txt[5] = getLocale("ETA:")..string.format("%02.0f", remain_hours)..string.format(":%02.0f ", remain_mintues)..string.format(getLocale("ELEV")..":%02.0f", destalt)
					line_txt[1] = getLocale("DEST ")..DESTTYPE_val[DESTTYPE:get()].." "..name
				end
			elseif DESTTYPE:get() == 3 then 
				if #airdromes_pos == 0 then
					line_txt[3] = getLocale("No airport")
				else
					currentX = airdromes_pos[ILSCURRENT:get()].x:get()
					currentY = airdromes_pos[ILSCURRENT:get()].y:get()
					destalt = math.floor(Terrain.GetHeight(airx, currentY) + 0.5)
					dest_data = get_dest_data(lx, lz, currentX, currentY)
					local lat = geo2latstr(currentX, currentY)
					local lon = geo2lonstr(currentX, currentY)
					name = airdromes_pos[ILSCURRENT:get()].name:get()
					line_txt[2] = lat
					line_txt[3] = lon
					-- line_txt[5] = string.format(getLocale("HDG:").." %02d", dest_data.hdg)
					line_txt[4] = string.format("%03d ", dest_data.hdg)..string.format("%03.1fKM", dest_data.distance)
					delta_time = calculateETA(dest_data.distance, ias)
					remain_hours = 0
					remain_mintues = 0
					if ias > 10 then
						remain_hours   =  math.floor(delta_time)  
						remain_mintues =  math.abs(delta_time - remain_hours)
					end
						airdromes_pos[Airdrome_i].eta:set(string.format("%02.0f", remain_hours)..string.format(":%02.0f ", remain_mintues))
						
					line_txt[5] = getLocale("ETA:")..string.format("%02.0f", remain_hours)..string.format(":%02.0f ", remain_mintues)..string.format(getLocale("ELEV")..":%02.0f", destalt)
					CURRENT_ILS_HDG:set(dest_data.hdg)
					CURRENT_ILS_DIST:set(dest_data.distance)
					
				end				
			end
			if name ~= "" then
				line_txt[6] = name
				-- line_txt[4] = string.format(getLocale("ELEV").." : %02.1fm", destalt)
				line_txt[10] = getLocale("DST: ")..string.format("%02.1fKM", dest_data.distance)
				
				local ctmp_x = (currentX - lx)
				local ctmp_y = (currentY - lz)
				local tmp_dist = (ctmp_x)^2 + (ctmp_y)^2
					  tmp_dist = math.sqrt(tmp_dist)
				local tmp_dist_mfd = (tmp_dist / 10000) / MAP_RANGE
				Current_WP_dist_mfd:set(tmp_dist_mfd)
			end
			
		elseif ded_modes['CURRENTMODE']:get() == 'MRK' then
			if ded_modes['INPUT']:get() == 0 then
				if #markers_pos == 0 then
					line_txt[3] = getLocale("        NO MARKER")
				else
					dest_data = get_dest_data(lx, lz, markers_pos[MRKCURRENT:get()].px:get(), markers_pos[MRKCURRENT:get()].py:get())
					local elevalt = math.floor(Terrain.GetHeight(Current_WP_val.x, Current_WP_val.y) + 0.5)
					line_txt[1] = markers_pos[MRKCURRENT:get()].name:get()
					line_txt[2] = getLocale("LAT N ")..markers_pos[MRKCURRENT:get()].lat:get()
					line_txt[3] = getLocale("LON E ")..markers_pos[MRKCURRENT:get()].lon:get()
					line_txt[7] = string.format(getLocale("HDG:").." %02d", dest_data.hdg)
					line_txt[8] = getLocale("DST: ")..string.format("%02.1fKM", dest_data.distance)
					line_txt[5] = getLocale("ELEV ")..tostring(markers_pos[MRKCURRENT:get()].alt:get())..'m'
					MRKCURRENT_DIST:set(dest_data.distance)
				end
			elseif ded_modes['INPUT']:get() == 1 then
				local cur_tmp  = line_tmp_txt[INPUTLINE:get()]
				local cur_data = line_input_txt[INPUTLINE:get()]
				local cur_txt  = cur_tmp..cur_data..cursor
				line_txt[INPUTLINE:get()] = cur_txt
			end
		elseif ded_modes['CURRENTMODE']:get() == 'FPL' then
			if #routes == 0 then
					line_txt[2] = ""
					line_txt[3] = getLocale("No Flight Plan")
			else
				local elevalt = math.floor(Terrain.GetHeight(Current_WP_val.x, Current_WP_val.y) + 0.5)
				line_txt[1] = string.format(getLocale("WP").."%02d", Current_WP_v)
				line_txt[2] = geo2latstr(Current_WP_val.x, Current_WP_val.y)
				line_txt[3] = geo2lonstr(Current_WP_val.x, Current_WP_val.y)
				line_txt[4] = string.format(getLocale("ELEV").." : %02.1fm", elevalt)
				pos_txt = string.format(getLocale("DIST")..":%s ETA:%s", string.format("%02.1fKM", dest_data.distance), string.format("%02d", 1 * 60))
				line_txt[5] = getLocale("DST: ")..string.format("%02.1fKM", dest_data.distance)
				line_txt[10] = getLocale("ETA:").." "..string.format("%02dm", 1 * 60)
			end
		end
		if DESTTYPE:get() == 1 then
			name = string.format(getLocale("WP").."%02d", Current_WP:get() )			
		elseif DESTTYPE:get() == 2 then
			name = "-"
			if MRKCURRENT:get() ~= nil and MRKCURRENT:get() > 0 and #markers_pos > 0 then
				name = markers_pos[MRKCURRENT:get()].name:get()
			end
		elseif DESTTYPE:get() == 3 then
			name = "-"
			if ILSCURRENT:get() ~= nil then
				name = airdromes_pos[ILSCURRENT:get()].name:get()
			end
		end
		-- line_txt[2] = name
		-- line_txt[6] = 
		CURRENTDESTTEXT:set(name.."\n"..string.format(" %02d", dest_data.hdg).."     "..string.format("%02.1f KM", dest_data.distance))	
		DEST_TEXT:set(dest_data.distance)	--удаление до ППМ - OVEL
		--**********************
		currentX = 0
		currentY = 0
		 f_x_bearing = 0
		 f_y_curpitch = 0
		if #airdromes_pos == 0 then
			CURRENT_ILS_NAME:set(getLocale("No airport"))
			CURRENT_ILS_HDG:set(0)
			CURRENT_ILS_DIST:set(0)			
		else
			currentX = airdromes_pos[ILSCURRENT:get()].x:get()
			currentY = airdromes_pos[ILSCURRENT:get()].y:get()
			ils_destalt  = math.floor(Terrain.GetHeight(airx, currentY) + 0.5)
			ils_data = get_dest_data(lx, lz, currentX, currentY)
			local ils_lat = geo2latstr(currentX, currentY)
			local ils_lon = geo2lonstr(currentX, currentY)
			ils_name = airdromes_pos[ILSCURRENT:get()].name:get()
			CURRENT_ILS_NAME:set(ils_name)
			pos_txt = string.format("%s/%s", string.format("%03d",ils_data.hdg), string.format("%0.1f", ils_data.distance))
			CURRENT_ILS_DATA:set(pos_txt)
			CURRENT_ILS_HDG:set(ils_data.hdg)
			CURRENT_ILS_DIST:set(ils_data.distance)		
			CURRENT_ILS_ELV:set(ils_destalt)
			
		end
						
		--****************************

		local f_overflow = 0
		-- local f_x_bearing,f_y_curpitch = calc_hud_point_xy(destalt, dest_data.hdg , dest_data.distance)	
		if DESTTYPE:get() == 3 then
			if #airdromes_pos >= 0 then
				f_x_bearing,f_y_curpitch = calc_hud_wpt(airdromes_pos[ILSCURRENT:get()].x:get(), airdromes_pos[ILSCURRENT:get()].y:get())	
			end
		elseif DESTTYPE:get() == 1 then
			f_x_bearing,f_y_curpitch = calc_hud_wpt(Current_WP_val.x, Current_WP_val.y)	
		elseif DESTTYPE:get() == 2 then
			f_x_bearing,f_y_curpitch = calc_hud_wpt(Current_MRK_val.x, Current_MRK_val.y)				
		end
			
		if f_x_bearing <= -6.0 then
			f_x_bearing = -6.0
			f_overflow  = 1
		elseif f_x_bearing >= 6.0 then
			f_x_bearing = 6.0
			f_overflow = 1
		end
		if f_y_curpitch >= 2.8 then
			f_y_curpitch = 2.8
			f_overflow = 1
		elseif f_y_curpitch <= -9.0 then
			f_y_curpitch = -9.0
			f_overflow = 1
		end		
		hud_point_ud:set(f_y_curpitch)
		hud_point_lr:set(f_x_bearing)			
		hud_point_overflow:set(f_overflow)	

		--**********************		

		-- ETAWPTIME:set(dest_data.eta)
		DESTTYPETXT:set(DESTTYPE_val[DESTTYPE:get()])
		current_hdg =  magnetic_HDG_compass_param:get()
		local distance_txt = string.format("%02.1f", dest_data.distance).." K "..string.format("%02d", Current_WP_v)
		CURRENT_WP_RECC_ALT:set(destalt)
		Current_WP_distance_txt:set(distance_txt)
		Current_WP_distance:set(dest_data.distance)
		Current_WP_dist_mfd:set( (dest_data.distance/ 10) / MAP_RANGE)
		CURRENT_WP_HDG:set(dest_data.hdg)
		Current_WP_fuel:set(fuel_total / 1000)

		--************************************

		if WPMODE:get() == 1 and dest_data.distance <= 1 then
			b = Current_WP:get()
			if b < WPLAST:get() then
				b = b + 1
			-- else
				-- b = 1
			end
			Current_WP:set(b)
		end
		
		-- ВСПОМОГАТЕЛЬНЫЙ ИНДЕКС КУРСА на ППМ - OVEL
		--**********************************************
		
		hdg_decal = current_hdg - dest_data.hdg		-- OVEL - (разница между "текущим курсом" и "курсом на ППМ")
		CURRENT_WP_DECAL:set(hdg_decal)
		CURRENT_WP_DECAL_VIS:set(0)
		
		if hdg_decal > 15 and hdg_decal < 180 then 
			CURRENT_WP_DECAL:set(15)		-- смещение индекса влево
			CURRENT_WP_DECAL_VIS:set(1)
		elseif hdg_decal > 15 and hdg_decal > 180 then  
				CURRENT_WP_DECAL:set(-15)		-- смещение индекса вправо
				CURRENT_WP_DECAL_VIS:set(1)
			elseif hdg_decal < -15 and hdg_decal < -180 then  
					CURRENT_WP_DECAL:set(15)		-- смещение индекса влево
					CURRENT_WP_DECAL_VIS:set(1)
				elseif hdg_decal < -15 and hdg_decal > -180 then  
						CURRENT_WP_DECAL:set(-15)		-- смещение индекса вправо
						CURRENT_WP_DECAL_VIS:set(1)	
		end

		--************ Write DED
		if FLANKER_Cfg.UFC_TYPE == "SM" then
			write2ded(1, line_txt[1])
			write2ded(2, line_txt[2].." "..line_txt[3])
			write2ded(3, line_txt[4].." "..line_txt[5])
		else
			for line_i=1,5 do
				write2ded(line_i, line_txt[line_i])
			end	
		end
	end
end

--************************
WPLAST:set(#routes)
wp_nav = {}
for i = 1, #routes do
	wp_nav[i] = {
					name	= get_param_handle("WPNAME"..tostring(i)),
					id		= get_param_handle("WPID"..tostring(i)),
					lon		= get_param_handle("WPLON"..tostring(i)),
					lat		= get_param_handle("WPLAT"..tostring(i)),	
					x 		= get_param_handle("WPX"..tostring(i)),
					y 		= get_param_handle("WPY"..tostring(i)),
					alt		= get_param_handle("WPALT"..tostring(i)),
					typ		= get_param_handle("WPTYP"..tostring(i)),
					eta		= get_param_handle("WPETA"..tostring(i)),
					dst		= get_param_handle("WPDSTN"..tostring(i)),
				}
  local WP = routes[i]  
  if WP.name == nil then
	wp_nav[i].name:set(getLocale("WP")..string.format("%02d", i)) 
  else
	wp_nav[i].name:set(WP.name) 
  end
  wp_nav[i].id:set(i-1) 
  wp_nav[i].x:set(WP.x) 
  wp_nav[i].y:set(WP.y) 
  wp_nav[i].typ:set(WP.type) 
  local point = lo_to_geo_coords(WP.x, WP.y)
  wp_nav[i].lat:set(point.lat) 
  wp_nav[i].lon:set(point.lon) 
  wp_nav[i].eta:set("00:00")   
  local lx, ly, lz = sensor_data.getSelfCoordinates()
  dest_data = get_dest_data(lx, lz, WP.x, WP.y)  
  wp_nav[i].dst:set(dest_data.distance) 
  wp_nav[i].alt:set(WP.alt)
end

ufc_dev:listen_command(  device_ufcp.ufcp_modenave )
ufc_dev:listen_command(  device_ufcp.ufcp_modeaa )
ufc_dev:listen_command(  device_ufcp.ufcp_modeag )
ufc_dev:listen_command( Keys.PlaneModeCannon ) -- by Jay; remove when redundant
ufc_dev:listen_command( Keys.PlaneModeVS)
ufc_dev:listen_command( Keys.PlaneModeBore)

-- ufc_dev:listen_command( Keys.PlaneModeHelmet)
ufc_dev:listen_command( 4023 ) --hmcs

target_cross_ud_val = 0
target_cross_ud_cmd = 0
target_cross_ud_stp = 0

target_cross_lr_val = 0
target_cross_lr_stp = 0

target_cross_ud		= get_param_handle("TARGETCROSS-UD")
target_cross_lr		= get_param_handle("TARGETCROSS-LR")

local cmd_UFC1BTN = 0
local UFC1HUDSWPSM_STAT = 0
local UFC1HUDBRT_STAT = 1
ILSCURRENT:set(1)
-- Constants
local ISA_PRESSURE_SEA_LEVEL = 1013.25 -- hPa
local ISA_TEMPERATURE_SEA_LEVEL = 288.15 -- Kelvin
local LAPSE_RATE = -0.0065 -- K/m
local GAS_CONSTANT_AIR = 287.05 -- J/(kg·K)
local GRAVITY = 9.80665 -- m/s^2

-- Function to calculate QFE
local function calculateQFE(altitude)
    return 1013.25 * (1 - (LAPSE_RATE * altitude) / ISA_TEMPERATURE_SEA_LEVEL)^(GRAVITY / (GAS_CONSTANT_AIR * LAPSE_RATE))	
end

i = 1
terrainAirdromes = get_terrain_related_data("Airdromes") or {};
airdromes_pos = {}
for k, Airdrome in pairs(terrainAirdromes) do
	airdromes_pos[i] = {
				x 		= get_param_handle("AIROX"..tostring(i)),
				y 		= get_param_handle("AIROY"..tostring(i)),
				alt		= get_param_handle("AIROALT"..tostring(i)),
				typ		= get_param_handle("AIROTYP"..tostring(i)),
				lon		= get_param_handle("AIROLON"..tostring(i)),
				lat		= get_param_handle("AIROLAT"..tostring(i)),	
				id		= get_param_handle("AIROID"..tostring(i)),
				name	= get_param_handle("AIRONAME"..tostring(i)),
				eta		= get_param_handle("AIRETA"..tostring(i)),
				ils		= get_param_handle("AIRILS"..tostring(i)),
				qfe		= get_param_handle("AIRQFE"..tostring(i)),
				dst		= get_param_handle("AIRDST"..tostring(i)),
			}
	airdromes_pos[i].id:set(i)
	airdromes_pos[i].x:set(	Airdrome.reference_point.x )
	airdromes_pos[i].y:set(	Airdrome.reference_point.y )
	airdromes_pos[i].name:set(string.sub(Airdrome.names.en, 1,15))
	local ilsalt = math.floor(Terrain.GetHeight(Airdrome.reference_point.x, Airdrome.reference_point.y) + 0.5)
	airdromes_pos[i].alt:set(ilsalt)
	airdromes_pos[i].qfe:set(calculateQFE(ilsalt))
  local point = lo_to_geo_coords(Airdrome.reference_point.x, Airdrome.reference_point.y)
  airdromes_pos[i].lat:set(point.lat) 
  airdromes_pos[i].lon:set(point.lon) 
  airdromes_pos[i].eta:set("00:00")   
  local lx, ly, lz = sensor_data.getSelfCoordinates()
  dest_data = get_dest_data(lx, lz, Airdrome.reference_point.x, Airdrome.reference_point.y)  
  airdromes_pos[i].dst:set(dest_data.distance) 
  i = i + 1
end
LASTAF:set(i-1)

WP_LIST = {} 
AF_LIST = {} 
ATK_LIST = {} 
CUR_LIST = {} 
MFD_MODE = {} 
TSD_MAPSCALE = {} 


function init_nav_point()
	for mfd_id_i=1,7 do
		WP_LIST[mfd_id_i] = {} 
		for wp_i = 1, #routes do
			WP_LIST[mfd_id_i][wp_i] = {} 
			WP_LIST[mfd_id_i][wp_i] = {  
										WPID = get_param_handle("MFD"..(mfd_id_i).."-WP-"..tostring(wp_i).."ID"),
										XWP  = get_param_handle("MFD"..(mfd_id_i).."-WP-"..tostring(wp_i).."XWP"),
										YWP	 = get_param_handle("MFD"..(mfd_id_i).."-WP-"..tostring(wp_i).."YWP"),
										ROT	 = get_param_handle("MFD"..(mfd_id_i).."-WP-"..tostring(wp_i).."ROT"),
										DST	 = get_param_handle("MFD"..(mfd_id_i).."-WP-"..tostring(wp_i).."DIST"),
									  }			  
			WP_LIST[mfd_id_i][wp_i].WPID:set(0)
			WP_LIST[mfd_id_i][wp_i].XWP:set(0)
			WP_LIST[mfd_id_i][wp_i].YWP:set(0)
			WP_LIST[mfd_id_i][wp_i].ROT:set(0)
			WP_LIST[mfd_id_i][wp_i].DST:set(0)
		end 
		--***************************
		AF_LIST[mfd_id_i] = {}
		for k, Airdrome in pairs(terrainAirdromes) do
			if Airdrome ~= nil and terrainAirdromes[k] ~= nil then
				AF_LIST[mfd_id_i][k] = {}
				AF_LIST[mfd_id_i][k] = {
						ID    	= get_param_handle("MFD"..mfd_id_i.."-Airdrome_"..tostring(k).."ID"),
						DST     = get_param_handle("MFD"..mfd_id_i.."-Airdrome_"..tostring(k).."DST"),
						aXWP    = get_param_handle("MFD"..mfd_id_i.."-Airdrome_"..tostring(k).."XWP"),
						aYWP    = get_param_handle("MFD"..mfd_id_i.."-Airdrome_"..tostring(k).."YWP"),
						ANAME   = get_param_handle("MFD"..mfd_id_i.."-Airdrome_"..tostring(k).."_NAME"),
						runway  = get_param_handle("MFD"..mfd_id_i.."-Airdrome_"..tostring(k).."_runway"),
						runway_txt  = get_param_handle("MFD"..mfd_id_i.."-Airdrome_txt_"..tostring(k).."_runway")
					}
				end
		end
		--***************************
		ATK_LIST[mfd_id_i] = {}
		for mrk_i = 1, 30 do
			ATK_LIST[mfd_id_i][mrk_i] = {}
			ATK_LIST[mfd_id_i][mrk_i] = {
					VISMKR = get_param_handle("MFD"..mfd_id_i.."-VISMKR"..tostring(mrk_i)),	
					IDMKR  = get_param_handle("MFD"..mfd_id_i.."-IDMKR"..tostring(mrk_i)),	
					MRKX   = get_param_handle("MFD"..mfd_id_i.."-MRKX"..tostring(mrk_i)),
					MRKY   = get_param_handle("MFD"..mfd_id_i.."-MRKY"..tostring(mrk_i))
				}
		end	
		--***************************	
		MFD_MODE[mfd_id_i] = get_param_handle("SU30MFD"..mfd_id_i.."MODE")
		CUR_LIST[mfd_id_i] = {}
		CUR_LIST[mfd_id_i] = {
			CURWP_X = get_param_handle("MFD"..(mfd_id_i).."-CUR-WP-X"),
			CURWP_Y = get_param_handle("MFD"..(mfd_id_i).."-CUR-WP-Y") 
		}
		TSD_MAPSCALE[mfd_id_i]	= get_param_handle("TSD_MAPSCALE-"..mfd_id_i)
	end 

end

function post_initialize()
	electric_system = GetDevice(devices.ELECTRIC_SYSTEM) --devices["ELECTRIC_SYSTEM"]
	MFDDevice = GetDevice(devices.MFD) --devices["MFD"]
	--**************************
	if #routes > 1 then
		Current_WP:set(2)
	else
		Current_WP:set(1)
	end
	Current_WP_number = Current_WP:get()
	ded_modes['NORMAL']:set(1)
	ded_modes['CURRENTMODE']:set('NORMAL')
	ded_modes['CURRENTMODE_ID']:set(2)
	--***********************************
	local rs = 1

	
	for line_i=1,10 do
		line_txt[line_i] = ""
		line_input_txt[line_i] = ""
		line_tmp_txt[line_i] = ""
	end
	-- creatmark("4150554", "4147928", 10)
	-- creatmark("415029", "414755", 10)
	-- creatmark("415020", "413747", 0)
	
	ufc_dev:performClickableAction(3179, 1, true)	
	ufc_dev:performClickableAction(3180, 1, true)
	local birth = LockOn_Options.init_conditions.birth_place
    if birth=="GROUND_HOT" or birth=="AIR_HOT" then
		ufc_dev:performClickableAction(3007, 1, true)		
		ufc_dev:performClickableAction(3008, 1, true)		
		ufc_dev:performClickableAction(3209, 1, true)
	end
	-- ***********************
	-- if FLANKER_Cfg.is_FC3 then
		-- ufc_dev:performClickableAction(3029, -1)	
		-- UFC1HUDSWPSM:set(-1)
		-- ufc_dev:performClickableAction(3037, -1)			
	-- else
		ufc_dev:performClickableAction(3029, 1)	
		UFC1HUDSWPSM:set(1)
		ufc_dev:performClickableAction(3037, 1)			
	-- end	
 	--********************************************
	init_nav_point()
	PS5_device = GetDevice(devices.PS5)		
end

unit_type_h		= get_param_handle("RWR_CONTACT_01_UNIT_TYPE")
contact_1		= get_param_handle("RWR_CONTACT_1_UT")

target_cross_ud_stp_val = 0
TARGET_GPS_XDIV_CMD = 0
TARGET_GPS_XDIV_VAL = 0

-- проверка "горячего"/"холодного" запуска для синхронизации режимов "МРШ-ВЗВ-ПОС" с режимами "FC3" - OVEL
--**********************************************************************************************************
local birth = LockOn_Options.init_conditions.birth_place
if birth=="GROUND_HOT" or birth=="AIR_HOT" then 
	NAVMODE_ColdStart = 1 
else 
	NAVMODE_ColdStart = 0 
end
--***************************


function SetCommand(command,value)
  get_param_handle("CURRENTWEAPONTXT"):set("")
  local cmd_offset = 172
  local command_offset = command + cmd_offset

  if track_is_reading() then
        return
    end
	msgDebug("command="..command.." / value="..string.format("%0.5f", value))
	if value == 1 then
		cmd_UFC1BTN = 1
		msgDebug("command_offset="..command_offset.." /iUFC1NAV"..iUFC1NAV)
		if command_offset == iUFC1AA  and UFCP1POWER_STATE:get() == 1 then
			show_FC3_UHD(true)
			CURMODE:set(2)
			dispatch_action(nil, Keys.PlaneModeBVR)
			RADARILL_STATE:set(0)
			PS5_device:SetCommand(CMD['PS51-AA'],1)
			--***********************
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.FPS):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.AC):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.AC_P2):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.SYS_P2):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.SYS):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.FUE):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.SMS):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.RFL):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.AG):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.RDRAA):set(1)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.RDRAS):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.DTLK):set(1)
			get_param_handle("MFD1SCREEN"):set(1)
			get_param_handle("SU30MFD3MODE"):set(SUB_PAGE_ID.MASD)
			get_param_handle("SU30MFD1MODE"):set(SUB_PAGE_ID.RWR)			
			get_param_handle("SU30MFD2MODE"):set(SUB_PAGE_ID.MASD)			
			get_param_handle("SU30MFD2S".. SUB_PAGE_ID.SMS):set(1)
			--***********
			WEAPON_SYSTEM   = GetDevice(devices.WEAPON_SYSTEM)
			WEAPON_SYSTEM:SetCommand(5555,1)			
		elseif command_offset == iUFC1AG then
			show_FC3_UHD(true)
			CURMODE:set(3)
			dispatch_action(nil, Keys.PlaneModeGround)	
			RADARILL_STATE:set(0)
			PS5_device:SetCommand(CMD['PS51-AG'],1)
			--***********************
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.FPS):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.AC):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.AC_P2):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.SYS_P2):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.SYS):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.FUE):set(0)											
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.RFL):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.SMS):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.AG):set(1)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.DTLK):set(0)
			get_param_handle("MFD1SCREEN"):set(1)
			get_param_handle("SU30MFD1MODE"):set(SUB_PAGE_ID.RWR)			
			get_param_handle("SU30MFD2MODE"):set(SUB_PAGE_ID.TSD)				
			get_param_handle("SU30MFD3MODE"):set(SUB_PAGE_ID.MASD)
			--******************
			WEAPON_SYSTEM   = GetDevice(devices.WEAPON_SYSTEM)
			WEAPON_SYSTEM:SetCommand(5555,1)
		elseif command == 3300 then
			CURMODE:set(1)
			RADARILL_STATE:set(0)
			--***********************
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.FPS):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.AC):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.AC_P2):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.SYS_P2):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.SYS):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.FUE):set(0)														
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.RFL):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.SMS):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.AG):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.DTLK):set(0)
			get_param_handle("MFD1SCREEN"):set(0)
			get_param_handle("MFD1SCREEN"):set(0)
			get_param_handle("SU30MFD1MODE"):set(SUB_PAGE_ID.VSD)			
			get_param_handle("SU30MFD2MODE"):set(SUB_PAGE_ID.TSD)				
			get_param_handle("SU30MFD3MODE"):set(SUB_PAGE_ID.MFWS)			
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.ENG):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.LG):set(1)
		elseif command_offset == iUFC1NAV  and UFCP1POWER_STATE:get() == 1 then
			if VVMODE:get() == 3 or VVMODE:get() == 1 then
				show_FC3_UHD(true)
			end
			if VVMODE:get() == 2 then
				show_FC3_UHD(false)
			end

			-- if UFC1HUDSWPSM:get() == 1 then
				-- show_FC3_UHD(false)
			-- end		

						
			-- Cинхронизация режмимов "МРШ-ВЗВ-ПОС" с режимами "FC3" - OVEL
			--***************************************************************						
			--NAVMODE_FC3:set(#NAVMODE_LST)


			if CURMODE:get() == 1 then 

				if NAVMODE:get() < #NAVMODE_LST and NAVMODE_ColdStart == 0 then
							NAVMODE:set(NAVMODE:get() + 3)
  
							NAVMODE_ColdStart = 1
				end

				if NAVMODE:get() < #NAVMODE_LST and NAVMODE_ColdStart == 1 then
							NAVMODE:set(NAVMODE:get() + 1)
					else
							NAVMODE:set(1)					
				end				

			else
				CURMODE:set(1)
			end					
			
			--***************************
		
			PS5_device:SetCommand(CMD['PS51-NAV'],1)
			--***********************
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.FPS):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.AC):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.AC_P2):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.SYS_P2):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.SYS):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.FUE):set(0)												
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.RFL):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.SMS):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.AG):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.DTLK):set(0)
			get_param_handle("MFD1SCREEN"):set(0)
			get_param_handle("MFD1SCREEN"):set(0)
			get_param_handle("SU30MFD1MODE"):set(SUB_PAGE_ID.VSD)			
			get_param_handle("SU30MFD2MODE"):set(SUB_PAGE_ID.TSD)				
			get_param_handle("SU30MFD3MODE"):set(SUB_PAGE_ID.MFWS)
			if NAVMODE:get() == 3 then
				get_param_handle("SU30MFD3S".. SUB_PAGE_ID.ENG):set(0)
				get_param_handle("SU30MFD3S".. SUB_PAGE_ID.LG):set(1)
				PS5_device:SetCommand(CMD['PS51-D002'],1)
			else
				get_param_handle("SU30MFD3S".. SUB_PAGE_ID.LG):set(0)
				get_param_handle("SU30MFD3S".. SUB_PAGE_ID.ENG):set(1)
				PS5_device:SetCommand(CMD['PS51-NAV'],1)
			end
			
			msgDebug("NAVMODE ="..tostring(NAVMODE:get()) )
		elseif command_offset == iUFC1COM or command == 6001  and UFCP1POWER_STATE:get() == 1 then
			ded_modes['CURRENTMODE']:set('COM')	
			-- for i=0, math.abs(TARGET_GPS_XDIV:get() * 1000) do
				-- if TARGET_GPS_XDIV:get() < 0 then
					-- dispatch_action(nil, Keys.PlaneRadarRight, 0.1)
				-- elseif TARGET_GPS_XDIV:get() > 0 then
					-- dispatch_action(nil, Keys.PlaneRadarLeft, 0.1)
				-- end
			-- end
				-- dispatch_action(nil, Keys.PlaneRadarStop)
			
			-- msgDebug("iUFC1COM ="..cmd_hudbrightness)
			
			-- for k,v in ipairs(mysymbols) do
				-- txt = "- k="..tostring(k).." / v="..tostring(v)
				-- print_message_to_user(txt )
				-- log.alert(txt )
			-- end
				
			-- vtmp_rwr_type = symbols_strings[unit_type_h:get()]
			-- if vtmp_rwr_type == nil then
				-- rxr_tgt = string.gsub(unit_type_h:get(),' ','_')
				-- rxr_tgt = string.gsub(unit_type_h:get(),'/','')
				-- rxr_tgt = string.gsub(rxr_tgt,'-','_').."_"
				-- fun = loadstring("tt = tostring("..rxr_tgt.."[1])..tostring("..rxr_tgt.."[2])..tostring("..rxr_tgt.."[3])..tostring("..rxr_tgt.."[4])")
				-- fun()
				-- for symbol_i = 1, table.getn(symbols) do
					-- local symbol = symbols[symbol_i] 
					-- if type(symbol[1])=="table" and symbol[1] ~= nil then
						-- ss = tostring(symbol[1][1])..tostring(symbol[1][2])..tostring(symbol[1][3])..tostring(symbol[1][4])
						-- if tt == ss then
							-- contact_1:set(tostring(symbol[2].." "))
							-- print_message_to_user("tgt="..tostring(rxr_tgt).." == "..tostring(symbol[2]))
						-- end
					-- end
				-- end
			-- else
				-- contact_1:set(tostring(vtmp_rwr_type))
				-- print_message_to_user("tgt="..tostring(rxr_tgt).." == "..tostring(vtmp_rwr_type))
			-- end
			-- print_message_to_user("end=")
			-- for i = 1, 10 do
				 -- unit_type_h = get_param_handle("RWR_CONTACT_0" .. i .. "_UNIT_TYPE")
				 -- unit_t = unit_type_h:get()
				 -- print_message_to_user("unit_t="..tostring(unit_t))
				 -- print_message_to_user("unit symb="..tostring(symbols_strings[unit_t]))
				 -- log.alert("unit symb="..tostring(symbols_strings[unit_t]) )
			-- end
			-- for symbol_i = 1, table.getn(symbols) do
				-- local symbol = symbols[symbol_i] 
				-- for k,v in ipairs(symbol) do
					-- txt = "- k="..tostring(k).." / v="..tostring(v)
					-- print_message_to_user(txt )
					-- log.alert(txt )
				-- end
			-- end
				
			-- local routes = get_mission_route()
			-- f = io.open(lfs.writedir()..[[Logs\NAV_WP.txt]], "w")
			-- if f then
				-- for wp_i = 1, table.getn(routes) do
					-- local WP = routes[wp_i]
					-- f:write("WP"..wp_i.." x = "..tostring(WP.x).." / y = "..tostring(WP.y).."\n")
					-- local geopos = lo_to_geo_coords(WP.x, WP.y)
					-- local xyPos = geotoxy(geopos)
					-- f:write("WP"..wp_i.." x = "..tostring(xyPos.x).." / y = "..tostring(xyPos.y).."\n")
					-- f:write("\n")
				-- end
			-- end
			-- local name = LoGetPilotName()
			-- msgDebug("name ="..tostring(name) )
			
		elseif command_offset == iUFC1IFF then
			msgDebug("iUFC1IFF  start")
			f = io.open(lfs.writedir()..[[Logs\LockOn_Options.txt]], "w")
			if f then
				 local s={}
				local n=0
				t = LockOn_Options.cockpit
				for k in pairs(t) do
					n=n+1 s[n]=k
				end
				table.sort(s)
				 for k,v in ipairs(s) do
					f:write(tostring(v).."["..type(t[v]).."="..tostring(t[v]).."]")
					-- f:write("k="..tostring(k).." v = "..tostring(v))
					f:write("\n")
				end
			end
			f:close()
			msgDebug("iUFC1IFF end")
		elseif command_offset == iUFC1COM + 1 or command == 6001  and UFCP1POWER_STATE:get() == 1 then
			route = get_mission_route()
			for i,o in pairs(route) do
				msgDebug("iUFC1COM push route["..tostring(i).."][x]="..tostring(o["x"]))
			end

			line1:set(getLocale("V1 CH16"))
			msgDebug("NB route="..tostring(table.getn(route)) )

		elseif command_offset == UFC1UP  and UFCP1POWER_STATE:get() == 1 then
			msgDebug("UFC1UP push ")
			if ded_modes['CURRENTMODE']:get() == 'FPL' or DESTTYPE:get()  == 1 then 
				b = Current_WP:get()
				if b < #route then
					b = b + 1
				else
					b = 1
				end
				Current_WP:set(b)
				select_wp(b)  
			elseif ded_modes['CURRENTMODE']:get() == 'MRK' or DESTTYPE:get()  == 2 then 
				b = MRKCURRENT:get()
				if b < MRKLAST:get() then
					b = b + 1
				else
					b = 1
				end
				MRKCURRENT:set(b)
			elseif ded_modes['CURRENTMODE']:get() == 'ILS' or DESTTYPE:get()  == 3 then 
				b = ILSCURRENT:get()
				if b < #airdromes_pos then
					b = b + 1
				else
					b = 1
				end
				ILSCURRENT:set(b)				
			end
		elseif command_offset == UFC1DOWN  and UFCP1POWER_STATE:get() == 1 then
			msgDebug("UFC1DOWN push")
			if ded_modes['CURRENTMODE']:get() == 'FPL' or DESTTYPE:get()  == 1 then 
				b = Current_WP:get()
				if b > 1 then
					b = b - 1
				else
					b = #route
				end
				Current_WP:set(b)
				select_wp(b)
			elseif ded_modes['CURRENTMODE']:get() == 'MRK' or DESTTYPE:get()  == 2 then 
				b = MRKCURRENT:get()
				if b > 1 then
					b = b - 1
				else
					b = MRKLAST:get()
				end
				MRKCURRENT:set(b)
			elseif ded_modes['CURRENTMODE']:get() == 'ILS' or DESTTYPE:get()  == 3 then 
				b = ILSCURRENT:get()
				if b > 1 then
					b = b - 1
				else
					b = #airdromes_pos
				end
				ILSCURRENT:set(b)					
			end
		elseif command_offset == UFC1DCLT  and UFCP1POWER_STATE:get() == 1 then
				msgDebug("UFC1MRK push")
				cur_max_line = 4
				ded_modes['CURRENTMODE']:set('MRK')	
				ded_modes['INPUT']:set(1)
				local imrk = MRKLAST:get() + 1
				INPUTLINE:set(1)
				-- MRKCURRENT:set(imrk)
				txt = string.format("%02d", imrk)
				line_txt[1] = getLocale("MRK-")
				line_txt[2] = getLocale("LAT N ")
				line_txt[3] = getLocale("LON E ")
				line_txt[4] = getLocale("ELEV:")
				line_input_txt[INPUTLINE:get()] = txt
				line_input_txt[4] = "0"
				for i=1,cur_max_line do 
					line_tmp_txt[i] = line_txt[i] 
				end
				INPUTTMPTEXT:set(txt)
		elseif command_offset == UFC1CMDRIGHT  and UFCP1POWER_STATE:get() == 1 then
			
			if ded_modes['CURRENTMODE']:get() == 'DEST' then 
				if DESTTYPE:get() < #DESTTYPE_val then
					DESTTYPE:set(DESTTYPE:get() + 1)
				else
					DESTTYPE:set(1)
				end
			end
		elseif command_offset == UFC1CMDLEFT  and UFCP1POWER_STATE:get() == 1 then
			if ded_modes['CURRENTMODE']:get() == 'DEST' then 
				if DESTTYPE:get() > 1 then
					DESTTYPE:set(DESTTYPE:get() - 1)
				else
					DESTTYPE:set(#DESTTYPE_val)
				end
			end			
		elseif command_offset == UFC1CMDDOWN  and UFCP1POWER_STATE:get() == 1 then
				msgDebug("UFC1CMDDOWN push")
				if ded_modes['INPUT']:get() == 1 and INPUTLINE:get() < cur_max_line then
					local inputline = INPUTLINE:get() + 1
					INPUTLINE:set(inputline)
					INPUTTMPTEXT:set(line_txt[inputline])
				end
		elseif command_offset == UFC1CMDUP  and UFCP1POWER_STATE:get() == 1 then
				msgDebug("UFC1CMDUP push")
				if ded_modes['INPUT']:get() == 1 and INPUTLINE:get() > 1 then
					local inputline = INPUTLINE:get() - 1
					INPUTLINE:set(inputline)
					INPUTTMPTEXT:set(line_txt[inputline])
				end	
		elseif command_offset == UFC1MRK  and UFCP1POWER_STATE:get() == 1 then
			msgDebug("UFC1MRK push")
			ded_modes['CURRENTMODE']:set('MRK')
	--********************************			
		elseif command_offset == UFC1DIGTS[0]  and UFCP1POWER_STATE:get() == 1 then
			if ded_modes['INPUT']:get() == 0 then
				msgDebug("UFC CURRENTMODE = 0" )
			elseif ded_modes['INPUT']:get() == 1 then
				line_input_txt[INPUTLINE:get()] = line_input_txt[INPUTLINE:get()]..'0'
			end				
		elseif command_offset == UFC1DIGTS[1]  and UFCP1POWER_STATE:get() == 1 then
			if ded_modes['INPUT']:get() == 0 then
				msgDebug("UFC CURRENTMODE = 1" )
				ded_modes['CURRENTMODE']:set('DEST')
			elseif ded_modes['INPUT']:get() == 1 then
				line_input_txt[INPUTLINE:get()] = line_input_txt[INPUTLINE:get()]..'1'
			end				
		elseif command_offset == UFC1DIGTS[2]  and UFCP1POWER_STATE:get() == 1 then
			if ded_modes['INPUT']:get() == 0 then
				msgDebug("UFC CURRENTMODE = 2" )
			elseif ded_modes['INPUT']:get() == 1 then
				line_input_txt[INPUTLINE:get()] = line_input_txt[INPUTLINE:get()]..'2'
			end				
		elseif command_offset == UFC1DIGTS[3]  and UFCP1POWER_STATE:get() == 1 then
			if ded_modes['INPUT']:get() == 0 then
				msgDebug("UFC CURRENTMODE = 3" )
			elseif ded_modes['INPUT']:get() == 1 then
				line_input_txt[INPUTLINE:get()] = line_input_txt[INPUTLINE:get()]..'3'
			end				
		elseif command_offset == UFC1DIGTS[4]  and UFCP1POWER_STATE:get() == 1 then
			if ded_modes['INPUT']:get() == 0 then
				msgDebug("UFC CURRENTMODE = 4" )
			elseif ded_modes['INPUT']:get() == 1 then
				line_input_txt[INPUTLINE:get()] = line_input_txt[INPUTLINE:get()]..'4'
			end				
		elseif command_offset == UFC1DIGTS[5]  and UFCP1POWER_STATE:get() == 1 then
			if ded_modes['INPUT']:get() == 0 then
				msgDebug("UFC CURRENTMODE = 5" )
			elseif ded_modes['INPUT']:get() == 1 then
				line_input_txt[INPUTLINE:get()] = line_input_txt[INPUTLINE:get()]..'5'
			end	
		elseif command_offset == UFC1DIGTS[6]  and UFCP1POWER_STATE:get() == 1 then
			if ded_modes['INPUT']:get() == 0 then
				ded_modes['CURRENTMODE']:set('GPS')
			elseif ded_modes['INPUT']:get() == 1 then
				line_input_txt[INPUTLINE:get()] = line_input_txt[INPUTLINE:get()]..'6'
			end		
		elseif command_offset == UFC1DIGTS[7]  and UFCP1POWER_STATE:get() == 1 then
			if ded_modes['INPUT']:get() == 0 then
				ded_modes['CURRENTMODE']:set('FPL')
			elseif ded_modes['INPUT']:get() == 1 then
				line_input_txt[INPUTLINE:get()] = line_input_txt[INPUTLINE:get()]..'7'
			end
		elseif command_offset == UFC1DIGTS[8]  and UFCP1POWER_STATE:get() == 1 then
			if ded_modes['INPUT']:get() == 0 then
				msgDebug("UFC CURRENTMODE = 8" )
			elseif ded_modes['INPUT']:get() == 1 then
				line_input_txt[INPUTLINE:get()] = line_input_txt[INPUTLINE:get()]..'8'
			end	
		elseif command_offset == UFC1DIGTS[9]  and UFCP1POWER_STATE:get() == 1 then
			if ded_modes['INPUT']:get() == 0 then
				msgDebug("UFC CURRENTMODE = 9" )
			elseif ded_modes['INPUT']:get() == 1 then
				line_input_txt[INPUTLINE:get()] = line_input_txt[INPUTLINE:get()]..'9'
			end		
    --********************************			
		elseif command_offset == UFC1CLR  and UFCP1POWER_STATE:get() == 1 then
			msgDebug("UFC UFC1CLR " )
			local txt = tostring(line_input_txt[INPUTLINE:get()])
			line_input_txt[INPUTLINE:get()] = txt:sub(1,-2)				
		elseif command_offset == UFC1ENT  and UFCP1POWER_STATE:get() == 1 then
			msgDebug("UFC UFC1ENT " )
			mrk = creatmark(line_input_txt[2], line_input_txt[3], tonumber(line_input_txt[4]) )
			-- *******************
			ded_modes['INPUT']:set(0)
			for i=1,cur_max_line do 
				line_tmp_txt[i]   = ""
				line_input_txt[i] = ""
			end
		elseif command_offset == UFC1EXIT  and UFCP1POWER_STATE:get() == 1 then
			ded_modes['CURRENTMODE']:set('NORMAL')
			ded_modes['INPUT']:set(0)
			cur_max_line = 5
			for i=1,cur_max_line do 
				line_tmp_txt[i]   = ""
				line_input_txt[i] = ""
			end
		elseif command_offset == UFC1BRT  then   
			-- ufcbrightness:set(value)
		elseif command_offset == UFC1HUDBRT then   
			-- msgDebug("UFC hud brightness UP = " .. value )
			-- hudbrightness:set(value)			
		end
	else
		cmd_UFC1BTN = 0
	end	 
	
	-- Тумблер 3-х позиционный - UFCP FC3 HUD ON/OFF - OVEL
	--*******************************************************
	if command_offset == UFC1HUDSWPSM_cmd then  						
		if value == -1 then			
			UFC1HUDSWPSM_STAT = -1
			show_FC3_UHD(true)
			CWS_HIDE_HUD:set(0)			--включает символы FC3 на HUD в положении 2 тумблера (нижнее)
		elseif value == 1 then 			
			UFC1HUDSWPSM_STAT = 1
			show_FC3_UHD(false)
			CWS_HIDE_HUD:set(1)			--отключает символы FC3 на HUD в положении 1 тумблера (верхнее)
		elseif value == 0 then 
			UFC1HUDSWPSM_STAT = 0		
			show_FC3_UHD(true)
			CWS_HIDE_HUD:set(0)			--включает символы FC3 на HUD в положении 2 тумблера (среднее)
		end

		if CURMODE:get() == 3 or CURMODE:get() == 2 then
			show_FC3_UHD(true)
		end		

		msgDebug("UFC UFC1HUDSWPSM value = " .. UFC1HUDSWPSM_STAT )
		UFC1HUDSWPSM:set(UFC1HUDSWPSM_STAT)
	elseif command_offset == UFCSML1_cmd then  
		if value == 1 then
			ufc_dev:performClickableAction(3024, value)		
		end
	elseif command_offset == UFCSML2_cmd then  
		if value == 1 then
			dispatch_action(nil, Keys.PlaneChangeTarget)
			ufc_dev:performClickableAction(3020, value)		
		end		
	end
	
	if command_offset == UFC1VVMOD then  						
		msgDebug("UFC UFC1VVMOD = " .. value )
		if value == -1 then
			UFC1HUDBRT_STAT = 1
			VVMODE:set(1)
			show_FC3_UHD(true)
		elseif value == 1 then 
			UFC1HUDBRT_STAT = 1
			VVMODE:set(2)
			show_FC3_UHD(false)
		elseif value == 0 then 
			UFC1HUDBRT_STAT = 0
			VVMODE:set(3)
			show_FC3_UHD(true)
		end
		if CURMODE:get() == 3 or CURMODE:get() == 2 then
			show_FC3_UHD(true)
		end			
	end
	msgDebug("UFC command = " .. command )
	
	--************* Keypress
	if command == device_ufcp.ufcp_modenave then
		ufc_dev:performClickableAction(3003,value, true)
		COMBAT_MODE:set(0)
		RDR_ZOOM:set(4)		--режим масштаба радара 10% - OVEL 
		--log.warning(COMBAT_MODE:get())
	elseif command == device_ufcp.ufcp_modeaa then
		if value == 1 then		-- режим ДБВ клавиша "2" - OVEL
			ufc_dev:performClickableAction(3004, value, true)
			COMBAT_MODE:set(1)
			RDR_ZOOM:set(4)
		elseif value == 3 then		--режим БВБ клавиша "3" - OVEL
			 --CURMODE:set(3)		--OVEL
			 CURMODE:set(2)
			 RDR_ZOOM:set(2)		--режим масштаба радара 2% - OVEL 
			dispatch_action(nil, Keys.PlaneModeVS)
			show_FC3_UHD(true)
		-- elseif value == 5 then
			-- dispatch_action(nil, Keys.PlaneModeHelmet)	
			-- show_FC3_UHD(true)
		elseif value == 6 then		--режим ДБВ клавиша "6" - OVEL
			dispatch_action(nil, Keys.PlaneModeFI0)	
			show_FC3_UHD(true)
			RDR_ZOOM:set(4)		--режим масштаба радара 10% - OVEL 
		elseif value == 8 then		--режим "сетка" клавиша "8" - OVEL
			dispatch_action(nil, Keys.PlaneModeGrid)
			show_FC3_UHD(true)						
			RDR_ZOOM:set(4)		--режим масштаба радара 10% - OVEL 
		end
		--log.warning(COMBAT_MODE:get())
	elseif command == device_ufcp.ufcp_modeag then		--режим ДБП клавиша "7" - OVEL
			get_param_handle("A2GRADAR"):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.RDRAA):set(1)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.RDRAS):set(0)
		COMBAT_MODE:set(1)
		RDR_ZOOM:set(4)			--режим масштаба радара 10% - OVEL 
		ufc_dev:performClickableAction(3005,value, true)
	elseif command == device_weapons.NextTarget then
		ufc_dev:performClickableAction(3020,1, true)
		ufc_dev:performClickableAction(3020,0, true)
	elseif command == device_weapons.PrevTarget then
		ufc_dev:performClickableAction(3021,1, true)
		ufc_dev:performClickableAction(3021,0, true)
	elseif command == 3003 then
		COMBAT_MODE:set(0)
		--log.warning(COMBAT_MODE:get())
	elseif command == 3004 or command == 3005 or command == 107 or command == 108 or command == 4023 then
		COMBAT_MODE:set(1)
	--	log.warning(COMBAT_MODE:get())
	elseif command == Keys.PlaneModeCannon then
		if CURMODE:get() == 2 or CURMODE:get() == 3 then
			GUNMODE:set(1-GUNMODE:get())
		end

	end
	
end

function update()
	for imrk=1,MRKLAST:get() do
		intmark(imrk)
	end
	--****************
	if target_cross_ud_cmd == 1 then 
		target_cross_ud_stp = target_cross_ud_stp + target_cross_ud_stp_val
	elseif target_cross_ud_cmd == -1 then 
		target_cross_ud_stp = target_cross_ud_stp - target_cross_ud_stp_val
	else
		target_cross_ud_stp = 0
	end
	target_cross_lr_val = target_cross_lr_val + target_cross_lr_stp
	target_cross_ud_val = target_cross_ud_val + target_cross_ud_stp
	target_cross_lr:set(target_cross_lr_val)
	target_cross_ud:set(target_cross_ud_val)
	target_cross_ud_cmd = 0
	--------------
	UFCP1POWER_STATE:set(RFPOWER_STATE:get()) 
	ufcbrightness:set(get_cockpit_draw_argument_value(3179) * UFCP1POWER_STATE:get())
	if IS_SU34 then
		hudbrightness:set(UFC1HUDBRT_STAT)
	else
		hudbrightness:set(get_cockpit_draw_argument_value(3180) * UFCP1POWER_STATE:get() * UFC1HUDBRT_STAT)
	end
	---------------------------------------
	local pitch = sensor_data.getPitch()
    local speedx, speedy, speedz = sensor_data:getSelfVelocity()
    local speedh=math.sqrt(speedx*speedx + speedz*speedz)
    local anglev
    if speedh == 0 then 
        anglev = 0
    else  
        anglev = math.atan(speedy/speedh)
    end
	
	local iasx, iasy, iasz = sensor_data.getSelfAirspeed()
    local angleh = math.atan2(iasz, iasx) - math.atan2(speedz, speedx)
    angleh = math.rad(sensor_data.getAngleOfSlide())-angleh
	
	PFMV:set(anglev - pitch)
    PFMH:set(angleh)
	
	--*******************
	if NAVMODE:get() == 2 or NAVMODE:get() == 3 then 
		PARAM_QFE_MODE:set(1)
	else
		PARAM_QFE_MODE:set(2)
	end
	
	if CURMODE:get() == 2 then 
		SHOWIAS:set(0)
	else
		SHOWIAS:set(1)
	end
	MODETXT:set(MODETXT_LST[CURMODE:get()])
	MODENAVTXT:set(NAVMODE_LST[NAVMODE:get()])
	--************************
	update_wp(Current_WP:get())	
	lx, ly, lz = sensor_data.getSelfCoordinates()
	
	for mfd_id_i=1,7 do
		-- if MFD_MODE[mfd_id_i]:get() == SUB_PAGE_ID.TSD  then 
			local MAP_RANGE = mapscales[TSD_MAPSCALE[mfd_id_i]:get()]
			for wp_i = 1, #routes do
				local WP = routes[wp_i]
				local MFDWP = WP_LIST[mfd_id_i][wp_i]
				local tmp_x = (WP.x - lx)
				local tmp_y = (WP.y - lz)
				tmp_x_r = (tmp_x / MAP_SCALE) / MAP_RANGE
				tmp_y_r = (tmp_y / MAP_SCALE) / MAP_RANGE
				
				MFDWP.WPID:set(wp_i-1)
				MFDWP.XWP:set(tmp_x_r)
				MFDWP.YWP:set(tmp_y_r)
	 
				if  DESTTYPE:get() == 1 and Current_WP:get() == wp_i then
					CUR_LIST[mfd_id_i].CURWP_X:set(tmp_x_r)
					CUR_LIST[mfd_id_i].CURWP_Y:set(tmp_y_r)
				end
				if (wp_i > 1) then
					local diffX = WP.y - old_tmp_y
					local diffY = WP.x - old_tmp_x
					dest_data = get_dest_data( WP.x, WP.y, old_tmp_x, old_tmp_y )
					MFDWP.ROT:set(dest_data.hdg)
					local wtmp_dist = (diffY) ^ 2 + (diffX) ^ 2
						  wtmp_dist = math.sqrt(wtmp_dist)
					local wtmp_dist_mfd = (wtmp_dist / 10000) / MAP_RANGE
					MFDWP.DST:set(wtmp_dist_mfd - 0.005)
				end
				old_tmp_x = WP.x
				old_tmp_y = WP.y
			end
			--********************************************************
			Airdrome_i = 1
			local ias = sensor_data.getIndicatedAirSpeed() * 3.6 -- km/h
			for k, Airdrome in pairs(terrainAirdromes) do
				local MFDAF = AF_LIST[mfd_id_i][k]
				dest_data = get_dest_data(lx, lz, Airdrome.reference_point.x, Airdrome.reference_point.y)  
				if dest_data.distance < (MAP_RANGE * 2) then				
					local atmp_x = (Airdrome.reference_point.x - lx)
					local atmp_y = (Airdrome.reference_point.y - lz)
					tmp_x_r = (atmp_x / MAP_SCALE) / MAP_RANGE
					tmp_y_r = (atmp_y / MAP_SCALE) / MAP_RANGE
					MFDAF.ID:set(1)
					MFDAF.DST:set( dest_data.distance)
					MFDAF.aXWP:set(tmp_x_r)
					MFDAF.aYWP:set(tmp_y_r)
					--*************
					airdromes_pos[Airdrome_i].dst:set(dest_data.distance)
					delta_time = calculateETA(dest_data.distance, ias)
					remain_hours = 0
					remain_mintues = 0
					if ias > 10 then
						remain_hours   =  math.floor(delta_time)  
						remain_mintues =  math.abs(delta_time - remain_hours)
					end
						airdromes_pos[Airdrome_i].eta:set(string.format("%02.0f", remain_hours)..string.format(":%02.0f ", remain_mintues))
					--*************
					if DESTTYPE:get() == 3 and airdromes_pos[ILSCURRENT:get()].name:get() == Airdrome.names.en then
						CUR_LIST[mfd_id_i].CURWP_X:set(tmp_x_r)
						CUR_LIST[mfd_id_i].CURWP_Y:set(tmp_y_r)
					end
					MFDAF.ANAME:set(Airdrome.names.en)
					if Airdrome.runwayName ~= nil and Airdrome.runwayName[0] ~= nil then
						local runwayName =   string.gsub(string.gsub(Airdrome.runwayName[0],'L',''),'R','')
						local runway0    =  (math.floor(runwayName))  
						local runwayName =  (( 90 + (runway0 * 10)) * (180/math.pi)+6) * (1 / (180/math.pi))
						MFDAF.runway:set( runwayName  )
						MFDAF.runway_txt:set( runway0  )
					end
					MFDAF.ID:set(1)
				else
					MFDAF.ID:set(0)
				end		
				Airdrome_i = Airdrome_i + 1
			end		
			--********************************************************
			for mrk_i = 1, MRKLAST:get() do
				local MKR = markers_pos[mrk_i]
				if MKR ~= nil then
					local MFDMKR = ATK_LIST[mfd_id_i][mrk_i]
					local tmp_x_r = 0
					local tmp_y_r = 0
					-- local tmp_id = 0
					if MKR.lat:get() ~= nil and MKR.lon:get() ~= nil then
						local lat = str2geo(MKR.lat:get())
						local lon = str2geo(MKR.lon:get())
						lo = geo_to_lo_coords(lat, lon)
						MKR.px:set(lo.x)
						MKR.py:set(lo.z)	
						local marker = geotoxy_lola(lat, lon)
						MKR.x:set(marker.x)
						MKR.y:set(marker.y)						
						--***************
						local ktmp_x = (MKR.px:get() - lx)
						local ktmp_y = (MKR.py:get() - lz)
						tmp_x_r = (ktmp_x / MAP_SCALE) / MAP_RANGE
						tmp_y_r = (ktmp_y / MAP_SCALE) / MAP_RANGE
						--***************
						-- tmp_id = 1
						MFDMKR.IDMKR:set(mrk_i)	
						MFDMKR.VISMKR:set(1)	
						MFDMKR.MRKX:set(tmp_x_r)
						MFDMKR.MRKY:set(tmp_y_r)
						if  DESTTYPE:get() == 2 and MRKCURRENT:get() == mrk_i then
							CUR_LIST[mfd_id_i].CURWP_X:set(tmp_x_r)
							CUR_LIST[mfd_id_i].CURWP_Y:set(tmp_y_r)
						end			
					end			
				end			
			end		
			--********************************************************
		-- end
	end

	----------------------------------------------
    local pitch = sensor_data.getPitch()
	local roll  = sensor_data.getRoll()
    
	current_PITCH:set(math.deg(pitch))

	--  ВЫЧИСЛЕНИЕ МЕХАНИЗМА ОТОБРАЖЕНИЯ ЛИНИИ ГОРИЗОНТА - OVEL
	--************************************************************
	if current_PITCH:get() > 8 or current_PITCH:get() < -8 then 
		LINE_HORIZ_VIS:set(0)
    else
		LINE_HORIZ_VIS:set(1)
    end
	 
	local hdg = math.deg(-sensor_data.getHeading())
    if hdg < 0 then hdg = 360 + hdg end
    hdg = hdg % 360
 
	local altitude_r = sensor_data.getRadarAltitude()
	altitude_r = round_to(altitude_r,10)
    local alt_r_k = math.floor(altitude_r/1000)
    local alt_r_n = altitude_r%1000
    local ALT_R_VIS = 0
	if	altitude_r < 1600 then 
		ALT_R_VIS = 1
	end
	
	local altitude = ALT_BARO:get()	
	altitude = round_to(altitude,10)
    local alt_k = math.floor(altitude/1000)
    local alt_n = altitude%1000

    local speedx, speedy, speedz = sensor_data:getSelfVelocity()
    local speedh=math.sqrt(speedx*speedx + speedz*speedz)
    local anglev
    if speedh == 0 then 
        anglev = 0
    else  
        anglev = math.atan(speedy/speedh)
    end

    local iasx, iasy, iasz = sensor_data.getSelfAirspeed()
    local angleh = math.atan2(iasz, iasx) - math.atan2(speedz, speedx)
    angleh = math.rad(sensor_data.getAngleOfSlide())-angleh
	
    local fpm_cross = 0        
    angleh, anglev, fpm_cross = limit_xy(angleh, anglev - pitch, hud_limit_x, hud_limit_y)
    anglev = anglev + pitch
   
    local pl_slide = angleh + (anglev-pitch) * math.tan(roll)
	
	local ias = sensor_data.getIndicatedAirSpeed() * 3.6 -- km/h 
    if ias == 0 and sensor_data.getWOW_LeftMainLandingGear() > 0 then 
            angleh = 0
            anglev = 0
            pl_slide = 0
    end
	local FPM_VERT = anglev - pitch
    if FPM_VERT > -0.3 and FPM_VERT < 0.3 then FPM_VERT = 0 end
	
	HNoseLandingGear:set(get_aircraft_draw_argument_value(0))
	HLeftMainLandingGear:set(get_aircraft_draw_argument_value(3))
	HRightMainLandingGear:set(get_aircraft_draw_argument_value(5))
	
    if pitch > 10 then pl_ghost = 1
    elseif pitch < -10 then pl_ghost = -1
    else pl_ghost = 0 end

	ri_roll = roll
    if ri_roll > math.rad(50) then 
        ri_roll = math.rad(50)
    elseif ri_roll < math.rad(-50) then
        ri_roll = math.rad(-50)
    end

	mach = 0
	if sensor_data.getMachNumber() >= 0.2 then 
		mach = sensor_data.getMachNumber()
	end
	
	--[[
	local cur_climb_rate = sensor_data.getVerticalVelocity()
	HUD_VCR_TXT:set(cur_climb_rate)
    if cur_climb_rate > 45 then cur_climb_rate = 45 end
    if cur_climb_rate < -45 then cur_climb_rate = -45 end
	]]

	
	local cur_climb_rate = sensor_data.getVerticalVelocity()
	HUD_VCR_TXT:set(cur_climb_rate)

    if cur_climb_rate > 29 then cur_climb_rate = 29 end		--ограничивает угол стрелки в пределах +30 грудусов - OVEL
    if cur_climb_rate < -29 then cur_climb_rate = -29 end	--ограничивает угол стрелки в пределах -30 грудусов - OVEL

	if cur_climb_rate > 15 or cur_climb_rate < -15 then 
		HUD_VCR_VISIBLE:set(1) 	--отображение цифровых значений вертикальной скорости - OVEL
	else
		HUD_VCR_VISIBLE:set(0) 	--скрывает отображение цифровых значений вертикальной скорости - OVEL
	end
	HUD_VCR:set(cur_climb_rate)

	
	local VAC = sensor_data.getVerticalAcceleration()
	if VAC <= -2 then
		VAC = -2
	end

	if VAC > 0 then 
		GFORCE_0_5:set(1) 
	else 
		GFORCE_0_5:set(0) 
	end 

	if VAC > 5 and VAC < 10.1 then 
		GFORCE_5_10:set(1) 
	else 
		GFORCE_5_10:set(0) 
	end 

	if VAC < 0 then 
		GFORCE_0:set(1) 
	else 
		GFORCE_0:set(0) 
	end 
	
	    
	-- ВЫЧИСЛЕНИЕ УГЛА ОТКЛОНЕНИЯ ИНДИКАТОРА БОКОВОГО СКОЛЬЖЕНИЯ на ИЛС - OVEL
	--**************************************************************************
    local AoS = math.deg(sensor_data.getAngleOfSlide())
	--if HUD_IAS:get() < 100 then AoS = 0 end 
	if AoS < -400 then AoS = -400 end	
    if AoS > 400 then AoS = 400 end		
	HUD_AOS:set(AoS)
    
	
	-- ВЫЧИСЛЕНИЕ УГЛА ОТКЛОНЕНИЯ ИНДИКАТОРА БОКОВОГО СКОЛЬЖЕНИЯ на ИЛС - OVEL
	--**************************************************************************
    local AoS = math.deg(sensor_data.getAngleOfSlide())
	--if HUD_IAS:get() < 100 then AoS = 0 end 
	if AoS < -400 then AoS = -400 end	
    if AoS > 400 then AoS = 400 end		
	HUD_AOS:set(AoS)
    

	-- ВЫЧИСЛЕНИЕ ОТКЛОНЕНИЯ ИНДИКАТОРА УГЛА АТАКИ на ИЛС (обычный режим) - OVEL
	--****************************************************************************
    local aoa = math.deg(sensor_data.getAngleOfAttack())
	--if HUD_IAS:get() < 100 then aoa = 0 end 
	if aoa < -9 then aoa = -9 end
    if aoa > 40 then aoa = 40 end

	-- РАСЧЕТ ОТОБРАЖЕНИЯ ИНДЕКСА НАПРАВЛЕНИЯ - OVEL
	--***********************************************
	if aoa > 8 or aoa < 0 then 
		INDEX_FLY_VIS:set(0)
	else
		INDEX_FLY_VIS:set(1)
	end
    
	-- ВЫЧИСЛЕНИЕ ОТКЛОНЕНИЯ ИНДИКАТОРА УГЛА АТАКИ на ИЛС (режим - маневр УТГ) - OVEL
	--*********************************************************************************
    local aoa360 = math.deg(sensor_data.getAngleOfAttack())

	-- РАСЧЕТ ОТОБРАЖЕНИЯ ИНДЕКСА НАПРАВЛЕНИЯ - OVEL
	--***********************************************
	if aoa360 > 8 or aoa360 < 0 then 
		INDEX_FLY_VIS:set(0)
	else
		INDEX_FLY_VIS:set(1)
	end 
	    
	
	local aoa_delta = aoa - 4.5

    -- HUD_PITCH:set(pitch - pl_slide * math.sin(roll))
    HUD_PITCH:set(pitch)
    HUD_ROLL:set(roll)
	HUD_HDG:set(hdg)
    HUD_IAS:set(ias)
    HUD_MACH:set(mach)
	
    HUD_ALT:set(altitude)
    HUD_ALT_K:set(alt_k)
    HUD_ALT_N:set(alt_n)
    HUD_ALT_R:set(altitude_r)
    HUD_ALT_R_K:set(alt_r_k)
    HUD_ALT_R_N:set(alt_r_n)	
    HUD_ALT_R_VIS:set(ALT_R_VIS)	
	
    --HUD_FPM_VERT:set(FPM_VERT)
    --HUD_FPM_SLIDE:set(angleh)		--OVEL - если не закомментировать искажает положение индекса направления самолета
 
    --HUD_FPM_CROSS:set(fpm_cross)
    -- HUD_PL_SLIDE:set(pl_slide)
    -- HUD_PL_GHOST:set(pl_ghost) 
    -- HUD_RI_ROLL:set(ri_roll) 

	--HUD_VCR:set(cur_climb_rate)
    HUD_VAC:set(VAC)
    HUD_AOA:set(aoa)
	HUD_AOA360:set(aoa360)
    HUD_AOA_DELTA:set(aoa_delta)

	local tvcOnOff = get_param_handle("TVCState_Cpp"):get()
    if tvcOnOff < 1 then tvcOnOff = 0
	elseif tvcOnOff >= 1 then tvcOnOff = 1 end
	TVC_STATE:set(tvcOnOff)
	
	if TARGET_GPS_XDIV_CMD == 1 then
			-- for i=0, math.abs(TARGET_GPS_XDIV:get() * 1000) do
		if TARGET_GPS_XDIV:get() < 0 then
			dispatch_action(nil, Keys.PlaneRadarRight)
		elseif TARGET_GPS_XDIV:get() > 0 then
			dispatch_action(nil, Keys.PlaneRadarLeft)
		end
			-- end
		TARGET_GPS_XDIV_VAL = TARGET_GPS_XDIV_VAL + 0.09
		if TARGET_GPS_XDIV_VAL > math.abs(TARGET_GPS_XDIV:get())  then
			TARGET_GPS_XDIV_CMD = -1
			TARGET_GPS_XDIV_VAL = 0
			-- msgDebug('TARGET_GPS_XDIV_VAL'..tostring(TARGET_GPS_XDIV_VAL))
		end
	elseif TARGET_GPS_XDIV_CMD == -1 then
		dispatch_action(nil, Keys.PlaneRadarStop)
		TARGET_GPS_XDIV_CMD = 0
	end

	local alpha = sensor_data:getAngleOfAttack()
	local beta = math.rad(sensor_data:getAngleOfSlide()) --BRUH
	local BNK = sensor_data:getRoll()
	local a_x = get_param_handle('bAX_Cpp'):get() --sensor_data:getHorizontalAcceleration() * 9.81
	local a_y = get_param_handle('bAY_Cpp'):get() --sensor_data:getVerticalAcceleration() * 9.81
	local a_z = get_param_handle('bAZ_Cpp'):get() --sensor_data:getLateralAcceleration() * 9.81
	local Throttle_l = sensor_data.getThrottleLeftPosition()
	local Throttle_r = sensor_data.getThrottleRightPosition()
	local a_vec = {a_x, a_y, a_z}
	--local world_tas_vec = {sensor_data.getSelfAirspeed()}
	local TAS_scalar = get_param_handle("TAS_Cpp"):get() / 3.6 --sensor_data:getTrueAirSpeed()

	local v_x = TAS_scalar * math.cos(alpha) * math.cos(beta)
	local v_y = -TAS_scalar * math.cos(beta) * math.sin(alpha)
	local v_z = TAS_scalar * math.sin(beta)
	local vec_speed = {v_x, v_y, v_z}

	local a = math.sqrt(a_x^2 + a_y^2 + a_z^2)

	local a_to_v_angle = VecAngle(a_vec, vec_speed)
	local signum = 1
	if a_to_v_angle > math.pi/2 then signum = -1 end
	local a_proj = a_to_b_projection(a_vec, vec_speed)

	local accv = signum * math.sqrt(a_proj[1]^2 + a_proj[2]^2 + a_proj[3]^2)

	--[[log.info(
		'\nalpha '..alpha..' beta '..beta
		..'\nv_x world'
		..'\nv_x body m/s '..v_x..' v_y '..v_y..' v_z '..v_z..' MAGNITUDE V - CONTROL KMPH: '..math.sqrt(v_x^2 + v_y^2 + v_z^2) * 3.6
		..'\na_x '..a_x..' a_y '..a_y..' a_z '..a_z..' a '..a
		..'\na_to_v_angle '..a_to_v_angle..' signum '..signum
		..'\na_proj XYZ '..a_proj[1]..' '..a_proj[2]..' '..a_proj[3]
		..'\naccv (projected acceleration) '..accv
	)]]

	if Throttle_l > 0.9 then leftBurnerState:set(1) else leftBurnerState:set(0) end
	if Throttle_r > 0.9 then rightBurnerState:set(1) else rightBurnerState:set(0) end

	function 	acc_blink_func()
		local n = 0.33/update_time_step -- ze wzoru na okres
		acc_blink_counter = acc_blink_counter +1
			if acc_blink_counter >= n then
				acc_blink:set(1-acc_blink:get())
				acc_blink_counter = 0
			end
	end

	function 	aoa_blink_func()
		local n = 0.33/update_time_step -- ze wzoru na okres
		aoa_blink_counter = aoa_blink_counter +1
			if aoa_blink_counter >= n then
				aoa_blink:set(1-aoa_blink:get())
				aoa_blink_counter = 0
			end
	end

	--[[
	if accv < -8.5 then 
		accv = -8.5
		acc_blink_func()
	elseif accv > 8.5 then
		accv = 8.5
	else
		acc_blink_counter = 0
		acc_blink:set(1)
	end
	]]
	
	--предельные отклонения для перемещения шевронов ТЯГИ (>    <)
	if accv < -6 then 
		accv = -6
		acc_blink_func()
	elseif accv > 6 then
		accv = 6
	else
		acc_blink_counter = 0
		acc_blink:set(1)
	end
	acc_on_v:set(accv)

	if math.deg(alpha) > 28 or math.deg(alpha) < -8 then 
		aoa_blink_func()
	else
		aoa_blink_counter = 0
		aoa_blink:set(1)
	end

	if (alpha > 0.00872 and alpha < 0.0785) and (beta < 0.045 and beta > -0.045) then
		FPM_cross:set(0)
	else
		FPM_cross:set(1)
	end

	FPM_hor_projection_slide:set(get_param_handle('HUD_FPM_SLIDE'):get() * math.cos(BNK))
	FPM_hor_projection_vert:set(get_param_handle('HUD_FPM_VERT'):get() * math.sin(BNK))

	if CURMODE:get() ~= 2 and CURMODE:get() ~= 3 then
		GUNMODE:set(0)
	end

end

need_to_be_closed = false

if IS_SU34 then
	local ufcp_set_command = SetCommand
	local su34_mfd_mode = {}
	for i = 1, 5 do su34_mfd_mode[i] = get_param_handle("SU30MFD"..i.."MODE") end
	local su34_mfd_screen = get_param_handle("MFD1SCREEN")
	function SetCommand(command, value)
		local keep = {}
		for i = 1, 5 do keep[i] = su34_mfd_mode[i]:get() end
		local screen = su34_mfd_screen:get()
		ufcp_set_command(command, value)
		for i = 1, 5 do su34_mfd_mode[i]:set(keep[i]) end
		su34_mfd_screen:set(screen)
	end
end
