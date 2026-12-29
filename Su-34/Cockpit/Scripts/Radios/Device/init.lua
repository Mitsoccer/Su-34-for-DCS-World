dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."command_defs.lua")
dofile(LockOn_Options.common_script_path.."tools.lua")
dofile(LockOn_Options.common_script_path..'Radio.lua')
dofile(LockOn_Options.script_path.."tools.lua")
dofile(LockOn_Options.script_path.."locale.lua")

debug_mode = false

max_presets = 10
freq_min = 10
freq_ranges = {
	{min = 30.0, max = 87.995},
	{min = 108.0, max = 173.995},
	{min = 225.0, max = 399.975}
}

presets1 = {}
presets2 = {}

local dev = GetSelf()
local sensor_data = get_base_data()

if get_aircraft_mission_data ~= nil then
  local  radio_from_mission = get_aircraft_mission_data("Radio")
  local  uvhf_radio = radio_from_mission[1]
  if uvhf_radio then
   for i = 1,max_presets do
	   msgDebug("new_freq="..tostring(uvhf_radio.channels[i]) )
	   presets1[i] = (uvhf_radio.channels[i] or 131.0 )
   end
  end
  local  uvhf_radio = radio_from_mission[2]
  if uvhf_radio then
   for i = 1,max_presets do
	   presets2[i] = (uvhf_radio.channels[i] or 131.0 )
   end
  end
  
end

local update_time_step = 0.02
make_default_activity(update_time_step)

local Radio_ID = 1

local RADIOMODE  = get_param_handle("RADIOMODE"..Radio_ID)  

local RADIO1POWER_STATE  = get_param_handle("VHF1POWER_STATE")
local RADIO2POWER_STATE  = get_param_handle("VHF2POWER_STATE")

local COM1CURPRESET  = get_param_handle("COM1CURPRESET")  
local COM2CURPRESET  = get_param_handle("COM2CURPRESET")  

local radio1curfreq  = get_param_handle("COM1CURFREQ")  
local radio2curfreq  = get_param_handle("COM2CURFREQ")  

local CURRENTRADIO  = get_param_handle("CURRENTRADIO")  
local radio1  = get_param_handle("COM1")  
local radio2  = get_param_handle("COM2")

local line1  = get_param_handle("RADIOLINE1")  
local line2  = get_param_handle("RADIOLINE2")

local RADIO1EDIT  = get_param_handle("RADIO1EDIT")  
local RADIO2EDIT  = get_param_handle("RADIO2EDIT")

local RADIO1BRT  = get_param_handle("RADIO1BRT")

local prev_inputFREQ1 = 0.0
local prev_inputFREQ2 = 0.0
local inputFREQ1 = ""
local inputFREQ2 = ""
local inputFREQ12 = ""
local inputFREQ22 = ""

dev:listen_command(device_radio.comm_menu) 

function SetRadioFreq(radio, value, mode)
	if RADIOMODE:get() == 1 then
		if radio == 1 then
			local new_freq = math.floor(value * 1E6)
			if mode == nil and presets1[ value] ~= nil then
				COM1CURPRESET:set(value)
				radio1curfreq:set(presets1[ value])
				new_freq = math.floor(presets1[ value] * 1E6)
			end
			if uhf1_radio then			
				uhf1_radio:set_frequency(new_freq)
			end				
		elseif radio == 2 then				
			local new_freq = math.floor(value * 1E6)
			if mode == nil and presets2[value] ~= nil then
				COM2CURPRESET:set(value)
				radio2curfreq:set(presets2[value])
				new_freq = math.floor(presets2[ value] * 1E6)
			end
			if  uhf2_radio then		
				uhf2_radio:set_frequency(new_freq)
			end				
		end
		
	elseif RADIOMODE:get() == 2 then
		if radio == 1 then	
				local txt_value = tostring(presets1[ COM1CURPRESET:get()])
				if string.len(txt_value) < 6 then
					if string.len(txt_value) == 3 then
						txt_value = txt_value .. '.'
					end
					txt_value = txt_value .. value
					if string.len(txt_value) > 3 then 
						inputFREQ12 = inputFREQ12 .. value
					end
				end
				inputFREQ1 = txt_value
				presets1[ COM1CURPRESET:get()] = tonumber(txt_value)
				radio1curfreq:set(presets1[COM1CURPRESET:get()])
		elseif radio == 2 then
				local txt_value = tostring(presets2[ COM2CURPRESET:get()])
				if string.len(txt_value) < 6 then
					if string.len(txt_value) == 3 then
						txt_value = txt_value .. '.'
					end
					txt_value = txt_value .. value
					if string.len(txt_value) > 3 then 
						inputFREQ22 = inputFREQ22 .. value
					end					
				end			
				inputFREQ2 = txt_value
				presets2[ COM2CURPRESET:get()] = tonumber(txt_value)
				radio2curfreq:set(presets2[COM2CURPRESET:get()])
		end
	end
