-- Su-34 mod - the FlankerEx command ids the input profiles need.
--
-- The profiles used to dofile FlankerEx's devices_id.lua and command_defs.lua, which
-- meant hard-coding the FlankerEx folder name. DCS's input sandbox gives us no
-- reliable way to find that folder (no io, no pcall), so the two dozen constants the
-- bindings actually use are simply defined here instead. Values read from FlankerEx
-- 2.8.06b: devices_id.lua counts devices from 1, command_defs.lua counts MFD buttons
-- from 3213 and system commands from 4000.
--
-- If a future FlankerEx inserts a new device or command ahead of these, the numbers
-- shift and the MFD bindings stop matching. Re-derive them from those two files.

devices = devices or {}
devices.MFD             = 18
devices.ELECTRIC_SYSTEM = 1

device_MFD = device_MFD or {}
device_MFD.BTN1  = 3214
device_MFD.BTN2  = 3215
device_MFD.BTN3  = 3216
device_MFD.BTN4  = 3217
device_MFD.BTN5  = 3218
device_MFD.BTN6  = 3219
device_MFD.BTN7  = 3220
device_MFD.BTN8  = 3221
device_MFD.BTN9  = 3222
device_MFD.BTN10 = 3223
device_MFD.BTN11 = 3224
device_MFD.BTN12 = 3225
device_MFD.BTN13 = 3226
device_MFD.BTN14 = 3227
device_MFD.BTN15 = 3228
device_MFD.BTN16 = 3229
device_MFD.BTN17 = 3230
device_MFD.BTN18 = 3231
device_MFD.BTN19 = 3232
device_MFD.BTN20 = 3233
device_MFD.BTN21 = 3234

device_systems = device_systems or {}
device_systems.FuelProbOnOff = 4014
