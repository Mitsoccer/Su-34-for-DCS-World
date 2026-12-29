-- Su-34 mod: FC3 base profile (unchanged) plus FlankerEx MFD commands.
-- The device ids and command names come from the FlankerEx cockpit scripts.
-- This mod's own copy of the cockpit scripts, two folders up from here:
--   Su-34/Input/Su-34/keyboard/  ->  Su-34/Cockpit/Scripts/
-- It used to name the FlankerEx folder directly, which meant the bindings only
-- resolved on a machine where that folder had exactly the expected name.
local cockpit = folder.."../../../Cockpit/Scripts/"
dofile(cockpit.."devices_id.lua")
dofile(cockpit.."command_defs.lua")

local res = external_profile("Config/Input/Aircrafts/base_keyboard_binding.lua")
-- The airbrake bindings from the FC3 base profile are no longer stripped out.
-- They were removed because has_speedbrake was false and they did nothing; the
-- aircraft definition now sets it true, so they work.
--ignore_features(res.keyCommands,{
--"airbrake"
--})
join(res.keyCommands,{

-- Autopilot
{combos = {{key = 'A'}}, down = iCommandPlaneAutopilot, name = _('Autopilot'), category = _('Autopilot')},
{combos = {{key = 'J'}}, down = iCommandPlaneAUTOnOff, name = _('Autothrust'), category = _('Autopilot')},
{combos = {{key = '.', reformers = {'LCtrl'}}}, down = iCommandPlaneAUTIncrease, up = iCommandPlaneAUTIncrease, value_down = 1.0, value_up = 0.0, name = _('Autothrust - Increase Velocity'), category = _('Autopilot')},
{combos = {{key = ',', reformers = {'LCtrl'}}}, down = iCommandPlaneAUTIncrease, up = iCommandPlaneAUTIncrease, value_down = -1.0, value_up = 0.0, name = _('Autothrust - Decrease Velocity'), category = _('Autopilot')},
{combos = {{key = 'H'}}, down = iCommandPlaneSAUHBarometric, name = _('Autopilot - Barometric Altitude Hold \'H\''), category = _('Autopilot')},
{combos = {{key = '1', reformers = {'LAlt'}}}, down = iCommandPlaneStabTangBank, name = _('Autopilot - Attitude Hold'), category = _('Autopilot')},
{combos = {{key = '2', reformers = {'LAlt'}}}, down = iCommandPlaneStabHbarBank, name = _('Autopilot - Altitude And Roll Hold'), category = _('Autopilot')},
{combos = {{key = '3', reformers = {'LAlt'}}}, down = iCommandPlaneStabHorizon,	name = _('Autopilot - Transition To Level Flight Control'), category = _('Autopilot')},
{combos = {{key = '4', reformers = {'LAlt'}}}, down = iCommandPlaneStabHbar, name = _('Autopilot - Barometric Altitude Hold'), category = _('Autopilot')},
{combos = {{key = '5', reformers = {'LAlt'}}}, down = iCommandPlaneStabHrad, name = _('Autopilot - Radar Altitude Hold'), category = _('Autopilot')},
{combos = {{key = '6', reformers = {'LAlt'}}}, down = iCommandPlaneRouteAutopilot, name = _('Autopilot - \'Route following\''), category = _('Autopilot')},
{combos = {{key = '7', reformers = {'LAlt'}}}, down = iCommandPlaneSAUHRadio, name = _('Autopilot - Ground Collision Avoidance'), category = _('Autopilot')},
{combos = {{key = '9', reformers = {'LAlt'}}}, down = iCommandPlaneStabCancel, name = _('Autopilot Reset'), category = _('Autopilot')},
{combos = {{key = 'A', reformers = {'LShift'}}}, down = iCommandPlaneAutopilotOverrideOn, up = iCommandPlaneAutopilotOverrideOff, name = _('Autopilot override'), category = _('Autopilot')},

-- Systems
{combos = {{key = 'R', reformers = {'LCtrl'}}}, down = iCommandPlaneAirRefuel, name = _('Refueling Boom'), category = _('Systems')},
--{combos = {{key = 'G', reformers = {'LAlt'}}}, down = iCommandPlaneHook, name = _('Tail Hook'), category = _('Systems')},
--{combos = {{key = 'P', reformers = {'RCtrl'}}}, down = iCommandPlanePackWing, name = _('Folding Wings'), category = _('Systems')},
{combos = {{key = 'W', reformers = {'LShift'}}}, down = iCommandPlaneWheelParkingBrake, up = iCommandPlaneWheelParkingBrake, name = _('Wheel Brake Start'), category = _('Systems')},
{combos = {{key = 'I', reformers = {'LAlt'}}}, down = iCommandPlane_HOTAS_ChinaHatForward, name = _('Engine Inlet Grids Auto/Off'), category = _('Systems')},

-- Modes
{down = iCommandPlaneModeBVR, name = _('(2) Beyond Visual Range Mode'), category = _('Modes')},
{down = iCommandPlaneModeVS, name = _('(3) Close Air Combat Vertical Scan Mode'), category = _('Modes')},
{down = iCommandPlaneModeHelmet, name = _('(3) Close Air Combat HMD Helmet Mode'), category = _('Modes')},
{down = iCommandPlaneModeFI0, name = _('(4) Longitudinal Missile Aiming Mode'), category = _('Modes')},
{down = iCommandPlaneModeGround, name = _('(5) Air-To-Ground Mode'), category = _('Modes')},
{down = iCommandPlaneModeBore, name = _('(6) Air-To-Ground Bore Slave Mode'), category = _('Modes')},
{down = iCommandPlaneModeGrid, name = _('(7) Gunsight Reticle Switch'), category = _('Modes')},

-- Flight Control
{combos = {{key = 'T', reformers = {'LCtrl'}}}, down = iCommandPlaneTrimCancel, name = _('Trim Reset'), category = _('Flight Control')},
--{combos = {{key = 'S'}}, down = iCommandPlaneCobra, up = iCommandPlaneCobra, value_down = 1.0, value_up = 0.0, name = _('ASC Direct Control (Cobra)'), category = _('Flight Control')},
{down = iCommandPlaneTrimOn, up = iCommandPlaneTrimOff, name = _('Stick to Trimmer Control Mode'), category = _('Flight Control')},
{combos = {{key = 'E', reformers = {'LShift'}}}, down = iCommandPlane_P_51_WarEmergencyPower, name = _('Special Afterburner Mode'), category = _('Flight Control')},
{combos = {{key = 'R', reformers = {'RCtrl'}}}, down = iCommandPlane_ADF_Mode_change, name = _('ASC Refueling Mode'), category = _('Flight Control')},

{combos = {{key = 'Y'}}, down = iCommandPlane_HOTAS_LeftThrottleButton, up = iCommandPlane_HOTAS_LeftThrottleButton_Off, name = _('Stick Deflection Limiter Override'), category = _('Flight Control')},

-- Systems
{combos = {{key = 'Q', reformers = {'LAlt'}}}, down = iCommandPlane_HOTAS_NoseWheelSteeringButton, name = _('Nose Wheel Steering'), category = _('Systems')},
{combos = {{key = 'A', reformers = {'LCtrl'}}}, down = iCommandPlaneWheelBrakeLeftOn, up = iCommandPlaneWheelBrakeLeftOff, name = _('Wheel Brake Left'), category = _('Systems')},
{combos = {{key = 'A', reformers = {'LAlt'}}}, down = iCommandPlaneWheelBrakeRightOn, up = iCommandPlaneWheelBrakeRightOff, name = _('Wheel Brake Right'), category = _('Systems')},
{combos = {{key = 'R', reformers = {'LAlt'}}}, down = iCommandPlane_ADF_Test, name = _('Aerial Refueling Lights'), category = _('Systems')},
{combos = {{key = 'H', reformers = {'RShift'}}}, down = iCommandPlaneHUDFilterOnOff, name = _('HUD Color Filter On/Off'), category = _('Systems')},
{down = iCommandPlaneRightMFD_OSB1 , name = _('HDD, HUD Repeater Mode On/Off'), category = _('Systems')},

-- Sensors
{combos = {{key = 'Back'}}, down = iCommandSensorReset, name = _('Return To Search'), category = _('Sensors')},
{combos = {{key = 'I'}}, down = iCommandPlaneRadarOnOff, name = _('ELINT Pod On/Off (Radar)'), category = _('Sensors')},
-- Same command the Su-25T labels 'ELINT Pod On/Off'. This airframe runs the Su-25T
-- legacy avionics (old = 54 in entry.lua), where the radar slot IS the ELINT pod --
-- it was only ever the name that differed, which is why it looked missing.
{combos = {{key = 'I', reformers = {'RCtrl'}}}, down = iCommandPlaneRadarCenter, name = _('Target Designator To Center'), category = _('Sensors')},
{combos = {{key = 'I', reformers = {'RAlt'}}}, down = iCommandPlaneRadarChangeMode, name = _('Radar RWS/TWS Mode Select'), category = _('Sensors')},
{combos = {{key = 'I', reformers = {'RShift'}}}, down = iCommandPlaneChangeRadarPRF, name = _('Radar Pulse Repeat Frequency Select'), category = _('Sensors')},
{combos = {{key = ';'}}, pressed = iCommandPlaneRadarUp, up = iCommandPlaneRadarStop, name = _('Target Designator Up'), category = _('Sensors')},
{combos = {{key = '.'}}, pressed = iCommandPlaneRadarDown, up = iCommandPlaneRadarStop, name = _('Target Designator Down'), category = _('Sensors')},
{combos = {{key = ','}}, pressed = iCommandPlaneRadarLeft, up = iCommandPlaneRadarStop, name = _('Target Designator Left'), category = _('Sensors')},
{combos = {{key = '/'}}, pressed = iCommandPlaneRadarRight, up = iCommandPlaneRadarStop, name = _('Target Designator Right'), category = _('Sensors')},
{combos = {{key = ';', reformers = {'RShift'}}}, pressed = iCommandSelecterUp, up = iCommandSelecterStop, name = _('Scan Zone Up'), category = _('Sensors')},
{combos = {{key = '.', reformers = {'RShift'}}}, pressed = iCommandSelecterDown, up = iCommandSelecterStop, name = _('Scan Zone Down'), category = _('Sensors')},
{combos = {{key = ',', reformers = {'RShift'}}}, pressed = iCommandSelecterLeft, up = iCommandSelecterStop, name = _('Scan Zone Left'), category = _('Sensors')},
{combos = {{key = '/', reformers = {'RShift'}}}, pressed = iCommandSelecterRight, up = iCommandSelecterStop, name = _('Scan Zone Right'), category = _('Sensors')},
{combos = {{key = '='}}, down = iCommandPlaneZoomIn, name = _('Display Zoom In'), category = _('Sensors')},
{combos = {{key = '-'}}, down = iCommandPlaneZoomOut, name = _('Display Zoom Out'), category = _('Sensors')},
{combos = {{key = '-', reformers = {'RCtrl'}}}, down = iCommandDecreaseRadarScanArea, name = _('Radar Scan Zone Decrease / TV Zoom'), category = _('Sensors')},
{combos = {{key = '=', reformers = {'RCtrl'}}}, down = iCommandIncreaseRadarScanArea, name = _('Radar Scan Zone Increase / TV Zoom'), category = _('Sensors')},
{combos = {{key = '=', reformers = {'RAlt'}}}, pressed = iCommandPlaneIncreaseBase_Distance, up = iCommandPlaneStopBase_Distance, name = _('Target Specified Size Increase / TV Zoom'), category = _('Sensors')},
{combos = {{key = '-', reformers = {'RAlt'}}}, pressed = iCommandPlaneDecreaseBase_Distance, up = iCommandPlaneStopBase_Distance, name = _('Target Specified Size Decrease / TV Zoom'), category = _('Sensors')},
{combos = {{key = 'R', reformers = {'RShift'}}}, down = iCommandChangeRWRMode, name = _('RWR/SPO Mode Select'), category = _('Sensors')},
{combos = {{key = ',', reformers = {'RAlt'}}}, down = iCommandPlaneThreatWarnSoundVolumeDown, name = _('RWR/SPO Sound Signals Volume Down'), category = _('Sensors')},
{combos = {{key = '.', reformers = {'RAlt'}}}, down = iCommandPlaneThreatWarnSoundVolumeUp, name = _('RWR/SPO Sound Signals Volume Up'), category = _('Sensors')},

-- Weapons                                                                        
{combos = {{key = 'V', reformers = {'LCtrl'}}}, down = iCommandPlaneSalvoOnOff, name = _('Salvo Mode'), category = _('Weapons')},
{combos = {{key = 'C', reformers = {'LShift'}}}, down = iCommandChangeGunRateOfFire, name = _('Cut Of Burst'), category = _('Weapons')},

-- Special inputs
{down = iCommandPlane_HOTAS_LeftThrottleButton, name = _('G Limiter Desactivated'), category = _('Special inputs')},
{down = iCommandPlane_HOTAS_LeftThrottleButton_Off, name = _('G Limiter Activated'), category = _('Special inputs')},
{down = iCommandPlaneWheelParkingBrake, name = _('Parking Brakes'), category = _('Special inputs')},
{down = iCommandPlaneAirRefuel, name = _('Refueling Boom'), category = _('Special inputs')},
{down = iCommandPlane_ADF_Test, name = _('Aerial Refueling Lights'), category = _('Special inputs')},
{down = iCommandPlaneCobra, name = _(' ACS Direct Control On/Off'), category = _('Special inputs')},
{down = iCommandChangeRippleQuantity, name = _('Ripple Quantity Select/SPPU select'), category = _('Special inputs')},
{down = iCommandChangeRippleInterval, name = _('Ripple Interval Increase'), category = _('Special inputs')},
{down = iCommandChangeRippleIntervalDown, name = _('Ripple Interval Decrease'), category = _('Special inputs')},
{down = iCommandActivePauseOnOff, name = _('Active Pause'), category = _('Special inputs')},
{down = iCommandPlaneNightTVOnOff, name = _('FLIR On/Off'), category = _('Sensors')},
{down = iCommandPlaneLaserRangerOnOff, name = _('Laser Ranger / Ground Radar'), category = _('Sensors')},
{down = iCommandPlaneEOSOnOff, name = _('IRST / TV Camera'), category = _('Sensors')},
{down = iCommandPlaneSelecterVertical, value_down = 0.0001, name = _('TWS Lock'), category = _('Sensors')},
{down = iCommandPlaneChangeLock, up = iCommandPlaneChangeLockUp, name = _('ST Lock'), category = _('Sensors')},

-- Special Commands
{down = 4023, name = _('Night Vision Goggles'), category = _('Sensors')},
{down = iCommandPlane_Helmet_Brightess_Up, name = _('Night Vision Goggles Gain Up'), category = _('Sensors')},
{down = iCommandPlane_Helmet_Brightess_Down, name = _('Night Vision Goggles Gain Down'), category = _('Sensors')},
{down = 6666, name = _('Display TV Zoom In'), category = _('Sensors')},
{down = 6667, name = _('Display TV Zoom Out'), category = _('Sensors')},
{down = 6668, name = _('Switch Air to Air'), category = _('Sensors')},
{down = 6669, name = _('Switch Air to Ground'), category = _('Sensors')},
{down = 6671, name = _('Toggle HDD Position'), category = _('Sensors')},
{down = 6672, name = _('Cycle HDD Color'), category = _('Sensors')},
{down = 6673, name = _('Air To Sea Radar Mode'), category = _('Sensors')},
{down = 6674, name = _('IRST FLIR'), category = _('Sensors')},
{down = 6675, name = _('TV Retransmission'), category = _('Sensors')},

-- Communications
{down = iCommandPlaneRefuelingReadyPreContact, name = _('A/A refueling - "Ready for precontact" radio call'), category = _('Communications')},


-- ===== FlankerEx refuelling probe =====
-- Same probe as 'Refueling Boom' above, but routed through the FlankerEx electric
-- system, which also swaps MFD 3 (right bay 2) to the fuel/refuelling page while the
-- probe is out and puts the weapons page back when it retracts. Needs AC power on.
{down = device_systems.FuelProbOnOff, name = _('Refueling Boom + fuel page on MFD 3'), category = _('Systems')},

-- ===== FlankerEx MFD commands =====
-- MFD 1
{cockpit_device_id = devices.MFD, down = device_MFD.BTN1,  up = device_MFD.BTN1, value_down = 1, value_up = 0, name = _('MFD1 BTN 1'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN2,  up = device_MFD.BTN2, value_down = 1, value_up = 0, name = _('MFD1 BTN 2'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN3,  up = device_MFD.BTN3, value_down = 1, value_up = 0, name = _('MFD1 BTN 3'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN4,  up = device_MFD.BTN4, value_down = 1, value_up = 0, name = _('MFD1 BTN 4'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN5,  up = device_MFD.BTN5, value_down = 1, value_up = 0, name = _('MFD1 BTN 5'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN6,  up = device_MFD.BTN6, value_down = 1, value_up = 0, name = _('MFD1 BTN 6'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN7,  up = device_MFD.BTN7, value_down = 1, value_up = 0, name = _('MFD1 BTN 7'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN8,  up = device_MFD.BTN8, value_down = 1, value_up = 0, name = _('MFD1 BTN 8'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN9,  up = device_MFD.BTN9, value_down = 1, value_up = 0, name = _('MFD1 BTN 9'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN10,  up = device_MFD.BTN10, value_down = 1, value_up = 0, name = _('MFD1 BTN 10'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN11,  up = device_MFD.BTN11, value_down = 1, value_up = 0, name = _('MFD1 BTN 11'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN12,  up = device_MFD.BTN12, value_down = 1, value_up = 0, name = _('MFD1 BTN 12'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN13,  up = device_MFD.BTN13, value_down = 1, value_up = 0, name = _('MFD1 BTN 13'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN14,  up = device_MFD.BTN14, value_down = 1, value_up = 0, name = _('MFD1 BTN 14'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN15,  up = device_MFD.BTN15, value_down = 1, value_up = 0, name = _('MFD1 BTN 15'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN16,  up = device_MFD.BTN16, value_down = 1, value_up = 0, name = _('MFD1 BTN 16'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN17,  up = device_MFD.BTN17, value_down = 1, value_up = 0, name = _('MFD1 BTN 17'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN18,  up = device_MFD.BTN18, value_down = 1, value_up = 0, name = _('MFD1 BTN 18'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN19,  up = device_MFD.BTN19, value_down = 1, value_up = 0, name = _('MFD1 BTN 19'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN20,  up = device_MFD.BTN20, value_down = 1, value_up = 0, name = _('MFD1 BTN 20'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN21,  up = device_MFD.BTN21, value_down = 1, value_up = 0, name = _('MFD1 BTN 21'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN21 + 1,  up = device_MFD.BTN21 + 1, value_down = 1, value_up = 0, name = _('MFD1 BTN 22'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN21 + 2,  up = device_MFD.BTN21 + 2, value_down = 1, value_up = 0, name = _('MFD1 BTN 23'), category = _('MFD')},

-- MFD 2
{cockpit_device_id = devices.MFD, down = device_MFD.BTN1,  up = device_MFD.BTN1, value_down = 2, value_up = 0, name = _('MFD2 BTN 1'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN2,  up = device_MFD.BTN2, value_down = 2, value_up = 0, name = _('MFD2 BTN 2'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN3,  up = device_MFD.BTN3, value_down = 2, value_up = 0, name = _('MFD2 BTN 3'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN4,  up = device_MFD.BTN4, value_down = 2, value_up = 0, name = _('MFD2 BTN 4'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN5,  up = device_MFD.BTN5, value_down = 2, value_up = 0, name = _('MFD2 BTN 5'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN6,  up = device_MFD.BTN6, value_down = 2, value_up = 0, name = _('MFD2 BTN 6'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN7,  up = device_MFD.BTN7, value_down = 2, value_up = 0, name = _('MFD2 BTN 7'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN8,  up = device_MFD.BTN8, value_down = 2, value_up = 0, name = _('MFD2 BTN 8'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN9,  up = device_MFD.BTN9, value_down = 2, value_up = 0, name = _('MFD2 BTN 9'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN10,  up = device_MFD.BTN10, value_down = 2, value_up = 0, name = _('MFD2 BTN 10'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN11,  up = device_MFD.BTN11, value_down = 2, value_up = 0, name = _('MFD2 BTN 11'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN12,  up = device_MFD.BTN12, value_down = 2, value_up = 0, name = _('MFD2 BTN 12'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN13,  up = device_MFD.BTN13, value_down = 2, value_up = 0, name = _('MFD2 BTN 13'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN14,  up = device_MFD.BTN14, value_down = 2, value_up = 0, name = _('MFD2 BTN 14'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN15,  up = device_MFD.BTN15, value_down = 2, value_up = 0, name = _('MFD2 BTN 15'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN16,  up = device_MFD.BTN16, value_down = 2, value_up = 0, name = _('MFD2 BTN 16'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN17,  up = device_MFD.BTN17, value_down = 2, value_up = 0, name = _('MFD2 BTN 17'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN18,  up = device_MFD.BTN18, value_down = 2, value_up = 0, name = _('MFD2 BTN 18'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN19,  up = device_MFD.BTN19, value_down = 2, value_up = 0, name = _('MFD2 BTN 19'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN20,  up = device_MFD.BTN20, value_down = 2, value_up = 0, name = _('MFD2 BTN 20'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN21,  up = device_MFD.BTN21, value_down = 2, value_up = 0, name = _('MFD2 BTN 21'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN21 + 1,  up = device_MFD.BTN21 + 1, value_down = 2, value_up = 0, name = _('MFD2 BTN 22'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN21 + 2,  up = device_MFD.BTN21 + 2, value_down = 2, value_up = 0, name = _('MFD2 BTN 23'), category = _('MFD')},

-- MFD 3
{cockpit_device_id = devices.MFD, down = device_MFD.BTN1,  up = device_MFD.BTN1, value_down = 3, value_up = 0, name = _('MFD3 BTN 1'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN2,  up = device_MFD.BTN2, value_down = 3, value_up = 0, name = _('MFD3 BTN 2'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN3,  up = device_MFD.BTN3, value_down = 3, value_up = 0, name = _('MFD3 BTN 3'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN4,  up = device_MFD.BTN4, value_down = 3, value_up = 0, name = _('MFD3 BTN 4'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN5,  up = device_MFD.BTN5, value_down = 3, value_up = 0, name = _('MFD3 BTN 5'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN6,  up = device_MFD.BTN6, value_down = 3, value_up = 0, name = _('MFD3 BTN 6'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN7,  up = device_MFD.BTN7, value_down = 3, value_up = 0, name = _('MFD3 BTN 7'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN8,  up = device_MFD.BTN8, value_down = 3, value_up = 0, name = _('MFD3 BTN 8'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN9,  up = device_MFD.BTN9, value_down = 3, value_up = 0, name = _('MFD3 BTN 9'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN10,  up = device_MFD.BTN10, value_down = 3, value_up = 0, name = _('MFD3 BTN 10'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN11,  up = device_MFD.BTN11, value_down = 3, value_up = 0, name = _('MFD3 BTN 11'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN12,  up = device_MFD.BTN12, value_down = 3, value_up = 0, name = _('MFD3 BTN 12'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN13,  up = device_MFD.BTN13, value_down = 3, value_up = 0, name = _('MFD3 BTN 13'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN14,  up = device_MFD.BTN14, value_down = 3, value_up = 0, name = _('MFD3 BTN 14'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN15,  up = device_MFD.BTN15, value_down = 3, value_up = 0, name = _('MFD3 BTN 15'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN16,  up = device_MFD.BTN16, value_down = 3, value_up = 0, name = _('MFD3 BTN 16'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN17,  up = device_MFD.BTN17, value_down = 3, value_up = 0, name = _('MFD3 BTN 17'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN18,  up = device_MFD.BTN18, value_down = 3, value_up = 0, name = _('MFD3 BTN 18'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN19,  up = device_MFD.BTN19, value_down = 3, value_up = 0, name = _('MFD3 BTN 19'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN20,  up = device_MFD.BTN20, value_down = 3, value_up = 0, name = _('MFD3 BTN 20'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN21,  up = device_MFD.BTN21, value_down = 3, value_up = 0, name = _('MFD3 BTN 21'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN21 + 1,  up = device_MFD.BTN21 + 1, value_down = 3, value_up = 0, name = _('MFD3 BTN 22'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN21 + 2,  up = device_MFD.BTN21 + 2, value_down = 3, value_up = 0, name = _('MFD3 BTN 23'), category = _('MFD')},

-- MFD 4
{cockpit_device_id = devices.MFD, down = device_MFD.BTN1,  up = device_MFD.BTN1, value_down = 4, value_up = 0, name = _('MFD4 BTN 1'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN2,  up = device_MFD.BTN2, value_down = 4, value_up = 0, name = _('MFD4 BTN 2'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN3,  up = device_MFD.BTN3, value_down = 4, value_up = 0, name = _('MFD4 BTN 3'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN4,  up = device_MFD.BTN4, value_down = 4, value_up = 0, name = _('MFD4 BTN 4'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN5,  up = device_MFD.BTN5, value_down = 4, value_up = 0, name = _('MFD4 BTN 5'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN6,  up = device_MFD.BTN6, value_down = 4, value_up = 0, name = _('MFD4 BTN 6'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN7,  up = device_MFD.BTN7, value_down = 4, value_up = 0, name = _('MFD4 BTN 7'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN8,  up = device_MFD.BTN8, value_down = 4, value_up = 0, name = _('MFD4 BTN 8'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN9,  up = device_MFD.BTN9, value_down = 4, value_up = 0, name = _('MFD4 BTN 9'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN10,  up = device_MFD.BTN10, value_down = 4, value_up = 0, name = _('MFD4 BTN 10'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN11,  up = device_MFD.BTN11, value_down = 4, value_up = 0, name = _('MFD4 BTN 11'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN12,  up = device_MFD.BTN12, value_down = 4, value_up = 0, name = _('MFD4 BTN 12'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN13,  up = device_MFD.BTN13, value_down = 4, value_up = 0, name = _('MFD4 BTN 13'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN14,  up = device_MFD.BTN14, value_down = 4, value_up = 0, name = _('MFD4 BTN 14'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN15,  up = device_MFD.BTN15, value_down = 4, value_up = 0, name = _('MFD4 BTN 15'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN16,  up = device_MFD.BTN16, value_down = 4, value_up = 0, name = _('MFD4 BTN 16'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN17,  up = device_MFD.BTN17, value_down = 4, value_up = 0, name = _('MFD4 BTN 17'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN18,  up = device_MFD.BTN18, value_down = 4, value_up = 0, name = _('MFD4 BTN 18'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN19,  up = device_MFD.BTN19, value_down = 4, value_up = 0, name = _('MFD4 BTN 19'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN20,  up = device_MFD.BTN20, value_down = 4, value_up = 0, name = _('MFD4 BTN 20'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN21,  up = device_MFD.BTN21, value_down = 4, value_up = 0, name = _('MFD4 BTN 21'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN21 + 1,  up = device_MFD.BTN21 + 1, value_down = 4, value_up = 0, name = _('MFD4 BTN 22'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN21 + 2,  up = device_MFD.BTN21 + 2, value_down = 4, value_up = 0, name = _('MFD4 BTN 23'), category = _('MFD')},

-- MFD 5
{cockpit_device_id = devices.MFD, down = device_MFD.BTN1,  up = device_MFD.BTN1, value_down = 5, value_up = 0, name = _('MFD5 BTN 1'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN2,  up = device_MFD.BTN2, value_down = 5, value_up = 0, name = _('MFD5 BTN 2'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN3,  up = device_MFD.BTN3, value_down = 5, value_up = 0, name = _('MFD5 BTN 3'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN4,  up = device_MFD.BTN4, value_down = 5, value_up = 0, name = _('MFD5 BTN 4'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN5,  up = device_MFD.BTN5, value_down = 5, value_up = 0, name = _('MFD5 BTN 5'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN6,  up = device_MFD.BTN6, value_down = 5, value_up = 0, name = _('MFD5 BTN 6'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN7,  up = device_MFD.BTN7, value_down = 5, value_up = 0, name = _('MFD5 BTN 7'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN8,  up = device_MFD.BTN8, value_down = 5, value_up = 0, name = _('MFD5 BTN 8'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN9,  up = device_MFD.BTN9, value_down = 5, value_up = 0, name = _('MFD5 BTN 9'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN10,  up = device_MFD.BTN10, value_down = 5, value_up = 0, name = _('MFD5 BTN 10'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN11,  up = device_MFD.BTN11, value_down = 5, value_up = 0, name = _('MFD5 BTN 11'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN12,  up = device_MFD.BTN12, value_down = 5, value_up = 0, name = _('MFD5 BTN 12'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN13,  up = device_MFD.BTN13, value_down = 5, value_up = 0, name = _('MFD5 BTN 13'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN14,  up = device_MFD.BTN14, value_down = 5, value_up = 0, name = _('MFD5 BTN 14'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN15,  up = device_MFD.BTN15, value_down = 5, value_up = 0, name = _('MFD5 BTN 15'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN16,  up = device_MFD.BTN16, value_down = 5, value_up = 0, name = _('MFD5 BTN 16'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN17,  up = device_MFD.BTN17, value_down = 5, value_up = 0, name = _('MFD5 BTN 17'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN18,  up = device_MFD.BTN18, value_down = 5, value_up = 0, name = _('MFD5 BTN 18'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN19,  up = device_MFD.BTN19, value_down = 5, value_up = 0, name = _('MFD5 BTN 19'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN20,  up = device_MFD.BTN20, value_down = 5, value_up = 0, name = _('MFD5 BTN 20'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN21,  up = device_MFD.BTN21, value_down = 5, value_up = 0, name = _('MFD5 BTN 21'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN21 + 1,  up = device_MFD.BTN21 + 1, value_down = 5, value_up = 0, name = _('MFD5 BTN 22'), category = _('MFD')},
{cockpit_device_id = devices.MFD, down = device_MFD.BTN21 + 2,  up = device_MFD.BTN21 + 2, value_down = 5, value_up = 0, name = _('MFD5 BTN 23'), category = _('MFD')},
{down = iCommandViewCockpitChangeSeat, value_down = 1, name = _('Occupy Seat 1 (Pilot)'), category = _('View Cockpit')},
{down = iCommandViewCockpitChangeSeat, value_down = 2, name = _('Occupy Seat 2 (Navigator)'), category = _('View Cockpit')},
})
return res
