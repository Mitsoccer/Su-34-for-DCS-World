SU34_CHARTS = {
	{origin = {45.13, 34.27}, airfields = {"batumi", "kutaisi", "senaki", "sochi", "mozdok"},
		names = {"caucasus"}, half = 262144, bg = {"s34map_cauc_bg", 584000, -208000},
		quads = {{"s34map_cauc_w", 322144, -208144}, {"s34map_cauc_e", 846432, -208144}}},
	{origin = {35.02, 35.9}, airfields = {"incirlik", "aleppo", "hatay", "bassel", "palmyra", "adana"},
		names = {"syria"}, half = 262144, bg = {"s34map_syr_bg", 9000, -38000},
		quads = {{"s34map_syr_1", -253144, 224144}, {"s34map_syr_2", 271144, 224144}, {"s34map_syr_3", -253144, -300144}, {"s34map_syr_4", 271144, -300144}}},
	{origin = {26.17, 56.24}, airfields = {"minhad", "dubai", "bandar abbas", "khasab", "qeshm", "fujairah"},
		names = {"persian"}, half = 262144, bg = {"s34map_pg_bg", -174000, 195000},
		quads = {{"s34map_pg_1", -436144, 457144}, {"s34map_pg_2", 88144, 457144}, {"s34map_pg_3", -436144, -67144}, {"s34map_pg_4", 88144, -67144}}},
	{origin = {30.05, 31.24}, airfields = {"cairo", "el arish", "sharm", "hurghada", "abu suwayr", "fayed"},
		names = {"sinai"}, half = 262144, bg = {"s34map_sinai_bg", 220000, 70000},
		quads = {{"s34map_sinai_1", -42144, 332144}, {"s34map_sinai_2", 482144, 332144}, {"s34map_sinai_3", -42144, -192144}, {"s34map_sinai_4", 482144, -192144}}},
	{origin = {33.26, 44.22}, airfields = {"baghdad", "al asad", "balad", "kirkuk", "mosul", "erbil"},
		names = {"iraq"}, half = 262144, bg = {"s34map_iraq_bg", 211000, -34000},
		quads = {{"s34map_iraq_1", -51144, 228144}, {"s34map_iraq_2", 473144, 228144}, {"s34map_iraq_3", -51144, -296144}, {"s34map_iraq_4", 473144, -296144}}},
	{origin = {-52.47, -59.17}, airfields = {"mount pleasant", "stanley", "ushuaia", "rio gallegos", "rio grande", "punta arenas"},
		names = {"falkland", "south atlantic"}, half = 262144, bg = {"s34map_sa_bg", -415000, -13000},
		quads = {{"s34map_sa_1", -677144, 249144}, {"s34map_sa_2", -152856, 249144}, {"s34map_sa_3", -677144, -275144}, {"s34map_sa_4", -152856, -275144}}},
}

function su34_chart_for(name)
	name = string.lower(tostring(name or ""))
	for id, c in ipairs(SU34_CHARTS) do
		for _, n in ipairs(c.names) do
			if string.find(name, n, 1, true) then return id end
		end
	end
end

function su34_chart_at(lat, lon)
	if lat == nil or lon == nil then return end
	local best, bd
	for id, c in ipairs(SU34_CHARTS) do
		local d = (c.origin[1] - lat) ^ 2 + (c.origin[2] - lon) ^ 2
		if bd == nil or d < bd then best, bd = id, d end
	end
	if bd and bd < 9 then return best end
end

function su34_chart_by_airfields(names)
	local best, bs = nil, 0
	for id, c in ipairs(SU34_CHARTS) do
		local n = 0
		for _, a in ipairs(names) do
			a = string.lower(a)
			for _, k in ipairs(c.airfields) do
				if string.find(a, k, 1, true) then n = n + 1 break end
			end
		end
		if n > bs then best, bs = id, n end
	end
	return best
end
