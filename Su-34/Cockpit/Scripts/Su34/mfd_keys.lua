-- Keys around the five displays. One table for both sides: the pages draw their labels from it, the avionics
-- device runs the action behind the key. A key without an entry has no label and does nothing.
--   [key] = {label, action, parameter, value}   parameter == value: the label is boxed (function active)
--   keys: 1-6 top, 7-13 right (top to bottom), 14-20 left (top to bottom), 21-25 bottom (left to right)
--   "@" in a parameter name stands for the number of the display
SU34_TOP_KEYS = {"PFD", "ATK", "SYS", "NAV", "EW", "WPN"}

local AP, AT, MODE = "SU34FM_FM_AP_MODE", "SU34FM_FM_AT", "SU34_MODE"
local function modes(t)
	t[21] = {"A/A", "mode_aa", MODE, 2}
	t[22] = {"A/G", "mode_ag", MODE, 3}
	t[23] = {"NAV", "mode_nav", MODE, 1}
	return t
end
local function nav(t, here)
	t[14] = {"HSI", "page_hsi", here == "HSI"}
	t[15] = {"MAP", "page_map", here == "MAP"}
	t[16] = {"INF", "page_inf", here == "INF"}
	t[18] = {"RTE", "ap_route", AP, 4}
	t[19] = {"ALT", "ap_alt", AP, 2}
	t[20] = {"A/T", "at", AT, 1}
	t[7]  = {"WP+", "wp_next"}
	t[8]  = {"WP-", "wp_prev"}
	t[9]  = {"AUT", "wp_auto", "SU34_K_AUTO", 1}
	t[10] = {"DCT", "direct_near", "SU34_K_DCT", 1}
	t[12] = {"BR+", "brt_up"}
	t[13] = {"BR-", "brt_dn"}
	return t
end

SU34_KEYS = {
	PFD = {
		[14] = {"ALT", "ap_alt", AP, 2}, [15] = {"ATT", "ap_att", AP, 1}, [16] = {"LVL", "ap_level", AP, 3},
		[17] = {"RTE", "ap_route", AP, 4}, [18] = {"A/T", "at", AT, 1}, [19] = {"V+", "at_up"}, [20] = {"V-", "at_dn"},
		[7] = {"BR+", "brt_up"}, [8] = {"BR-", "brt_dn"}, [10] = {"OFF", "ap_off", AP, 0},
		[12] = {"WP+", "wp_next"}, [13] = {"WP-", "wp_prev"},
	},
	ATK = modes{
		[14] = {"EMIT", "radar", "SU34_RDR_ON", 1}, [15] = {"TV", "tv", "MFD_TV_ON", 1}, [16] = {"LAS", "laser", "SU34_K_LAS", 1},
		[17] = {"LOCK", "lock"}, [18] = {"CTR", "center"}, [19] = {"AZ+", "scan_up"}, [20] = {"AZ-", "scan_dn"},
		[7]  = {"T1", "target1", "SU34_WP_NUM", 1}, [8]  = {"T2", "target2", "SU34_WP_NUM", 2}, [9]  = {"T3", "target3", "SU34_WP_NUM", 3},
		[10] = {"T4", "target4", "SU34_WP_NUM", 4}, [11] = {"T5", "target5", "SU34_WP_NUM", 5}, [12] = {"T6", "target6", "SU34_WP_NUM", 6},
	},
	RDR = modes{
		[14] = {"EMIT", "radar", "SU34_RDR_ON", 1}, [17] = {"LOCK", "lock"}, [18] = {"CTR", "center"},
		[19] = {"AZ+", "scan_up"}, [20] = {"AZ-", "scan_dn"},
		[7] = {"BVR", "aa_bvr"}, [8] = {"VS", "aa_vs"}, [9] = {"BORE", "aa_bore"}, [10] = {"HMS", "aa_hms"},
		[12] = {"Z+", "zoom_in"}, [13] = {"Z-", "zoom_out"},
	},
	TV = modes{
		[14] = {"TV", "tv", "MFD_TV_ON", 1}, [15] = {"IR", "night_tv", "MODE_NIGHT_TV_TXT", 1}, [16] = {"LAS", "laser", "SU34_K_LAS", 1},
		[17] = {"LOCK", "lock"}, [18] = {"CTR", "center"}, [19] = {"SZ+", "scan_up"}, [20] = {"SZ-", "scan_dn"},
		[7] = {"EMIT", "radar", "SU34_RDR_ON", 1}, [12] = {"Z+", "zoom_in"}, [13] = {"Z-", "zoom_out"},
	},
	SYS = {
		[21] = {"FUEL", "tab_fuel", "SU34_K_FUEL@", 1}, [22] = {"AAR", "tab2", "SU34_SYS_TAB@", 2}, [23] = {"ECS", "tab3", "SU34_SYS_TAB@", 3},
		[24] = {"HYD", "tab4", "SU34_SYS_TAB@", 4}, [25] = {"CFG", "tab5", "SU34_SYS_TAB@", 5},
		[14] = {"FCS", "tab7", "SU34_SYS_TAB@", 7}, [15] = {"ELEC", "tab8", "SU34_SYS_TAB@", 8},
		[19] = {"BR+", "brt_up"}, [20] = {"BR-", "brt_dn"},
		[7] = {"PRB", "probe", "SU34_PROBE", 1}, [8] = {"FL+", "flap_dn"}, [9] = {"FL-", "flap_up"},
		[10] = {"BRK", "airbrake", "SU34FM_AIRBRAKE", 1}, [11] = {"CHT", "chute"}, [13] = {"LGT", "lights"},
	},
	HSI = nav({[22] = {"S+", "hsi_up"}, [23] = {"S-", "hsi_dn"}}, "HSI"),
	MAP = nav({[22] = {"S+", "map_up"}, [23] = {"S-", "map_dn"}}, "MAP"),
	INF = nav({[21] = {"WPT", "inf_wpt", "SU34_INF_TAB", 1}, [22] = {"APT", "inf_apt", "SU34_INF_TAB", 2},
	           [23] = {"UP", "inf_up"}, [24] = {"DN", "inf_dn"}, [25] = {"SEL", "inf_sel"}}, "INF"),
	EW = {
		[14] = {"ECM", "ecm", "SU34_K_ECM", 1}, [15] = {"CHF", "chaff"}, [16] = {"FLR", "flare"},
		[7] = {"RUN", "cm_start", "SU34_CM_RUN", 1}, [8] = {"STP", "cm_stop"}, [9] = {"PR+", "cm_next"}, [10] = {"PR-", "cm_prev"}, [11] = {"MOD", "cm_mode"},
		[19] = {"BR+", "brt_up"}, [20] = {"BR-", "brt_dn"},
		[21] = {"AIR", "rwr_air", "RWRAIR", 1}, [22] = {"SEA", "rwr_sea", "RWRSEA", 1},
		[23] = {"SAM", "rwr_sam", "RWRSAM", 1}, [24] = {"EWR", "rwr_ewr", "RWREWR", 1},
	},
	WPN = modes{
		[14] = {"NEXT", "weapon"}, [15] = {"GUN", "gun"}, [16] = {"QTY", "ripple_n"}, [17] = {"INT", "ripple_t"},
		[20] = {"JET", "jettison", "SU34_K_JETT", 1},
		[7] = {"EMIT", "radar", "SU34_RDR_ON", 1}, [8] = {"TV", "tv", "MFD_TV_ON", 1}, [9] = {"LAS", "laser", "SU34_K_LAS", 1},
		[12] = {"BR+", "brt_up"}, [13] = {"BR-", "brt_dn"},
	},
}