end

function post_initialize()
	RADIO1EDIT:set(0)
	RADIO2EDIT:set(0)
	RADIOMODE:set(1)
	COM1CURPRESET:set(1)
	COM2CURPRESET:set(1)
	--************
	RADIO1BRT:set(1)
	CURRENTRADIO:set(1)
	-- ************
	radio1curfreq:set(presets1[ COM1CURPRESET:get()])
	radio2curfreq:set(presets2[ COM2CURPRESET:get()])
	-- ***********
	uhf1_radio = GetDevice(devices.UHF1_RADIO)
	uhf2_radio = GetDevice(devices.UHF2_RADIO)
	-- ***********
	SetRadioFreq(1, COM1CURPRESET:get())		
	SetRadioFreq(2, COM2CURPRESET:get())	
end

key_cmd = 0

function SetCommand(command, value)
  local cmd_offset = 522
  local command_offset = command + cmd_offset
 
	msgDebug("PTT command "..command )
	 if command_offset == device_radio.comm_menu then
		run_action(nil, Keys.SwitchToCommonDialog)
	 end
	
   if command_offset == 3544 then  -- Active Radio Selector Switch
		CURRENTRADIO:set(value + 1)
		msgDebug("PTT CURRENTRADIO "..CURRENTRADIO:get() )
		if RADIOMODE:get() == 1 then
			if CURRENTRADIO:get() == 1 then
				SetRadioFreq(1, COM1CURPRESET:get())
			else
				SetRadioFreq(2, COM2CURPRESET:get())
			end
		elseif RADIOMODE:get() == 2 then	
			if CURRENTRADIO:get() == 1 then
				RADIO1EDIT:set(1)
				RADIO2EDIT:set(0)
				presets2[ COM2CURPRESET:get()] = inputFREQ2
			else
				RADIO1EDIT:set(0)
				RADIO2EDIT:set(1)
				presets1[ COM1CURPRESET:get()] = inputFREQ1
			end
		end		
   end
 
	if (CURRENTRADIO:get() == 1 and RADIO1POWER_STATE:get() == 1) or (CURRENTRADIO:get() == 2 and RADIO2POWER_STATE:get() == 1) then

		if command_offset == 3528 and RADIOMODE:get() == 1 then 
				msgDebug("Radio Channel Cycle Radio=".. value )
				if CURRENTRADIO:get() == 1 then
					if value == 1 then 
						curpreset_val = COM1CURPRESET:get() + 1
						if curpreset_val > table.getn(presets1) then 
							curpreset_val = 1
						end
					elseif value == -1 then
						curpreset_val = COM1CURPRESET:get() - 1
						if curpreset_val < 1 then 
							curpreset_val = table.getn(presets1)
						end
					end
					COM1CURPRESET:set(curpreset_val)
					radio1curfreq:set(presets1[ COM1CURPRESET:get()])
	
				elseif CURRENTRADIO:get() == 2 then
					if value == 1 then 
						curpreset_val = COM2CURPRESET:get() + 1
						if curpreset_val > table.getn(presets1) then 
							curpreset_val = 1
						end
					elseif value == -1 then
						curpreset_val = COM2CURPRESET:get() - 1
						if curpreset_val < 1 then 
							curpreset_val = table.getn(presets1)
						end
					end
					COM2CURPRESET:set(curpreset_val)
					radio2curfreq:set(presets2[ COM2CURPRESET:get()])
				end	
				SetRadioFreq(CURRENTRADIO:get(), curpreset_val)
			end	
			
		if value == 1 then 
			if command_offset == 3531 then 
				msgDebug("Radio digit 1 ")
				SetRadioFreq(CURRENTRADIO:get(), 1)
			elseif command_offset == 3532 then 
				msgDebug("Radio digit 2 ")
				SetRadioFreq(CURRENTRADIO:get(), 2)
			elseif command_offset == 3533 then 
				msgDebug("Radio digit 3 ")
				SetRadioFreq(CURRENTRADIO:get(), 3)
		   elseif command_offset == 3534 then 
				msgDebug("Radio digit 4")
				SetRadioFreq(CURRENTRADIO:get(), 4)
		   elseif command_offset == 3535 then 
				msgDebug("Radio digit 5")
				SetRadioFreq(CURRENTRADIO:get(), 5)
		   elseif command_offset == 3536 then 
				msgDebug("Radio digit 6")
				SetRadioFreq(CURRENTRADIO:get(), 6)
		   elseif command_offset == 3537 then 
				msgDebug("Radio digit 7")
				SetRadioFreq(CURRENTRADIO:get(), 7)	
		   elseif command_offset == 3538 then 
				msgDebug("Radio digit 8")
				SetRadioFreq(CURRENTRADIO:get(), 8)					
			elseif command_offset == 3539 then 
				msgDebug("Radio digit 9")
				SetRadioFreq(CURRENTRADIO:get(), 9)
			elseif command_offset == 3540 then 
				msgDebug("Radio digit 0")	
				if RADIOMODE:get() == 2 then	
					SetRadioFreq(CURRENTRADIO:get(), 0)
				end
			elseif command_offset == 3020 + cmd_offset then 
				msgDebug("Radio Clear")
				if RADIOMODE:get() == 2 then
					if tonumber(inputFREQ1) == 0 or tonumber(inputFREQ2) == 0 then
						RADIOMODE:set(1)
						RADIO1EDIT:set(0)					
						RADIO2EDIT:set(0)
					end
					if CURRENTRADIO:get() == 1 then
						if tonumber(inputFREQ1) == 0 then
							presets1[ COM1CURPRESET:get()] = prev_inputFREQ1
							SetRadioFreq(1,  COM1CURPRESET:get()) 
						else
							presets1[ COM1CURPRESET:get()] = 0
							SetRadioFreq(1,0) 
						end
						inputFREQ1 = 0
						inputFREQ12 = 0
					else
						if tonumber(inputFREQ2) == 0 then
							presets2[ COM2CURPRESET:get()] = prev_inputFREQ2
							SetRadioFreq(1,  COM2CURPRESET:get()) 
						else
							presets2[ COM2CURPRESET:get()] = 0
							SetRadioFreq(2,0) 
						end
						inputFREQ2 = 0
						inputFREQ22 = 0
					end
				end	
			elseif command_offset == 3021 + cmd_offset then 
				msgDebug("Enter RADIOMODE="..RADIOMODE:get())
				if RADIOMODE:get() == 1 then
					RADIOMODE:set(2)
					if CURRENTRADIO:get() == 1 then
						prev_inputFREQ1 = presets1[ COM1CURPRESET:get()]
						presets1[ COM1CURPRESET:get()] = 0
						inputFREQ1 = 0
						inputFREQ12 = 0
						SetRadioFreq(1, 0)
					else
						prev_inputFREQ2 = presets2[ COM2CURPRESET:get()]
						presets2[ COM2CURPRESET:get()] = inputFREQ2
						inputFREQ2 = 0
						inputFREQ22 = 0
						SetRadioFreq(2, 0)
					end
				elseif RADIOMODE:get() == 2 then
					RADIOMODE:set(1)
					RADIO1EDIT:set(0)					
					RADIO2EDIT:set(0)
					inputFREQ12 = 0
					inputFREQ22 = 0
					if CURRENTRADIO:get() == 1 then
						if radio1curfreq:get() < 30  then
							presets1[ COM1CURPRESET:get()] = 30.0
							radio1curfreq:set(30.0)
						elseif radio1curfreq:get() > 399.975 then
							presets1[ COM1CURPRESET:get()] = 399.00
							radio1curfreq:set(399.00)
						end						
						SetRadioFreq(1, COM1CURPRESET:get())				
					else
						if radio2curfreq:get() < 30  then
							presets2[ COM2CURPRESET:get()] = 30.0
							radio2curfreq:set(30.00)
						elseif radio2curfreq:get() > 399.975 then
							presets2[ COM2CURPRESET:get()] = 399.00
							radio2curfreq:set(399.00)
						end						
						SetRadioFreq(2, COM2CURPRESET:get())				
					end
				end
			end
		    key_cmd = 1
		 else
			key_cmd = 0
		 end
	end
