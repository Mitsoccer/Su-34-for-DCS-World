local count = 0
local function counter()
	count = count + 1
	return count
end

-------DEVICE ID----------
devices = {}
-- SYSTEMS -----------------------------
devices["ELECTRIC_SYSTEM"]	= counter()
devices["WEAPON_SYSTEM"]	= counter()
devices["FCS_SYSTEM"]		= counter()
devices["ENGINE_SYSTEM"]	= counter()
-- Radios -----------------------------
devices["INTERCOM"]					= counter()
devices["UHF1_RADIO"]				= counter()
devices["UHF2_RADIO"]				= counter()
devices["RADIO1"]					= counter()
devices["RADIO2"]					= counter()
-- Instruments -----------------------------
devices["AOA_INDICATOR"]		= counter()
devices["RALT"]					= counter()
devices["ADI"]					= counter()
devices["CLOCK"]				= counter()
-- Computers -----------------------------
devices["PS5"]					= counter()
devices["UFCP"]					= counter()
devices['AFCS']					= counter()
-- Displays -----------------------------
devices["HUD"]						= counter() 
devices["MFD"]						= counter() 
-- Sensors ------------------------------
devices["FCR"]						= counter()		-- N-011M
-- EWS ----------------------------------
devices["CMDS"]						= counter()		-- Counter Measures Dispensing System
devices["RWR"]						= counter()		-- Radar Warning Receiver (RWR)
-- Helmet
devices["HELMET"]					= counter() 
devices["HMCS"]						= counter() 	-- HMCS Interface

devices["AVIONICS"]						= counter() 	 
devices["MACROS"]						= counter() 	 
devices["N011M"]					= counter() 	
 
devices["SURA"]					= counter() 
	 
devices["CWS"]					= counter()
devices["SU34AV"]				= counter()
devices["SU34_MODE_BRIDGE"]		= counter()
devices["ECM_1"]				= devices["CMDS"]		-- old name, still used by RWR_init.lua and WeaponSystem.lua

