dofile(LockOn_Options.script_path.."Su34/su34_carg_guard.lua")
dofile(LockOn_Options.script_path.."locale.lua")
dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."command_defs.lua")
dofile(LockOn_Options.script_path.."tools.lua")

dofile(LockOn_Options.script_path.."MFD/device/func.lua")
dofile(LockOn_Options.script_path.."MFD/device/smsdata.lua")

local IS_SU34 = (aircraft == "Su-30MKM")

MFDdev = GetSelf()
 
update_time_step = 0.02 --update will be called 50 times per second
make_default_activity(update_time_step)
sensor_data = get_base_data()

-- Terrain Mapping Radar
--dofile(LockOn_Options.script_path.."MFD/device/terrainRadar.lua")
debug_mode = false

mapscales_txt = {5 ,25 ,50 ,100,200 ,400 ,500}
mapscales     = {27,135,270,540,1080,2160,2700}

------------------------------------------------------------------

--ШОА
--by flanker78 - for altitude display in thousands for vsd (1 digit square)		
function convertToThousands(num)
	if num > 0 and num ~= nil then		
		local thousands = math.floor(num / 1000)
		return thousands
	else
		return 0
	end
end

--расчет угла отклонения камеры в режиме МФД-ТВ
function convertToAngle(NumAngle)
	if NumAngle > -90 and NumAngle ~= nil then		
		local Angle = math.deg(NumAngle)
		return Angle
	else
		return 0
	end
end

local MFDINIT = 0

local MFD_VAI = get_param_handle("MFD_VAI")
-- local aoa_param = get_param_handle("AOAPOS") 

local MODE_LASER_TV_TXT = get_param_handle("MODE_LASER_TV_TXT")
local MFD_GPATH_V = get_param_handle("MFD_GPATH_V")
local MFD_GPATH_H = get_param_handle("MFD_GPATH_H")

local fueltotal = get_param_handle("TOTAL_FUEL")
local fuelflow  = get_param_handle("FUEL_FLOW")
local rfuelflow  = get_param_handle("RFUEL_FLOW")
local lfuelflow  = get_param_handle("LFUEL_FLOW2")
local fuelallow = get_param_handle("FUEL-ALLOWED")
local fuelprob  = get_param_handle("FUEL-PROB")
local GAUGE_TOTAL_FUEL = get_param_handle("GAUGE_TOTAL_FUEL")		--OVEL

local RWRAAA  = get_param_handle("RWRAAA")
local RWRSAM  = get_param_handle("RWRSAM")
local RWREWR  = get_param_handle("RWREWR")
local RWRSEA  = get_param_handle("RWRSEA")
local RWRAIR  = get_param_handle("RWRAIR")

local PILOT1O2STATE  = get_param_handle("PILOT1O2STATE")
local PILOT2O2STATE  = get_param_handle("PILOT2O2STATE")
local PILOT1O2LEVEL  = get_param_handle("PILOT1O2LEVEL")
local PILOT2O2LEVEL  = get_param_handle("PILOT2O2LEVEL")
PILOT1O2LEVEL:set(0)
PILOT2O2LEVEL:set(0)
PILOT1O2STATE:set(100)
PILOT2O2STATE:set(100)

local adi_level_enable = get_param_handle("ADI_LINE_GROUP")

local ALT_BARO_FC3 = get_param_handle("ALT_BARO_FC3")		--OVEL
local ALT_BARO_FC3_10 = get_param_handle("ALT_BARO_FC3_10")		--OVEL

local FLAPSPOS 	  	  	  = get_param_handle("FLAPSPOS")
local AIR_BRAK 	  	  	  = get_param_handle("AIR_BRAK")
local ALT_BARO 	  	  	  = get_param_handle("ALT_BARO")
local ALT_RDR 	  	  	  = get_param_handle("ALT_RDR")
ALT_BARO:set(0)
local CUR_IAS  = get_param_handle("CUR_IAS")
local GAUGE_VD_20_ZEBRA = get_param_handle("GAUGE_VD_20_ZEBRA")		--OVEL - для отображения индекса "ЗЕБРА" на ВД-20 при отрицательной высоте
--local GAUGE_VD_20_ARROW_VIS = get_param_handle("GAUGE_VD_20_ARROW_VIS")		--OVEL - для отображения стрелок на ВД-20 при высоте равной 0

local NoseLandingGear 	   = get_param_handle("NoseLandingGear") 
local RightMainLandingGear = get_param_handle("RightMainLandingGear") 
local LeftMainLandingGear  = get_param_handle("LeftMainLandingGear")

local TRUEHEADING = get_param_handle("TRUEHEADING") 
local MAGNATICHEADING = get_param_handle("MAGNATICHEADING") 
local MAGNATICHEADINGCOMPASS = get_param_handle("MAGNATICHEADINGCOMPASS") 

local hdg_param = get_param_handle("HDG_PARAM")
local HUD_HDG_PARAM = get_param_handle("HUD_HDG_PARAM")
local ALT_THOUSANDS_BARO  = get_param_handle("ALT_THOUSANDS_BARO") --OVEL - for vsd single square display 																									

local MFD_VAC = get_param_handle("MFD_VAC")
local MFD_VAC_TXT = get_param_handle("MFD_VAC_TXT")		--OVEL
local PANEL_GAUGE_VR = get_param_handle("PANEL_GAUGE_VR")		--OVEL - параметры высотомера дла прибора на панели
 
local MFD1SCREEN = get_param_handle("MFD1SCREEN")

local MASDEXPMODE  = get_param_handle("MASDEXPMODE")
local MASDTVMODE  = get_param_handle("MASDTVMODE")
local MASDLSRMODE  = get_param_handle("MASDLSRMODE")
local FLIRATTACHED  = get_param_handle("FLIRATTACHED")
local CURCOLOR  = get_param_handle("CURCOLOR")
local ELINTATTACHED = get_param_handle("ELINTATTACHED")
local CURRENTWEAPONTXT = get_param_handle("CURRENTWEAPONTXT")

local CBTMODE = get_param_handle("COMBAT_MODE")
local EN1_CBTMODE_TXT = get_param_handle("EN1-CBTMODE-TXT")
local EN2_CBTMODE_TXT = get_param_handle("EN2-CBTMODE-TXT")

local FULLTANK = get_param_handle("FULLTANK") 
local LOAD_FUEL = get_param_handle("LOAD_FUEL") 
local RELEASEPROB_IND = get_param_handle("RELEASEPROB_IND") 
LOAD_FUEL:set(0)
FULLTANK:set(0)
RELEASEPROB_IND:set(0)
fueltotal:set(0)

local CURTIME = get_param_handle("CURTIME") 
local NOWTIMEFULL = get_param_handle("NOWTIMEFULL") 
local NOWTIME = get_param_handle("NOWTIME") 
local NOWTIMEH = get_param_handle("NOWTIMEH") 
local NOWTIMEH12 = get_param_handle("NOWTIMEH12") 
local NOWTIMEM = get_param_handle("NOWTIMEM") 
local NOWTIMES = get_param_handle("NOWTIMES") 
local ETAWPTIME = get_param_handle("ETAWPTIME") 

ELINTATTACHED:set(0)
FLIRATTACHED:set(0)
MASDTVMODE:set(0)
MASDEXPMODE:set(0)

local baro_alt10000 = get_param_handle("baro_alt10000")
local baro_alt1000  = get_param_handle("baro_alt1000")
local baro_alt100   = get_param_handle("baro_alt100")
local baro_alt   = get_param_handle("baro_alt")

local radar_alt10000 = get_param_handle("radar_alt10000")
local radar_alt1000  = get_param_handle("radar_alt1000")
local radar_alt100   = get_param_handle("radar_alt100")
local RADAR_WARN  	 = get_param_handle("RADAR_WARN")
local Inhule_Indicator = get_param_handle("Inhule_Indicator")		--индикатор вдоха/выдоха																										   

-- local RFPOWER_STATE  = get_param_handle("DC_ONOFF")
local RFPOWER_STATE  = get_param_handle("RFPOWER_STATE")
local mfd_7_btn  = 0

get_param_handle("MFWS_WRNMSG"):set("")

RDR_ZOOM = get_param_handle("RDR_ZOOM")

--OVEL
AltWarnIndicator = get_param_handle("AltWarnIndicator")
AltWarn100 = get_param_handle("AltWarn100")
AltWarn200 = get_param_handle("AltWarn200")
AltWarn300 = get_param_handle("AltWarn300")
AltWarn400 = get_param_handle("AltWarn400")
AltWarn500 = get_param_handle("AltWarn500")
AltWarn600 = get_param_handle("AltWarn600")
AltWarn700 = get_param_handle("AltWarn700")
AltWarn800 = get_param_handle("AltWarn800")
AltWarn900 = get_param_handle("AltWarn900")
ControlAltRDR_1000 = get_param_handle("ControlAltRDR_1000")
ControlAltRDR_0_500 = get_param_handle("ControlAltRDR_0_500")
ControlAltRDR_500_1000 = get_param_handle("ControlAltRDR_500_1000")	
OXYGEN_LOW = get_param_handle("OXYGEN_LOW")
OXYGEN_LOW_MASK2 = get_param_handle("OXYGEN_LOW_MASK2")
OXYGEN_LOW_MASK3 = get_param_handle("OXYGEN_LOW_MASK3")

TVC_STATE = get_param_handle("TVC_STATE")
control_FBW_times = 0
TAKEOFF_PROHIBITED_TXT = get_param_handle("TAKEOFF_PROHIBITED_TXT")		--сообщения на МФД-ПИЛ
CONTROL_FBW_TXT = get_param_handle("CONTROL_FBW_TXT")		--сообщения на МФД-КИСС
CUR_TAS = get_param_handle("CUR_TAS")
START_CONTROL_FBW = get_param_handle("START_CONTROL_FBW")	--запуск процедуры "Контроль СДУ"
TVC_STATE_CONTROL_FBW = get_param_handle("TVC_STATE_CONTROL_FBW")	--включает/выключает отображение анимации органов управления в режиме КОНТРОЛЬ СДУ
FBW_FCSLEFTNOZZLE = get_param_handle("FBW_FCSLEFTNOZZLE")	--параметры для анимации индикации положения левого сопло в режиме МФД-КИСС - Контроль СДУ
FBW_FCSLEFTNOZZLE:set(0)
FBW_FCSRIGHTNOZZLE = get_param_handle("FBW_FCSRIGHTNOZZLE")	--параметры для анимации индикации положения левого сопло в режиме МФД-КИСС - Контроль СДУ
FBW_FCSRIGHTNOZZLE:set(0)
MFD_PANEL_M = get_param_handle("MFD_PANEL_M")		--отображение "ПАНЕЛИ М" на МФД в режиме МФД-КИСС

