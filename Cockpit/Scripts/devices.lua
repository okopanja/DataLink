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

-- Input profiles address plugin devices as 256 * plugin_index + local device index
-- (same scheme as NS430, which owns plugin index 1 and therefore ids 257+).
-- DataLink is loaded after NS430, so it is plugin index 2 when NS430 is enabled.
-- Disabled plugins are skipped and do not take an index, so DataLink is then plugin index 1.
local MAXIMUM_DEVICE_AMOUNT_IN_CONTEXT = 256

local function is_ns430_enabled()
	if lfs == nil or lfs.writedir == nil then
		return true
	end
	local env = {}
	local chunk = loadfile(lfs.writedir().."Config/pluginsEnabled.lua")
	if chunk == nil then
		return true
	end
	setfenv(chunk, env)
	if not pcall(chunk) or type(env.pluginsEnabled) ~= "table" then
		return true
	end
	return env.pluginsEnabled["NS430"] ~= false
end

DATALINK_PLUGIN_INDEX = is_ns430_enabled() and 2 or 1
DATALINK_INPUT_DEVICE_ID = MAXIMUM_DEVICE_AMOUNT_IN_CONTEXT * DATALINK_PLUGIN_INDEX + devices.DATALINK
