-- Su-34 settings

-- true  = no Su-33 / Flaming Cliffs needed
-- false = use the Su-33 flight model of Flaming Cliffs (only if SU34_EFM is false)
SU34_STANDALONE = true

-- true  = Su-30 HUD (Codename Flanker) in NAV mode, DCS HUD in the combat modes
-- false = DCS HUD in all modes
SU34_SU30_HUD = true

-- true  = own Su-34 flight model with fly-by-wire and landing gear (bin/SU34_EFM.dll)
-- false = old simple DCS flight model (fallback if something goes wrong)
SU34_EFM = true

-- true = write flight data to Saved Games/DCS/Logs/su34_test.csv (for tuning)
SU34_TESTLOG = true

FLANKERS = {}

FLANKERS["Su-30MKM"] = { NAME="Su-30MKM", DISPLAY_NAME="Su-34", ROLE="AA", UFC_TYPE='MK', is_FC3=true, BASE='MKI', is_CRDR=false, old = 54, external = true, multirole = true, IS_SU34 = true }
FLANKERS["Su-34"]     = FLANKERS["Su-30MKM"]
FLANKERS["Su-34_RFF"] = FLANKERS["Su-30MKM"]
FLANKERS["Su-34_AA"]  = FLANKERS["Su-30MKM"]
FLANKERS["Su-34_MR"]  = FLANKERS["Su-30MKM"]
