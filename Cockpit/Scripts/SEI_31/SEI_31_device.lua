dofile(LockOn_Options.script_path.."common.lua")
dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."SEI_31/SEI_31_data_interface.lua")
dofile(LockOn_Options.script_path.."SEI_31/SEI_31_definitions.lua")

-- Device script for the SEI-31 device in the DataLink plugin.
--
-- The SEI-31 reflects the HUD state of the parent Su-27 by mirroring the
-- commands the pilot issues to the plane-mode controls. Only the two state
-- variables that those commands drive are tracked here:
--   * zoom_level  - HUD range scale (index into HDDScales)
--   * last_mode   - the last active plane mode
-- Contact rendering is intentionally left out for now.
local UPDATE_INTERVAL = 0.1
make_default_activity(UPDATE_INTERVAL)


local dev = GetSelf()
local dev_sei_31 = GetDevice(devices.SEI_31)
local aircraft_type = get_aircraft_type()
print_message_to_user("DataLink: SEI-31 device loaded for "..aircraft_type)

-- State variables mirrored from the Su-27 plane-mode controls.
local zoom_level  = SEI_31_DEFAULT_ZOOM_LEVEL
local last_mode   = SEI_31_STATE_TRIGGERS.iCommandPlaneModeNAV
local mode_name = SEI_31_MODE_NAMES[SEI_31_STATE_TRIGGERS.iCommandPlaneModeNAV]
local mode_has_changed = false

-- Parameter handles exposed to the page via the shared parameter table.
local zoom_level_handle  = get_param_handle(SEI_31_ZOOM_LEVEL)
local sei_31_mode_handle   = get_param_handle(SEI_31_MODE)
zoom_level_handle:set(zoom_level)
sei_31_mode_handle:set(mode_name)
    
-- Clamp the zoom level into the valid range of HDDScales and push it out.
local function set_zoom(value)
	zoom_level = math.max(1, math.min(math.floor(value), #HDDScales))
	zoom_level_handle:set(zoom_level)
end

function post_initialize()
	-- Register the plane-mode commands so the C++ router delivers them to SetCommand.
	for _, command in pairs(SEI_31_STATE_TRIGGERS) do
		dev:listen_command(command)
	end
end

function SetCommand(command, value)
	if command == SEI_31_STATE_TRIGGERS.iCommandPlaneZoomIn then
		set_zoom(zoom_level - 1)
		return 0

	elseif command == SEI_31_STATE_TRIGGERS.iCommandPlaneZoomOut then
		set_zoom(zoom_level + 1)
		return 0

	elseif command == SEI_31_STATE_TRIGGERS.iCommandPlaneModeNAV then
		set_zoom(SEI_31_DEFAULT_ZOOM_LEVEL)
		last_mode = SEI_31_STATE_TRIGGERS.iCommandPlaneModeNAV
		mode_name = SEI_31_MODE_NAMES[last_mode]
		sei_31_mode_handle:set(mode_name)
		mode_has_changed = true

	elseif command == SEI_31_STATE_TRIGGERS.iCommandPlaneModeBVR then
		set_zoom(SEI_31_DEFAULT_ZOOM_LEVEL)
		last_mode = SEI_31_STATE_TRIGGERS.iCommandPlaneModeBVR
		mode_name = SEI_31_MODE_NAMES[last_mode]
		sei_31_mode_handle:set(mode_name)
		mode_has_changed = true

	elseif command == SEI_31_STATE_TRIGGERS.iCommandPlaneModeVS then
		if last_mode ~= SEI_31_STATE_TRIGGERS.iCommandPlaneModeVS then
			set_zoom(2)
		end
		last_mode = SEI_31_STATE_TRIGGERS.iCommandPlaneModeVS
		mode_name = SEI_31_MODE_NAMES[last_mode]
		sei_31_mode_handle:set(mode_name)
		mode_has_changed = true

	elseif command == SEI_31_STATE_TRIGGERS.iCommandPlaneModeBore then
		-- In Bore-sight the HUD only zooms in if it was previously in BVR.
		if last_mode == SEI_31_STATE_TRIGGERS.iCommandPlaneModeBVR then
			set_zoom(2)
		end
		last_mode = SEI_31_STATE_TRIGGERS.iCommandPlaneModeBore
		mode_name = SEI_31_MODE_NAMES[last_mode]
		sei_31_mode_handle:set(mode_name)
		mode_has_changed = true

	elseif command == SEI_31_STATE_TRIGGERS.iCommandPlaneModeHelmet then
		-- In Helmet the HUD only zooms in if it was previously in BVR.
		if last_mode == SEI_31_STATE_TRIGGERS.iCommandPlaneModeBVR then
			set_zoom(2)
		end
		last_mode = SEI_31_STATE_TRIGGERS.iCommandPlaneModeHelmet
		mode_name = SEI_31_MODE_NAMES[last_mode]
		sei_31_mode_handle:set(mode_name)
		mode_has_changed = true

	elseif command == SEI_31_STATE_TRIGGERS.iCommandPlaneModeFI0 then
		last_mode = SEI_31_STATE_TRIGGERS.iCommandPlaneModeFI0
		mode_name = SEI_31_MODE_NAMES[last_mode]
		sei_31_mode_handle:set(mode_name)
		mode_has_changed = true

	elseif command == SEI_31_STATE_TRIGGERS.iCommandPlaneModeGround then
		set_zoom(3)
		last_mode = SEI_31_STATE_TRIGGERS.iCommandPlaneModeGround
		mode_name = SEI_31_MODE_NAMES[last_mode]
		sei_31_mode_handle:set(mode_name)
		mode_has_changed = true

	elseif command == SEI_31_STATE_TRIGGERS.iCommandPlaneModeGrid then
		last_mode = SEI_31_STATE_TRIGGERS.iCommandPlaneModeGrid
		mode_name = SEI_31_MODE_NAMES[last_mode]
		sei_31_mode_handle:set(mode_name)
		mode_has_changed = true

	elseif command == SEI_31_STATE_TRIGGERS.iCommandPowerOnOff then
		set_zoom(SEI_31_DEFAULT_ZOOM_LEVEL)
		last_mode = SEI_31_STATE_TRIGGERS.iCommandPowerOnOff
		mode_name = SEI_31_MODE_NAMES[last_mode]
		sei_31_mode_handle:set(mode_name)
		mode_has_changed = true

	end

	if mode_has_changed then
		print_message_to_user("DataLink: SEI-31 mode changed to "..mode_name)
	end
	mode_has_changed = false

	return 0
end

function update()
end

-- TODO: Implement contact rendering for the SEI-31 device here.
need_to_be_closed = false
