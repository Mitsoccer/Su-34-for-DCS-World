dofile(LockOn_Options.script_path.."locale.lua")

ps5_mode_count = 0
local function ps5_mode_counter()
    ps5_mode_count = ps5_mode_count + 1
    return ps5_mode_count
end

ps5_count = 0
local function ps5_store_counter()
    ps5_count = ps5_count + 1
    return ps5_count
end

PS5_MODE_ID = {}
PS5_MODE_ID = {
    NAV         = ps5_mode_counter(),
    AA          = ps5_mode_counter(),
    AG          = ps5_mode_counter(),
    MRK         = ps5_mode_counter(),
    GRA         = ps5_mode_counter(),
    DATA        = ps5_mode_counter(),
    LCC         = ps5_mode_counter(),
    VOR         = ps5_mode_counter(),
    GPS         = ps5_mode_counter(),
    FPL         = ps5_mode_counter(),
    DEST        = ps5_mode_counter(),
    TCN         = ps5_mode_counter(),
    CHRONO      = ps5_mode_counter(),
    CMDS        = ps5_mode_counter(),
}

PS5_PAGES_ID = {}
PS5_PAGES_ID = {
    BASE        = ps5_count,
    ALN1        = ps5_store_counter(),
    ALN2        = ps5_store_counter(),
    HDG         = ps5_store_counter(),
    ALNH        = ps5_store_counter(),
    QNH         = ps5_store_counter(),
    STH         = ps5_store_counter(),
    INH         = ps5_store_counter(),
    NVRAM       = ps5_store_counter(),
    SAT         = ps5_store_counter(),
    QFE         = ps5_store_counter(),
	
    NAV         = ps5_store_counter(),
    
	RIP         = ps5_store_counter(),
    SLEVO       = ps5_store_counter(),
    LASER       = ps5_store_counter(),
    NET         = ps5_store_counter(),
	
	--CMDS
    PROG         = ps5_store_counter(),
    PROGTYP      = ps5_store_counter(),
    CHSEQ        = ps5_store_counter(),
    CHSINT       = ps5_store_counter(),
    CHBQTE       = ps5_store_counter(),
    CHBINT       = ps5_store_counter(),
    FLSEQ        = ps5_store_counter(),
    FLSINT       = ps5_store_counter(),
    FLBQTE       = ps5_store_counter(),
    FLBINT       = ps5_store_counter(),
	
	--CHRONO
    TIMENOW    = ps5_store_counter(),
    TIMER      = ps5_store_counter(),
    TIMERDOWN  = ps5_store_counter(),	
}


PS5_MODES = {}
PS5_STORE_ID = {}
ps5_count = 0

PS5_MODES = {}
PS5_MODES[PS5_MODE_ID.NAV] = {}
PS5_MODES[PS5_MODE_ID.AG]  = {}
PS5_MODES[PS5_MODE_ID.AA]  = {}
PS5_MODES[PS5_MODE_ID.MRK] = {}
PS5_MODES[PS5_MODE_ID.GRA] = {}
PS5_MODES[PS5_MODE_ID.DATA] = {}
PS5_MODES[PS5_MODE_ID.LCC] = {}
PS5_MODES[PS5_MODE_ID.VOR] = {}
PS5_MODES[PS5_MODE_ID.GPS] = {}
PS5_MODES[PS5_MODE_ID.FPL] = {}
PS5_MODES[PS5_MODE_ID.TCN] = {}
PS5_MODES[PS5_MODE_ID.DEST] = {}
PS5_MODES[PS5_MODE_ID.CHRONO] = {}
PS5_MODES[PS5_MODE_ID.CMDS] = {}

function init_mode()
	return {stype=nil, name=nil, value=nil, param=nil, action="", act_id=nil, LSTNAME=nil, command=nil, editmode=0, lenght=0, vtype='number', LST=nil}
end
 