ROLL = get_param_handle("ROLL")  --for test - OVEL

ALTWARN = get_param_handle("ALTWARN")	
ALTWARNTXT = get_param_handle("ALTWARNTXT")	
ALTWARNTXT:set(0)	
ALTRDRWARN = get_param_handle("ALTRDRWARN")	
ALTRDRWARN:set(200)														   
ALTRDRWARN_RESET = get_param_handle("ALTRDRWARN_RESET")	
ALTRDRWARN_RESET:set(0)		

CWS_HIDE_HUD = get_param_handle("CWS_HIDE_HUD")		--включает(0)/выключает(1) отображение символов FC3 - на HUD
CWS_HIDE_HUD:set(1)
CWS_HIDE_HDD = get_param_handle("CWS_HIDE_HDD")		--включает(0)/выключает(1) отображение символов FC3 - на МФД-РДР и МФД-ПЦК
CWS_TAS = get_param_handle("CWS_TAS")

PARAM_ATMO_RO = get_param_handle("PARAM-ATMO-RO") 		--плотность атмосферы - OVEL
PARAM_ATMO_P = get_param_handle("PARAM-ATMO-P") 		--давление атмосферы - OVEL

QFE_mmGh = get_param_handle("QFE_mmGh")			--OVEL
QFE_mmGh1 = get_param_handle("QFE_mmGh1")			--OVEL
QFE_hPa = get_param_handle("QFE_hPa")			--OVEL

RDR_INDEX_Y = get_param_handle("RDR_INDEX_Y")		--переменная индекса вертикального сканирования радара в режиме ДБВ-ОЛС - OVEL
RDR_INDEX_X = get_param_handle("RDR_INDEX_X")		--переменная индекса горизонтального сканирования радара в режиме ДБВ-ОЛС - OVEL
RDR_INDEX_Y:set(0)		--OVEL
RDR_INDEX_X:set(0)		--OVEL
step_X_yes = 0			--OVEL
step_Y_yes = 0			--OVEL
MFD_AG_ZOOM = get_param_handle("MFD_AG_ZOOM")		--переменная стрелки масштабирования в МФД-ПЦК - OVEL
MFD_ZOOM = get_param_handle("MFD_ZOOM")		--проверка включения/выключения режима масштабирования в МФД-ПЦК - OVEL
MFD_ZOOM_VIS = get_param_handle("MFD_ZOOM_VIS")		--проверка условий для отображения шкалы масштабирования в МФД-ПЦК - OVEL
MFD_AG_HORIZONTAL = get_param_handle("MFD_AG_HORIZONTAL")  --индекс положения камеры в горизонтальной плоскости - OVEL
MFD_AG_VERTICAL = get_param_handle("MFD_AG_VERTICAL")  --индекс положения камеры в вертикальной плоскости - OVEL
MFD_TV_ON = get_param_handle("MFD_TV_ON")  --проверка включения/выключения ТВ режима
MFD_BASE_TARGET = get_param_handle("MFD_BASE_TARGET")  --база цели
MFD_BASE_TARGET:set(10)
DEST_TEXT = get_param_handle("DEST_TEXT")  --дальность до ППМ
DEST_TEXT_TIME = get_param_handle("DEST_TEXT_TIME")  --время до ППМ
DEST_GROUND_TARGET = get_param_handle("DEST_GROUND_TARGET")  --расстояние до наземной цели в режиме МФД-ТВ
DEST_GROUND_TARGET_ARROW = get_param_handle("DEST_GROUND_TARGET_ARROW")  --расстояние до наземной цели на шкале в режиме МФД-ТВ
MFD_MASD_RANGE_0_5 = get_param_handle("MFD_MASD_RANGE_0_5")  --отображение шкалы на МФД-ПЦК 0-5
MFD_MASD_RANGE_0_25 = get_param_handle("MFD_MASD_RANGE_0_25")  --отображение шкалы на МФД-ПЦК 0-25
MFD_MASD_RANGE_0_125 = get_param_handle("MFD_MASD_RANGE_0_125")  --отображение шкалы на МФД-ПЦК 0-125
CWS_TARGET_DISTANCE = get_param_handle("CWS_TARGET_DISTANCE")		--дальность (в метрах) от самолета до цели/обозначенного места поверхности в режиме захвата на МФД-ТВ - КС/АС
MODE_NIGHT_TV_TXT = get_param_handle("MODE_NIGHT_TV_TXT")		--текстовое сообщение "ИК" на МФД-ТВ когда ИК (ночное видение) - включено
MODE_LASER_TXT = get_param_handle("MODE_LASER_TXT")		--текстовое сообщение "ИД" на МФД-ТВ когда включен лазерный луч
MODE_ELINT_TXT = get_param_handle("MODE_ELINT_TXT")		--текстовое сообщение "ELINT" на МФД когда включен режим "ELINT"
MFD_MODE_AG = get_param_handle("MFD_MODE_AG")		--режим ЗЕМЛЯ
MAX_DISTANCE_WEAPON_VIS = get_param_handle("MAX_DISTANCE_WEAPON_VIS")		--включает/выключает отображения индекса максимальной дальности вооружения на шкале МФД-ПКЦ-ТВ
CWS_ANGLE_Y_TV = get_param_handle("CWS_ANGLE_Y_TV")		--параметр угла отклонения ТВ-камеры в режиме МФД-ТВ

--[[
CWS_TARGET_1_EMITION_TYPE = get_param_handle("CWS_TARGET_1_EMITION_TYPE")		--TEST
CWS_TARGET_EMITION_TYPE = get_param_handle("CWS_TARGET_EMITION_TYPE")		--TEST
CWS_TARGET_TRACK_TYPE = get_param_handle("CWS_TARGET_TRACK_TYPE")		--TEST
cws_target_1_track_type = get_param_handle("cws_target_1_track_type")		--TEST
CWS_TARGET_1 = get_param_handle("CWS_TARGET_1")		--TEST
CWS_TARGET_0 = get_param_handle("CWS_TARGET_0")		--TEST
PR = get_param_handle("PR")		--TEST
PR1 = get_param_handle("PR1")	--TEST
target_1 = get_param_handle("target_1")		--TEST
]]

--  РАСЧЕТ ДАВЛЕНИЯ QFE для МФД-ПИЛ - OVEL
--******************************************
--QFE_mmGh:set(get_param_handle("PARAM_QFE"):get() * 760 / 1013.25)		--считывание атмасферного давления QFE и перевод из "Па" в "мм.рт.ст." - OVEL
--QFE_hPa:set(get_param_handle("PARAM_QFE"):get())		--считывание атмасферного давления QFE в "гПа" - OVEL
--QFE_mmGh:set(get_param_handle("PARAM_ATMO_P"):get() * 760 / 101325)		--считывание атмасферного давления QFE и перевод из "Па" в "мм.рт.ст." - OVEL
--QFE_hPa:set(get_param_handle("PARAM_ATMO_P"):get() * 1013.25 / 101325)		--считывание атмасферного давления QFE из Па в "гПа" - OVEL

--********************************
MFDdev:listen_command(6666)
MFDdev:listen_command(6667)
MFDdev:listen_command(6600)

MFDdev:listen_command(device_weapons.TDCSlewRight)
MFDdev:listen_command(device_weapons.TDCSlewLeft)
MFDdev:listen_command(device_weapons.TDCSlewUp )
MFDdev:listen_command(device_weapons.TDCSlewDdown)
MFDdev:listen_command(device_weapons.TV_expend_in)		--OVEL
MFDdev:listen_command(device_weapons.TV_expend_out)		--OVEL

MFDdev:listen_command(88)		--PlaneRadarLeft - целеуказатель влево - OVEL
MFDdev:listen_command(89)		--PlaneRadarRight - Целеуказатель вправо - OVEL
MFDdev:listen_command(90)		--PlaneRadarRight - Целеуказатель вверх - OVEL
MFDdev:listen_command(91)		--PlaneRadarRight - Целеуказатель вниз - OVEL
MFDdev:listen_command(139)		--OVEL
MFDdev:listen_command(140)		--OVEL
MFDdev:listen_command(141)		--OVEL
MFDdev:listen_command(142)		--OVEL
MFDdev:listen_command(230)		--OVEL
MFDdev:listen_command(412)		--Увеличение БАЗЫ ЦЕЛИ
MFDdev:listen_command(413)		--Уменьшение БАЗЫ ЦЕЛИ
MFDdev:listen_command(263)		--Увеличение дальности сканирования - пошаговое (БАЗЫ ЦЕЛИ)
MFDdev:listen_command(262)		--Уменьшение дальности сканирования - пошаговое (БАЗЫ ЦЕЛИ)

MFDdev:listen_command(device_weapons.TVOnOff)		--OVEL
MFDdev:listen_command(device_weapons.RadarOnOff)	--OVEL
MFDdev:listen_command( device_ufcp.ufcp_modenave )
MFDdev:listen_command( device_ufcp.ufcp_modeaa )
MFDdev:listen_command( device_ufcp.ufcp_modeag )
MFDdev:listen_command( Keys.PlaneModeCannon ) -- by Jay; remove when redundant
MFDdev:listen_command( Keys.PlaneModeVS)
MFDdev:listen_command( Keys.PlaneModeBore)
-- MFDdev:listen_command( Keys.PlaneModeHelmet)
MFDdev:listen_command( 4023 ) --hmcs
MFDdev:listen_command( Keys.PlaneModeBVR)

MFDdev:listen_command(Keys.PlaneNightTVOnOff)		--команда включения/выключения режима ночного видения
MFDdev:listen_command(device_weapons.LaserOnOff)		--команда включения/выключения лазерного луча "ИД"

MFDdev:listen_command(105)		--Режим НАВ - OVEL
MFDdev:listen_command(106)		--Режим ДВБ - OVEL
MFDdev:listen_command(107)		--Режим БВБ - OVEL
MFDdev:listen_command(109)		--Режим ШЛЕМ - OVEL
MFDdev:listen_command(111)		--Режим ДБП - OVEL

MFDdev:listen_command(4075)		--Roll - OVEL
MFDdev:listen_command(device_fcs.roll)		--Roll - OVEL

--********************************
for mfd_id=1,mfd_nbr do
	for btn=1, 29 do
		MFDdev:listen_command(3000 + MFDOffsets[mfd_id] )
	end
end

function set_mfd_mode(vmfd_id, vSUB_PAGE_ID)
	MFDMode[vmfd_id].mode:set(vSUB_PAGE_ID)
end

local TSD_MAPSCALE = {}
 local MFDINITCOUNT = 0
 local HOTSTART = 0

local TVZoom       = get_param_handle("TVZoom")

