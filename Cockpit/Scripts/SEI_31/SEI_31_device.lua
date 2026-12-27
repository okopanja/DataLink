dofile(LockOn_Options.script_path.."common.lua")
dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."SEI_31/SEI_31_data_interface.lua")

-- Device script for the SEI-31 device in the DataLink plugin.
local UPDATE_INTERVAL = 0.1
make_default_activity(UPDATE_INTERVAL)


local dev = GetSelf()
local dev_sei_31 = GetDevice(devices.SEI_31)
local aircraft_type = get_aircraft_type()
print_message_to_user("DataLink: SEI-31 device loaded for "..aircraft_type)

function post_initialize()
end

function SetCommand(command, value)
end

function update()
end

-- TODO: Implement the device logic for the SEI-31 device here.
need_to_be_closed = false