for iPS5_MODE_ID=0, 10 do
	PS5_MODES[PS5_MODE_ID.NAV][iPS5_MODE_ID] = init_mode()
	PS5_MODES[PS5_MODE_ID.AG][iPS5_MODE_ID]  = init_mode()
	PS5_MODES[PS5_MODE_ID.AA][iPS5_MODE_ID]  = init_mode()
	PS5_MODES[PS5_MODE_ID.MRK][iPS5_MODE_ID] = init_mode()
	PS5_MODES[PS5_MODE_ID.GRA][iPS5_MODE_ID] = init_mode()
	PS5_MODES[PS5_MODE_ID.DATA][iPS5_MODE_ID] = init_mode()
	PS5_MODES[PS5_MODE_ID.LCC][iPS5_MODE_ID] = init_mode()
	PS5_MODES[PS5_MODE_ID.VOR][iPS5_MODE_ID] = init_mode()
	PS5_MODES[PS5_MODE_ID.GPS][iPS5_MODE_ID] = init_mode()
	PS5_MODES[PS5_MODE_ID.FPL][iPS5_MODE_ID] = init_mode()
	PS5_MODES[PS5_MODE_ID.DEST][iPS5_MODE_ID] = init_mode()
	PS5_MODES[PS5_MODE_ID.TCN][iPS5_MODE_ID] = init_mode()
	PS5_MODES[PS5_MODE_ID.CHRONO][iPS5_MODE_ID] = init_mode()
	PS5_MODES[PS5_MODE_ID.CMDS][iPS5_MODE_ID] = init_mode()
end
 
PS5_MODES[PS5_MODE_ID.NAV][0] = {name=getLocale("NAV")}
PS5_MODES[PS5_MODE_ID.NAV][1] = {name=getLocale("ALN-1"), stype='BTN', value="", action="CHGVSP"}
PS5_MODES[PS5_MODE_ID.NAV][2] = {name=getLocale("ALN-2"), stype='BTN', value="", action=""}
PS5_MODES[PS5_MODE_ID.NAV][3] = {name=getLocale("HDG")  , stype='VAL', value=0}
PS5_MODES[PS5_MODE_ID.NAV][4] = {name=getLocale("ALN-H"), stype='VAL', value=0}
PS5_MODES[PS5_MODE_ID.NAV][5] = {name=getLocale("QNH")  , stype='VAL', vtype='number', param="PARAM_QNH", action='EDT'}
PS5_MODES[PS5_MODE_ID.NAV][10] = {name=getLocale("QFE") , stype='VAL', vtype='number', param="PARAM_QFE", action='EDT', minval=946, maxval=1080}
PS5_MODES[PS5_MODE_ID.NAV][6] = {name=getLocale("ALT WRN"), stype='VAL', param="ALTWARN", action='INC', incval=100, minval=100, maxval=2000}
PS5_MODES[PS5_MODE_ID.NAV][7] = {name=getLocale("WP MODE"), stype='VAL', vtype='string', param="WPMODE", action='INC',   minval=1, maxval=2, incval=1, LST={'АВТО', 'РУЧН'}}

PS5_MODES[PS5_MODE_ID.AG][0] = {name=getLocale("A/G\nSETUP")}
PS5_MODES[PS5_MODE_ID.AG][1] = {name=getLocale("INTR-RPL"), stype='VAL', param="INTERVALT", action='INTERVALT', LST={'FIX','PROG','0','0.1','0.2','0.3','0.4','0.5'}, vtype='string' }
PS5_MODES[PS5_MODE_ID.AG][2] = {name=getLocale("QTYRIPL"), stype='VAL', param="QTYRIPL", action='QTYRIPL', LST={'FUSE1', "QTE1", "QTE2","QTE4","ALL", 'FUSE2'}, vtype='string' }
PS5_MODES[PS5_MODE_ID.AG][3] = {name=getLocale("LASER"), stype='VAL', value=1113, action='EDT', lenght=4}

PS5_MODES[PS5_MODE_ID.LCC][0] = {name=getLocale("COMMAND AND CONTROL\nSETUP")}
PS5_MODES[PS5_MODE_ID.LCC][1] = {name=getLocale("NET ID") , stype='VAL', param="COMMNETID" }
PS5_MODES[PS5_MODE_ID.LCC][2] = {name=getLocale("TEAM ID"), stype='VAL', param="TEAMID", LST={"OFF", "TEAM", "PAIR1", "PAIR2"}, vtype='string' }
PS5_MODES[PS5_MODE_ID.LCC][3] = {name=getLocale("LEAD ID"), stype='VAL', param="LEADID", LST={"WING/M", "LEAD", "JTL"}, vtype='string' }
PS5_MODES[PS5_MODE_ID.LCC][6] = {name=getLocale("IP" ), stype='VAL' , param="IPID", value="127.000.000.001", action='EDT', lenght=12, vtype='IP' }
PS5_MODES[PS5_MODE_ID.LCC][7] = {name=getLocale("PORT"), stype='VAL', param="PORTID", action='EDT', lenght=5, value=30830 }
PS5_MODES[PS5_MODE_ID.LCC][8] = {name=getLocale("NET") , stype='BTN', param="NETSTATE", command=6100, value=1, action=""}

