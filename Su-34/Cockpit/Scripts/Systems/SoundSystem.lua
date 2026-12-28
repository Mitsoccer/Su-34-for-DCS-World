-- **************************************************** 
-- Sound System
-- ****************************************************
show_debug_info = false
Cockpit_Sounds = nil

-- Sounds 
Alertes_Sounds ={	
	sound_overG = {},
}


function createInternal(sound_host, sdef_name)
	return sound_host:create_sound("Cockpit/" .. sdef_name)
end

function createExternal(sound_host, sdef_name)
	return sound_host:create_sound("Cockpit/" .. sdef_name)
end

 
function createAlerte(sound_host, sdef_name)
	clanguage = LockOn_Options.cockpit_language
	if clanguage == 'russian' or clanguage == 'native' then
		 return sound_host:create_sound("Cockpit/Alertes/RU/" .. sdef_name)
	else
		return sound_host:create_sound("Cockpit/Alertes/EN/" .. sdef_name)
	end
end

function createInternalLoop(sound_host, start_sound_length, sdef_name_start, sdef_name_loop, sdef_name_end)
    
    start_length_ = start_sound_length or 0
	
	if sdef_name_start then
		sound_start_ = createInternal(sound_host, sdef_name_start)
	else
		sound_start_ = nil
	end
	sound_loop_ = createInternal(sound_host, sdef_name_loop)
	
	if sdef_name_end then
    sound_end_ = createInternal(sound_host, sdef_name_end)
	else
		sound_end_ = nil
	end	
    
	return {
		startLength = start_length_,
		timePlaying = 0,
		isPlaying = false,
		sound_start = sound_start_,
		sound_loop = sound_loop_,
		sound_end = sound_end_,
	}
end

function createExternalLoop(sound_host, start_sound_length, sdef_name_start, sdef_name_loop, sdef_name_end)
	start_length_ = start_sound_length or 0
	
	if sdef_name_start then
		sound_start_ = createExternal(sound_host, sdef_name_start)
	else
		sound_start_ = nil
	end
	
	sound_loop_ = createExternal(sound_host, sdef_name_loop)
	
	if sdef_name_end then
		sound_end_ = createExternal(sound_host, sdef_name_end)
	else
		sound_end_ = nil
	end	
	
	return {
		startLength = start_length_,
		timePlaying = 0,
		isPlaying = false,
		sound_start = sound_start_,
		sound_loop = sound_loop_,
		sound_end = sound_end_,
	}
end

function updateSoundParameters(sound, pitch, gain, lowpass)
	if sound then
		sound:update(pitch, gain, lowpass)
	end
end

function stopSound(sound)	
	if sound and sound:is_playing() then
		sound:stop()		
	end	
end

function playSoundOnce(sound)
	if sound then
		if sound:is_playing() then 
			sound:stop() 
		end		
		sound:play_once()
	-- else 
		-- print_message_to_user("ERROR: No sound")	
	end	
end

function stopLoopSound(loopSound, playEndSound)
	stopSound(loopSound.sound_start)
	stopSound(loopSound.sound_loop)
	loopSound.isPlaying = false
	loopSound.timePlaying = 0
	if playEndSound then
		playSoundOnce(loopSound.sound_end)
	end
end

function updateLoopSoundParameters(loopSound, pitch, gain, lowpass)
	updateSoundParameters(loopSound.sound_start, pitch, gain, lowpass)
	updateSoundParameters(loopSound.sound_loop, pitch, gain, lowpass)
	updateSoundParameters(loopSound.sound_end, pitch, gain, lowpass)
end

function playSoundOnceFromParam(param, sound)
	if param:get() > -999 then
		if sound then
			if sound:is_playing() then 
				sound:stop() 
			end
			if param:get() ~= 0 then
				sound:play_once()				
			end
		end
		param:set(-999)
	end
end

function playLoopingSound(loopSound)

	if (loopSound) then
		loopSound:play_continue()
	-- else 
		-- print_message_to_user("ERRORplayLoopingSound: no sound")
	end		
end

function playLoopingSound2(sound_loop)	
	
	sound_loop:play_continue()

end

function stopLoopingSound2(sound_loop)	
	if sound_loop ~= nil then 
		if sound_loop:is_playing() then 		
			sound_loop:stop() 
		end	
	end	
end

