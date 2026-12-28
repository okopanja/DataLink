-- Device ID registry for the DataLink plugin.
-- IDs must be unique integers. Add more devices here as the plugin grows.
if LockOn_Options ~= nil then
	dofile(LockOn_Options.script_path.."common.lua")
end

local count = 0
local function counter()
	count = count + 1
	return count
end

devices = {}
devices["DATALINK"] = counter()
devices["SUV_27"] = counter()
devices["SEI_31"] = counter()
devices["K_DlAE"] = counter()
-- N001-56B: target-distribution panel. Owns the physical buttons/rotaries for
-- target, fighter, VVOD, SBROS, KP/VEDUS/VEDOM and PARA2/PARA1/GD/OTKL controls.
devices["N001_56B"] = counter()

-- Input profiles address plugin devices as 256 * plugin_index + local device index
-- (same scheme as NS430, which owns plugin index 1 and therefore ids 257+).
-- DataLink is loaded after NS430, so it is plugin index 2 when NS430 is enabled.
-- Disabled plugins are skipped and do not take an index, so DataLink is then plugin index 1.
local MAXIMUM_DEVICE_AMOUNT_IN_CONTEXT = 256

-- The Input profiles run devices.lua through dofile, where neither LockOn_Options nor "folder" is visible,
-- so the plugin's install location (same as in Options/optionsDb.lua and gui_input_layer.lua) is used there.
local scripts_path
if LockOn_Options ~= nil then
	scripts_path = LockOn_Options.script_path
else
	local lfs = lfs or require("lfs")
	scripts_path = lfs.writedir()..[[Mods\tech\DataLink\Cockpit\Scripts\]]
end
local plugin_detection = dofile(scripts_path.."third_party_plugin_detection.lua")

DATALINK_PLUGIN_INDEX = plugin_detection.is_ns430_loaded() and 2 or 1
DATALINK_INPUT_DEVICE_ID = MAXIMUM_DEVICE_AMOUNT_IN_CONTEXT * DATALINK_PLUGIN_INDEX + devices.DATALINK
N001_56B_INPUT_DEVICE_ID = MAXIMUM_DEVICE_AMOUNT_IN_CONTEXT * DATALINK_PLUGIN_INDEX + devices.N001_56B
if log ~= nil and log.info ~= nil then
	log.info("DataLink: plugin index = "..DATALINK_PLUGIN_INDEX..", input device id = "..DATALINK_INPUT_DEVICE_ID..", N001-56B input device id = "..N001_56B_INPUT_DEVICE_ID)
end