PS5_MODES[PS5_MODE_ID.AA][0]  = {name=getLocale("A/A\nSETUP")}
PS5_MODES[PS5_MODE_ID.AA][1]  = {name=getLocale("A/A\nSETUP")}

PS5_MODES[PS5_MODE_ID.TCN][0]  = {name=getLocale("TACAN\nSETUP")}

PS5_MODES[PS5_MODE_ID.FPL][0]  = {name=getLocale("FLIGHT PLAN\nSETUP")}

PS5_MODES[PS5_MODE_ID.DEST][0] = {name=getLocale("DEST\nSETUP")}
PS5_MODES[PS5_MODE_ID.DEST][1] = {name=getLocale("CURRENT WP") , stype='VAL', param="CURRENT-WP" }
PS5_MODES[PS5_MODE_ID.DEST][6] = {name=getLocale("WP DISTANCE") , stype='VAL', param="CURRENT-WP-DIST" }
PS5_MODES[PS5_MODE_ID.DEST][2] = {name=getLocale("CURRENT ILS") , stype='VAL', param="CURRENT-ILS-NAME" , vtype='string'}
PS5_MODES[PS5_MODE_ID.DEST][7] = {name=getLocale("ILS DISTANCE") , stype='VAL', param="CURRENT-ILS-DIST"}
PS5_MODES[PS5_MODE_ID.DEST][3] = {name=getLocale("CURRENT MRK") , stype='VAL', param="MRKCURRENT" }
PS5_MODES[PS5_MODE_ID.DEST][8] = {name=getLocale("MRK DISTANCE") , stype='VAL', param="MRKCURRENT" }
-- PS5_MODES[PS5_MODE_ID.DEST][8] = {name=getLocale("MRK NAME") , stype='VAL', param="MRKCURRENT-NAME" , vtype='string'}

PS5_MODES[PS5_MODE_ID.GPS][0]  = {name=getLocale("GPS DATA\nSETUP")}
PS5_MODES[PS5_MODE_ID.GPS][1] = {name=getLocale("LAT") , stype='VAL', param="STRD_GPS_CORD_N", vtype='string' }
PS5_MODES[PS5_MODE_ID.GPS][2] = {name=getLocale("TIME"), stype='VAL', param="NOWTIMEFULL", vtype='string' }
PS5_MODES[PS5_MODE_ID.GPS][6] = {name=getLocale("LON") , stype='VAL', param="STRD_GPS_CORD_E", vtype='string' }

PS5_MODES[PS5_MODE_ID.MRK][0] = {name=getLocale("MARK POINTS\nSETUP")}

PS5_MODES[PS5_MODE_ID.GRA][0] = {name=getLocale("LANDING\nSETUP")}

PS5_MODES[PS5_MODE_ID.VOR][0] = {name=getLocale("VOR")}
  
PS5_MODES[PS5_MODE_ID.DATA][0] = {name=getLocale("DATA")}
PS5_MODES[PS5_MODE_ID.DATA][1] = {name=getLocale("WP"), stype='VAL', param="CURRENT-WP"}
PS5_MODES[PS5_MODE_ID.DATA][2] = {name=getLocale("FPL"), stype='BTN',action="", value=""}
PS5_MODES[PS5_MODE_ID.DATA][3] = {name=getLocale("LTR")  , stype='BTN',action="", value=""}
PS5_MODES[PS5_MODE_ID.DATA][4] = {name=getLocale("CMDS"), stype='BTN', action='CHGMODE', act_id=PS5_MODE_ID.CMDS, value=""}
PS5_MODES[PS5_MODE_ID.DATA][5] = {name=getLocale("THREAT"), stype='BTN',action="", value=""}
PS5_MODES[PS5_MODE_ID.DATA][6] = {name=getLocale("CHRONO"), stype='BTN', action='CHGMODE', act_id=PS5_MODE_ID.CHRONO, value=""}
PS5_MODES[PS5_MODE_ID.DATA][7] = {name=getLocale("TCN"), stype='BTN',action="", value=""}
PS5_MODES[PS5_MODE_ID.DATA][8] = {name=getLocale("VOR"), stype='BTN',action="", value=""}
PS5_MODES[PS5_MODE_ID.DATA][9] = {name=getLocale("BINGO"), stype='VAL', param="BINGOFUEL", action='EDT', incval=500, minval=100, maxval=9800, lenght=4, vtype='number'}
PS5_MODES[PS5_MODE_ID.DATA][10] = {name=getLocale("HAZARD BARO"), stype='VAL', param="Baro_range_Cpp", action='EDT', minval=0, maxval=1500, lenght=4, vtype='number'}

