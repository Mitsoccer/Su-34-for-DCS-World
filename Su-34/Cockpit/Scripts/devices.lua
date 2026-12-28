dofile(LockOn_Options.script_path.."../../config.lua")

aircraft = ""
if get_aircraft_type ~= nil then
	aircraft = get_aircraft_type()
end

FLANKER_Cfg = FLANKERS[aircraft]

local aircraftID = 0;
if aircraft == "Su-30SM" or aircraft == "Su-30MKM" then
	aircraftID = 1;
elseif aircraft == "Su-30MKI" or aircraft == "Su-30MKA" then
	aircraftID = 2;
end
get_param_handle('aircraftType_lua'):set(aircraftID)

MFDOffsets = {}
MFDOffsets = {3214, 3245, 3276, 3307, 3338, 3369, 3400}

dofile(LockOn_Options.script_path.."devices_id.lua")