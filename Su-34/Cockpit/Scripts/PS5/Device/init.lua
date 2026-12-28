dofile(LockOn_Options.script_path.."Su34/su34_carg_guard.lua")
dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."command_defs.lua")
dofile(LockOn_Options.script_path.."tools.lua")
dofile(LockOn_Options.script_path.."locale.lua")

dofile(LockOn_Options.script_path.."PS5/Device/PS5-API.lua")
dofile(LockOn_Options.script_path.."MFD/device/func.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."PS5/Indicator/PS5_page_id.lua")
dofile(LockOn_Options.script_path.."CMDS/stores_config.lua")

debug_mode = false

local ps51_dev = GetSelf()  -- gives you a handle for calling built-in handler functions
local update_time_step = 0.02
make_default_activity(update_time_step)

local sensor_data = get_base_data()
 
local magnetic_HDG_compass_param = get_param_handle("MAGNATICHEADINGCOMPASS") 

local PS1BRT  = get_param_handle("PS1BRT")
local PS1MODE = get_param_handle("PS1MODE")
local PS1EDITMODE = get_param_handle("PS1EDITMODE")
local PS1NEWMODE = get_param_handle("PS1NEWMODE")
local PS1FN = get_param_handle("PS1FN")
local PS1INPUT = get_param_handle("PS1INPUT")

local PS51POWER_STATE  = get_param_handle("PS51POWER_STATE")
local PS51VLINE  = get_param_handle("PS51VLINE")
local ALIGN_READY  = get_param_handle("ALIGN_READY")
local ALIGN_TIMER  = get_param_handle("ALIGN_TIMER")

local ALIGN_ACCR_TIMER  = get_param_handle("ALIGN_ACCR_TIMER")
local ALIGN_NORM_TIMER  = get_param_handle("ALIGN_NORM_TIMER")

local STRD_GPS_CORD_N  = get_param_handle("STRD_GPS_CORD_N")
local STRD_GPS_CORD_E  = get_param_handle("STRD_GPS_CORD_E")

local SNS_GPS_CORD_N  = get_param_handle("SNS_GPS_CORD_N")
local SNS_GPS_CORD_E  = get_param_handle("SNS_GPS_CORD_E")

local TARGET_GPS_HDG  = get_param_handle("TARGET_GPS_HDG")
local TARGET_GPS_DIST  = get_param_handle("TARGET_GPS_DIST")
local TARGET_GPS_XDIV  = get_param_handle("TARGET_GPS_XDIV")
local TARGET_GPS_YDIV  = get_param_handle("TARGET_GPS_YDIV")

local TARGET_GPS_N  = get_param_handle("TARGET_GPS_N")
local TARGET_GPS_E  = get_param_handle("TARGET_GPS_E")

local BINGOFUEL  = get_param_handle("BINGOFUEL")
BINGOFUEL:set("500")

local PARAM_QFE  = get_param_handle("PARAM_QFE") 																								
local PARAM_QNH  = get_param_handle("PARAM_QNH") 																								
 
local NETSTATE = get_param_handle("NETSTATE")
NETSTATE:set("OFFLINE")

local WPLAST    = get_param_handle("WPLAST")
local SELWP     = get_param_handle("CURRENT-WP")
local WPMODE     = get_param_handle("WPMODE")

local PS5TIMER = get_param_handle("PS5TIMER")
local PS5TIMERSTATE = get_param_handle("PS5TIMERSTATE")
local PS5TIMEDWN = get_param_handle("PS5TIMEDWN")
local PS5TIMEDWNSTATE = get_param_handle("PS5TIMEDWNSTATE")
PS5TIMER:set('00:00:00')
PS5TIMEDWN:set('01:00:00')

local SELMRK     = get_param_handle("MRKCURRENT")
local MRKLAST     = get_param_handle("MRKLAST")
local MRKCURRENT  = get_param_handle("MRKCURRENT")
local MRKCURRENT_NAME  = get_param_handle("MRKCURRENT-NAME")
local MRKCURRENT_DIST  = get_param_handle("MRKCURRENT-DIST")

local IPID  = get_param_handle("IPID")
local PORTID  = get_param_handle("PORTID")
PORTID:set("30830")
IPID:set("127.000.000.001")

local ILSCURRENT  = get_param_handle("ILSCURRENT")
local LASTAF = get_param_handle("LASTAF")

local ALTWARN  = get_param_handle("ALTWARN")
ALTWARN:set("1500")

TARGET_GPS_N:set("420516")
TARGET_GPS_E:set("414731")

-- ILSCURRENT:set(1)
-- SELWP:set(1)
SELMRK:set(1)
PS1FN:set(1)
PS51VLINE:set(1)
ALIGN_READY:set(0)
PS1EDITMODE:set(0)
PS1NEWMODE:set(0)
PS1MODE:set(PS5_MODE_ID.NAV)
PS1INPUT:set("")

WP_LIST = {} 
AF_LIST = {} 
MRKLIST = {} 
 
for MODE_ID=1, ps5_mode_count do
	-- log.alert("#----- PS5_MODES="..tostring(#PS5_MODES[MODE_ID]) )
	for i=1, #PS5_MODES[MODE_ID] do
		PS5_MODES[MODE_ID][i].editmode = 0
		if PS5_MODES[MODE_ID][i].name ~= nil then 
			store_name = "MODE"..tostring(MODE_ID)..PS5_MODES[MODE_ID][i].name.."-VAL"
			-- log.alert("#------- store_name="..store_name)
			if PS5_MODES[MODE_ID][i].value ~= nil then
				-- log.alert("#------- value="..PS5_MODES[MODE_ID][i].value)
				get_param_handle(store_name):set(tostring(PS5_MODES[MODE_ID][i].value))
			else
				get_param_handle(store_name):set("---")
			end
		end
	end
end

ps_line = {}
for i=1,10 do
	ps_line['PS1LINE'..tostring(i)] = get_param_handle("PS1LINE"..tostring(i))
end

ps_input = {}
for i=1,10 do
	ps_input['PS1INPUTLINE'..tostring(i)] = get_param_handle("PS1INPUTLINE"..tostring(i))
	ps_line['PS1EDIT'..tostring(i)] = get_param_handle("PS1EDIT"..tostring(i))
	ps_line['PS1EDIT'..tostring(i)]:set(0)
end

local PS1HEADER  = get_param_handle("PS1HEADER") 
local PS1ERRORS = get_param_handle("PS1ERRORS")
PS1ERRORS:set("")

ALIGN_ACCR_TIMER_CMD = 0
ALIGN_ACCR_TIMER_VAL = 0

ALIGN_TIMER_SEC = 0
ALIGN_TIMER_MIN = 0

function PS1showError(error_name)
	PS1ERRORS:set(getLocale(error_name))
end

function edit_af(i)
	return {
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
			dst		= get_param_handle("AIRDST"..tostring(i)),
			qfe		= get_param_handle("AIRQFE"..tostring(i)),
		}
end

function update_af(i)
	local POINT = edit_af(i)		
	PS5_MODES[PS5_MODE_ID.VOR][1] = {name=getLocale("NAME"), stype='VAL', param=POINT.name, value=POINT.name:get(), editmode=0, lenght=0, vtype='string' }
	PS5_MODES[PS5_MODE_ID.VOR][6] = {name=getLocale("NBR AF"), stype='VAL', param="ILSCURRENT", value=i, action='INC', editmode=0,incval=1, minval=1, maxval=get_param_handle("LASTAF"):get(), vtype='number' }	
	PS5_MODES[PS5_MODE_ID.VOR][2] = {name=getLocale("LAT") , stype='VAL', param=POINT.lat, value=POINT.lat:get(), editmode=0, lenght=0, vtype='GEO' }
	PS5_MODES[PS5_MODE_ID.VOR][7] = {name=getLocale("LON") , stype='VAL', param=POINT.lon, value=POINT.lon:get(), editmode=0, lenght=0, vtype='GEO' }
	PS5_MODES[PS5_MODE_ID.VOR][3] = {name=getLocale("ELEVATION"), stype='VAL', param=POINT.alt, value=POINT.alt:get(), editmode=0, lenght=0, vtype='number' }
	PS5_MODES[PS5_MODE_ID.VOR][5] = {name=getLocale("QFE"), stype='VAL', param=POINT.qfe, value=POINT.qfe:get(), editmode=0, lenght=0, vtype='number' }
	PS5_MODES[PS5_MODE_ID.VOR][8] = {name=getLocale("ILS"), stype='VAL', param=POINT.ils, value=POINT.ils:get(), editmode=0, lenght=0, vtype='number' }
	PS5_MODES[PS5_MODE_ID.VOR][4] = {name=getLocale("DISTANCE"), stype='VAL', param=POINT.dst, value=POINT.dst:get(), editmode=0, lenght=0, vtype='number' }
	PS5_MODES[PS5_MODE_ID.VOR][9] = {name=getLocale("ETA"), stype='VAL', param=POINT.eta, value=POINT.eta:get(), editmode=0, lenght=0, vtype='string' }	
	return POINT
end
 
--****************
function addWP()
	WPLAST  = get_param_handle("WPLAST")
	if WPLAST:get() == 100 then
		return 100
	end
	local iwp = WPLAST:get() + 1
	WPLAST:set(iwp)
	return iwp
end

function edit_wpt(i)
	return {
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
end

function update_wpt(i)
	local CURWP = edit_wpt(i)		
	PS5_MODES[PS5_MODE_ID.FPL][1] = {name=getLocale("NAME"), stype='VAL', param=CURWP.name, value=CURWP.name:get(), editmode=0, lenght=0, vtype='string' }
	PS5_MODES[PS5_MODE_ID.FPL][6] = {name=getLocale("NBR WP"), stype='VAL', param="CURRENT-WP", value=i, action='INC', editmode=0,incval=1, minval=1, maxval=get_param_handle("WPLAST"):get(), vtype='number' }	
	PS5_MODES[PS5_MODE_ID.FPL][2] = {name=getLocale("LAT") , stype='VAL', param=CURWP.lat, value=CURWP.lat:get(), action='EDT', editmode=0, lenght=0, vtype='GEO' }
	PS5_MODES[PS5_MODE_ID.FPL][7] = {name=getLocale("LON") , stype='VAL', param=CURWP.lon, value=CURWP.lon:get(), action='EDT', editmode=0, lenght=0, vtype='GEO' }
	PS5_MODES[PS5_MODE_ID.FPL][3] = {name=getLocale("ELEVATION"), stype='VAL', param=CURWP.alt, value=CURWP.alt:get(), action='EDT', editmode=0, lenght=0, vtype='number' }
	PS5_MODES[PS5_MODE_ID.FPL][8] = {name=getLocale("Type"), stype='VAL', param=CURWP.typ, value=CURWP.typ:get(), editmode=0, lenght=0, vtype='string' }
	PS5_MODES[PS5_MODE_ID.FPL][4] = {name=getLocale("DISTANCE"), stype='VAL', param=CURWP.dst, value=CURWP.dst:get(), editmode=0, lenght=0, vtype='number' }
	PS5_MODES[PS5_MODE_ID.FPL][5] = {name=getLocale("MODE"), stype='VAL', param="WPMODE", LST={"АВТО", "РУЧН"}, vtype='string' }
	PS5_MODES[PS5_MODE_ID.FPL][9] = {name=getLocale("ETA"), stype='VAL', param=CURWP.eta, value=CURWP.eta:get(), editmode=0, lenght=0, vtype='string' }	
	return CURWP
end

function new_wpt(vi)
	local i = WPLAST:get() + 1
	if vi ~= nil then
		i = vi
	end
	local CURWP = edit_wpt(i)
	if vi == nil then
		CURWP.name:set(getLocale("WP")..string.format("%02d", i))
		CURWP.lat:set(0)
		CURWP.lon:set(0)
		CURWP.alt:set(0)
		CURWP.typ:set("")
	end
	PS5_MODES[PS5_MODE_ID.FPL][1] = {name=getLocale("NAME"), stype='VAL', param=CURWP.name, value=CURWP.name:get(), editmode=0, lenght=0, vtype='string' }
	PS5_MODES[PS5_MODE_ID.FPL][6] = {name=getLocale("NBR WP"), stype='VAL', param="CURRENT-WP", value=i, action='INC', editmode=0,incval=1, minval=1, maxval=get_param_handle("WPLAST"):get(), vtype='number' }	
	PS5_MODES[PS5_MODE_ID.FPL][2] = {name=getLocale("LAT") , stype='VAL', param=CURWP.lat, value=CURWP.lat:get(), action='EDT', editmode=0, lenght=0, vtype='GEO' }
	PS5_MODES[PS5_MODE_ID.FPL][7] = {name=getLocale("LON") , stype='VAL', param=CURWP.lon, value=CURWP.lon:get(), action='EDT', editmode=0, lenght=0, vtype='GEO' }
	PS5_MODES[PS5_MODE_ID.FPL][3] = {name=getLocale("ELEVATION"), stype='VAL', param=CURWP.alt, value=CURWP.alt:get(), action='EDT', editmode=0, lenght=0, vtype='number' }
	PS5_MODES[PS5_MODE_ID.FPL][8] = {name=getLocale("Type"), stype='VAL', param=CURWP.typ, value=CURWP.typ:get(), editmode=0, lenght=0, vtype='string' }
	PS5_MODES[PS5_MODE_ID.FPL][4] = {name=getLocale("DISTANCE"), stype='VAL', param=CURWP.dst, value=CURWP.dst:get(), editmode=0, lenght=0, vtype='number' }
	PS5_MODES[PS5_MODE_ID.FPL][9] = {name=getLocale("ETA"), stype='VAL', param=CURWP.eta, value=CURWP.eta:get(), editmode=0, lenght=0, vtype='string' }	
	return CURWP
end

function empty_wpt(i)
	local CURWP = edit_wpt(i)
	CURWP.name:set("")
	CURWP.lat:set(0)
	CURWP.lon:set(0)
	CURWP.alt:set(0)
	CURWP.typ:set("")
	PS5_MODES[PS5_MODE_ID.FPL][1] = {stype=nil, name=nil, value=nil, param=nil, action="", LSTNAME=nil, command=nil, editmode=0, lenght=0, vtype='string', LST=nil}
	PS5_MODES[PS5_MODE_ID.FPL][6] = {name=getLocale("NBR WP"), stype='VAL', param="CURRENT-WP", value=i, action='INC', editmode=0,incval=1, minval=1, maxval=get_param_handle("WPLAST"):get(), vtype='number' }	
	PS5_MODES[PS5_MODE_ID.FPL][2] = {stype=nil, name=nil, value=nil, param=nil, action="", LSTNAME=nil, command=nil, editmode=0, lenght=0, vtype='GEO', LST=nil}
	PS5_MODES[PS5_MODE_ID.FPL][7] = {stype=nil, name=nil, value=nil, param=nil, action="", LSTNAME=nil, command=nil, editmode=0, lenght=0, vtype='GEO', LST=nil}
	PS5_MODES[PS5_MODE_ID.FPL][3] = {stype=nil, name=nil, value=nil, param=nil, action="", LSTNAME=nil, command=nil, editmode=0, lenght=0, vtype='number', LST=nil}
	PS5_MODES[PS5_MODE_ID.FPL][8] = {stype=nil, name=nil, value=nil, param=nil, action="", LSTNAME=nil, command=nil, editmode=0, lenght=0, vtype='string', LST=nil}
	PS5_MODES[PS5_MODE_ID.FPL][4] = {stype=nil, name=nil, value=nil, param=nil, action="", LSTNAME=nil, command=nil, editmode=0, lenght=0, vtype='number', LST=nil}
	PS5_MODES[PS5_MODE_ID.FPL][9] = {stype=nil, name=nil, value=nil, param=nil, action="", LSTNAME=nil, command=nil, editmode=0, lenght=0, vtype='string', LST=nil}
	return CURWP
end

--**********************************************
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
	return  {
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
end		

function update_mrk(i)
	local CURMRK = edit_mrk(i)		
	PS5_MODES[PS5_MODE_ID.MRK][1] = {name=getLocale("NBR MRK"), stype='VAL', param="MRKCURRENT", value=i, action='INC', editmode=0,incval=1, minval=1, maxval=get_param_handle("MRKLAST"):get(), vtype='number' }	
	PS5_MODES[PS5_MODE_ID.MRK][2] = {name=getLocale("NAME"), stype='VAL', param=CURMRK.name, value=CURMRK.name:get(), editmode=0, lenght=0, vtype='string' }
	PS5_MODES[PS5_MODE_ID.MRK][3] = {name=getLocale("LAT") , stype='VAL', param=CURMRK.lat, value=CURMRK.lat:get(), action='EDT', editmode=0, lenght=0, vtype='GEO' }
	PS5_MODES[PS5_MODE_ID.MRK][8] = {name=getLocale("LON") , stype='VAL', param=CURMRK.lon, value=CURMRK.lon:get(), action='EDT', editmode=0, lenght=0, vtype='GEO' }
	PS5_MODES[PS5_MODE_ID.MRK][4] = {name=getLocale("ELEVATION"), stype='VAL', param=CURMRK.alt, value=CURMRK.alt:get(), action='EDT', editmode=0, lenght=0, vtype='number' }
	PS5_MODES[PS5_MODE_ID.MRK][9] = {name=getLocale("MRK TYPE"), stype='VAL',  LST={"TARGET", "HOSTIL", "FRIEND", "IP"},  param=CURMRK.typ, value=1, action='INC', editmode=0,incval=1, minval=1, maxval=4, vtype='string' }
	return CURMRK
end

function new_mrk(vi)
	local i = MRKLAST:get() + 1
	if vi ~= nil then
		i = vi
	end
	local CURMRK = edit_mrk(i)
	if vi == nil then
		CURMRK.name:set(getLocale("MRK")..string.format("%02d", i))
		CURMRK.lat:set(0)
		CURMRK.lon:set(0)
		CURMRK.alt:set(0)
		CURMRK.typ:set(1)
	end
	PS5_MODES[PS5_MODE_ID.MRK][1] = {name=getLocale("NBR MRK"), stype='VAL', param="MRKCURRENT", value=i, action='INC', editmode=0,incval=1, minval=1, maxval=get_param_handle("MRKLAST"):get(), vtype='number' }	
	PS5_MODES[PS5_MODE_ID.MRK][2] = {name=getLocale("NAME"), stype='VAL', param=CURMRK.name, value=CURMRK.name:get(), editmode=0, lenght=0, vtype='string' }
	PS5_MODES[PS5_MODE_ID.MRK][3] = {name=getLocale("LAT") , stype='VAL', param=CURMRK.lat, value=CURMRK.lat:get(), action='EDT', editmode=0, lenght=0, vtype='GEO' }
	PS5_MODES[PS5_MODE_ID.MRK][8] = {name=getLocale("LON") , stype='VAL', param=CURMRK.lon, value=CURMRK.lon:get(), action='EDT', editmode=0, lenght=0, vtype='GEO' }
	PS5_MODES[PS5_MODE_ID.MRK][4] = {name=getLocale("ELEVATION"), stype='VAL', param=CURMRK.alt, value=CURMRK.alt:get(), action='EDT', editmode=0, lenght=0, vtype='number' }
	PS5_MODES[PS5_MODE_ID.MRK][9] = {name=getLocale("MRK TYPE"), stype='VAL',  LST={"TARGET", "HOSTIL", "FRIEND", "IP"},  param=CURMRK.typ, value=1, action='INC', editmode=0,incval=1, minval=1, maxval=4, vtype='string' }	
	return CURMRK
end

function empty_mrk(i)
	local CURMRK = edit_mrk(i)
	CURMRK.name:set("")
	CURMRK.lat:set(0)
	CURMRK.lon:set(0)
	CURMRK.alt:set(0)
	CURMRK.typ:set(1)
	PS5_MODES[PS5_MODE_ID.MRK][1] = {name=getLocale("NBR MRK"), stype='VAL', param="MRKCURRENT", value=i, action='INC', editmode=0,incval=1, minval=1, maxval=get_param_handle("MRKLAST"):get(), vtype='number' }	
	PS5_MODES[PS5_MODE_ID.MRK][2] = {stype=nil, name=nil, value=nil, param=nil, action="", LSTNAME=nil, command=nil, editmode=0, lenght=0, vtype='number', LST=nil}
	PS5_MODES[PS5_MODE_ID.MRK][3] = {stype=nil, name=nil, value=nil, param=nil, action="", LSTNAME=nil, command=nil, editmode=0, lenght=0, vtype='GEO', LST=nil}
	PS5_MODES[PS5_MODE_ID.MRK][8] = {stype=nil, name=nil, value=nil, param=nil, action="", LSTNAME=nil, command=nil, editmode=0, lenght=0, vtype='GEO', LST=nil}
	PS5_MODES[PS5_MODE_ID.MRK][4] = {stype=nil, name=nil, value=nil, param=nil, action="", LSTNAME=nil, command=nil, editmode=0, lenght=0, vtype='number', LST=nil}
	PS5_MODES[PS5_MODE_ID.MRK][9] = {stype=nil, name=nil, value=nil, param=nil, action="", LSTNAME=nil, command=nil, editmode=0, lenght=0, vtype='number', LST=nil}
	return CURMRK
end

function post_initialize()
	ALIGN_ACCR_TIMER:set(1.6)
	ALIGN_NORM_TIMER:set(3.6)
	ALIGN_TIMER_MIN =  math.floor(ALIGN_NORM_TIMER:get())
	ALIGN_TIMER_SEC =  59
	ALIGN_TIMER:set(string.format("%02d:%02d", ALIGN_TIMER_MIN, ALIGN_TIMER_SEC))	
	--************
	SNS_GPS_CORD_N:set("-  --°--.--'")
	SNS_GPS_CORD_E:set("- ---°--.--'")
	--***********************************
	local lx, ly, lz = sensor_data.getSelfCoordinates()
	STRD_GPS_CORD_E:set(geo2lonstr(lx, lz,1))
	STRD_GPS_CORD_N:set(geo2latstr(lx, lz,1))		
	PS1HEADER:set(getLocale("PRE TNC"))
	-- ***********
	PS1BRT:set(1)
	local birth = LockOn_Options.init_conditions.birth_place
    local IS_SU34 = (aircraft == "Su-30MKM")
    if birth=="GROUND_HOT" or birth=="AIR_HOT" or IS_SU34 then
		ALIGN_READY:set(1)
		ALIGN_ACCR_TIMER:set(0.0)
		ALIGN_NORM_TIMER:set(0.0)	
		for mfd_id=1,7 do
			get_param_handle("SU30MFD"..mfd_id.."S".. SUB_PAGE_ID.ALN):set(0)
			get_param_handle("SU30MFD"..mfd_id.."S".. SUB_PAGE_ID.VSP):set(1)				
		end	
	else
		ALIGN_READY:set(0)
		for mfd_id=1,7 do
			get_param_handle("SU30MFD"..mfd_id.."S".. SUB_PAGE_ID.ALN):set(1)
			get_param_handle("SU30MFD"..mfd_id.."S".. SUB_PAGE_ID.VSP):set(0)				
		end		
	end
	-- ***********
	UFCP_device = GetDevice(devices.UFCP)
	WEAPON_SYSTEM = GetDevice(devices.WEAPON_SYSTEM)
end


local STRCOUNTER_CMD = 0
local COUNTER_tmp_ms = 0
local COUNTER_tmp_s = 0
local COUNTER_tmp_m = 0

local STRCOUNTERDWN_CMD = 0
local COUNTERDWN_tmp_ms = 100
local COUNTERDWN_tmp_s1 = 59
local COUNTERDWN_tmp_m1 = 0
local COUNTERDWN_tmp_s = COUNTERDWN_tmp_s1
local COUNTERDWN_tmp_m = COUNTERDWN_tmp_m1

local maxlenght = 12
local RunCmd = 0
local SetDecimal = 0

function SetCommand(command, value)
	local ERROR = ""
	if track_is_reading() then
		return
	end

	if command == 3006 then
		local ALIGN_TIMER_MIN =  math.floor(ALIGN_NORM_TIMER:get())
		local ALIGN_TIMER_SEC =  59
		ALIGN_ACCR_TIMER_CMD = 1
	end
	
	if PS51POWER_STATE:get() == 1 then 
		if command == 5555 then
			msgDebug("MRK 5555 ")
			ALIGN_TIMER_MIN =  math.floor(ALIGN_ACCR_TIMER:get())
			ALIGN_TIMER_SEC =  59
			ALIGN_ACCR_TIMER_CMD = 1
		elseif command == 5556 then
			ALIGN_TIMER_MIN =  math.floor(ALIGN_NORM_TIMER:get())
			ALIGN_TIMER_SEC =  59
			ALIGN_ACCR_TIMER_CMD = 1
		end
			
		if PS1EDITMODE:get() == 0 then
			if command >= CMD['PS51-OP-001'] and command <= CMD['PS51-OP-010'] then
				if value == 1 then
					local PS51_OP = command - 3000
					local store_obj = PS5_MODES[PS1MODE:get()][PS51_OP]
					--***********
					msgDebug("stype="..store_obj.stype)  
					if store_obj.stype == "BTN"  then
						msgDebug(" action="..store_obj.action)  
						if store_obj.action == 'CHGMODE' then
							if store_obj.act_id ~= nil then 
								PS1MODE:set(store_obj.act_id)
							end
 
						elseif store_obj.action == 'CHGVSP' then
							msgDebug("PS1MODE="..PS5_MODES[PS1MODE:get()][PS51_OP].name)  
							-- if PS1MODE:get() == PS5_MODE_ID.NAV then
								if PS5_MODES[PS1MODE:get()][PS51_OP].name == getLocale("ALN-1") then
									for mfd_id=1,7 do
										get_param_handle("SU30MFD"..mfd_id.."S".. SUB_PAGE_ID.ALN):set(1)
										get_param_handle("SU30MFD"..mfd_id.."S".. SUB_PAGE_ID.VSP):set(0)
									end
									PS5_MODES[PS1MODE:get()][PS51_OP].name = getLocale("NAV")
								elseif PS5_MODES[PS1MODE:get()][PS51_OP].name == getLocale("NAV") then
									for mfd_id=1,7 do
										get_param_handle("SU30MFD"..mfd_id.."S".. SUB_PAGE_ID.ALN):set(0)
										get_param_handle("SU30MFD"..mfd_id.."S".. SUB_PAGE_ID.VSP):set(1)				
									end
									PS5_MODES[PS1MODE:get()][PS51_OP].name = getLocale("ALN-1")
								end
						end
					elseif store_obj.stype == "VAL" and store_obj.action == 'INTERVALT' then
						dispatch_action(nil,Keys.ChangeRippleInterval)
					elseif store_obj.stype == "VAL" and store_obj.action == 'QTYRIPL' then
						dispatch_action(nil,Keys.ChangeRippleQuantity)
					elseif store_obj.stype == "BTN" and store_obj.action == 'RSTCOUNTER' then
						COUNTER_tmp_ms = 0
						COUNTER_tmp_s = 0
						COUNTER_tmp_m = 0			
						PS5TIMER:set( string.format("%02d:%02d:%02d",  COUNTER_tmp_m, COUNTER_tmp_s, COUNTER_tmp_ms) )						
					elseif store_obj.stype == "BTN" and store_obj.action == 'STRCOUNTER' then
						STRCOUNTER_CMD = 1 - STRCOUNTER_CMD
						ps_line['PS1EDIT'..PS51_OP]:set(STRCOUNTER_CMD)
					elseif store_obj.stype == "BTN" and store_obj.action == 'RSTCOUNTERDWN' then
						COUNTERDWN_tmp_ms = 100
						COUNTERDWN_tmp_s = COUNTERDWN_tmp_s1
						COUNTERDWN_tmp_m = COUNTERDWN_tmp_m1
						PS5TIMEDWN:set( string.format("%02d:%02d:%02d",  COUNTERDWN_tmp_m, COUNTERDWN_tmp_s, 0) )						
					elseif store_obj.stype == "BTN" and store_obj.action == 'STRCOUNTERDWN' then
						STRCOUNTERDWN_CMD = 1 - STRCOUNTERDWN_CMD
						ps_line['PS1EDIT'..PS51_OP]:set(STRCOUNTERDWN_CMD)						

					elseif store_obj.stype == "VAL" then  
						if store_obj.action == "INC" then
							if store_obj.param ~= nil then
								current_value =  tonumber(get_param_handle(store_obj.param):get()) + PS5_MODES[PS1MODE:get()][PS51_OP].incval
								get_param_handle(store_obj.param):set(current_value)
							elseif store_obj.value ~= nil then
								current_value =  store_obj.value + PS5_MODES[PS1MODE:get()][PS51_OP].incval
								store_obj.value = current_value
							else
								local current_value = PS5_MODES[PS1MODE:get()][PS51_OP].value + PS5_MODES[PS1MODE:get()][PS51_OP].incval
							end
							
							msgDebug("PS51_OP="..PS51_OP) 
							msgDebug("current_value="..current_value) 
							PS5_MODES[PS1MODE:get()][PS51_OP].value = current_value 
							if PS5_MODES[PS1MODE:get()][PS51_OP].value > PS5_MODES[PS1MODE:get()][PS51_OP].maxval then 
								PS5_MODES[PS1MODE:get()][PS51_OP].value = PS5_MODES[PS1MODE:get()][PS51_OP].minval
								if store_obj.param ~= nil then
									get_param_handle(store_obj.param):set(PS5_MODES[PS1MODE:get()][PS51_OP].value)
								end							
							end	
							
							msgDebug("act_id="..tostring(store_obj.act_id).." PS5_MODE_ID="..tostring(PS5_MODE_ID.CMDS) ) 
							if store_obj.act_id == PS5_MODE_ID.CMDS then 
								msgDebug("CMDS name="..tostring(store_obj.name)) 
								if store_obj.name == "PROG" then 
									local ID_device = GetDevice(devices.CMDS)
									msgDebug("ID_device="..tostring(ID_device)) 
									msgDebug("value="..tostring(PS5_MODES[PS1MODE:get()][2].value)) 
									msgDebug("CMDS_program2="..tostring(CMDS_program[store_obj.value]['pTYPE'])) 
									-- msgDebug("etype="..tostring(ID_device:GetCMDSValue(store_obj.value,1,'etype'))) 
									-- PS5_MODES[PS1MODE:get()][6].value = locate(CMDS_LST_TYPE, CMDS_program[store_obj.value]['pTYPE'])
									PS5_MODES[PS1MODE:get()][6].value = CMDS_program[store_obj.value]['pTYPE']
									PS5_MODES[PS1MODE:get()][2].value = CMDS_program[store_obj.value][1]['rept']
									PS5_MODES[PS1MODE:get()][3].value = locate(CMDS_SEQ_LST, CMDS_program[store_obj.value][1]['sqinter'])
									PS5_MODES[PS1MODE:get()][4].value = CMDS_program[store_obj.value][1]['qty']
									-- PS5_MODES[PS1MODE:get()][5].value = locate(CMDS_BRST_LST,CMDS_program[store_obj.value][1]['interval'])
									--PS5_MODES[PS1MODE:get()][7].value = CMDS_program[store_obj.value][2]['rept']
									-- PS5_MODES[PS1MODE:get()][8].value = locate(CMDS_SEQ_LST, CMDS_program[store_obj.value][2]['sqinter'])
									-- PS5_MODES[PS1MODE:get()][8].value = CMDS_program[store_obj.value][2]['sqinter']
									-- PS5_MODES[PS1MODE:get()][9].value = CMDS_program[store_obj.value][2]['qty']
									-- PS5_MODES[PS1MODE:get()][10].value = CMDS_program[store_obj.value][2]['interval']									
								end
							end
						
		
							-- Update MRK/WP/AFD
							if store_obj.param == "MRKCURRENT" and store_obj.editmode == 0 and PS1NEWMODE:get() == 0 then 
								update_mrk(SELMRK:get())
							elseif store_obj.param == "CURRENT-WP" and store_obj.editmode == 0 and PS1NEWMODE:get() == 0 then 
								update_wpt(SELWP:get())		
							elseif store_obj.param == "ILSCURRENT" and store_obj.editmode == 0 and PS1NEWMODE:get() == 0 then 
								update_af(ILSCURRENT:get())										
							end							
						elseif store_obj.action == "EDT" then
							store_obj.editmode = 1 - store_obj.editmode
							if store_obj.editmode == 1 then
								PS1EDITMODE:set(PS51_OP)
								ps_line['PS1EDIT'..PS51_OP]:set(1)
								if store_obj.lenght ~= nil and store_obj.lenght > 0 then
									maxlenght = store_obj.lenght
								end
								ERROR = "EDITING..."
							else
								ps_line['PS1EDIT'..PS51_OP]:set(0)
								PS1EDITMODE:set(0)
								maxlenght = 12
							end
							msgDebug("PS51_OP="..PS51_OP) 
						elseif store_obj.action == "SRL" then
							if store_obj.param ~= nil then
								PS5_MODES[PS1MODE:get()][PS51_OP].maxval = tonumber(get_param_handle(store_obj.param):get())
							end
							msgDebug("maxval="..PS5_MODES[PS1MODE:get()][PS51_OP].maxval) 
							msgDebug("current_value="..PS5_MODES[PS1MODE:get()][PS51_OP].value) 
							PS5_MODES[PS1MODE:get()][PS51_OP].value = PS5_MODES[PS1MODE:get()][PS51_OP].value + PS5_MODES[PS1MODE:get()][PS51_OP].incval 
							if PS5_MODES[PS1MODE:get()][PS51_OP].value > PS5_MODES[PS1MODE:get()][PS51_OP].maxval then 
								PS5_MODES[PS1MODE:get()][PS51_OP].value = PS5_MODES[PS1MODE:get()][PS51_OP].minval
							end	
						end
					end
				end	
			end
		end
	--***************
	if value == 1 then 
		if command == CMD['PS51-BRT-UP'] then
			if PS1EDITMODE:get() > 0 then
				if string.len(PS1INPUT:get()) < maxlenght then
					if string.find(PS1INPUT:get(), "%.") == nil and string.find(PS1INPUT:get(), "%*") == nil then
						PS1INPUT:set(PS1INPUT:get().."*")
					end
				end
			else
				if PS1FN:get() == 1  and PS1BRT:get() < 1 then
					PS1BRT:set(PS1BRT:get() + 0.1)
				end
			end
		elseif  command ==  CMD['PS51-BRT-DN']  then
			if PS1EDITMODE:get() ~= 0 then
			else
				if PS1FN:get() == 1 and PS1BRT:get() > 0 then
					PS1BRT:set(PS1BRT:get() - 0.1)
				end
			end
		elseif  command ==  CMD['PS51-NAV'] then
			msgDebug("NAV=") 
			if PS1EDITMODE:get() ~= 0 then
				local store_obj = PS5_MODES[PS1MODE:get()][PS1EDITMODE:get()]
				msgDebug("MRK EXT "..PS1INPUT:get().." store_obj="..PS1EDITMODE:get()) 
				ps_line['PS1EDIT'..PS1EDITMODE:get()]:set(0)
				store_obj.editmode = 0 				
				PS1EDITMODE:set(0)
				PS1NEWMODE:set(0)
				PS1INPUT:set("")
				PS1showError("")
				maxlenght = 12
			end					
			PS1MODE:set(PS5_MODE_ID.NAV)
			-- UFCP_device:SetCommand(3003, value)	
		elseif  command ==  CMD['PS51-AA'] then
			msgDebug("AA=") 
			if PS1EDITMODE:get() ~= 0 then
				local store_obj = PS5_MODES[PS1MODE:get()][PS1EDITMODE:get()]
				msgDebug("MRK EXT "..PS1INPUT:get().." store_obj="..PS1EDITMODE:get()) 
				ps_line['PS1EDIT'..PS1EDITMODE:get()]:set(0)
				store_obj.editmode = 0 				
				PS1EDITMODE:set(0)
				PS1NEWMODE:set(0)
				PS1INPUT:set("")
				PS1showError("")
				maxlenght = 12
			end					
			PS1MODE:set(PS5_MODE_ID.AA)
			-- UFCP_device:SetCommand(3004, value)
		elseif  command ==  CMD['PS51-AG'] then
			msgDebug("AG=") 
			if PS1EDITMODE:get() ~= 0 then
				local store_obj = PS5_MODES[PS1MODE:get()][PS1EDITMODE:get()]
				msgDebug("MRK EXT "..PS1INPUT:get().." store_obj="..PS1EDITMODE:get()) 
				ps_line['PS1EDIT'..PS1EDITMODE:get()]:set(0)
				store_obj.editmode = 0 				
				PS1EDITMODE:set(0)
				PS1NEWMODE:set(0)
				PS1INPUT:set("")
				PS1showError("")
				maxlenght = 12
			end				
			PS1MODE:set(PS5_MODE_ID.AG)			
			-- UFCP_device:SetCommand(3005, value)
		elseif  command ==  CMD['PS51-GRA'] then
			 msgDebug("GRA=")  
			if PS1EDITMODE:get() ~= 0 then
				local store_obj = PS5_MODES[PS1MODE:get()][PS1EDITMODE:get()]
				msgDebug("MRK EXT "..PS1INPUT:get().." store_obj="..PS1EDITMODE:get()) 
				ps_line['PS1EDIT'..PS1EDITMODE:get()]:set(0)
				store_obj.editmode = 0 				
				PS1EDITMODE:set(0)
				PS1NEWMODE:set(0)
				PS1INPUT:set("")
				PS1showError("")
				maxlenght = 12
			end					 
			-- UFCP_device:SetCommand(3300, value)			
		elseif  command ==  CMD['PS51-LCC'] then
			if PS1EDITMODE:get() ~= 0 then
				local store_obj = PS5_MODES[PS1MODE:get()][PS1EDITMODE:get()]
				msgDebug("MRK EXT "..PS1INPUT:get().." store_obj="..PS1EDITMODE:get()) 
				ps_line['PS1EDIT'..PS1EDITMODE:get()]:set(0)
				store_obj.editmode = 0 				
				PS1EDITMODE:set(0)
				PS1NEWMODE:set(0)
				PS1INPUT:set("")
				PS1showError("")
				maxlenght = 12
			end				
			 msgDebug("LCC=")  
			PS1MODE:set(PS5_MODE_ID.LCC)
		elseif  command ==  CMD['PS51-MRK'] then
			msgDebug("MRK") 
			if PS1EDITMODE:get() ~= 0 then
				local store_obj = PS5_MODES[PS1MODE:get()][PS1EDITMODE:get()]
				msgDebug("MRK EXT "..PS1INPUT:get().." store_obj="..PS1EDITMODE:get()) 
				ps_line['PS1EDIT'..PS1EDITMODE:get()]:set(0)
				store_obj.editmode = 0 				
				PS1EDITMODE:set(0)
				PS1NEWMODE:set(0)
				PS1INPUT:set("")
				PS1showError("")
				maxlenght = 12
			end				
			if MRKLAST:get() > 0 then
				update_mrk(1)
			end
			PS1MODE:set(PS5_MODE_ID.MRK)
			-- UFCP_device:SetCommand(3038, 1)		
		elseif  command ==  CMD['PS51-CLR'] then
			if PS1EDITMODE:get() ~= 0 then
				local store_obj = PS5_MODES[PS1MODE:get()][PS1EDITMODE:get()]
				msgDebug("MRK CLR "..PS1INPUT:get().." store_obj="..PS1EDITMODE:get()) 
				PS1INPUT:set("")
				PS1showError("")
				maxlenght = 12
			end			
		elseif  command ==  CMD['PS51-BACK'] then
				if PS1EDITMODE:get() ~= 0 then
					local curinput = PS1INPUT:get()
					if string.len(curinput) > 0 then
						local newinput = string.sub(curinput, 1,  string.len(curinput) - 1)
						msgDebug("MRK BACK curinput"..curinput.." newinput"..newinput) 
						PS1INPUT:set(newinput)
					end
				end			
		elseif  command ==  CMD['PS51-EXT'] then
			if PS1EDITMODE:get() ~= 0 then
				local store_obj = PS5_MODES[PS1MODE:get()][PS1EDITMODE:get()]
				msgDebug("MRK EXT "..PS1INPUT:get().." store_obj="..PS1EDITMODE:get()) 
				ps_line['PS1EDIT'..PS1EDITMODE:get()]:set(0)
				store_obj.editmode = 0 				
				PS1EDITMODE:set(0)
				PS1NEWMODE:set(0)
				PS1INPUT:set("")
				PS1showError("")
				maxlenght = 12
			elseif PS1MODE:get() == PS5_MODE_ID.MRK and PS1EDITMODE:get() == 0 then
				msgDebug("MRK EXT ")
				if PS1NEWMODE:get() == 1 and PS1EDITMODE:get() == 0 then	
					PS1EDITMODE:set(0)
					PS1NEWMODE:set(0)
					PS1INPUT:set("")
					PS1showError("")
					local i = MRKLAST:get() + 1
					if i == 1 then
						empty_mrk(i)
					else
						new_mrk(MRKLAST:get())
					end
				end
			end				
		elseif  command ==  CMD['PS51-SET'] then
			msgDebug("PS5 SET ")
			if PS1EDITMODE:get() ~= 0 then		
			elseif PS1NEWMODE:get() == 0 then	
				if PS1MODE:get() == PS5_MODE_ID.MRK then
					new_mrk()
					PS1NEWMODE:set(1)
					ERROR = "NEW MARK POINT"
				end
			end
		elseif  command ==  CMD['PS51-ENT'] then
			
			if PS1EDITMODE:get() ~= 0 then
				local store_obj = PS5_MODES[PS1MODE:get()][PS1EDITMODE:get()]
				msgDebug("ENT "..PS1INPUT:get().." store_obj="..PS1EDITMODE:get()) 
				--****************
				local vValue = PS1INPUT:get()
				if store_obj.vtype == "IP" then
					if string.len(vValue) < 12 then 
						ERROR = "IP ERROR len<12"
					else
						vValue = str2ip(vValue)
					end
					if isIPAddress(vValue) == false  then
						ERROR = "IP FORMAT ERROR"
					end
				elseif store_obj.vtype == "TIME" then
					local vValue_txt = tostring(vValue)
					local vValue_ms = 0
					local vValue_m = 0
					vValue_s = tonumber(string.sub(vValue_txt, string.len(vValue_txt)-1, -1))
					if vValue_s > 60 then
						vValue_s = 59
					end
					if string.len(vValue_txt) >= 3 then
						vValue_m = tonumber(string.sub(vValue_txt, 1,string.len(vValue_txt)-2))
					end
					if vValue_m > 60 then
						vValue_m = 59	
					end
					if store_obj.name == "TIME DOWN" then
						COUNTERDWN_tmp_ms = 100
						COUNTERDWN_tmp_s = vValue_s
						COUNTERDWN_tmp_m = vValue_m
						COUNTERDWN_tmp_s1 = vValue_s
						COUNTERDWN_tmp_m1 = vValue_m
					end
					vValue = string.format("%02d:%02d:%02d", vValue_m,vValue_s,vValue_ms)
				elseif store_obj.vtype == "number" then
					local tvalue = tonumber(PS1INPUT:get())
					msgDebug("tvalue="..tvalue)
					if store_obj.maxval ~= nil and tvalue > store_obj.maxval then
						tvalue = store_obj.maxval
					end
					if store_obj.minval ~= nil and tvalue < store_obj.minval then
						tvalue = store_obj.minval
					end					
					vValue = tvalue
				end
				--**************
				if string.len(ERROR) > 0 then 
					PS1showError(ERROR)
				else
					store_obj.value = vValue
					if store_obj.param ~= nil then
						get_param_handle(store_obj.param):set(vValue)
					end
					store_obj.editmode = 0 				
					ps_line['PS1EDIT'..PS1EDITMODE:get()]:set(0)
					PS1EDITMODE:set(0)
					PS1INPUT:set("")
					ERROR = ""
				end
				if PS1MODE:get() == PS5_MODE_ID.MRK and PS1NEWMODE:get() == 1 then
					ERROR = "NEW MARK POINT"
				end
			elseif PS1MODE:get() == PS5_MODE_ID.MRK and PS1EDITMODE:get() == 0 then
				msgDebug("MRK ENT ")
				if PS1NEWMODE:get() == 1 and PS1EDITMODE:get() == 0 then	
					local MKRPOINT = edit_mrk(MRKLAST:get() + 1)
					-- *******************
					if MKRPOINT.lat:get() == 0 then
						ERROR = "LAT Error"..tostring(MKRPOINT.lat:get())
					end
					if MKRPOINT.lon:get() == 0 then
						ERROR = "LON Error "..tostring(MKRPOINT.lon:get())
					end					
					if string.len(ERROR) == 0 then 
						local lat = str2geo(tostring(PS5_MODES[PS5_MODE_ID.MRK][3].value))
						local lon = str2geo(tostring(PS5_MODES[PS5_MODE_ID.MRK][8].value))
						lo = geo_to_lo_coords(lat, lon)
						MKRPOINT.lat:set(tostring(PS5_MODES[PS5_MODE_ID.MRK][3].value))
						MKRPOINT.lon:set(tostring(PS5_MODES[PS5_MODE_ID.MRK][8].value))
						msgDebug("MRK ENT "..MKRPOINT.lat:get().." "..MKRPOINT.lon:get())
						MKRPOINT.px:set(lo.x)
						MKRPOINT.py:set(lo.z)	
						MKRPOINT.vis:set(1)	
						-- *******************
						marker = geotoxy_lola(lat, lon)
						MKRPOINT.x:set(marker.x)
						MKRPOINT.y:set(marker.y)						
						PS1NEWMODE:set(0)
						-- *******************
						MRKLAST:set(MRKLAST:get() + 1)
						SELMRK:set(SELMRK:get() + 1)
						ERROR = ""
					end
				end		
			end		
		elseif PS1EDITMODE:get() == 0 then
			if  command ==  CMD['PS51-D001'] then
				PS1MODE:set(PS5_MODE_ID.DEST)				
				-- UFCP_device:SetCommand(3010 + 1, value)				
			elseif  command ==  CMD['PS51-D002'] then
				PS1MODE:set(PS5_MODE_ID.VOR)	
				update_af(ILSCURRENT:get())
			elseif  command ==  CMD['PS51-D004'] then
				PS1MODE:set(PS5_MODE_ID.DATA)				
			elseif  command ==  CMD['PS51-D005'] then
				PS1MODE:set(PS5_MODE_ID.TCN)
			elseif  command ==  CMD['PS51-D006'] then
				PS1MODE:set(PS5_MODE_ID.GPS)
			elseif  command ==  CMD['PS51-D007'] then
				PS1MODE:set(PS5_MODE_ID.FPL)
				update_wpt(1)
			end
		elseif PS1EDITMODE:get() ~= 0 and string.len(PS1INPUT:get()) < maxlenght then
				
				for i=1,9 do
					if  command ==  CMD['PS51-D00'..i] then
						if  string.sub(PS1INPUT:get(),string.len(PS1INPUT:get())) == "*" then
							ip_str =  PS1INPUT:get()
							PS1INPUT:set(ip_str:sub(1, -2).."."..tostring(i))
						else
							PS1INPUT:set(PS1INPUT:get()..tostring(i))
						end

					end
				end
				if  command == CMD['PS51-D010'] then
					PS1INPUT:set(PS1INPUT:get()..tostring(0))
				end
		end
		if string.len(ERROR) > 0 then 
			PS1showError(getLocale(ERROR))
		else
			PS1showError("")
		end
	 end
	end
end

INTERVALT = get_param_handle("INTERVALT")
QTYRIPL = get_param_handle("QTYRIPL")
 
function update()
	if FLANKER_Cfg.ROLE == "AG" then
		INTERVALT:set( math.floor(get_cockpit_draw_argument_value(148)*10))
		QTYRIPL:set(math.floor(get_cockpit_draw_argument_value(149)*10))
	end
	--******************
	local lx, ly, lz = sensor_data.getSelfCoordinates()
	if ALIGN_READY:get() == 1 then
		SNS_GPS_CORD_N:set(geo2lonstr(lx, lz,1))
		SNS_GPS_CORD_E:set(geo2latstr(lx, lz,1))
	end
	--****************
	
  if PS51POWER_STATE:get() == 1 then
	local mode_headername = PS5_MODES[PS1MODE:get()][0].name
	if mode_headername ~= nil then
		if PS1MODE:get() == PS5_MODE_ID.NAV then 
			mode_headername = mode_headername.."\n"..get_param_handle("MODENAVTXT"):get()
		end
		PS1HEADER:set(mode_headername)
	else
		PS1HEADER:set(" ")
	end
	
	for i=1,10 do
		ps_line['PS1LINE'..i]:set(" ")
		ps_input['PS1INPUTLINE'..i]:set(" ")
		local store_obj = PS5_MODES[PS1MODE:get()][i]
		--*********
		if store_obj.name ~= nil then
			ps_line['PS1LINE'..i]:set(store_obj.name)
			if store_obj.stype == 'VAL' then
				local PSValue = 0
				if store_obj.param ~= nil then
					if store_obj.LST ~= nil then
						PSValue = store_obj.LST[get_param_handle(store_obj.param):get()]
					else
						PSValue = get_param_handle(store_obj.param):get()
					end					
				elseif store_obj.value ~= nil then
					if store_obj.LST ~= nil then
						PSValue = store_obj.LST[store_obj.value]
					else
						PSValue = store_obj.value
					end					
				end
				local sSym = ""
				local eSym = ""
				local slenght = "%04d"
				if i > 5 then eSym = "=" else sSym = "=" end	
				if store_obj.editmode == 0 then
					if store_obj.lenght ~= nil and store_obj.lenght > 0  then slenght = "%0"..tostring(store_obj.lenght).."d" end	
					if store_obj.vtype == 'IP' then
						ps_input['PS1INPUTLINE'..tostring(i)]:set(sSym..tostring(PSValue)..eSym)
					elseif store_obj.vtype == "GEO" then
						if PSValue > 0 then
							ps_input['PS1INPUTLINE'..tostring(i)]:set(sSym..str2geo_f(tostring(PSValue))..eSym)
						else
							ps_input['PS1INPUTLINE'..tostring(i)]:set(sSym.."--°--.--'"..eSym)
						end
					elseif store_obj.vtype == "TIME" then
						ps_input['PS1INPUTLINE'..tostring(i)]:set(sSym..string.sub(tostring(PSValue),1,8)..eSym )
					elseif store_obj.vtype == "number" then
						ps_input['PS1INPUTLINE'..tostring(i)]:set(sSym..string.format("%0.2f", tostring(PSValue))..eSym)
					elseif store_obj.vtype == "string" then
						ps_input['PS1INPUTLINE'..tostring(i)]:set(sSym..string.sub(tostring(PSValue),1,13)..eSym )
					else
						ps_input['PS1INPUTLINE'..tostring(i)]:set(sSym..string.format(slenght, tostring(PSValue))..eSym )
					end
				else
					ps_input['PS1INPUTLINE'..tostring(i)]:set(sSym..tostring(PS1INPUT:get())..eSym)
				end
			elseif store_obj.stype == 'BTN' then
				local PSValue = ""
				if store_obj.param ~= nil then
					PSValue = get_param_handle(store_obj.param):get()
				elseif store_obj.value ~= nil or store_obj.value == "" then
					PSValue = store_obj.value
				else
					PSValue = store_obj.name
				end
				if i > 5 then
					ps_input['PS1INPUTLINE'..tostring(i)]:set(tostring(PSValue).."<")
				else
					ps_input['PS1INPUTLINE'..tostring(i)]:set(">"..tostring(PSValue))
				end
				--****************
				if RunCmd == 1 then
					-- local ID_device = GetDevice(0)
					--ID_device:SetCommand(store_obj.command, store_obj.value)
					-- ID_device:SetCommand(6100, 1)
					-- WEAPON_SYSTEM   = GetDevice(devices.WEAPON_SYSTEM)
					-- WEAPON_SYSTEM:SetCommand(5555,1)
					-- GetDevice(devices.WEAPON_SYSTEM):SetCommand(device_weapons.FLIROnOff)
					-- GetDevice(devices.WEAPON_SYSTEM):SetCommand(6100)
					GetDevice(1):SetCommand(3000, 1)
					RunCmd = 0
					msgDebug("MRK RunCmd Done" ) 
				end				
			else
				ps_input['PS1INPUTLINE'..tostring(i)]:set("--")
			end
		elseif store_obj.name == nil then
			if store_obj.stype == 'LST' then
				if store_obj.LSTNAME == 'LST' then
					
				end
			end
		end

	end
	--****************
	local lx, ly, lz = sensor_data.getSelfCoordinates()
	STRD_GPS_CORD_E:set(geo2lonstr(lx, lz,1))
	STRD_GPS_CORD_N:set(geo2latstr(lx, lz,1))		
	-- ***********
	local lat = str2geo(TARGET_GPS_N:get())
	local lon = str2geo(TARGET_GPS_E:get())
	lo = geo_to_lo_coords(lat, lon)	
	dest_data = get_dest_data(lx, lz, lo.x, lo.z)
	current_hdg = magnetic_HDG_compass_param:get()
	hdg_decal   = current_hdg - dest_data.hdg
	TARGET_GPS_HDG:set(hdg_decal)
	TARGET_GPS_DIST:set(dest_data.distance)
	TARGET_GPS_XDIV:set(hdg_decal)
	TARGET_GPS_YDIV:set(lo.z)
	-- *********** Count Timer
	PS5TIMERSTATE:set(STRCOUNTER_CMD)
	PS5TIMEDWNSTATE:set(STRCOUNTERDWN_CMD)
	if COUNTER_tmp_ms == 99 and COUNTER_tmp_s == 59 and COUNTER_tmp_m == 59 then
		STRCOUNTER_CMD = 0
	end	
	if STRCOUNTER_CMD == 1 then
		COUNTER_tmp_ms = COUNTER_tmp_ms + 1
		if COUNTER_tmp_ms > 100 then
			COUNTER_tmp_s = COUNTER_tmp_s + 1
			COUNTER_tmp_ms = 0
		end
		if COUNTER_tmp_s == 60  then
			COUNTER_tmp_m = COUNTER_tmp_m + 1
			COUNTER_tmp_s = 0
		end	
		PS5TIMER:set( string.format("%02d:%02d:%02d",  COUNTER_tmp_m, COUNTER_tmp_s, COUNTER_tmp_ms) )
	end
	if COUNTERDWN_tmp_ms <= 0 and COUNTERDWN_tmp_s <= 0 and COUNTERDWN_tmp_m <= 2 then
		STRCOUNTERDWN_CMD = 0
		PS5TIMEDWN:set( string.format("%02d:%02d:%02d",  0, 0, 0) )
	end
	if STRCOUNTERDWN_CMD == 1 then
		COUNTERDWN_tmp_ms = COUNTERDWN_tmp_ms - 1
		if COUNTERDWN_tmp_ms == 0 then
			COUNTERDWN_tmp_s = COUNTERDWN_tmp_s - 1
			COUNTERDWN_tmp_ms = 100
		end
		if COUNTERDWN_tmp_s == 0  then
			COUNTERDWN_tmp_m = COUNTERDWN_tmp_m - 1
			COUNTERDWN_tmp_s = 59
		end	
		PS5TIMEDWN:set( string.format("%02d:%02d:%02d",  COUNTERDWN_tmp_m, COUNTERDWN_tmp_s, COUNTERDWN_tmp_ms) )
	end	
	-- *********** Timer
	if ALIGN_ACCR_TIMER_CMD == 1 and ALIGN_READY:get() == 0 then
		ALIGN_ACCR_TIMER_VAL = ALIGN_ACCR_TIMER_VAL + 1
		if ALIGN_ACCR_TIMER_VAL > 100 then
			ALIGN_TIMER_SEC = ALIGN_TIMER_SEC - 1
			ALIGN_ACCR_TIMER_VAL = 0
		end
		if ALIGN_TIMER_SEC < 0 then
			ALIGN_TIMER_MIN = ALIGN_TIMER_MIN - 1
			ALIGN_TIMER_SEC = 59
		end
		if ALIGN_TIMER_MIN < 0 then
			ALIGN_ACCR_TIMER_CMD = 0
			ALIGN_TIMER_SEC = 0
			ALIGN_TIMER_MIN = 0
			ALIGN_READY:set(1)
		end
		ALIGN_TIMER:set(string.format("%02d:%02d",  ALIGN_TIMER_MIN, ALIGN_TIMER_SEC))	
	end
  end
end

need_to_be_closed = false