contacts = {}
MaxThreats = 15
for ia = 1, MaxThreats do	
	local i = string.format("_%02d_",ia)
	contacts[ia] = 	{
					ELEVATION 	= get_param_handle("vRADAR_CONTACT"..i.."ELEVATION"),
					AZIMUTH 	= get_param_handle("vRADAR_CONTACT"..i.."AZIMUTH"),
					RANGE 		= get_param_handle("vRADAR_CONTACT"..i.."RANGE"),
					TIME 		= get_param_handle("vRADAR_CONTACT"..i.."TIME"),
					FRIENDLY 	= get_param_handle("vRADAR_CONTACT"..i.."FRIENDLY"),
					RCS 		= get_param_handle("vRADAR_CONTACT"..i.."RCS"),
					HEADING		= get_param_handle("vRADAR_CONTACT"..i.."HEADING"),
					MY			= get_param_handle("vRADAR_CONTACT"..i.."MY"),
					ID			= get_param_handle("vRADAR_CONTACT"..i.."ID"),
					VIS			= get_param_handle("vRADAR_CONTACT"..i.."VIS"),
				}
	contacts[ia].ID:set(ia)
	contacts[ia].ELEVATION:set(0)
	contacts[ia].AZIMUTH:set(0)
	contacts[ia].RANGE:set(0)
	contacts[ia].VIS:set(0)
	contacts[ia].MY:set(1)
	contacts[ia].TIME:set(0)
	contacts[ia].FRIENDLY:set(-1)
	contacts[ia].RCS:set(0)
	contacts[ia].HEADING:set(0)
end

-- ia = 1	 -- unknown white
-- contacts[ia].AZIMUTH:set(210)
-- contacts[ia].RANGE:set(25000)
-- contacts[ia].RCS:set(1)
-- contacts[ia].VIS:set(1)
-- contacts[ia].FRIENDLY:set(-1)
-- contacts[ia].HEADING:set(0)

-- ia = 2	 -- Red frindly 
-- contacts[ia].AZIMUTH:set(180)
-- contacts[ia].RANGE:set(20000)
-- contacts[ia].RCS:set(1)
-- contacts[ia].VIS:set(1)
-- contacts[ia].FRIENDLY:set(1)
-- contacts[ia].HEADING:set(30)
-- contacts[ia].MY:set(2)

-- ia = 3 -- Blue hostile
-- contacts[ia].AZIMUTH:set(180)
-- contacts[ia].RANGE:set(44000)
-- contacts[ia].RCS:set(2)
-- contacts[ia].VIS:set(1)
-- contacts[ia].FRIENDLY:set(0)
-- contacts[ia].HEADING:set(180)
 
function post_initialize()
	ALT_BARO:set(0)
	TVZoom:set(0.2173912823)
	CURCOLOR:set(1)
	--*******************
	get_param_handle("MFWS_WRNMSG_TXT"):set("")
	for mfd_id_i=1,7 do
		TSD_MAPSCALE[mfd_id_i] = get_param_handle("TSD_MAPSCALE-"..mfd_id_i)
		TSD_MAPSCALE[mfd_id_i]:set(3)
		get_param_handle("MAPSCALE-"..mfd_id_i):set(mapscales[3])
		get_param_handle("MAPSCALETXT-"..mfd_id_i):set(mapscales_txt[3])
		get_param_handle("MAPSCALE_RANGE-"..mfd_id_i):set(mapscales_txt[3] / 2)
		get_param_handle("MFD"..mfd_id_i.."SLEW"):set(0)
		get_param_handle("MFD"..mfd_id_i.."UD"):set(0)
		get_param_handle("MFD"..mfd_id_i.."LR"):set(0)
	end
	get_param_handle("MFDSLEW"):set(2)
	get_param_handle("MFD2SLEW"):set(1)
	
	local birth = LockOn_Options.init_conditions.birth_place
    if birth=="GROUND_HOT" or birth=="AIR_HOT" then		
		MFDMode[1].mode:set(SUB_PAGE_ID.VSD)
		MFDMode[2].mode:set(SUB_PAGE_ID.TSD)
		MFDMode[3].mode:set(SUB_PAGE_ID.MFWS)
		MFDMode[4].mode:set(SUB_PAGE_ID.TSD)
		MFDMode[5].mode:set(SUB_PAGE_ID.RWR)
		MFDMode[6].mode:set(SUB_PAGE_ID.MASD)
		MFDMode[7].mode:set(SUB_PAGE_ID.HUD)	
		for vmfd_id = 1,mfd_nbr do
			setPageSubMode(vmfd_id, SUB_PAGE_ID.ALN, 0)
			setPageSubMode(vmfd_id, SUB_PAGE_ID.VSP, 1)
		end
		if IS_SU34 then
			MFDMode[1].mode:set(SUB_PAGE_ID.SU34ADI)
			MFDMode[2].mode:set(SUB_PAGE_ID.SU34HSI)
			MFDMode[3].mode:set(SUB_PAGE_ID.SU34SYS)
			MFDMode[4].mode:set(SUB_PAGE_ID.SU34SMS)
			MFDMode[5].mode:set(-1)
		end
		HOTSTART = 1
		MFDINIT = 0
		RFPOWER_STATE:set(1)
	end
	--MFD Brightness
	local brt_def = 1
	MFDdev:performClickableAction(3024 + 213 + (31 * 0), brt_def, true)
	MFDdev:performClickableAction(3024 + 213 + (31 * 1), brt_def, true)
	MFDdev:performClickableAction(3024 + 213 + (31 * 2), brt_def, true)
	MFDdev:performClickableAction(3024 + 213 + (31 * 3), brt_def, true)
	MFDdev:performClickableAction(3024 + 213 + (31 * 4), brt_def, true)
	MFDdev:performClickableAction(3024 + 213 + (31 * 5), brt_def, true)
	MFDdev:performClickableAction(3024 + 213 + (31 * 6), brt_def, true)
	--********************
end

local btnPressed = 0
local MFDbtnNum = 24
local MFDbtnOffset = 213

local rdr_zoom = 4  	--режим масштаба МФД в режиме ДБВ - 10 (Соответствие:  режим "1" - масштаб "1", 2 - 2, 3 - 5, 4 - 10, 5 - 20, 6 - 50, 7 - 100)	- OVEL

local SU34_PAGES = {SUB_PAGE_ID.SU34ADI, SUB_PAGE_ID.SU34HSI, SUB_PAGE_ID.SU34MAP, SUB_PAGE_ID.SU34SYS, SUB_PAGE_ID.SU34SMS, SUB_PAGE_ID.SU34INF, SUB_PAGE_ID.SU34BLK2, SUB_PAGE_ID.SU34BLK5, SUB_PAGE_ID.SU34RDR, SUB_PAGE_ID.SU34TV, SUB_PAGE_ID.SU34BMB}
local SU34_BEZEL_KEY = get_param_handle("SU34_BEZEL_KEY")
local SU34_BEZEL_SEQ = get_param_handle("SU34_BEZEL_SEQ")

local function su34_bezel(command, value)
	local id, btn
	for i = 1, 5 do
		if command >= MFDOffsets[i] and command <= MFDOffsets[i] + MFDbtnNum then
			id, btn = i, command - MFDOffsets[i] + 1
		end
	end
	if id == nil or btn > 23 then return false end
	if value > 1 then id = math.floor(value + 0.5) end
	if MFDMode[id] == nil then return false end
	local cur = MFDMode[id].mode:get()
	local ours = false
	for _, pid in ipairs(SU34_PAGES) do
		if math.abs(cur - pid) < 0.1 then ours = true end
	end
	if not ours and btn > 6 then return false end
	if value > 0 then
		SU34_BEZEL_KEY:set(id * 100 + btn)
		SU34_BEZEL_SEQ:set(SU34_BEZEL_SEQ:get() + 1)
	end
	return true
end

function SetCommand(command, value)
	if IS_SU34 and su34_bezel(command, value) then return end
	CURRENTWEAPONTXT:set('')
  for mfd_id_i=1,7 do
	if command  >= MFDOffsets[mfd_id_i] and command   <= MFDOffsets[mfd_id_i] + MFDbtnNum then 
		mfd_id = mfd_id_i
		MFDbtnOffset = 213 + (31 * (mfd_id_i - 1))
	end
  end
  msgDebug("Cmd :"..tostring(command ).." value= "..tostring(value).." MFD1BTN1= "..tostring(device_MFD.BTN1))
  
  if mfd_id == 7 then
	mfd_7_btn = 1
  else
	mfd_7_btn = 0
  end
  
  if command == device_weapons.TDCSlewUp then
	-- msgDebug("TDCSlewUp :"..tostring(device_weapons.TDCSlewUp).." mfd_id="..tostring(mfd_id ))
	if value == -1 then
		get_param_handle("MFD".. get_param_handle("MFDSLEW"):get().."UD"):set(get_param_handle("MFD".. get_param_handle("MFDSLEW"):get().."UD"):get() + 0.01)
	elseif value == 1 then
		get_param_handle("MFD".. get_param_handle("MFDSLEW"):get().."UD"):set(get_param_handle("MFD".. get_param_handle("MFDSLEW"):get().."UD"):get() - 0.01)
	end
  elseif command == device_weapons.TDCSlewLeft then
	-- msgDebug("TDCSlewUp :"..tostring(device_weapons.TDCSlewUp).." mfd_id="..tostring(mfd_id ))
	if value == -1 then
		get_param_handle("MFD".. get_param_handle("MFDSLEW"):get().."LR"):set(get_param_handle("MFD".. get_param_handle("MFDSLEW"):get().."LR"):get() - 0.01)
	elseif value == 1 then
		get_param_handle("MFD".. get_param_handle("MFDSLEW"):get().."LR"):set(get_param_handle("MFD".. get_param_handle("MFDSLEW"):get().."LR"):get() + 0.01)
	end
  end
  
  if command == 6666 and TVZoom:get() > 0.01 then
      TVZoom:set(TVZoom:get() - 0.03)
  elseif command == 6667 and TVZoom :get() < 0.22 then
      TVZoom:set(TVZoom:get() + 0.03)
  end  

	if command >= 3214 and command <= 3276 and value > 1 then 
		mfd_id = value
		value = 1
	end

  --  УПРАВЛЕНИЕ ОТОБРАЖЕНИЕМ ШКАЛЫ ДАЛЬНОСТИ на МФД в режиме "ДБВ" - OVEL
  --************************************************************************

  if RDR_ZOOM:get() == 1 then rdr_zoom = 1
  elseif RDR_ZOOM:get() == 2 then rdr_zoom = 2
	  elseif RDR_ZOOM:get() == 3 then rdr_zoom = 3
		  elseif RDR_ZOOM:get() == 4 then rdr_zoom = 4
			  elseif RDR_ZOOM:get() == 5 then rdr_zoom = 5
				  elseif RDR_ZOOM:get() == 6 then rdr_zoom = 6
					  elseif RDR_ZOOM:get() == 7 then rdr_zoom = 7						  							  
  end   
  	
	if command == device_weapons.TV_expend_in then 
	  			rdr_zoom = rdr_zoom - 1				
		elseif command == device_weapons.TV_expend_out then
	  			rdr_zoom = rdr_zoom + 1								
	end	
	
	if rdr_zoom > 7 then rdr_zoom = 7 end
  	if rdr_zoom < 1 then rdr_zoom = 1 end

	RDR_ZOOM:set(rdr_zoom)  
		 	  		
	-- Включение/Выключение символов FC3 в зависимости от режимов
