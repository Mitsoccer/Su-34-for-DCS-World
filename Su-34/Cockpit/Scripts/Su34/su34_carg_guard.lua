if SU34_CARG_RAW == nil and get_cockpit_draw_argument_value ~= nil and get_model_time ~= nil then
	SU34_CARG_RAW = get_cockpit_draw_argument_value
	local t0
	get_cockpit_draw_argument_value = function(n)
		local t = get_model_time()
		if t0 == nil then t0 = t end
		if t - t0 < 2 then return 0 end
		return SU34_CARG_RAW(n)
	end
end
