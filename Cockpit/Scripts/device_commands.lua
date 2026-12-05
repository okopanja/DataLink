local count = 3000
local function counter()
	count = count + 1
	return count
end

local device_commands = {}

-- Target commands
device_commands.TARGET_01 = counter()
device_commands.TARGET_02 = counter()
device_commands.TARGET_03 = counter()
device_commands.TARGET_04 = counter()
device_commands.TARGET_05 = counter()
device_commands.TARGET_06 = counter()
device_commands.TARGET_07 = counter()
device_commands.TARGET_08 = counter()
device_commands.TARGET_09 = counter()
device_commands.TARGET_10 = counter()
device_commands.VVOD = counter()
device_commands.SBROS = counter()

-- Wingman commands
device_commands.FIGHTER_01 = counter()
device_commands.FIGHTER_02 = counter()
device_commands.FIGHTER_03 = counter()
device_commands.FIGHTER_04 = counter()
device_commands.FIGHTER_GROUP = counter()

-- Rotary switch commands
device_commands.KP_VEDUS_VEDOM = counter()
device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL = counter()
device_commands.KP_VEDUS_VEDOM_CW = counter()
device_commands.KP_VEDUS_VEDOM_CCW = counter()
device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL_CW = counter()
device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL_CCW = counter()

local keys = {}

local first_command = device_commands.TARGET_01
local last_command = device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL_CCW

return {
	device_commands = device_commands,
	keys = keys,
	first_command = first_command,
	last_command = last_command,
}