--*******************************************************************

  if command == 105 then 
	CWS_HIDE_HUD:set(1) 
	MFD_MODE_AG:set(0)		--отключает режим "ЗЕМЛЯ"
  end	 

  if command == 106 or command == 107 or command == 109 or command == 111 then	
	CWS_HIDE_HDD:set(0)		--включает сивмолы FC3 на МФД-ДВБ
	CWS_HIDE_HUD:set(0)		--включает символы FC3 на HUD 
	MFD_MODE_AG:set(0)		--отключает режим "ЗЕМЛЯ"
  end	 

  -- ПРОВЕРКА ВКЛЮЧЕНИЯ РЕЖИМА "ЗЕМЛЯ"
  --***********************************
  if command == 111 then 
	CWS_HIDE_HDD:set(1) 	--выключает отображения символов FC3 на МФД-ТВ
	get_param_handle("ESCORT_CONTROL"):set(0)	-- отключает режим "КС" на МФД-ТВ
	MFD_MODE_AG:set(1)		--включение режима "ЗЕМЛЯ"
	MFD_AG_HORIZONTAL:set(0) 	--возвращает индекс горизонтального перемещения камеры в центр в режиме МФД-ПЦК
	MFD_AG_VERTICAL:set(0)		--возвращает индекс вертикального перемещения камеры в центр в режиме МФД-ПЦК
	MFD_ZOOM:set(1)				--возвращает режим масштабирования в режиме МФД-ПЦК - OVEL 
	MFD_ZOOM_VIS:set(0)
	MFD_TV_ON:set(0)			--режим ТВ выключен
	MODE_NIGHT_TV_TXT:set(0)	--режим ИК выключен
	MODE_LASER_TV_TXT:set(0)	--режим ЛЦУ (ИД) выключен	
  end	 
  
--[[  T E S T I N G 
--*********************
  if command == device_fcs.roll then 
		if value > 0 then 			
			ROLL:set(1) 
  		else
			ROLL:set(0)			
		end
  end	 
  --device_fcs.roll:set(1)
  --dispatch_action(1, device_fcs.roll)
  --run_action(true, device_fcs.roll)
  ]]

--if command == 141 then CWS_HIDE_HUD:set(1) end
--if command == 142 then CWS_HIDE_HUD:set(0) end

--if command == 139 then CWS_HIDE_HDD:set(1) end     --отключение FC3 символы на МФД-ТВ
--if command == 140 then CWS_HIDE_HDD:set(0) end     --включение FC3 символы на МФД-ТВ

--if command == device_weapons.TV_expend_in then CWS_TAS:set(1) end
--if command == device_weapons.TV_expend_out then CWS_TAS:set(0) end
--if CWS_TARGET_EMITION_TYPE:get() == 40 then PR:set(40) end

--CWS_TARGET_EMITION_TYPE:set(get_cockpit_draw_argument_value(40))
--CWS_TARGET_1_EMITION_TYPE:set(get_cockpit_draw_argument_value(40))
--CWS_TARGET_1:set(get_cockpit_draw_argument_value(40))

--if CWS_TARGET_EMITION_TYPE:get() == 32 then PR:set(32) end
--if CWS_TARGET_1_EMITION_TYPE:get() == 1 then PR:set(40) end

--CWS_TARGET_1:set(get_cockpit_draw_argument_value())
--get_param_handle("CWS_TARGET_1")
--if CWS_TARGET_1:get() == 1 then PR:set(40) else PR:set(0) end
--if CWS_TARGET_0:get() == 1 then PR:set(80) else PR:set(0) end

--************************************

-- ПРОВЕРКА ВКЛЮЧЕНИЯ РЕЖИМА "ЗЕМЛЯ"
--***********************************

--[[
if command == device_ufcp.ufcp_modeag then 	
	MFD_AG_HORIZONTAL:set(0) 	--возвращает индекс горизонтального перемещения камеры в центр в режиме МФД-ПЦК
	MFD_AG_VERTICAL:set(0)		--возвращает индекс вертикального перемещения камеры в центр в режиме МФД-ПЦК
	MFD_ZOOM:set(1)				--возвращает режим масштабирования в режиме МФД-ПЦК - OVEL 
	MFD_ZOOM_VIS:set(0)
	MFD_TV_ON:set(0)			--режим ТВ выключен
	MODE_NIGHT_TV_TXT:set(0)	--режим ИК выключен
	MODE_LASER_TV_TXT:set(0)	--режим ЛЦУ (ИД) выключен	
end
]]

--ПРОВЕРКА ВКЛЮЧЕНИЯ РЕЖИМА "ТВ"
if command == device_weapons.TVOnOff and MFD_TV_ON:get() == 0 then 		
	MFD_TV_ON:set(1)			--режим ТВ включен
elseif command == device_weapons.TVOnOff and MFD_TV_ON:get() == 1 then 		
	MFD_TV_ON:set(0)			--режим ТВ выключен
end

--  Mode AG - ZOOM - проверка включения режима масштабирования в режиме МФД-ПКЦ - OVEL
--**************************************************************************************
if MFD_ZOOM:get() == 1 and command == device_weapons.TVOnOff then 
	MFD_ZOOM:set(MFD_ZOOM:get() + 1) 
	MFD_ZOOM_VIS:set(0)
elseif MFD_ZOOM:get() == 2 and command == device_weapons.TVOnOff then 
	MFD_ZOOM:set(MFD_ZOOM:get() - 1) 
	MFD_ZOOM_VIS:set(0)
end	

if MFD_ZOOM:get() == 2 and command == device_weapons.TV_expend_in then 
	MFD_ZOOM_VIS:set(1)		
elseif MFD_ZOOM:get() == 2 and command == device_weapons.TV_expend_out then
	MFD_ZOOM_VIS:set(0)		
end	

--  Mode AG - ZOOM - расчет масштабирование в режиме МФД-ПКЦ - OVEL
--**********************************************************************
if command == 141 and MFD_ZOOM_VIS:get() == 1 and MFD_AG_ZOOM:get() < 34 then 
	MFD_AG_ZOOM:set(MFD_AG_ZOOM:get() + 0.057)		
elseif command == 142 and MFD_ZOOM_VIS:get() == 1 and MFD_AG_ZOOM:get() > 0 then
	MFD_AG_ZOOM:set(MFD_AG_ZOOM:get() - 0.057)		
elseif MFD_AG_ZOOM:get() < 0 then 
	MFD_AG_ZOOM:set(0)
end	

--  Mode AG - HORIZONTAL - индекс перемещения камеры в горизонтальной плоскости МФД-ПКЦ - OVEL
--***********************************************************************************************
if command == 88 and MFD_AG_HORIZONTAL:get() > -8.5 then 
	MFD_AG_HORIZONTAL:set(MFD_AG_HORIZONTAL:get() - 0.025)		
elseif command == 88 then
	MFD_AG_HORIZONTAL:set(8.5)		
end

if command == 89 and MFD_AG_HORIZONTAL:get() < 8.5 then
	MFD_AG_HORIZONTAL:set(MFD_AG_HORIZONTAL:get() + 0.025)		
elseif command == 89 then
	MFD_AG_HORIZONTAL:set(-8.5)		
end	

--  Mode AG - VERTICAL - индекс перемещения камеры в вертикальной плоскости МФД-ПКЦ - OVEL
--***********************************************************************************************
if command == 90 and MFD_AG_VERTICAL:get() < 10.7 then 
	MFD_AG_VERTICAL:set(MFD_AG_VERTICAL:get() + 0.1)		
elseif command == 91 and MFD_AG_VERTICAL:get() > -14.7 then
	MFD_AG_VERTICAL:set(MFD_AG_VERTICAL:get() - 0.15)		
end	

--  Mode AG - БАЗА ЦЕЛИ - в режиме МФД-ПКЦ - OVEL
--***********************************************************************************************
if command == 413 and MFD_BASE_TARGET:get() < 60 then 
	MFD_BASE_TARGET:set(MFD_BASE_TARGET:get() + 0.5)
elseif command == 263 and MFD_BASE_TARGET:get() < 60 then 
	MFD_BASE_TARGET:set(MFD_BASE_TARGET:get() + 10)	
    if MFD_BASE_TARGET:get() > 60 then MFD_BASE_TARGET:set(60) end
elseif command == 412 and MFD_BASE_TARGET:get() > 5 then
	MFD_BASE_TARGET:set(MFD_BASE_TARGET:get() - 0.5)		
elseif command == 262 and MFD_BASE_TARGET:get() > 5 then
	MFD_BASE_TARGET:set(MFD_BASE_TARGET:get() - 10)
    if MFD_BASE_TARGET:get() < 5 then MFD_BASE_TARGET:set(5) end
end	

--  RDR index Y - индекс вертикального сканирования радара в режиме ДБВ-ОЛС - OVEL
--**********************************************************************************
if command == 141 and step_Y_yes == 0 and RDR_INDEX_Y:get() < 15 then 
	RDR_INDEX_Y:set(RDR_INDEX_Y:get() + 1)	
	step_Y_yes = 1
elseif command == 142 and step_Y_yes == 0 and RDR_INDEX_Y:get() > -15 then
	RDR_INDEX_Y:set(RDR_INDEX_Y:get() - 1)	
	step_Y_yes = 1
end	

if command == 230 then step_Y_yes = 0 end		 	  		

--  RDR index X - индекс горизонтального сканирования радара в режиме ДБВ-ОЛС - OVEL
--**********************************************************************************

if command == 139 and step_X_yes == 0 and RDR_INDEX_X:get() > -1 then 
	RDR_INDEX_X:set(RDR_INDEX_X:get() - 1)		
	step_X_yes = 1
elseif command == 140 and step_X_yes == 0 and RDR_INDEX_X:get() < 1 then
	RDR_INDEX_X:set(RDR_INDEX_X:get() + 1)		
	step_X_yes = 1
end	

if command == 230 then step_X_yes = 0 end		 	  		

--ПРОВЕРКА ВКЛ/ВЫКЛ режима "ТВ" - OVEL
--*************************************

if command == device_weapons.TVOnOff or command == device_weapons.RadarOnOff or command == 106 then
	RDR_INDEX_X:set(0) 
	RDR_INDEX_Y:set(0) 	