function playLoopingSoundFromParam(param, loopSound)
	if param == nil then
		loopSound.sound_loop:play_continue()
		return
	end

	if param:get() > -999 then
		if loopSound then
			if param:get() == 0 and loopSound.isPlaying then
				--Stop command given
				stopLoopSound(loopSound, true)
			elseif param:get() ~= 0 then
				--Play command given
				if loopSound.isPlaying then
					-- first stop if playing
					stopLoopSound(loopSound)
				end
				
				if loopSound.sound_start then
					loopSound.sound_start:play_once()
				else
					loopSound.sound_loop:play_continue()
				end
				loopSound.isPlaying = true

			end
		end
		param:set(-999)
	else
        --no sound command given, manage start/looping sound
		if loopSound.isPlaying then
			loopSound.timePlaying = loopSound.timePlaying + dt
			
			if loopSound.sound_start and loopSound.sound_start:is_playing() then
				if loopSound.timePlaying > (loopSound.startLength - dt) then					
					loopSound.sound_loop:play_continue()
				end
				if loopSound.timePlaying > loopSound.startLength then
					loopSound.sound_start:stop()
					loopSound.sound_loop:play_continue()
				end
			else
				loopSound.sound_loop:play_continue()
			end
		end
	end
end

function InitializeSoundSystem()
	if create_sound_host ~= nil then 

		Cockpit_Sounds = create_sound_host("COCKPIT", "HEADPHONES",0,0,0)
		ext_sh = create_sound_host("COCKPIT_ARMS", "3D",0,0,0)
		
		-- Alarm sounds
		Alertes_Sounds.Altitude = createAlerte(Cockpit_Sounds, "Altitude")
		Alertes_Sounds.AngleOfAttackOverLimit = createAlerte(Cockpit_Sounds, "AngleOfAttackOverLimit")
		Alertes_Sounds.audio_notification = createAlerte(Cockpit_Sounds, "audio_notification")
		Alertes_Sounds.bingoFuel = createAlerte(Cockpit_Sounds, "bingoFuel")
		Alertes_Sounds.Board = createAlerte(Cockpit_Sounds, "Board")
		Alertes_Sounds.BrakingParachute = createAlerte(Cockpit_Sounds, "BrakingParachute")
		Alertes_Sounds.CloseCanopy = createAlerte(Cockpit_Sounds, "CloseCanopy")
		Alertes_Sounds.ControlManually = createAlerte(Cockpit_Sounds, "ControlManually")
		Alertes_Sounds.FCSFailure = createAlerte(Cockpit_Sounds, "FCSFailure")
		Alertes_Sounds.FlightControls = createAlerte(Cockpit_Sounds, "FlightControls")
		Alertes_Sounds.FuelSix = createAlerte(Cockpit_Sounds, "FuelSix")
		Alertes_Sounds.FuelFifteen = createAlerte(Cockpit_Sounds, "FuelFifteen")
		Alertes_Sounds.Gears = createAlerte(Cockpit_Sounds, "Gears")
		Alertes_Sounds.GOverLimit = createAlerte(Cockpit_Sounds, "GOverLimit")
		Alertes_Sounds.GPSFailure = createAlerte(Cockpit_Sounds, "GPSFailure")
		Alertes_Sounds.HydrolicsFailure = createAlerte(Cockpit_Sounds, "HydrolicsFailure")
		Alertes_Sounds.LeftEngineFire = createAlerte(Cockpit_Sounds, "LeftEngineFire")
		Alertes_Sounds.LookMFWS = createAlerte(Cockpit_Sounds, "LookMFWS")
		--Alertes_Sounds.MaximumAngleOfAttack = createAlerte(Cockpit_Sounds, "MaximumAngleOfAttack")
		Alertes_Sounds.MaximumAngleOfYaw = createAlerte(Cockpit_Sounds, "MaximumAngleOfYaw")
		Alertes_Sounds.MaximumSpeed = createAlerte(Cockpit_Sounds, "MaximumSpeed")
		Alertes_Sounds.RefuelAccepted = createAlerte(Cockpit_Sounds, "RefuelAccepted")
		Alertes_Sounds.RefuelEnd = createAlerte(Cockpit_Sounds, "RefuelEnd")
		Alertes_Sounds.RightEngineFire = createAlerte(Cockpit_Sounds, "RightEngineFire")
		Alertes_Sounds.RPMLeftEngine = createAlerte(Cockpit_Sounds, "RPMLeftEngine")
		Alertes_Sounds.RPMRightEngine = createAlerte(Cockpit_Sounds, "RPMRightEngine")
		Alertes_Sounds.VoiceDataEquipmentInService = createAlerte(Cockpit_Sounds, "VoiceDataEquipmentInService")
		Alertes_Sounds.StallWarning = createAlerte(Cockpit_Sounds, "StallWarning")
		Alertes_Sounds.StallHornSM = createAlerte(Cockpit_Sounds, "StallHornSM")
		Alertes_Sounds.StallHornMK = createAlerte(Cockpit_Sounds, "StallHornMK")

		
		-- Internal sounds
		Alertes_Sounds.LeveMove1 = createInternal(ext_sh, "LeveMove1")
		
		for i=0,9 do
			Alertes_Sounds["N"..i] = createAlerte(Cockpit_Sounds, tostring(i))
		end
		
	end
end    