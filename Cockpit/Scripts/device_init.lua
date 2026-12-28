-- ======================================================================
-- DataLink plugin – device_init.lua
-- Runs inside the Flanker's cockpit script context via add_plugin_systems.
-- ======================================================================

-- Mount the DCS-common avionics textures so that shared font atlases
-- (e.g. Fonts/font_RWR.tga) are accessible inside the VFS.

dofile(LockOn_Options.script_path.."common.lua")
if not SUPPORTED_AIRCRAFT[get_aircraft_type()] then
	print_message_to_user("DataLink: unsupported aircraft type "..get_aircraft_type()..". Overlay disabled.")
	return
end

mount_vfs_texture_archives("Bazar/Textures/AvionicsCommon")
dofile(LockOn_Options.script_path.."animation_defs.lua")
dofile(LockOn_Options.script_path.."devices.lua")

-- TODO: do we need this?
-- Font registration
-- Load the common RWR font descriptor from the shared DCS script path.
-- font_RWR.lua defines `fontdescription_RWR` with A-Z, 0-9 and space.
dofile(LockOn_Options.common_script_path.."Fonts/symbols_locale.lua")
dofile(LockOn_Options.common_script_path.."Fonts/font_RWR.lua")

-- `fonts` is the DCS cockpit-global table that maps material names to
-- font descriptors. The page file references these by name.
if fonts == nil then fonts = {} end
fonts["font_datalink_green"] = {fontdescription_RWR, {0, 220, 0, 255}}  -- bright green text

MainPanel = {
  "ccMainPanel",
  LockOn_Options.script_path.."mainpanel_init.lua",
  {}
}

-- Device registration
creators  = {}
indicators = {}

-- The DATALINK device handles overlaying the contacts over the HDD.
creators[devices.DATALINK] = {
	"avLuaDevice",
	LockOn_Options.script_path.."DataLink/datalink_device.lua",
	{}
}
-- The N001-56B device owns the physical buttons for target, fighter,
-- VVOD and SBROS controls. It handles those commands itself
-- (see N001_56B_device.lua) and draws its own panel page.
creators[devices.N001_56B] = {
	"avLuaDevice",
	LockOn_Options.script_path.."N001_56B/N001_56B_device.lua",
	{}
}
-- The SpecComm_PVD device owns the KP/VEDUS/VEDOM and PARA2/PARA1/GUIDANCE/GD/OTKL
-- rotary controls (including their CW/CCW variants). It handles those commands
-- itself (see SpecComm_PVD_device.lua).
creators[devices.SpecComm_PVD] = {
	"avLuaDevice",
	LockOn_Options.script_path.."SpecComm_PVD/SpecComm_PVD_device.lua",
	{}
}
creators[devices.SUV_27] = {
	"avLuaDevice",
	LockOn_Options.script_path.."SUV_27/SUV_27_device.lua",
	{devices.K_DlAE, devices.SEI_31}
}
creators[devices.K_DlAE] = {
	"avLuaDevice",
	LockOn_Options.script_path.."K_DlAE/K_DlAE_device.lua",
	{devices.SUV_27}
}
creators[devices.SEI_31] = {
	"avLuaDevice",
	LockOn_Options.script_path.."SEI_31/SEI_31_device.lua",
	{}
}
-- Crete the indicator
-- ccIndicator is a built-in DCS class. No custom binary required.
-- The init file controls viewport position; the page file draws content.
indicators[#indicators + 1] = {
	"ccIndicator",
	LockOn_Options.script_path.."DataLink/DATALINK_indicator_init.lua"
}

-- TODO: this is likely incorrect options path
indicators[#indicators + 1] =  {"ccChart",LockOn_Options.common_script_path.."dbg_chart.lua"  ,nil,{{}, {sw = LockOn_Options.screen.aspect - 0.01,sh = 0.5 - 0.01}}}
