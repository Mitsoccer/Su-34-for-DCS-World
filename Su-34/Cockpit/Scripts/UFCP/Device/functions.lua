-- dofile(LockOn_Options.script_path.."avionics/avAvionics/avAvionics_sensor_data.lua")	-- DCS - get_base_data()	
dofile(LockOn_Options.script_path.."tools.lua")

local Terrain			= require('terrain')
local sensor_data 		= get_base_data()
 	
-- calculates the haversine formula distance (m) between latitude,longitude pairs x1,y1 and x2,y2
local function haversine(x1, y1, x2, y2)
    local r=0.017453292519943295769236907684886127;
    local x1= x1*r; local x2= x2*r; local y1= y1*r; local y2= y2*r; local dy = y2-y1; local dx = x2-x1;
    local a = math.pow(math.sin(dx/2),2) + math.cos(x1) * math.cos(x2) * math.pow(math.sin(dy/2),2);
    local c = 2 * math.asin(math.sqrt(a));
    local d = 6372800 * c;
    return d;
end

-- calculates the "forward azimuth" bearing of a great circle route from x1,y1 to x2,y2 in true heading degrees
local function forward_azimuth_bearing(x1,y1,x2,y2)
    local lat1r = math.rad(x1)
    local lon1r = math.rad(y1)
    local lat2r = math.rad(x2)
    local lon2r = math.rad(y2)

    local y = math.sin(lon2r-lon1r) * math.cos(lat2r)
    local x = math.cos(lat1r)*math.sin(lat2r) - math.sin(lat1r)*math.cos(lat2r)*math.cos(lon2r-lon1r)
    local brng = math.deg(math.atan2(y, x))

    return brng
end

function get_dest_data(x1, y1, x2, y2)
	local point1 = lo_to_geo_coords(x1, y1)
	local point2 = lo_to_geo_coords(x2, y2)
	local abstime = get_absolute_model_time()
	local hours12 = abstime / 3600.0
	if hours12>12.0 then
		hours12 = hours12 - 12.0
	end
	local int,frac = math.modf(hours12)
	return { 
		hdg 	 = true_bearing_deg_from_xz(x1, y1, x2, y2),
		distance = haversine(point1.lat, point1.lon, point2.lat, point2.lon) / 1000,
		eta      = string.format("%0d  %02d  %02d",  hours12, frac * 60, frac)
	}
end

--******************************

function calc_hud_wpt(x,y )
 
	local f_x_bearing,f_y_curpitch,distance,m_alt,los,v_angle,m_x,m_y = calc_hud_point(	x, y, "meter")
	return f_x_bearing, f_y_curpitch
end

