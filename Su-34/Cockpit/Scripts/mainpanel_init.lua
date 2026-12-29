dofile(LockOn_Options.script_path.."../../config.lua")
local gettext = require("i_18n")
_ = gettext.translate

aircraft_type = ""
if get_aircraft_type ~= nil then
	aircraft_type = get_aircraft_type()
end
 
shape_name   	   = "Cockpit_Su-30MK"

FLANKER_Cfg = FLANKERS[aircraft_type]

local is_su34 = FLANKER_Cfg ~= nil and FLANKER_Cfg.IS_SU34 == true
if is_su34 then
	shape_name = "Cockpit_Su-34"
end

is_EDM			 = true
new_model_format = true
-- simplify_cockpit = false

ambient_light    = {255,255,255}
ambient_color_day_texture    = {72, 100, 255}
ambient_color_night_texture  = {150, 68, 18}
ambient_color_from_devices   = {120, 62, 22}
ambient_color_from_panels	 = {110, 57, 20}
 
dusk_border			= 0.4
draw_pilot			= true
simplify_cockpit 	= false
enable_commands_log = true
 
cockpit_local_point = {7.59,0.975, -0.016}
if is_su34 then
	cockpit_local_point = {8.0, 1.305, -0.435}   -- from Su-34/Views/Su-34.lua
end

seat_points = 
{
[1] = {point = {0.1, 0, 0.015	}},
}

-- external_model_canopy_arg = 38

use_external_views = false
render_debug_info  = false
render_target_always    = true
day_texture_set_value   = 0.0
night_texture_set_value = 0.1

local controllers = LoRegisterPanelControls()
 
mirrors_data = 
{ 
	center_point = {0.572, -0.1155, 0.0788},
	width  = 1.2186,
	aspect = 3.597,
	rotation = math.rad(0),
	animation_speed = 2.0,
    near_clip		= 0.1;
    middle_clip		= 10;
    far_clip		= 60000;
	arg_value_when_on = 1.0;
}
 
MFD1SCREEN                      = CreateGauge("parameter")
MFD1SCREEN.arg_number		    = 6000
MFD1SCREEN.input				= {-1, 1}
MFD1SCREEN.output			    = {-1, 1}
MFD1SCREEN.parameter_name		= "MFD1SCREEN"
 
-- Steuerknueppel im Cockpit.
-- Das Modell hatte die Animation auf den Argumenten 71/74, die DCS selbst
-- anders belegt (Achsen vertauscht). PATCH_COCKPIT.bat legt sie im Modell auf
-- die freien Argumente 971 (links/rechts, +1 = rechts) und
-- 974 (vor/zurueck, +1 = gezogen). Die Werte kommen aus su34_avionics.lua.
StickRoll                           = CreateGauge("parameter")
StickRoll.arg_number                = 971
StickRoll.parameter_name            = "SU34_STICK_ROLL"
StickRoll.input                     = {-1, 1}
StickRoll.output                    = {-1, 1}

StickPitch                          = CreateGauge("parameter")
StickPitch.arg_number               = 974
StickPitch.parameter_name           = "SU34_STICK_PITCH"
StickPitch.input                    = {-1, 1}
StickPitch.output                   = {-1, 1}

Pilot1Body                          = CreateGauge()
Pilot1Body.arg_number    	        = 540
Pilot1Body.input				    = {0.0 , 1.0}
Pilot1Body.output			        = {0.0 , 1.0}
Pilot1Body.controller		        = controllers.pilot_draw

Pilot2Body                          = CreateGauge()
Pilot2Body.arg_number    	        = 542
Pilot2Body.input				    = {0.0 , 1.0}
Pilot2Body.output			        = {0.0 , 1.0}
Pilot2Body.controller		        = controllers.pilot_draw

Sura_arg                       	= CreateGauge("parameter")
Sura_arg.arg_number            	= 545
Sura_arg.parameter_name        	= "HMSMOUNT"
Sura_arg.input                 	= {0, 1}
Sura_arg.output                	= {0, 1}

Sura_visor_arg                  = CreateGauge("parameter")
Sura_visor_arg.arg_number       = 546
Sura_visor_arg.parameter_name   = "HELMETRETICAL"
Sura_visor_arg.input            = {0, 1}
Sura_visor_arg.output           = {0, 1}


ShowCurtain_arg                  = CreateGauge("parameter")
ShowCurtain_arg.arg_number       = 613
ShowCurtain_arg.parameter_name   = "ShowCurtain"
ShowCurtain_arg.input            = {0, 1}
ShowCurtain_arg.output           = {0, 1}
 
-- canopy_state  				= CreateGauge("external_arg")
-- canopy_state.external_arg	= 38
-- canopy_state.arg_number		= 181
-- canopy_state.input			= {0,1}
-- canopy_state.output			= {0,1}

sm_extra  				= CreateGauge("external_arg")
sm_extra.external_arg	= 619
sm_extra.arg_number		= 619
sm_extra.input			= {0,1}
sm_extra.output			= {0,1}

sm_extra1  				= CreateGauge("external_arg")
sm_extra1.external_arg	= 620
sm_extra1.arg_number	= 620
sm_extra1.input			= {0,100}
sm_extra1.output		= {0,100}
 
need_to_be_closed = true	 -- close lua state after initialization

-- Z_test =
-- {
	-- near = 0.05,
	-- far  = 4.0,
-- }

dofile(LockOn_Options.common_script_path.."tools.lua")
 
if aircraft_type == _("Su-30SM") or aircraft_type == _("Su-30SM-AG") or aircraft_type == _("Su-30SM-MC") then
	livery = get_livery_setting_from_plugin("FlankerEx","CPLocalList_Su-30SM")
elseif aircraft_type == _("Su-30MKA") or aircraft_type == _("Su-30MKA-AG") then
	livery = get_livery_setting_from_plugin("FlankerEx","CPLocalList_Su-30MKA")
elseif aircraft_type == _("Su-30MKI") or aircraft_type == _("Su-30MKI-AG") then
	livery = get_livery_setting_from_plugin("FlankerEx","CPLocalList_Su-30MKI")
elseif (aircraft_type == _("Su-30MKM") or aircraft_type == _("Su-30MKM-AG")) and shape_name ~= "Cockpit_Su-34" then
	livery = get_livery_setting_from_plugin("FlankerEx","CPLocalList_Su-30MKM")	
end
  
