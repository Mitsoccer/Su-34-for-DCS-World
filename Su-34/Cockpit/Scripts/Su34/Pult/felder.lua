-- Side-console control panels (one per crew member). The keys are the ones of the 3D model:
-- 1-9 left column, 10-18 right column (both top to bottom), 19-24 bottom row. Key 25 is blank in the real cockpit.
-- {painted label in Latin letters, page title}
SU34_PULT_PAGES = {
	{"RTS", "RADIO NAV"},    {"KOR", "POSITION"},    {"NAV", "NAVIGATION"},
	{"GSV", "FORMATION"},    {"SAU", "AUTOPILOT"},   {"BU",  "COMBAT CTL"},
	{"KSS", "COMMS"},        {"NVD", "TARGETING"},   {"PDG", "PREPARATION"},
	{"OBR", "RADAR"},        {"BZP", "AIR-GROUND"},  {"BZV", "AIR-AIR"},
	{"REP", "CMDS / ECM"},          {"REK", "EMITTERS"},    {"OVP", "OPTICS"},
	{"GO",  "HYDRAULICS"},   {"GD",  "ENGINES"},     {"BKR", "SELF-TEST"},
}
SU34_PULT_BOTTOM = {[19] = "Cursor left", [20] = "Enter: run the selected field", [21] = "Cursor right",
	[22] = "Display dimmer", [23] = "Display brighter", [24] = "Copy this page to the other panel"}
-- Number formats of the fields. DCS turns every text that looks like a number into a number, and drawing that with
-- "%s" crashes the game. So numbers are always sent as numbers, with one of these formats.
SU34_PULT_FMT = {"%.0f", "%.1f", "%.2f", "%.3f", "%03.0f"}
-- command base + key number, device SU34AV. Same number range as the pilot's display keys.
SU34_PULT_CMD  = {L = 3600, R = 3700}
SU34_PULT_ARG  = {L = 1400, R = 1500}
SU34_MFD_KEYS  = {[2] = 3300, [3] = 3400, [4] = 3500}   -- bezel keys of the displays on the right
