dofile(LockOn_Options.script_path.."locale.lua")

local count = 0
local function counter()
    count = count + 1
    return count
end

SUB_PAGE_ID = {}
count = 0

SUB_PAGE_ID = {
    BASE         = 0,
	
    OFF          = counter(),
    VSD          = counter(),
    TSD          = counter(),
    RWR          = counter(),
    MFWS         = counter(),
    MASD         = counter(),
    HUD          = counter(),
		
	-- VSD SubPages
    ALN         = counter(),
    VSP         = counter(),
    ISA         = counter(),
    FPA         = counter(),	
	
	-- TSD SubPages
    SEC         = counter(),
    BOR         = counter(),
    TD          = counter(),
    GND         = counter(),
    DATA        = counter(),
    DCLT        = counter(),
    CS          = counter(),
    TCT         = counter(),
    FPL         = counter(),
    PLN         = counter(),
    IOG         = counter(),
    MAP         = counter(),
	
	-- RWR SubPages
    AIR         = counter(),	
    SEA         = counter(),	
    SAM         = counter(),	
    EWR         = counter(),	
	
    P1          = counter(),	
	
	-- MFWS SubPages
    PS          = counter(),	
    PG          = counter(),	
    SYS         = counter(),	
    SYS_P2      = counter(),	
    ENG         = counter(),	
    FUE         = counter(),	
    LG          = counter(),	
	
    HYD         = counter(),	
    AC          = counter(),	
    AC_P2       = counter(),	
    FPS         = counter(),	
    RFL         = counter(),	
    FRP         = counter(),	
    --TECH        = counter(),	

	
	-- MASD SubPages
    SMS        = counter(),	
    AA         = counter(),	
    AG         = counter(),	
    TV         = counter(),	
    DTLK       = counter(),	
    FLIR       = counter(),	
    ELINT      = counter(),	
    LASER      = counter(),	
    EXP        = counter(),	
    COLOR      = counter(),	
	
    RDRAA      = counter(),	
    RDRAS      = counter(),	

    SU34AA     = counter(),
    SU34ADI    = counter(),
    SU34HSI    = counter(),
    SU34SYS    = counter(),
    SU34SMS    = counter(),
    SU34RWR    = counter(),
    SU34MAP    = counter(),
    SU34INF    = counter(),
    SU34BLK2   = counter(),
    SU34BLK5   = counter(),
    SU34RDR    = counter(),
    SU34TV     = counter(),
    SU34BMB    = counter(),
}

SUB_PAGE_NAME = {}
SUB_PAGE_NAME[SUB_PAGE_ID.OFF]   	= ""
SUB_PAGE_NAME[SUB_PAGE_ID.VSD]    	= getLocale("VSD")
SUB_PAGE_NAME[SUB_PAGE_ID.TSD]    	= getLocale("TSD")
SUB_PAGE_NAME[SUB_PAGE_ID.RWR]    	= getLocale("RWR")
SUB_PAGE_NAME[SUB_PAGE_ID.MFWS]     = getLocale("MFWS")
SUB_PAGE_NAME[SUB_PAGE_ID.MASD]    	= getLocale("MASD")
SUB_PAGE_NAME[SUB_PAGE_ID.HUD]    	= getLocale("HUD")

count = 0

PAGE_ID = SUB_PAGE_ID.OFF