function calc_hud_point(point_x, point_y, coord_form)	--coord_form -meter,seconds,decimal,mgrs
	
	self_loc_x , own_alt, self_loc_y = sensor_data.getSelfCoordinates()
	
	
	local own_x = self_loc_x
	local own_y = self_loc_y
	
	if 	point_x == nil or point_y == nil or own_x == nil or own_y == nil then
		return
	end
	local route={}
	route[1]={x=own_x, y=own_y} --pos of plane

	local wp_lat, wp_lat_h, wp_lat_m, wp_lat_s
	local wp_long,wp_long_h,wp_long_m,wp_long_s
	
	local wp_lat_point, wp_long_point
	
	if coord_form == "decimal" or coord_form == "seconds" then
	----
		wp_lat_h = tonumber(string.sub(point_x, 1, 2) .. ".")
		wp_lat_m = (tonumber(string.sub(point_x, 3, 4)))/60 
		if coord_form == "seconds" then
			wp_lat_s = (tonumber(string.sub(point_x, 5, 6)))/3600
		elseif coord_form == "decimal" then
			wp_lat_s = (tonumber("0." ..string.sub(point_x, 5, 7)))*60/3600
		end
	wp_lat=wp_lat_h + wp_lat_m +wp_lat_s
		
	----	
		wp_long_h = tonumber(string.sub(point_y, 1, 2) .. ".")
		wp_long_m = (tonumber(string.sub(point_y, 3, 4)))/60 
		if coord_form == "seconds" then
			wp_long_s = (tonumber(string.sub(point_y, 5, 6)))/3600
		elseif coord_form == "decimal" then
			wp_long_s = (tonumber("0." .. string.sub(point_y, 5, 7)))*60/3600
		end
	wp_long=wp_long_h + wp_long_m +wp_long_s
	
	----
	wp_lat_point, wp_long_point = Terrain.convertLatLonToMeters(wp_lat, wp_long)
	
	elseif coord_form == "meter" then
		
		wp_lat_point=point_x
		wp_long_point=point_y
		
	elseif coord_form == "mgrs"	then
	
	end

	route[2]={x=wp_lat_point,y=wp_long_point}	
	
	local wp_height = math.floor(Terrain.GetHeight(wp_lat_point, wp_long_point) + 0.5)
	
	local curheading	=	-((1.0006 * math.deg(sensor_data.getHeading()))-360)
	local curpitch 		=	-(math.deg(sensor_data.getPitch()))
	local curbank 		= 	(math.deg(sensor_data.getRoll()))
	local curbaroalt	= 	own_alt
	local bearing
	local distance
	
	for index = 1, #route-1, 1 do
		local diffX = (route[index + 1].y - route[index].y)
		local diffY = (route[index + 1].x - route[index].x)
		bearing  = math.deg(math.atan(diffX / diffY))
		distance = math.sqrt(diffX*diffX + diffY *diffY)
		
		if diffY > 0 and diffX > 0 then 	--west of object
			bearing=  bearing-curheading 
		elseif diffY < 0 and diffX > 0 then --north of object
			bearing=(bearing +180)-curheading
		elseif diffY < 0 and diffX < 0 then	--east of object
			bearing=bearing+180 -curheading													
		elseif diffY > 0 and diffX < 0 then  --south of object
			bearing=bearing +360 -curheading 
		end
	end
 
		local f_x_bearing
		local f_y_curpitch
		
		f_viewangel= -(math.deg(math.atan((curbaroalt - wp_height)/distance)))
		curpitch = curpitch + f_viewangel
		
		curbank = curbank * -1	
		f_x_bearing= (bearing*math.cos(math.rad(curbank)))+ (curpitch*math.sin(math.rad(curbank)))
		f_y_curpitch= (-bearing*math.sin(math.rad(curbank)))+ (curpitch*math.cos(math.rad(curbank)))
 
		if f_x_bearing > 180 then
			f_x_bearing=f_x_bearing-360
		elseif f_x_bearing < -180 then
			f_x_bearing=f_x_bearing+360
		end
 
	return f_x_bearing,f_y_curpitch,distance,wp_height,los,f_viewangel,wp_lat_point,wp_long_point
end


function calc_hud_point_xy(wp_height, bearing, distance)
	
	self_loc_x , own_alt, self_loc_y = sensor_data.getSelfCoordinates()
	
	local own_x = self_loc_x
	local own_y = self_loc_y
 
	local curheading	=	-((1.0006 * math.deg(sensor_data.getHeading()))-360)
	local curpitch 		=	-(math.deg(sensor_data.getPitch()))
	local curbank 		= 	(math.deg(sensor_data.getRoll()))
	local curbaroalt	= 	own_alt
  
	local f_x_bearing
	local f_y_curpitch
	
	f_viewangel= -(math.deg(math.atan((curbaroalt - wp_height) / distance)))
	curpitch = curpitch + f_viewangel
	
	curbank = curbank * -1	
	f_x_bearing = (bearing * math.cos(math.rad(curbank)))+ (curpitch*math.sin(math.rad(curbank)))
	f_y_curpitch = (-bearing * math.sin(math.rad(curbank)))+ (curpitch*math.cos(math.rad(curbank)))

	-- if f_x_bearing > 180 then
		-- f_x_bearing=f_x_bearing-360
	-- elseif f_x_bearing < -180 then
		-- f_x_bearing=f_x_bearing+360
	-- end

	return f_x_bearing,f_y_curpitch 
end


function calc_bearing(mrk_loc_x,mrk_loc_y,self_loc_x,self_loc_y)
	
	local self_head_deg		= -((math.deg(sensor_data.getHeading()))-360)
	
	local diffX = mrk_loc_y - self_loc_y
	local diffY = mrk_loc_x - self_loc_x
	
	local bearing = math.deg(math.atan(diffX / diffY))
	local distance=math.sqrt(diffX*diffX + diffY *diffY)

	if diffY > 0 and diffX > 0 then 	--west of object
		bearing=  bearing - self_head_deg
	elseif diffY < 0 and diffX > 0 then --north of object
		bearing=(bearing +180) - self_head_deg
	elseif diffY < 0 and diffX < 0 then	--east of object
		bearing=bearing+180 - self_head_deg													
	elseif diffY > 0 and diffX < 0 then  --south of object
		bearing=bearing +360 - self_head_deg
	end
	
	return bearing
end