end

function update()
	local RadioSel = " "
	-- msgDebug("inputFREQ1="..inputFREQ1 )
	
	-- get_param_handle("inputFREQ1"):set(tostring(inputFREQ1))
	
	if RADIO1POWER_STATE:get() == 1 then
		if RADIOMODE:get() == 2 then
			if CURRENTRADIO:get() == 1 then
				RADIO1EDIT:set(1)
			else
				RADIO1EDIT:set(0)
			end
		end
		if CURRENTRADIO:get() == 1 then
			RadioSel = "*"
		end
		if RADIOMODE:get() == 2 and CURRENTRADIO:get() == 1 then
			part1 = 0
			part2 = 0
			-- if inputFREQ1 ~= nil and inputFREQ1 ~= "" then part1 = 1 * tonumber(inputFREQ1) end
			-- if inputFREQ12 ~= nil and inputFREQ12 ~= "" then part2 = 1 * tonumber(inputFREQ12) end
			part1 = 1 * tonumber(inputFREQ1)
			part2 = 1 * tonumber(inputFREQ12)
		else
			part1 = tonumber(radio1curfreq:get())
			part2 =  (math.fmod(part1, 1) * 100)
		end
		line1:set(string.format("%sCH-%02d %03d.%02d", RadioSel, COM1CURPRESET:get(), part1, part2))
	else
		line1:set("-")
	end
	local RadioSel = " "
	if RADIO2POWER_STATE:get() == 1 then
		if RADIOMODE:get() == 2 then
			if CURRENTRADIO:get() == 1 then
				RADIO2EDIT:set(0)
			else
				RADIO2EDIT:set(1)
			end
		end
	
		if CURRENTRADIO:get() == 2 then
			RadioSel = "*"
		end	
		if RADIOMODE:get() == 2 and CURRENTRADIO:get() == 2 then
			part1 = 0
			part2 = 0
			-- if inputFREQ2 ~= nil and inputFREQ2 ~= "" then part1 = 1 * tonumber(inputFREQ2) end
			-- if inputFREQ22 ~= nil and inputFREQ22 ~= "" then part2 = 1 * tonumber(inputFREQ2) end
			part1 = 1 * tonumber(inputFREQ2)
			part2 = 1 * tonumber(inputFREQ2)			
		else
			part1 = tonumber(radio2curfreq:get())
			part2 =  (math.fmod(part1,1) * 100)
		end
		line2:set(string.format("%sCH-%02d %03d.%02d", RadioSel, COM2CURPRESET:get(), part1,part2))		
	else
		line2:set("-")
	end

end

need_to_be_closed = false