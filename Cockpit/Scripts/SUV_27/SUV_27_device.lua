dofile(LockOn_Options.script_path.."common.lua")
dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."K_DlAE/K_DlAE_data_interface.lua")
dofile(LockOn_Options.script_path.."SEI_31/SEI_31_data_interface.lua")

-- Device script for the SUV_27 device in the DataLink plugin.
local UPDATE_INTERVAL = 0.1
make_default_activity(UPDATE_INTERVAL)
local dev = GetSelf()
local dev_K_DlAE = GetDevice(devices.K_DlAE)
local aircraft_type = get_aircraft_type()
print_message_to_user("DataLink: SUV_27 device loaded for "..aircraft_type)

function post_initialize()

end

function update()
	-- TODO: Implement the update logic for the SUV_27 device here.
end

function SetCommand(command, value)
end

-- TODO: Implement the device logic for the SUV_27 device here.
need_to_be_closed = false