end	

--ОТОБРАЖЕНИЕ ИНДЕКСА "ИК" при включении режима "НОЧНОГО ВИДЕНИЯ"
--*****************************************************************
if MFD_TV_ON:get() == 1 and command == Keys.PlaneNightTVOnOff then		
	if MODE_NIGHT_TV_TXT:get() == 0 then
		MODE_NIGHT_TV_TXT:set(1)		--отображение текстового сообщения включения режима ночного видения "ИК"
	else
		MODE_NIGHT_TV_TXT:set(0)		--выключение отображения текстового сообщения включения режима ночного видения "ИК"
	end		
end

--ОТОБРАЖЕНИЕ ИНДЕКСА "ЛЦУ" при включении ЛАЗЕРНОГО ЛУЧА
--*******************************************************
if  MFD_TV_ON:get() == 1 and command == device_weapons.LaserOnOff then		
	if MODE_LASER_TXT:get() == 0 then
		MODE_LASER_TXT:set(1)		--отображение текстового сообщения включения лазерного луча "ИД"
	else
		MODE_LASER_TXT:set(0)		--выключение отображения текстового сообщения включения лазерного луча "ИД"
	end		
end

--ОТОБРАЖЕНИЕ ИНДЕКСА "ELINT" при включении радара электронного противодействия
--********************************************************************************
if MFD_MODE_AG:get() == 1 and command == device_weapons.RadarOnOff then
	if MODE_ELINT_TXT:get() == 0 then
		MODE_ELINT_TXT:set(1)		--отображение текстового сообщения включения радара "ELINT"
	else
		MODE_ELINT_TXT:set(0)		--выключение отображения текстового сообщения включения радара "ELINT"
	end		
end

--***************************

   --- MFDs Buttons
   if RFPOWER_STATE:get() > 0 and value == 1 then 
		-- msgDebug("MFD cmd :"..tostring(command- MFDbtnOffset).." MFD1SCREEN= "..tostring(MFD1SCREEN:get() ))

	   if command - MFDbtnOffset  == 3001 then 
		  	if mfd_id == 3 then MFD1SCREEN:set(0) end
			MFDMode[mfd_id].mode:set(SUB_PAGE_ID.VSD)
		  	if mfd_id == 3 then MFD1SCREEN:set(0) end
		elseif command - MFDbtnOffset == 3002 then 
			if mfd_id == 3 then MFD1SCREEN:set(0) end
			MFDMode[mfd_id].mode:set(SUB_PAGE_ID.TSD)
			if mfd_id == 3 then MFD1SCREEN:set(0) end
		elseif command - MFDbtnOffset == 3003 then 
			if mfd_id == 3 then MFD1SCREEN:set(0) end
			MFDMode[mfd_id].mode:set(SUB_PAGE_ID.RWR)			
			if mfd_id == 3 then MFD1SCREEN:set(0) end	
		elseif command - MFDbtnOffset == 3004 then 
			if mfd_id == 3 then MFD1SCREEN:set(0) end
			MFDMode[mfd_id].mode:set(SUB_PAGE_ID.MFWS)
			if mfd_id == 3 then MFD1SCREEN:set(0) end
		elseif command - MFDbtnOffset == 3005 then 
			MFDMode[mfd_id].mode:set(SUB_PAGE_ID.MASD)	
			if mfd_id == 3 and getPageSubMode(mfd_id,SUB_PAGE_ID.DTLK) == 1 then MFD1SCREEN:set(1) end
		elseif command - MFDbtnOffset == 3026 then 
			if mfd_id == 3 then MFD1SCREEN:set(0) end
			MFDMode[mfd_id].mode:set(SUB_PAGE_ID.HUD)	
			
		elseif command - MFDbtnOffset == 3006 then 
			if MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MASD then
				if mfd_id == 3 then MFD1SCREEN:set(0) end
				toggleSubModes(mfd_id, SUB_PAGE_ID.MASD, SUB_PAGE_ID.SMS)
				if mfd_id == 3 then MFD1SCREEN:set(0) end
			end				
		elseif command - MFDbtnOffset == 3007 then 
			if MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.TSD then 
				toggleSubMode(mfd_id, SUB_PAGE_ID.BOR)
			end
		elseif command - MFDbtnOffset == 3008 then 
			if MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MASD then
				if mfd_id == 3 then MFD1SCREEN:set(1) end
				toggleSubModes(mfd_id, SUB_PAGE_ID.MASD, SUB_PAGE_ID.DTLK)
				dispatch_action(nil, Keys.PlaneModeBVR)
				show_FC3_UHD(true)
			--elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MFWS then 			--OVEL
				--toggleSubModes(mfd_id, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.TECH)		--OVEL			
			end	
		elseif command - MFDbtnOffset == 3009 then 
			if getPageSubMode(mfd_id, SUB_PAGE_ID.ALN) == 1 then
				msgDebug("Normal Alignement")
				local PS5 = GetDevice(devices.PS5)
				PS5:SetCommand(5556, 1)	
			elseif getPageSubMode(mfd_id, SUB_PAGE_ID.VSP) == 1 then 
				if MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.TSD then
					toggleSubModes(mfd_id, SUB_PAGE_ID.TSD, SUB_PAGE_ID.TD )
				elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MFWS and getPageSubMode(mfd_id, SUB_PAGE_ID.SYS_P2) == 1 then 
					toggleSubModes(mfd_id, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.SYS) 
				elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MFWS and getPageSubMode(mfd_id, SUB_PAGE_ID.AC_P2) == 1 then 
					toggleSubModes(mfd_id, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.AC) 
				elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MASD then
					if mfd_id == 3 then	MFD1SCREEN:set(1) end
					toggleSubModes(mfd_id, SUB_PAGE_ID.MASD, SUB_PAGE_ID.AG)
					get_param_handle("A2GRADAR"):set(0)
					get_param_handle("SU30MFD3S".. SUB_PAGE_ID.RDRAA):set(1)
					get_param_handle("SU30MFD3S".. SUB_PAGE_ID.RDRAS):set(0)
					show_FC3_UHD(true)
				end	
			end	
		elseif command - MFDbtnOffset == 3010 then 
			MFD1SCREEN:set(0) 
			if getPageSubMode(mfd_id, SUB_PAGE_ID.ALN) == 1 then
				msgDebug("Accelarate Alignement") 
				local PS5 = GetDevice(devices.PS5)
				PS5:SetCommand(5555, 1)				
			elseif getPageSubMode(mfd_id, SUB_PAGE_ID.VSP) == 1 then
				if MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.VSD then
					toggleSubMode(mfd_id, SUB_PAGE_ID.FPA)			
				elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MASD then
					msgDebug("AA="..SUB_PAGE_ID.AA) 
					if mfd_id == 3 then
						MFD1SCREEN:set(0)
					end
					toggleSubModes(mfd_id, SUB_PAGE_ID.MASD, SUB_PAGE_ID.AA)
				elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.RWR then
					toggleSubMode(mfd_id, SUB_PAGE_ID.P1)
				elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MFWS and getPageSubMode(mfd_id, SUB_PAGE_ID.SYS) == 1 then 
					toggleSubModes(mfd_id, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.SYS_P2)	
				elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MFWS and getPageSubMode(mfd_id, SUB_PAGE_ID.AC) == 1 then 
					toggleSubModes(mfd_id, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.AC_P2)
				end	
			end	
		elseif command - MFDbtnOffset == 3011 then 
			if MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.VSD then 
				if getPageSubMode(mfd_id, SUB_PAGE_ID.FPA)  == 0 then
					ALTWARN:set(ALTWARN:get() + 50)
				else
					ALTRDRWARN:set(ALTRDRWARN:get() + 50)
				end
				if  ALTWARN:get() > 10000 then
					ALTWARN:set(50)
				end					
				if  ALTRDRWARN:get() > 1000 then
					ALTRDRWARN:set(50)
				end				
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MFWS then 
				toggleSubModes(mfd_id, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.SYS )
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MASD and getPageSubMode(mfd_id, SUB_PAGE_ID.DTLK) == 1 then 
					setPageSubMode(mfd_id, SUB_PAGE_ID.RDRAA, 1 )
					setPageSubMode(mfd_id, SUB_PAGE_ID.RDRAS, 0 )
					get_param_handle("A2GRADAR"):set(0)
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MASD and getPageSubMode(mfd_id, SUB_PAGE_ID.FLIR) == 0 then 
				if getPageSubMode(mfd_id, SUB_PAGE_ID.AG) == 1 then 
					toggleSubMode(mfd_id, SUB_PAGE_ID.TV )
					setPageSubMode(mfd_id, SUB_PAGE_ID.FLIR, 0 )
					MASDEXPMODE:set(0)
					setPageSubMode(mfd_id, SUB_PAGE_ID.EXP, MASDEXPMODE:get() )
					if mfd_id == 3 then
						if SUB_PAGE_ID.FLIR == 1 then
							-- dispatch_action(nil, Keys.PlaneNightTVOnOff)
							GetDevice(devices.WEAPON_SYSTEM):SetCommand(device_weapons.FLIROnOff)
						end
						MFD1SCREEN:set(1)
						GetDevice(devices.WEAPON_SYSTEM):SetCommand(device_weapons.TVOnOff)
						--dispatch_action(nil, Keys.PlaneEOSOnOff)
					end
				end
			end	
		elseif command - MFDbtnOffset == 3012 then 
			if MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.VSD then 
				if getPageSubMode(mfd_id, SUB_PAGE_ID.FPA)  == 0 then
					ALTWARN:set(ALTWARN:get() - 50)		
				else
					ALTRDRWARN:set(ALTRDRWARN:get() - 50)		
				end
				if  ALTWARN:get() < 0 then
					ALTWARN:set(9050)
				end				
				if  ALTRDRWARN:get() < 0 then
					ALTRDRWARN:set(950)
				end
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.RWR then
				toggleSubMode(mfd_id, SUB_PAGE_ID.EWR)						
				RWREWR:set(getPageSubMode(mfd_id, SUB_PAGE_ID.EWR))
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MASD and getPageSubMode(mfd_id, SUB_PAGE_ID.DTLK) == 1 then 
					setPageSubMode(mfd_id, SUB_PAGE_ID.RDRAA, 0 )
					setPageSubMode(mfd_id, SUB_PAGE_ID.RDRAS, 1 )
					get_param_handle("A2GRADAR"):set(1)
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MASD and FLIRATTACHED:get() == 1 and getPageSubMode(mfd_id, SUB_PAGE_ID.AG) == 1 then 
				if getPageSubMode(mfd_id, SUB_PAGE_ID.AG) == 1 then 
					toggleSubMode(mfd_id, SUB_PAGE_ID.FLIR )
					setPageSubMode(mfd_id, SUB_PAGE_ID.TV, 0 )
					MASDEXPMODE:set(0)
					setPageSubMode(mfd_id, SUB_PAGE_ID.EXP, MASDEXPMODE:get() )
					if mfd_id == 3 then
						-- dispatch_action(nil, Keys.PlaneNightTVOnOff)
						GetDevice(devices.WEAPON_SYSTEM):SetCommand(device_weapons.FLIROnOff)
						MFD1SCREEN:set(1)
					end
				end
				
			end	
		elseif command - MFDbtnOffset == 3013 then 
			if MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MFWS then 
				toggleSubModes(mfd_id, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.ENG )
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.RWR then
				toggleSubMode(mfd_id, SUB_PAGE_ID.SAM)						
				RWRSAM:set(getPageSubMode(mfd_id, SUB_PAGE_ID.SAM))
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MASD and ELINTATTACHED:get() == 1 then
				toggleSubMode(mfd_id, SUB_PAGE_ID.ELINT )
				dispatch_action(nil, Keys.PlaneRadarOnOff)
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.TSD then
				-- if getPageSubMode(mfd_id, SUB_PAGE_ID.CS) == 0 then 
					-- toggleSubModes(mfd_id, SUB_PAGE_ID.TSD, SUB_PAGE_ID.CS, true)
				-- end
				toggleSubMode(mfd_id, SUB_PAGE_ID.CS, SUB_PAGE_ID.TSD, getPageSubMode(mfd_id, SUB_PAGE_ID.CS))						
				-- RWRSAM:set(getPageSubMode(mfd_id, SUB_PAGE_ID.CA))				
			end				
		elseif command - MFDbtnOffset == 3014 then 
			if MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.TSD then 
				-- local TSD_MAPSCALE  	  = get_param_handle("TSD_MAPSCALE-"..mfd_id)
				if TSD_MAPSCALE[mfd_id]:get() < #mapscales then
					TSD_MAPSCALE[mfd_id]:set(TSD_MAPSCALE[mfd_id]:get() + 1)
				end
				
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MFWS then 
				toggleSubModes(mfd_id, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.FUE )
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MASD then
				if getPageSubMode(mfd_id, SUB_PAGE_ID.AA) == 1 then 
					GetDevice(devices.RADAR):SetCommand(Keys.PlaneZoomOut)				
				end										
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.RWR then
				toggleSubMode(mfd_id, SUB_PAGE_ID.SEA)
				RWRSEA:set(getPageSubMode(mfd_id, SUB_PAGE_ID.SEA))
			end			
			
		elseif command - MFDbtnOffset == 3015 then 
			if MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.TSD then 
				-- local TSD_MAPSCALE  	  = get_param_handle("TSD_MAPSCALE-"..mfd_id)
				if TSD_MAPSCALE[mfd_id]:get() > 1 then
					TSD_MAPSCALE[mfd_id]:set(TSD_MAPSCALE[mfd_id]:get() - 1)
				end
				
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MFWS then
				toggleSubModes(mfd_id, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.LG )
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MASD then
				if getPageSubMode(mfd_id, SUB_PAGE_ID.AA) == 1 then 
					GetDevice(devices.RADAR):SetCommand(Keys.PlaneZoomIn)
				end				
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.RWR then
				toggleSubMode(mfd_id, SUB_PAGE_ID.AIR)
				RWRAIR:set(getPageSubMode(mfd_id, SUB_PAGE_ID.AIR))
			end				
		elseif command - MFDbtnOffset == 3016 then 
			if MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.VSD then
				toggleSubMode(mfd_id, SUB_PAGE_ID.ISA)
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MFWS then
				toggleSubModes(mfd_id, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.HYD )
				-- toggleSubModes(mfd_id, SUB_PAGE_ID.HYD )
			end					
		elseif command - MFDbtnOffset == 3017 then 
			
			if MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.TSD then 
				toggleSubMode(mfd_id, SUB_PAGE_ID.TCT)
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MFWS then
				toggleSubModes(mfd_id, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.FPS )				

			end
		elseif command - MFDbtnOffset == 3018 then 
			 -- dispatch_action(0, 6673, true)
			if MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.TSD then 
				toggleSubMode(mfd_id, SUB_PAGE_ID.FPL)
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MFWS then
				toggleSubModes(mfd_id, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.AC)				
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MASD then
				if CURCOLOR:get() == 3 then
					CURCOLOR:set(0)
				else
					CURCOLOR:set(CURCOLOR:get() + 1)
				end		
				dispatch_action(0, 6672)
				-- setPageSubMode(mfd_id, SUB_PAGE_ID.COLOR, CURCOLOR:get() )				
			end
				
		elseif command - MFDbtnOffset == 3019 then 
			if MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MASD and getPageSubMode(mfd_id, SUB_PAGE_ID.AG) == 1 then 
				if MASDLSRMODE:get() == 0 then
					MASDLSRMODE:set(1)
					dispatch_action(nil, Keys.PlaneLaserRangerOnOff)
				else
					MASDLSRMODE:set(0)
					dispatch_action(nil, Keys.PlaneLaserRangerOnOff)
				end			
				setPageSubMode(mfd_id, SUB_PAGE_ID.LASER, MASDLSRMODE:get() )
				
			elseif MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MFWS then
				toggleSubModes(mfd_id, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.RFL )				
			end
							
		elseif command - MFDbtnOffset == 3020 then 
			if MFDMode[mfd_id].mode:get() == SUB_PAGE_ID.MASD and getPageSubMode(mfd_id, SUB_PAGE_ID.AG) == 1 then 
				if MASDEXPMODE:get() == 0 then
					MASDEXPMODE:set(1)
					dispatch_action(nil, Keys.PlaneZoomIn)
				else
					MASDEXPMODE:set(0)
					dispatch_action(nil, Keys.PlaneZoomOut)
				end			
				setPageSubMode(mfd_id, SUB_PAGE_ID.EXP, MASDEXPMODE:get() )
			end	
 	   end
   end
   
    -- if command - MFDbtnOffset == 3023 then 
		-- MFDMode[mfd_id].brightness:set(value * RFPOWER_STATE:get())
		-- MFDMode[mfd_id].brightness:set(value)
    -- end
	
