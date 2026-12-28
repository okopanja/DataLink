-- ======================================================================
-- DataLink plugin – SEI_31_definitions.lua
-- Shared definitions for the SEI-31 device.
--
-- This mirrors the subset of the generic DataLink definitions that the
-- SEI-31 device relies on: the HDD zoom scale table and the HUD plane
-- mode command identifiers.
-- ======================================================================

-- HDD scale definitions, expressed in km. This is how much the reference
-- scale at the lower right corner is worth in km, depending on the current
-- HDD zoom level. Copied from DataLink/definitions.lua.
HDDScales = {
	[1] = 1,
	[2] = 2,
	[3] = 5,
	[4] = 10,
	[5] = 20,
	[6] = 50,
	[7] = 100,
}

-- Default zoom level (index into HDDScales).
SEI_31_DEFAULT_ZOOM_LEVEL = 4

-- HUD plane mode command identifiers. Identical to those used by the generic
-- datalink_device.lua so the SEI-31 device reacts to the same user input.
-- Declared as globals so both this file and SEI_31_device.lua can reference them.
SEI_31_STATE_TRIGGERS = {
	iCommandPlaneZoomIn    = 103,
	iCommandPlaneZoomOut   = 104,
	iCommandPlaneModeNAV   = 105,
	iCommandPlaneModeBVR   = 106,
	iCommandPlaneModeVS    = 107,
	iCommandPlaneModeBore  = 108,
	iCommandPlaneModeHelmet = 109,
	iCommandPlaneModeFI0   = 110,
	iCommandPlaneModeGround = 111,
	iCommandPlaneModeGrid  = 112,
	iCommandPowerOnOff     = 315,
}

-- Human readable names for the tracked plane modes, exposed to the page.
SEI_31_MODE_NAMES = {
	[SEI_31_STATE_TRIGGERS.iCommandPlaneModeNAV]   = "NAV",
	[SEI_31_STATE_TRIGGERS.iCommandPlaneModeBVR]   = "BVR",
	[SEI_31_STATE_TRIGGERS.iCommandPlaneModeVS]    = "VS",
	[SEI_31_STATE_TRIGGERS.iCommandPlaneModeBore]  = "BORE",
	[SEI_31_STATE_TRIGGERS.iCommandPlaneModeHelmet]= "HELMET",
	[SEI_31_STATE_TRIGGERS.iCommandPlaneModeFI0]   = "FI0",
	[SEI_31_STATE_TRIGGERS.iCommandPlaneModeGround]= "GROUND",
	[SEI_31_STATE_TRIGGERS.iCommandPlaneModeGrid]  = "GRID",
	[SEI_31_STATE_TRIGGERS.iCommandPowerOnOff]     = "NAV",
}

-- Parameter names exposed to the page via the shared parameter table.
SEI_31_ZOOM_LEVEL = "SEI_31_ZOOM_LEVEL"
SEI_31_MODE  = "SEI_31_MODE"
