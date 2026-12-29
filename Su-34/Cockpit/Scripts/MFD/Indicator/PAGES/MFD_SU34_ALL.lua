local P = LockOn_Options.script_path.."MFD/Indicator/PAGES/"
for _, f in ipairs({"MFD_BASE", "OFF", "MFD_SU34ADI", "MFD_SU34HSI", "MFD_SU34SYS", "MFD_SU34SMS", "MFD_SU34MAP", "MFD_SU34INF", "MFD_SU34BLK2", "MFD_SU34BLK5", "MFD_SU34RDR", "MFD_SU34TV"}) do
	dofile(P..f..".lua")
end
