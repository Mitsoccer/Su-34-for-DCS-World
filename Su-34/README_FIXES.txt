Su-34 update, build 12 (2026-12-29)

INSTALL
1. Close DCS.
2. Copy the content of this ZIP into Saved Games\DCS\Mods\aircraft\Su-34 and replace everything.
3. Run PATCH_COCKPIT.bat once (not needed if it already ran for build 10 or 11).

NEW IN BUILD 12
Landing gear
- Tyres stand much more load and speed. The brakes only act on a loaded leg and are gentler at high speed.
- Tandem beams move: rear wheel low in flight, rear wheel touches first, then the beam swings level and the strut
  is pressed in. The wheels stay on the ground instead of sinking in.
- Softer nose strut. Logs\su34_gear.csv records take-offs and landings.
Countermeasures (functions of the Codename Flanker Su-30)
- 5 programs with chaff / flares, sequences, sequence interval, burst quantity and burst interval, all editable.
- Modes OFF, STBY, MAN, SEMI (own weapon release starts the program), AUTO (radar lock or launch starts it).
- Side-console key REP: press again for the next page (1 CMDS, 2 programming, 3 jammer). Also on the EW display page.
- Keys: LCtrl+Delete start, LCtrl+End stop, LCtrl+Home next program, LCtrl+Insert next mode.
Displays
- The right side-console panel is no longer mirrored.

BUILD 11
- Fixed: crash while loading a mission (numbers on the side-console panels were sent to DCS as text).

BUILD 10
- Keys of the three right displays: click detection rebuilt, now identical to the pilot's displays.
- Side-console panels rebuilt after the real unit: monochrome green indicator behind the metal grid of the 3D model,
  one header window and 3 x 5 fields. All painted keys work and move when clicked (the blank key has no function).
    18 system keys   choose the page:  RTS radio nav, KOR position, NAV navigation, GSV formation, SAU autopilot,
                     BU combat control, KSS comms, NVD targeting, PDG preparation, OBR radar, BZP air-ground,
                     BZV air-air, REP jammer, REK emitters, OVP optics, GO hydraulics, GD engines, BKR self-test
    arrow left/right moves the cursor to the next field that can be used
    arrow up         runs the selected field
    lamp < and >     brightness;  DBL copies the page to the other panel
  Which functions the real keys have is not public; the pages follow the meaning of the abbreviations.

BUILD 9
Flight model
- No trimming: with the stick centred the jet holds its flight path and bank angle at any speed, flap or store setting.
  Below 5 deg of bank the wings are levelled. The trim keys only move the held values.
- Stick reacts a little faster. Maximum g, roll rate and AoA limits are unchanged.
- Autopilot: new route mode (steers to the selected waypoint and keeps the altitude), autothrottle speed + / -.
Displays
- The keys of the three right displays move when clicked, like the pilot's.
- Every key with a label has a function; an active function is boxed. The page menu is shown at the top.
  PFD  flight display, autopilot (ALT ATT LVL RTE OFF), autothrottle (A/T V+ V-)
  ATK  attack page with targets T1-T6, radar, TV, laser, lock. Second display: TV picture, or radar in A/A
  SYS  fuel, refuelling, air conditioning, hydraulics, configuration, flight controls (FCS), electrics (ELEC)
  NAV  HSI / MAP / INF, waypoint + / -, AUT = automatic change, DCT = direct to the nearest airfield
  EW   threat display, jammer, chaff, flares, filters AIR SEA SAM EWR
  WPN  stores, next weapon, gun, release quantity / interval, JET = jettison (press twice)
- Key labels and functions are in Cockpit\Scripts\Su34\mfd_keys.lua

BUILD 8
- Gear bay doors: doors open, legs travel, doors close. About 9 s in total.
- Side-console panels are operated with the keys around the screen, not by touching it.
- All five displays have clickable bezel keys, on the navigator's side too.
- The keys of the second display now control the second display (they controlled the third one).
- All display pages and hints are in English.
- Flaperons move up and down correctly on the external model.

BUILD 7
- Flaps 0 / 50 / 100 %. Slower rotation at take-off, pitch limited close to the runway.
BUILD 6
- Own flight model (bin\SU34_EFM.dll) with fly-by-wire. Su-30 HUD in NAV mode.

IF SOMETHING GOES WRONG
Switches are in config.lua. SU34_EFM = false brings back the simple DCS flight model.
Logs: Saved Games\DCS\Logs\su34_test.csv and su34_fm_trace.csv

CREDITS
Flight model based on the Su-57 EFM by IGServal (MIT licence, FM\LIZENZ_EFM.txt).
HUD and avionics scripts: Codename Flanker (part of the original mod).
