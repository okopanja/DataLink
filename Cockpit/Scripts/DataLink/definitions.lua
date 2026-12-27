
MAX_CONTACTS = 80
local count = 512 - 1
local function counter()
	count = count + 1
	return count
end

CommonArguments = {
	DISCOVERY  = counter(),
	ZOOM_LEVEL = counter(),
	ACTIVE     = counter(),
}

-- Potential data transfer method do be tested in future, currently not used.
count = 10000
TARGET_COUNT = counter()
TARGET_ARGS = {
	TARGET_COUNT = counter(),
	TARGET_01 = counter(),
	TARGET_02 = counter(),
	TARGET_03 = counter(),
	TARGET_04 = counter(),
	TARGET_05 = counter(),
	TARGET_06 = counter(),
	TARGET_07 = counter(),
	TARGET_08 = counter(),
	TARGET_09 = counter(),
	TARGET_10 = counter(),
}

-- HDD scale definitions, expressed in km. This is how much the reference scale at lower right corner is worth in km, depending on the current HDD zoom level.
HDDScales = {
	[1] = 1,
	[2] = 2,
	[3] = 5,
	[4] = 10,
	[5] = 20,
	[6] = 50,
	[7] = 100,
}

-- All known events that could be in theory sent to device.
EVENTS = {
	-- Rearm/Refuel events
	WeaponRearmComplete = "WeaponRearmComplete",
	WeaponRearmFirstStep = "WeaponRearmFirstStep",
	WeaponRearmSingleStepComplete = "WeaponRearmSingleStepComplete",
	ReloadDone = "ReloadDone",
	RefuelDone = "RefuelDone",
	Repair = "repair",
	Refuel = "refuel",
	RefuelComplete = "refuelcomplete",
	RefuelDone = "refueldone",
	UnlimitedWeaponStationRestore = "UnlimitedWeaponStationRestore",
	InitChaffFlarePayload = "initChaffFlarePayload",

	-- Ground Power
	GroundPowerOn = "GroundPowerOn",
	GroundPowerOff = "GroundPowerOff",

	-- Ground Air
	GroundAirOff = "GroundAirOff",
	GroundAirOn = "GroundAirOn",
	GroundAirFailure = "GroundAirFailure",
	GroundAirApplyOn = "GroundAirApplyOn",
	GroundAirApplyOff = "GroundAirApplyOff",
	GroundAirApplyFailure = "GroundAirApplyFailure",

	-- Wheel Chocks
	WheelChocksOn = "WheelChocksOn",
	WheelChocksOff = "WheelChocksOff",

	-- Misc Ground Crew
	CanopyOpen = "CanopyOpen",
	CanopyClose = "CanopyClose",
	setup_HMS = "setup_HMS",
	setup_NVG = "setup_NVG",

	-- Works the same as release() function as shown in the example device
	cockpit_release = "cockpit_release",

	-- Unknown
	DisableTurboGear = "DisableTurboGear",
	EnableTurboGear = "EnableTurboGear",
	switch_datalink = "switch_datalink",
	LinkNOPtoNet = "LinkNOPtoNet",
	UnlinkNOPfromNet = "UnlinkNOPfromNet",
	EGI_TurnOff = "EGI_TurnOff",
	EGI_TurnOn = "EGI_TurnOn",
	RestoreEGIoperation = "RestoreEGIoperation",
	TISLmodeChange = "TISLmodeChange",
	OnNewNetPlane = "OnNewNetPlane",
}

-- Common parameter names that are used in multiple places, so they are defined here to avoid typos and inconsistencies.
CommonParameterNames = {}
CommonParameterNames["DATALINK_TOGGLE_VISIBILITY"] = "DATALINK_TOGGLE_VISIBILITY"
CommonParameterNames["DATALINK_SCALE"] = "DATALINK_SCALE"
CommonParameterNames["TRUE_HEADING"] = "TRUE_HEADING"

-- Definition of contact parameter names, used to draw the contact on HDD within DATALINK_page.lua
ContactParameterNames = {}
for i = 1, MAX_CONTACTS do
  ContactParameterNames[i] = {
    NAME     = string.format("DATALINK_CONTACT_%02d", i), -- does not count towards the passed number of arguments
    BEARING  = string.format("DATALINK_CONTACT_%02d_BEARING", i),
    RANGE    = string.format("DATALINK_CONTACT_%02d_RANGE", i),
    ALTITUDE = string.format("DATALINK_CONTACT_%02d_ALTITUDE", i),
    SPEED    = string.format("DATALINK_CONTACT_%02d_SPEED", i),
    HEADING  = string.format("DATALINK_CONTACT_%02d_HEADING", i),
    IFF 	 = string.format("DATALINK_CONTACT_%02d_IFF", i),
    TARGET_DONOR = string.format("DATALINK_CONTACT_%02d_TARGET_DONOR", i),
    TARGET_ATTACKER = string.format("DATALINK_CONTACT_%02d_TARGET_ATTACKER", i),
    TARGET_NUMBER = string.format("DATALINK_CONTACT_%02d_TARGET_NUMBER", i),
    VISIBLE  = string.format("DATALINK_CONTACT_%02d_VISIBLE", i), -- does not count towards the passed number of arguments
  }
end

-- we reduce count by 2 to exclude NAME and VISIBLE parameters
TRANSMITTED_CONTACT_PARAMETER_COUNT = -2
for k, v in pairs(ContactParameterNames[1]) do
	TRANSMITTED_CONTACT_PARAMETER_COUNT = TRANSMITTED_CONTACT_PARAMETER_COUNT + 1
end

SEI_31_CONTACT_PARAMETERS_NAMES = {}
for i = 1, MAX_CONTACTS do
  SEI_31_CONTACT_PARAMETERS_NAMES[i] = {
    NAME     = string.format("SEI_31_CONTACT_%02d", i),
    BEARING  = string.format("SEI_31_CONTACT_%02d_BEARING", i),
    RANGE    = string.format("SEI_31_CONTACT_%02d_RANGE", i),
    ALTITUDE = string.format("SEI_31_CONTACT_%02d_ALTITUDE", i),
    SPEED    = string.format("SEI_31_CONTACT_%02d_SPEED", i),
    HEADING  = string.format("SEI_31_CONTACT_%02d_HEADING", i),
    IFF      = string.format("SEI_31_CONTACT_%02d_IFF", i),
    TARGET_DONOR = string.format("SEI_31_CONTACT_%02d_TARGET_DONOR", i),
    TARGET_ATTACKER = string.format("SEI_31_CONTACT_%02d_TARGET_ATTACKER", i),
    TARGET_NUMBER = string.format("SEI_31_CONTACT_%02d_TARGET_NUMBER", i),
    VISIBLE  = string.format("SEI_31_CONTACT_%02d_VISIBLE", i),
  }
end
