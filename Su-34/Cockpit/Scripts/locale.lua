dofile(LockOn_Options.common_script_path.."tools.lua")
localize_table = {}
 
dofile(LockOn_Options.script_path.."l10n/ru.lua")
dofile(LockOn_Options.script_path.."l10n/en.lua")

aircraft_type = get_aircraft_type()

function getLocale(str)
 	livery = ''
	if aircraft_type == "Su-30SM" then
		livery = get_livery_setting_from_plugin("FlankerEx","CPLocalList_Su-30SM")
	elseif aircraft_type == "Su-30MKA" then
		livery = get_livery_setting_from_plugin("FlankerEx","CPLocalList_Su-30MKA")
	elseif aircraft_type == "Su-30MKI" then
		livery = get_livery_setting_from_plugin("FlankerEx","CPLocalList_Su-30MKI")
	elseif aircraft_type == "Su-30MKM" then
		livery = get_livery_setting_from_plugin("FlankerEx","CPLocalList_Su-30MKM")	
	end

	language = "EN"
	clanguage = LockOn_Options.cockpit_language
	if clanguage == 'russian' or clanguage == 'native' then
		language = "EN"   -- Su-34: English displays only
	end	
	
	if	localize_table[language] == nil then
		return str
	else
		if localize_table[language][str] == nil then
			return str
		end
		return localize_table[language][str]
	end
	return '/'
end

 
