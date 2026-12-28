dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."command_defs.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
MFDMode = {}
MFDSubMode = {}
MFDOptMode = {}
mfd_nbr = 7

function getPayload(varg)
	local tmp_arg = get_aircraft_draw_argument_value(varg)
	if tmp_arg == 1 then
		return 0
	end
	return math.floor(tonumber(string.sub(tostring(tmp_arg + 0.0001),1,5)) * 1000 ) 
end

function setPageSubMode(vSU30MFDID, vSUBPAGE_ID, value)
	local vparam =  get_param_handle("SU30MFD"..vSU30MFDID.."S"..vSUBPAGE_ID) 
	vparam:set(value)
end

function getPageSubMode(vSU30MFDID, vSUBPAGE_ID)
	local vparam =  get_param_handle("SU30MFD"..vSU30MFDID.."S"..vSUBPAGE_ID) 
	return vparam:get()
end

function toggleSubMode(vSU30MFDID, vSUBPAGE_ID, vPAGE_ID, RESET)
	if RESET == 0 then
		for x_Submod=1,#MFDSubMode[vSU30MFDID][vPAGE_ID] do
			msgDebug("MFD "..vSU30MFDID.." PAGE_ID="..vPAGE_ID.." x_Submod"..MFDSubMode[vSU30MFDID][vPAGE_ID][x_Submod] )
			setPageSubMode(vSU30MFDID, MFDSubMode[vSU30MFDID][vPAGE_ID][x_Submod], 0)
		end
	end
	setPageSubMode(vSU30MFDID, vSUBPAGE_ID, 1 - getPageSubMode(vSU30MFDID, vSUBPAGE_ID))
end


function toggleSubModes(vSU30MFDID, vPAGE_ID, vSUBPAGE_ID, OldValue)
	for x_Submod=1,#MFDSubMode[vSU30MFDID][vPAGE_ID] do
		msgDebug("MFD "..vSU30MFDID.." PAGE_ID="..vPAGE_ID.." x_Submod"..MFDSubMode[vSU30MFDID][vPAGE_ID][x_Submod] )
		setPageSubMode(vSU30MFDID, MFDSubMode[vSU30MFDID][vPAGE_ID][x_Submod], 0)
	end
	if OldValue then
		setPageSubMode(vSU30MFDID, vSUBPAGE_ID, getPageSubMode(vSU30MFDID, vSUBPAGE_ID) )
	else
		setPageSubMode(vSU30MFDID, vSUBPAGE_ID, 1)
	end
end

PAYLOADS_POS_ARG = {}
PAYLOADS_POS_ARG[ 1] = 5070
PAYLOADS_POS_ARG[ 2] = 66
PAYLOADS_POS_ARG[ 3] = 62 
PAYLOADS_POS_ARG[ 4] = 58 
PAYLOADS_POS_ARG[ 5] = 54 
PAYLOADS_POS_ARG[ 6] = 50
PAYLOADS_POS_ARG[ 7] = 52 
PAYLOADS_POS_ARG[ 8] = 56 
PAYLOADS_POS_ARG[ 9] = 60 
PAYLOADS_POS_ARG[10] = 64 
PAYLOADS_POS_ARG[11] = 68
PAYLOADS_POS_ARG[12] = 5071

function getPylonState(vPYLON_ID)
	local vparam =  get_param_handle("PYLON"..vPYLON_ID.."LOAD") 
	return vparam:get()
end

function round_to(value, roundto)
    value = value + roundto/2
    return value - value % roundto
end

local function contains(table, val)
   for i=1,#table do
      if table[i] == val then 
         return true
      end
   end
   return false
end

for mfd_id=1,mfd_nbr do
	MFDMode[mfd_id] = { 
						mode 	   = get_param_handle("SU30MFD"..mfd_id.."MODE"),
						brightness = get_param_handle("SU30MFD"..mfd_id.."BRIGHT"),
					  }			  
end
for vmfd_id = 1,mfd_nbr do
	MFDMode[vmfd_id].mode:set(SUB_PAGE_ID.OFF)
	MFDSubMode[vmfd_id] = {}
	MFDOptMode[vmfd_id] = {}
	MFDSubMode[vmfd_id][SUB_PAGE_ID.VSD]  = {}
	MFDOptMode[vmfd_id][SUB_PAGE_ID.VSD]  = {SUB_PAGE_ID.ALN, SUB_PAGE_ID.VSP, SUB_PAGE_ID.ISA, SUB_PAGE_ID.FPA}
	MFDOptMode[vmfd_id][SUB_PAGE_ID.TSD]  = {}
	MFDSubMode[vmfd_id][SUB_PAGE_ID.TSD]  = {SUB_PAGE_ID.CS, SUB_PAGE_ID.TD}
	MFDSubMode[vmfd_id][SUB_PAGE_ID.RWR]  = {}
	MFDOptMode[vmfd_id][SUB_PAGE_ID.RWR]  = {SUB_PAGE_ID.AIR, SUB_PAGE_ID.SEA, SUB_PAGE_ID.SAM, SUB_PAGE_ID.EWR}
	MFDOptMode[vmfd_id][SUB_PAGE_ID.MFWS] = {}
	MFDSubMode[vmfd_id][SUB_PAGE_ID.MFWS] = {SUB_PAGE_ID.SYS, SUB_PAGE_ID.SYS_P2, SUB_PAGE_ID.ENG, SUB_PAGE_ID.LG, SUB_PAGE_ID.FPS, SUB_PAGE_ID.FUE, SUB_PAGE_ID.AC_P2, SUB_PAGE_ID.AC,SUB_PAGE_ID.HYD, SUB_PAGE_ID.RFL}
	MFDOptMode[vmfd_id][SUB_PAGE_ID.MASD] = {}
	MFDSubMode[vmfd_id][SUB_PAGE_ID.MASD] = {SUB_PAGE_ID.SMS, SUB_PAGE_ID.AA, SUB_PAGE_ID.AG,SUB_PAGE_ID.DTLK}
	MFDOptMode[vmfd_id][SUB_PAGE_ID.HUD]  = {}
	MFDOptMode[vmfd_id][SUB_PAGE_ID.HUD]  = {SUB_PAGE_ID.HUD}
	---------------------------
	setPageSubMode(vmfd_id, SUB_PAGE_ID.CS, 0)
	setPageSubMode(vmfd_id, SUB_PAGE_ID.FPL, 1)
	setPageSubMode(vmfd_id, SUB_PAGE_ID.TCT, 1)
	setPageSubMode(vmfd_id, SUB_PAGE_ID.BOR, 1)
	
	setPageSubMode(vmfd_id, SUB_PAGE_ID.ALN, 1)
	setPageSubMode(vmfd_id, SUB_PAGE_ID.VSP, 0)
	
	setPageSubMode(vmfd_id, SUB_PAGE_ID.ENG, 1)
	setPageSubMode(vmfd_id, SUB_PAGE_ID.SMS, 1)
	
	setPageSubMode(vmfd_id, SUB_PAGE_ID.AIR, 1)
	setPageSubMode(vmfd_id, SUB_PAGE_ID.SEA, 1)
	setPageSubMode(vmfd_id, SUB_PAGE_ID.SAM, 1)
	setPageSubMode(vmfd_id, SUB_PAGE_ID.EWR, 1)
	
	setPageSubMode(vmfd_id, SUB_PAGE_ID.RDRAA, 1)
	setPageSubMode(vmfd_id, SUB_PAGE_ID.RDRAS, 0)
	
	setPageSubMode(vmfd_id, SUB_PAGE_ID.P1, 0)
end
	