PS5_MODES[PS5_MODE_ID.CHRONO][0] = {name=getLocale("CHRONO")}
PS5_MODES[PS5_MODE_ID.CHRONO][1] = {name=getLocale("TIME"), stype='VAL', param="NOWTIMEFULL", vtype='TIME'}
PS5_MODES[PS5_MODE_ID.CHRONO][2] = {name=getLocale("TIMER"), stype='VAL', param="PS5TIMER", vtype='TIME' }
PS5_MODES[PS5_MODE_ID.CHRONO][3] = {name=getLocale("START"), stype='BTN', action='STRCOUNTER', value=""}  
PS5_MODES[PS5_MODE_ID.CHRONO][4] = {name=getLocale("RESET"), stype='BTN', action='RSTCOUNTER', value=""}  
PS5_MODES[PS5_MODE_ID.CHRONO][7] = {name=getLocale("TIME DOWN"), stype='VAL', action='EDT', param="PS5TIMEDWN", vtype='TIME', lenght=4}
PS5_MODES[PS5_MODE_ID.CHRONO][8] = {name=getLocale("START"), stype='BTN', action='STRCOUNTERDWN', value=""}  
PS5_MODES[PS5_MODE_ID.CHRONO][9] = {name=getLocale("RESET"), stype='BTN', action='RSTCOUNTERDWN', value=""}  

CMDS_LST_TYPE={"CH/FL", "CH", "FL"}
CMDS_SEQ_LST={'0.2','0.4','1','2','3','4','5'}
CMDS_BRST_LST={'0','0.2','0.4','0.8','1.0'}
PS5_MODES[PS5_MODE_ID.CMDS][0] = {name=getLocale("CMDS")}
PS5_MODES[PS5_MODE_ID.CMDS][1] = {name=getLocale("PROG"), stype='VAL', action='INC', value=1, minval=1, maxval=5, incval=1, act_id=PS5_MODE_ID.CMDS}
PS5_MODES[PS5_MODE_ID.CMDS][6] = {name=getLocale("PROG TYPE"), vtype='string', stype='VAL', action='INC', value=1, minval=1, maxval=3, incval=1, LST={"CH/FL", "CH", "FL"}}
PS5_MODES[PS5_MODE_ID.CMDS][2] = {name=getLocale("CH SEQ"), stype='VAL', action='INC', value=1, minval=1, maxval=10, incval=1}
PS5_MODES[PS5_MODE_ID.CMDS][3] = {name=getLocale("SEQ INTVAL"), vtype='string', stype='VAL', action='INC', value=3, minval=1, maxval=7, incval=1, LST={'0.2','0.4','1','2','3','4','5'}}
PS5_MODES[PS5_MODE_ID.CMDS][4] = {name=getLocale("BURST QTE"), stype='VAL', action='INC', value=1, minval=1, maxval=10, incval=1}
PS5_MODES[PS5_MODE_ID.CMDS][5] = {name=getLocale("BRST INTVAL"), vtype='string', stype='VAL', action='INC', value=1, minval=1, maxval=5, incval=1, LST={'0','0.2','0.4','0.8','1.0'}}
PS5_MODES[PS5_MODE_ID.CMDS][7] = {name=getLocale("FL SEQ"), stype='VAL', action='INC', value=1, minval=1, maxval=10, incval=1}
PS5_MODES[PS5_MODE_ID.CMDS][8] = {name=getLocale("SEQ INTVAL"), vtype='string', stype='VAL', action='INC', value=3, minval=1, maxval=7, incval=1, LST={'0.2','0.4','1','2','3','4','5'}}
PS5_MODES[PS5_MODE_ID.CMDS][9] = {name=getLocale("BURST QTE"), stype='VAL', action='INC', value=1, minval=1, maxval=10, incval=1}
PS5_MODES[PS5_MODE_ID.CMDS][10] = {name=getLocale("BRST INTVAL"), vtype='string', stype='VAL', action='INC', value=1, minval=1, maxval=5, incval=1, LST={'0','0.2','0.4','0.8','1.0'}}
