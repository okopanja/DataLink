-- ======================================================================
-- DataLink plugin – gui_input_layer.lua
--
-- Registers the "Unit DataLink" input layer (built from Input/*/default.lua)
-- with the engine's Input subsystem and keeps it on the active layer stack
-- whenever the player is flying a supported aircraft.
--
-- Background: declare_plugin's InputProfiles field only *registers* the
-- profile (visible later through DCS.getInputProfiles()); it does not make
-- the simulator create/activate a "Unit DataLink" input layer for the
-- current aircraft the way it does for natively-compiled plugin devices
-- (e.g. NS430). For a pure avLuaDevice-backed plugin that step never
-- happens automatically, so key bindings are registered but never wired to
-- any layer. This file performs that step explicitly, mirroring what
-- Input.Loader.createUnitLayer() + Input.setLayerStack() do internally.
--
-- Runs in the GUI/menu Lua state (same state as the Options dialogs), which
-- is required because Input.Data/Input.Loader are only initialized there
-- (LoadInput.lua).
-- ======================================================================

local lfs = require('lfs')
local Input = require('Input')
local InputLoader = require('Input.Loader')
local Options = require('optionsEditor')
local UpdateManager = require('UpdateManager')

dofile(lfs.writedir() .. [[Mods\tech\DataLink\Cockpit\Scripts\common.lua]])

local LAYER_NAME = 'Unit DataLink'

-- The engine drops/recreates unit layers on every mission (re)load, so the layer's
-- existence has to be checked each time instead of being remembered.
local function isLayerLoaded()
	for _, name in ipairs(Input.getLoadedLayers()) do
		if name == LAYER_NAME then
			return true
		end
	end
	return false
end

local function isSupportedAndEnabled()
	local unitType = DCS.getPlayerUnitType and DCS.getPlayerUnitType()
	if not unitType or not SUPPORTED_AIRCRAFT[unitType] then
		return false
	end
	local optionKey = SUPPORTED_AIRCRAFT[unitType].enable_options_key_for_unit
	return Options.getOption("plugins.DataLink." .. optionKey) ~= false, unitType
end

local function ensureLayerCreated()
	if isLayerLoaded() then return true end
	log.info("DataLink: input layer is not loaded, creating it")
	local profiles = DCS.getInputProfiles and DCS.getInputProfiles()
	local profile = profiles and profiles['DataLink']
	if not profile or not profile.path then
		log.info("DataLink: cannot create input layer, profile path unavailable")
		return false
	end
	local ok, err = pcall(InputLoader.createUnitLayer, 'DataLink', profile.path)
	if not ok then
		log.info("DataLink: failed to create input layer: " .. tostring(err))
		return false
	end
	return true
end

local function removeLayerFromStack()
	local stack = Input.getLayerStack()
	local changed = false
	for i = #stack, 1, -1 do
		if stack[i] == LAYER_NAME then
			table.remove(stack, i)
			changed = true
		end
	end
	if changed then
		log.info("DataLink: removing input layer from stack: " .. table.concat(stack, " | "))
		Input.setLayerStack(stack)
	end
end

local function addLayerToStackIfMissing()
	local stack = Input.getLayerStack()
	local aircraftLayerIndex
	for i, name in ipairs(stack) do
		if name == LAYER_NAME then
			return -- already active
		end
		-- The aircraft's own layer is named "Unit <input-profile-name>", where
		-- <input-profile-name> is the profile *folder* name (e.g. "su-27"), not
		-- necessarily DCS.getPlayerUnitType()'s value (e.g. "Su-27") - so match by
		-- shape instead of composing the exact expected name ourselves.
		if name:match('^Unit ') and name ~= LAYER_NAME and name ~= 'Unit Default' then
			aircraftLayerIndex = i
		end
	end
	if not aircraftLayerIndex then
		-- The engine hasn't finished building/pushing "Unit <aircraft>" yet (e.g. we're
		-- mid mission-load/slot-change transition). Acting on the stack now would bake
		-- in whatever transient composition is active at this instant, so wait for the
		-- next poll instead of guessing a position.
		return
	end
	table.insert(stack, aircraftLayerIndex, LAYER_NAME)
	log.info("DataLink: adding input layer to stack: " .. table.concat(stack, " | "))
	Input.setLayerStack(stack)
end

-- Called periodically; applies or removes the DataLink layer depending on
-- whether it is supported/enabled for the aircraft currently being flown.
-- Idempotent: safe to call repeatedly, only touches the stack on change.
local function applyDataLinkInputLayer()
	local ok, err = pcall(function()
		if isSupportedAndEnabled() and ensureLayerCreated() then
			addLayerToStackIfMissing()
		else
			removeLayerFromStack()
		end
	end)
	if not ok then
		log.info("DataLink: applyDataLinkInputLayer error: " .. tostring(err))
	end
end

-- Polling (rather than hooking GameGUI.lua's onSimulationStart/onPlayerChangeSlot
-- globals) avoids fragility: those globals can be redefined later when the
-- mission GUI reloads, silently dropping a hook installed at plugin-load time.
-- UpdateManager (not a raw Gui.AddUpdateCallback registered here) is used
-- because this file runs very early, during the plugin/options scan, before
-- the in-flight GUI's own per-frame update loop exists; UpdateManager is the
-- shared dispatcher GameGUI.lua wires into that loop once it starts, so
-- functions added to it keep running regardless of when they were added.
local POLL_INTERVAL = 1.0
local lastPoll = 0
local function poll()
	local now = os.clock()
	if now - lastPoll < POLL_INTERVAL then return end
	lastPoll = now
	applyDataLinkInputLayer()
end

UpdateManager.add(poll)

log.info("DataLink: GUI input layer hook installed")
