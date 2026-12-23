-- Detection of third party plugins that DataLink has to adapt to.
-- Loaded from both the cockpit context and the Input profiles (GUI state), so it only relies on
-- lfs, loadfile, setfenv and the optional log/get_plugin_option_value.

local lfs = lfs
if lfs == nil then
	local ok, module = pcall(require, "lfs")
	lfs = ok and module or nil
end

local NS430_PLUGIN_ID = "NS430"
local NS430_INSTALL_DIR = "Mods/aircraft/NS430"

local FC_CLICKABLE_PLUGIN_ID = "FC Clickable Cockpits Continued"
local FC_CLICKABLE_OPTIONS_ID = "FC CCC"
local FC_CLICKABLE_OPTION_BY_AIRCRAFT = {
	["Su-27"] = "SU27_enabled",
	["Su-33"] = "SU33_enabled",
	["J-11A"] = "J11_enabled",
}

-- Returns false only when Config\pluginsEnabled.lua explicitly disables the plugin.
-- DCS writes no entry for a plugin that is not installed, so a missing entry (or file) is not proof of anything.
local function is_plugin_not_disabled(plugin_id)
	if lfs == nil or lfs.writedir == nil then
		return true
	end
	local chunk = loadfile(lfs.writedir().."Config/pluginsEnabled.lua")
	if not chunk then
		return true
	end
	local env = {}
	setfenv(chunk, env)
	if not pcall(chunk) or type(env.pluginsEnabled) ~= "table" then
		return true
	end
	return env.pluginsEnabled[plugin_id] ~= false
end

local function is_installed_in_dcs(dir)
	if lfs == nil or lfs.attributes == nil then
		return true -- cannot tell, rely on pluginsEnabled.lua only
	end
	return lfs.attributes(dir, "mode") == "directory"
end

-- NS430 is plugin index 1 when it is loaded, which shifts the ids of DataLink's input device.
-- It is loaded only when installed and not disabled in the Mod Manager.
local function is_ns430_loaded()
	return is_installed_in_dcs(NS430_INSTALL_DIR) and is_plugin_not_disabled(NS430_PLUGIN_ID)
end

-- FC Clickable Cockpits Continued enables a per-aircraft option (see its entry.lua) and toggles click mode itself,
-- so DataLink must not toggle it again. The option keeps its value when the whole plugin is disabled in the
-- Mod Manager, so the plugin state in Config\pluginsEnabled.lua has to be checked as well.
-- Only usable from the cockpit context, where get_plugin_option_value exists.
local function is_fc_clickable_enabled(aircraft_type)
	local option = FC_CLICKABLE_OPTION_BY_AIRCRAFT[aircraft_type]
	if not option or not get_plugin_option_value then
		return false
	end
	local plugin_enabled = is_plugin_not_disabled(FC_CLICKABLE_PLUGIN_ID)
	local option_enabled = get_plugin_option_value(FC_CLICKABLE_OPTIONS_ID, option, "local") == true
	if log ~= nil and log.info ~= nil then
		log.info("DataLink: FC Clickable plugin enabled = "..tostring(plugin_enabled)..", "..option.." = "..tostring(option_enabled))
	end
	return plugin_enabled and option_enabled
end

return {
	is_plugin_not_disabled = is_plugin_not_disabled,
	is_ns430_loaded = is_ns430_loaded,
	is_fc_clickable_enabled = is_fc_clickable_enabled,
}
