dofile(LockOn_Options.script_path.."common.lua")
dofile(LockOn_Options.script_path.."devices.lua")

local binaries_path = LockOn_Options.script_path .. [[..\..\Scripts\Hooks\External\binaries\]]
local lua_path = binaries_path .. [[lua\?.lua]]
local dll_path = binaries_path .. [[dll\?.dll]]
-- The leading ";" is required: the default package.path does not end with one.
package.path = package.path .. ";" .. lua_path
package.cpath = package.cpath .. ";" .. dll_path

print_message_to_user(lua_path)
print_message_to_user(dll_path)
-- -- make sure SSL library is loaded before nats get used
require("ssl")

-- Device script for the K_DlAE device in the DataLink plugin.
local UPDATE_INTERVAL = 0.1
make_default_activity(UPDATE_INTERVAL)


local dev = GetSelf()
local dev_suv_27 = GetDevice(devices.SUV_27)
local aircraft_type = get_aircraft_type()
local suv_27_param = get_param_handle("SUV_27_param")
print_message_to_user("DataLink: K_DlAE device loaded for "..aircraft_type)

function post_initialize()
end

function update()
end

-- TODO: Implement the device logic for the K_DlAE device here.
need_to_be_closed = false