end

--local updateFrequency = 2       -- Desired time interval between dofile() calls in seconds
--local lastUpdateTime = os.clock()

local MFWS_WRNMSG = get_param_handle("MFWS_WRNMSG")
o2timer = 0

function update()
	if MFWS_WRNMSG:get() ~= nil then
		get_param_handle("MFWS_WRNMSG_TXT"):set(getLocale(MFWS_WRNMSG:get()))
	end
	
	if CBTMODE:get() == 1 then
		EN1_CBTMODE_TXT:set(getLocale("CBT"))
		EN2_CBTMODE_TXT:set(getLocale("CBT"))
	else
		EN1_CBTMODE_TXT:set(getLocale("TRN"))
		EN2_CBTMODE_TXT:set(getLocale("TRN"))
	end

	if RFPOWER_STATE:get() == 1 and MFDINIT == 0 then
		if HOTSTART == 1 then MFDINITCOUNT = 119 end
		MFDINITCOUNT = MFDINITCOUNT + 1
		if MFDINITCOUNT == 120 then
			if IS_SU34 then
				MFDMode[1].mode:set(SUB_PAGE_ID.SU34ADI)
				MFDMode[2].mode:set(SUB_PAGE_ID.SU34HSI)
				MFDMode[3].mode:set(SUB_PAGE_ID.SU34SYS)
				MFDMode[4].mode:set(SUB_PAGE_ID.SU34SMS)
				MFDMode[5].mode:set(-1)
			else
			MFDMode[1].mode:set(SUB_PAGE_ID.VSD)
			MFDMode[2].mode:set(SUB_PAGE_ID.TSD)
			MFDMode[3].mode:set(SUB_PAGE_ID.MFWS)
			MFDMode[4].mode:set(SUB_PAGE_ID.TSD)
			MFDMode[5].mode:set(SUB_PAGE_ID.RWR)
			MFDMode[6].mode:set(SUB_PAGE_ID.MASD)
			MFDMode[7].mode:set(SUB_PAGE_ID.HUD)
			end
			MFDINITCOUNT = 0		
			MFDINIT = 1		
		end
	elseif RFPOWER_STATE:get() == 0 and MFDINIT == 1 then
		for vmfd_id = 1,mfd_nbr do
			MFDMode[vmfd_id].mode:set(SUB_PAGE_ID.OFF)
		end
		MFDINIT = 0
	end

	--[[
	-- Terrain Mapping Radar
	local currentTime = os.clock()
    local elapsed = currentTime - lastUpdateTime
    
    -- Check if the desired interval is reached
    if elapsed >= updateFrequency then
        -- Update lastUpdateTime
        lastUpdateTime = currentTime
        
        -- Execute the dofile() function here
        dofile(LockOn_Options.script_path.."MFD/device/terrainRadar.lua")
    end
	--]]

	get_param_handle("PVIS2"):set(get_cockpit_draw_argument_value(24))
	get_param_handle("RADAR_TDC_RANGE1"):set(50000)
	for mfd_id_i=1,mfd_nbr do
		-- local TSD_MAPSCALE = get_param_handle("TSD_MAPSCALE-"..mfd_id_i)
		--****************
		get_param_handle("MAPSCALE-"..mfd_id_i):set(mapscales[TSD_MAPSCALE[mfd_id_i]:get()]  )
		get_param_handle("MAPSCALETXT-"..mfd_id_i):set(mapscales_txt[TSD_MAPSCALE[mfd_id_i]:get()])
		get_param_handle("MAPSCALE_RANGE-"..mfd_id_i):set(mapscales_txt[TSD_MAPSCALE[mfd_id_i]:get()] / 2)
		--****************
		local value
		if IS_SU34 then
			value = RFPOWER_STATE:get()
		else
			local brtarg = MFDOffsets[mfd_id_i] + 23
			value = get_cockpit_draw_argument_value(brtarg) * RFPOWER_STATE:get()
		end
		MFDMode[mfd_id_i].brightness:set(value)
	end
	if IS_SU34 then
		get_param_handle("ADI_ROT"):set(sensor_data.getRoll())
		get_param_handle("ADI_PITCH"):set(-math.deg(sensor_data.getPitch()) / 10)
	end
	--***************************
	--MFD_GPATH_V:set(get_cockpit_draw_argument_value(33) * RFPOWER_STATE:get())
	--MFD_GPATH_H:set(get_cockpit_draw_argument_value(34) * RFPOWER_STATE:get())
	MFD_GPATH_V:set(get_cockpit_draw_argument_value(28) * RFPOWER_STATE:get())		--OVEL
	MFD_GPATH_H:set(get_cockpit_draw_argument_value(27) * RFPOWER_STATE:get())		--OVEL
		--***************************
	NoseLandingGear:set(get_aircraft_draw_argument_value(0))
	LeftMainLandingGear:set(get_aircraft_draw_argument_value(3))
	RightMainLandingGear:set(get_aircraft_draw_argument_value(5))
	-- ***************************   
	AIR_BRAK:set(sensor_data.getSpeedBrakePos())
	ALT_RDR:set(sensor_data.getRadarAltitude())
	--ALT_THOUSANDS_BARO:set(convertToThousands(ALT_BARO:get()))		--OVEL	
	CWS_ANGLE_Y_TV:set(convertToAngle( (ALT_RDR:get() / (DEST_GROUND_TARGET:get() * 1000)) + (get_param_handle("HUD_PITCH"):get()) ))		--расчет угла отклонения камеры МФД-ТВ по оси Y - OVEL

	--****************************
	
	-- ОПРЕЛЕНИЕ ТЕКУЩЕГО РЕЖИМА НАВ: МРШ-ВЗВ-ПОС - ДЛЯ ПЕРЕКЛЮЧЕНИЯ РЕЖИМА УСТАНОВКИ АТМАСФЕРНОГО ДАВЛЕНИЯ (НАВ-МРШ: установка давления не возможна - 760.0 (постоянно); НАВ: ВЗВ, ПОС - установка давления доступна
	--*****************************************************************************************************************************************************************************************************************
	if get_param_handle("NAVMODE"):get() == 1 then 
		get_param_handle("PARAM_QFE_MODE"):set(2)
		QFE_mmGh:set(760.0)		--перевод атмасферного давления из гектопаскалей в мм. рт. ст.
		QFE_mmGh1:set(0)		--установка постоянно давления QFE (для цифры после точки для альтиметра на панели)
	else
		get_param_handle("PARAM_QFE_MODE"):set(1)
		QFE_mmGh:set(get_param_handle("PARAM_QFE"):get() * 760 / 1013.25)		--перевод атмасферного давления из гектопаскалей в мм. рт. ст.
		QFE_mmGh1:set(760 - (get_param_handle("PARAM_QFE"):get() * 760 / 1013.25))		--перевод атмасферного давления из гектопаскалей в мм. рт. ст. (для цифры после точки для альтиметра на панели)
	end	
	
	-- ***************************   
	
	if sensor_data.getSpeedBrakePos() >= 0.98 then
		AIR_BRAK:set(1)
	else
		AIR_BRAK:set(0)
	end	

	--*******************************

	--  Mode AG - Время до наземной цели из расчета истиной скорости и дальности - OVEL
	--***********************************************************************************

	--DEST_TEXT_TIME:set((DEST_TEXT:get() / CUR_TAS:get()) * 3600)		--расчет времени до ППМ из расчета истинной скорости и дальности до ППМ - OVEL
	DEST_TEXT_TIME:set((CWS_TARGET_DISTANCE:get() / 1000 / CUR_TAS:get()) * 3600)		--расчет времени до цели из расчета истинной скорости и дальности до цели - OVEL
	
	DEST_GROUND_TARGET:set(CWS_TARGET_DISTANCE:get() / 1000)

	if CUR_TAS:get() < 100 then DEST_TEXT_TIME:set(0) end

	-- Механизм отображения шкал дальности в режиме МФД-ТВ
	--*****************************************************

	--DEST_GROUND_TARGET:set(DEST_TEXT:get())
	DEST_GROUND_TARGET_ARROW:set(CWS_TARGET_DISTANCE:get()/1000)
	
	if CWS_TARGET_DISTANCE:get() > 125000 then DEST_GROUND_TARGET_ARROW:set(125) end

	--МЕХАНИЗМ ОТОБРАЖЕНИЯ ШКАЛ на МФД-ПКЦ-ТВ
	if DEST_GROUND_TARGET_ARROW:get() <= 5 then 
		MFD_MASD_RANGE_0_25:set(0)
		MFD_MASD_RANGE_0_125:set(0)
		MFD_MASD_RANGE_0_5:set(1) 
	elseif DEST_GROUND_TARGET_ARROW:get() > 5 and DEST_GROUND_TARGET_ARROW:get() < 25 then 
		MFD_MASD_RANGE_0_5:set(0) 
		MFD_MASD_RANGE_0_125:set(0)
		MFD_MASD_RANGE_0_25:set(1)
	elseif DEST_GROUND_TARGET_ARROW:get() > 25 then 
		MFD_MASD_RANGE_0_5:set(0) 
		MFD_MASD_RANGE_0_25:set(0) 
		MFD_MASD_RANGE_0_125:set(1)
	end

	--[[
	--МЕХАНИЗМ ОТОБРАЖЕНИЯ индекса максимальной дальности вооружения на МФД-ПКЦ-ТВ
	if MFD_MASD_RANGE_0_5:get() == 1 and get_param_handle("MAX_DISTANCE_WEAPON"):get() > 5 then	
		MAX_DISTANCE_WEAPON_VIS:set(0)
	elseif MFD_MASD_RANGE_0_25:get() == 1 and get_param_handle("MAX_DISTANCE_WEAPON"):get() > 25 then	
		MAX_DISTANCE_WEAPON_VIS:set(0)
	else
		MAX_DISTANCE_WEAPON_VIS:set(1)
	end
	]]
	
	--OVEL
	if ALT_RDR:get() <= ALTWARN:get() then 
		AltWarnIndicator:set(1) 
	else 
		AltWarnIndicator:set(0) 
	end 

	if ALTWARN:get() == 100 then 
		AltWarn100:set(1) 
	else 
		AltWarn100:set(0) 
	end 

	if ALTWARN:get() == 200 then 
		AltWarn200:set(1) 
	else 
		AltWarn200:set(0) 
	end 

	if ALTWARN:get() == 300 then 
		AltWarn300:set(1) 
	else 
		AltWarn300:set(0) 
	end 

	if ALTWARN:get() == 400 then 
		AltWarn400:set(1) 
	else 
		AltWarn400:set(0) 
	end 

	if ALTWARN:get() == 500 then 
		AltWarn500:set(1) 
	else 
		AltWarn500:set(0) 
	end 

	if ALT_RDR:get() >= 1000 then 
		ControlAltRDR_1000:set(1) 
	else 
		ControlAltRDR_1000:set(0) 
	end 

	if ALT_RDR:get() <= 500 then 
		ControlAltRDR_0_500:set(1) 
	else 
		ControlAltRDR_0_500:set(0) 
	end 

	if ALT_RDR:get() > 500 and ALT_RDR:get() < 1000 then 
		ControlAltRDR_500_1000:set(1) 
	else 
		ControlAltRDR_500_1000:set(0) 
	end 
	
	-- ИНДИКАТОР ДЫХАНИЯ
	--********************	
	if get_param_handle("NOWTIMES"):get(seconds) % 2 == 0 then 
		if get_param_handle("POWER_SUPPLY_STATE"):get() == 1 then
			Inhule_Indicator:set(1) 
		end
	else 
		Inhule_Indicator:set(0)
	end 

	--  Control FBW (Контроль СДУ - OVEL)
	--*************************************

	if TVC_STATE:get() == 1 and ALT_RDR:get() < 3 and CUR_TAS:get() < 3 and get_param_handle("FBW_READY"):get() == 1 then START_CONTROL_FBW:set(1) end
	--if TVC_STATE:get() == 1 and ALT_RDR:get() < 3 and CUR_TAS:get() < 3 then START_CONTROL_FBW:set(1) end

	if START_CONTROL_FBW:get() == 1 and control_FBW_times < 130 then 		
			blink_arg(TAKEOFF_PROHIBITED_TXT, 0.5, 1)			--сообщение на МФД-ПИЛ - ВЗЛЕТ ЗАПРЕЩЕН
			CONTROL_FBW_TXT:set(1)		--сообщение на МФД-КИСС - КОНТРОЛЬ СДУ		
			TVC_STATE_CONTROL_FBW:set(1)	--включает отображение анимации органов управления в режиме КОНТРОЛЬ СДУ
			control_FBW_times = control_FBW_times + 0.1
	else
			CONTROL_FBW_TXT:set(0)		--гаснет сообщение на МФД-КИСС - КОНТРОЛЬ СДУ
			TVC_STATE_CONTROL_FBW:set(0)	--выключает отображение анимации органов управления в режиме КОНТРОЛЬ СДУ
			TAKEOFF_PROHIBITED_TXT:set(0)		--гаснет сообщение на МФД-ПИЛ - ВЗЛЕТ ЗАПРЕЩЕН
	end	

	-- Анимация сопло на МФД-КИСС в режиме "КОНТРОЛЬ СДУ"
	--****************************************************
	
		if TVC_STATE_CONTROL_FBW:get() == 1 then			
			if control_FBW_times < 10 then
				FBW_FCSLEFTNOZZLE:set(FBW_FCSLEFTNOZZLE:get() + 0.01)
				FBW_FCSRIGHTNOZZLE:set(FBW_FCSRIGHTNOZZLE:get() + 0.01)	
			elseif control_FBW_times > 10 and control_FBW_times < 30 then								
				FBW_FCSLEFTNOZZLE:set(FBW_FCSLEFTNOZZLE:get() - 0.01)
				FBW_FCSRIGHTNOZZLE:set(FBW_FCSRIGHTNOZZLE:get() - 0.01)		
			elseif control_FBW_times > 30 and control_FBW_times < 40 then								
				FBW_FCSLEFTNOZZLE:set(FBW_FCSLEFTNOZZLE:get() + 0.01)
				FBW_FCSRIGHTNOZZLE:set(FBW_FCSRIGHTNOZZLE:get() + 0.01)		
			elseif control_FBW_times > 40 and control_FBW_times < 50 then								
				FBW_FCSLEFTNOZZLE:set(FBW_FCSLEFTNOZZLE:get() + 0.01)
			elseif control_FBW_times > 50 and control_FBW_times < 60 then								
				FBW_FCSLEFTNOZZLE:set(FBW_FCSLEFTNOZZLE:get() - 0.01)
			elseif control_FBW_times > 60 and control_FBW_times < 70 then								
				FBW_FCSRIGHTNOZZLE:set(FBW_FCSRIGHTNOZZLE:get() + 0.01)
			elseif control_FBW_times > 70 and control_FBW_times < 80 then								
				FBW_FCSRIGHTNOZZLE:set(FBW_FCSRIGHTNOZZLE:get() - 0.01)
			elseif control_FBW_times > 80 and control_FBW_times < 90 then								
				FBW_FCSLEFTNOZZLE:set(FBW_FCSLEFTNOZZLE:get() - 0.01)
				FBW_FCSRIGHTNOZZLE:set(FBW_FCSRIGHTNOZZLE:get() + 0.01)		
			elseif control_FBW_times > 90 and control_FBW_times < 100 then								
				FBW_FCSLEFTNOZZLE:set(FBW_FCSLEFTNOZZLE:get() + 0.01)
				FBW_FCSRIGHTNOZZLE:set(FBW_FCSRIGHTNOZZLE:get() - 0.01)				
			elseif control_FBW_times > 100 and control_FBW_times < 110 then								
				FBW_FCSLEFTNOZZLE:set(FBW_FCSLEFTNOZZLE:get() + 0.01)
				FBW_FCSRIGHTNOZZLE:set(FBW_FCSRIGHTNOZZLE:get() - 0.01)				
			elseif control_FBW_times > 110 and control_FBW_times < 120 then								
				FBW_FCSLEFTNOZZLE:set(FBW_FCSLEFTNOZZLE:get() - 0.01)
				FBW_FCSRIGHTNOZZLE:set(FBW_FCSRIGHTNOZZLE:get() + 0.01)				
			end			
		end	

	-- ПАНЕЛЬ М - режим МФД-КИСС
	--****************************

	if ALT_RDR:get() < 3 or get_param_handle("CUR_MACH"):get() > 1.5 then
		MFD_PANEL_M:set(1)
	else
		MFD_PANEL_M:set(0)
	end	
	
	--  СООБЩЕНИЕ на HUD - "О2 ОСТАТОК МЕНЕЕ 15%"
	--*********************************************
	OXYGEN_LOW:set(0)
	if get_param_handle("NOWTIMES"):get(seconds) % 2 == 0 then 
		if get_param_handle("TOTAL_FUEL"):get() < 0.5 then
			OXYGEN_LOW:set(1) 
		end
	end 

	--  ДЕАКТИВАЦИЯ МАСКИ №2
	--**********************
	if get_param_handle("TOTAL_FUEL"):get() < 6.35 then
		OXYGEN_LOW_MASK2:set(0) 
	else
		OXYGEN_LOW_MASK2:set(1) 
	end

	--  ДЕАКТИВАЦИЯ МАСКИ №3
	--**********************
	if get_param_handle("TOTAL_FUEL"):get() < 3.1 then
		OXYGEN_LOW_MASK3:set(0) 
	else
		OXYGEN_LOW_MASK3:set(1) 
	end	

	--  МЕХАНИЗМ РАСЧЕТА ОСТАТКА ТОПЛИВА ДЛЯ ПРИБОРА - ОСТАТОК ТОПЛИВА на панели приборов
	--**************************************************************************************

	GAUGE_TOTAL_FUEL:set((get_param_handle("TOTAL_FUEL"):get())*1000)
	--GAUGE_TOTAL_FUEL:set(1000)

	-- ******************************
	if sensor_data.getFlapsPos() >= 0.5 then
		FLAPSPOS:set(1)
	else
		FLAPSPOS:set(0)
	end			

	-- ******************************
	local VAC = sensor_data.getVerticalAcceleration()
	if VAC <= -2 then
		VAC = -2
	end	
	MFD_VAI:set(VAC)
 	-- ******************************
 	local ias = sensor_data.getIndicatedAirSpeed() * 3.6 -- km/h
	-- local iasx, iasy, iasz = sensor_data.getSelfAirspeed()
    -- if ias > 1 then ias = math.sqrt(iasx * iasx + iasy * iasy + iasz * iasz )    end
	-- local tSpeed = sensor_data.getTrueAirSpeed() * 3.6 -- km/h
	CUR_IAS:set(ias)
	-- ***********************
	real_HDG = sensor_data.getHeading()
	local magnetic_HDG = math.deg(-sensor_data.getHeading())
	-- local magnetic_HDG_compass =   (sensor_data.getMagneticHeading()*(180/math.pi)+6) * (1 / (180/math.pi))
	-- HDG
    local hdg = math.deg(-sensor_data.getHeading())
    if hdg < 0 then hdg = 360 + hdg end
    hdg = hdg % 360
	--MAGNATICHEADING:set( magnetic_HDG )
	MAGNATICHEADINGCOMPASS:set( hdg )	
	--*********************
	local cur_climb_rate = sensor_data.getVerticalVelocity()
	MFD_VAC_TXT:set(cur_climb_rate)		--OVEL
	if cur_climb_rate > 30 then cur_climb_rate = 30 end		--OVEL	
	if cur_climb_rate < -30 then cur_climb_rate = -30 end		--OVEL
	MFD_VAC:set(cur_climb_rate)
	
	local cur_climb_rate_for_panel = sensor_data.getVerticalVelocity()
	if cur_climb_rate_for_panel > 48 then cur_climb_rate_for_panel = 48 end		--OVEL	
	if cur_climb_rate_for_panel < -48 then cur_climb_rate_for_panel = -48 end		--OVEL
	PANEL_GAUGE_VR:set(cur_climb_rate_for_panel)

	--*********************
	local fuel_total = sensor_data.getTotalFuelWeight() / 1000
	local l_fuel_low = sensor_data.getEngineLeftFuelConsumption() * 60
	local r_fuel_low = sensor_data.getEngineRightFuelConsumption() * 60
	local fuel_low = l_fuel_low + r_fuel_low
	-- fueltotal:set(fuel_total)
	-- fuelflow:set(fuel_low)
	-- rfuelflow:set(r_fuel_low)
	lfuelflow:set(l_fuel_low)

	if IS_SU34 then
		get_param_handle("MFWSPOWER_STATE"):set(1)

		get_param_handle("RWRPOWER_STATE"):set(1)

		fueltotal:set(fuel_total)
		fuelflow:set(fuel_low)
		rfuelflow:set(r_fuel_low)

		SU34_FUEL_MAX = math.max(SU34_FUEL_MAX or 0, fuel_total)
		local taking_fuel = (SU34_FUEL_PREV ~= nil) and (fuel_total > SU34_FUEL_PREV + 0.0005)
		SU34_FUEL_PREV = fuel_total
		RELEASEPROB_IND:set(taking_fuel and 1 or 0)
		if SU34_FUEL_MAX > 0 and fuel_total >= SU34_FUEL_MAX - 0.01 then
			FULLTANK:set(1)
		else
			FULLTANK:set(0)
		end
		get_param_handle("REFUELPROBPOS"):set(get_param_handle("FUELPROBEXTEND"):get())
		get_param_handle("LFUEL_FLOW"):set(l_fuel_low)

		if MFDMode[3].mode:get() == SUB_PAGE_ID.MFWS then
			local subs = MFDSubMode[3] and MFDSubMode[3][SUB_PAGE_ID.MFWS]
			if subs then
				for i = 1, #subs do
					if subs[i] ~= SUB_PAGE_ID.FUE then
						setPageSubMode(3, subs[i], 0)
					end
				end
			end
			setPageSubMode(3, SUB_PAGE_ID.FUE, 1)
		end
	end
	
	-- БАРОМЕТРИЧЕСКАЯ ВЫСОТА для совпадения с FC3 - OVEL
	--*****************************************************
	local altitude_default_fc3 = sensor_data.getBarometricAltitude()
	altitude_default_fc3_10 = round_to(altitude_default_fc3,10)
	ALT_BARO_FC3_10:set(altitude_default_fc3_10)		--OVEL
	ALT_BARO_FC3:set(altitude_default_fc3)		--OVEL	
	
	--*************** RHBRAKPRESS
	
	-- ЗАДАТЧИК РЕЖИМА ПАРАМЕТРОВ БАРАМЕТРИЧЕСКОЙ ВЫСОТЫ - OVEL
	--***********************************************************

	--BarometricAltitude = ALT_BARO:get()
	--current_alt = BarometricAltitude
		
	if get_param_handle("NAVMODE"):get() == 1 then 		
		BarometricAltitude = ALT_BARO_FC3:get()		--OVEL
		ALT_THOUSANDS_BARO:set(convertToThousands(ALT_BARO_FC3:get()))		--OVEL	
		if ALT_BARO_FC3:get() < 0 then GAUGE_VD_20_ZEBRA:set(1) else GAUGE_VD_20_ZEBRA:set(0) end
	else		
		BarometricAltitude = ALT_BARO:get()
		ALT_THOUSANDS_BARO:set(convertToThousands(baro_alt:get()))		--OVEL	
		if ALT_BARO:get() < 0 then GAUGE_VD_20_ZEBRA:set(1) else GAUGE_VD_20_ZEBRA:set(0) end
	end
	
	current_alt = BarometricAltitude
	current_alt_10 = round_to(BarometricAltitude,10)
	
	baro_alt1000:set(current_alt % 10000)
	baro_alt100:set(current_alt % 1000)
	baro_alt:set(current_alt_10)		
	
	--*****************************

	current_radar_alt = sensor_data.getRadarAltitude()
	radar_alt1000:set(current_radar_alt)
	radar_alt100:set(current_radar_alt % 1000)		
		
    if current_alt <= ALTWARN:get() then
		if ALTRDRWARN_RESET:get() == 1 then
			blink_arg(ALTWARNTXT , 0.5, 1)
		else
			ALTWARNTXT:set(0)
		end
    elseif current_alt > ALTWARN:get() then
		ALTWARNTXT:set(0)
		ALTRDRWARN_RESET:set(1)
	end

	-- Time
	local abstime = get_absolute_model_time()
	timenow_val = get_model_time()
    local hours24 = abstime/3600.0
    local hours12 = abstime/3600.0
    if hours12 > 12.0 then
        hours12 = hours12 - 12.0
    end
    local int,frac = math.modf(hours12)
    minutes,frac_m  = math.modf(frac * 60.0)
    seconds,frac_ms  = math.modf(frac_m * 60.0)
	NOWTIME:set(string.format("%0d:%02d",  hours12, frac * 60))
	NOWTIMEH12:set(hours12)
	NOWTIMEH:set(hours24)
	NOWTIMEM:set(minutes)
	NOWTIMES:set(seconds)
	NOWTIMEFULL:set(string.format("%0d:%02d:%02d",  hours12, frac * 60, seconds))
	--*********************	
	o2timer = o2timer  + 1
	if PILOT1O2LEVEL:get() >= PILOT1O2STATE:get() then p1O2step = -1 end
	if PILOT1O2LEVEL:get() <= 0 then p1O2step = 1 end
	-- if o2timer == 20 then
		PILOT1O2LEVEL:set(PILOT1O2LEVEL:get() + p1O2step)
	-- end
	
	if PILOT2O2LEVEL:get() >= PILOT2O2STATE:get() then p2O2step = -1 end
	if PILOT2O2LEVEL:get() <= 0 then p2O2step = 1 end
	-- if o2timer == 20 then
		PILOT2O2LEVEL:set(PILOT2O2LEVEL:get() + p2O2step)	
	-- end
end
 
need_to_be_closed = false -- close lua state after initialization

