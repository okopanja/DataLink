dofile(LockOn_Options.script_path.."common.lua")
local datalink_commands = dofile(LockOn_Options.script_path.."device_commands.lua")
local device_commands = datalink_commands.device_commands
local first_command = datalink_commands.first_command
local last_command = datalink_commands.last_command
dofile(LockOn_Options.script_path.."animation_defs.lua")

-- ======================================================================
-- DataLink plugin – SpecComm_PVD_device.lua  (avLuaDevice backend)
--
-- Special-comm PVD rotary controls: KP/VEDUS/VEDOM hierarchy selector and
-- PARA2/PARA1/GUIDANCE/GD/OTKL mode selector, including their CW/CCW
-- increment/decrement variants. The corresponding clickable elements are
-- bound to devices.SpecComm_PVD in clickabledata.lua.
-- ======================================================================

local dev = GetSelf()

-- Inital value
local kp_vedus_vedom_position = KP_VEDUS_VEDOM_POSITIONS.VEDOM.position
local para2_para1_guidance_gd_otkl_position = PARA2_PARA1_GUIDANCE_GD_OTKL_POSITIONS.PARA2.position

local function register_panel_commands()
	dev:listen_command(device_commands.KP_VEDUS_VEDOM)
	dev:listen_command(device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL)
	dev:listen_command(device_commands.KP_VEDUS_VEDOM_CW)
	dev:listen_command(device_commands.KP_VEDUS_VEDOM_CCW)
	dev:listen_command(device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL_CW)
	dev:listen_command(device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL_CCW)
end

function post_initialize()
	register_panel_commands()
	dev:performClickableAction(device_commands.KP_VEDUS_VEDOM, KP_VEDUS_VEDOM_POSITIONS.VEDOM.arg_value, true)
	dev:performClickableAction(device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL, PARA2_PARA1_GUIDANCE_GD_OTKL_POSITIONS.PARA2.arg_value, true)
	log.info("SpecComm_PVD: post_initialize complete. Initial positions: KP_VEDUS_VEDOM="..tostring(kp_vedus_vedom_position)..", PARA2_PARA1_GUIDANCE_GD_OTKL="..tostring(para2_para1_guidance_gd_otkl_position))
end

local function normalized_position(value, last_position)
	return math.max(0, math.min(math.floor(value * last_position + 0.5), last_position))
end

local function handle_panel_commands(command, value)
	if command == device_commands.KP_VEDUS_VEDOM then
		log.info("SpecComm_PVD: received command KP_VEDUS_VEDOM with value "..tostring(value))
		kp_vedus_vedom_position = normalized_position(value, KP_VEDUS_VEDOM_POSITIONS.VEDOM.position)
		local position_name = lookup_enum_position(KP_VEDUS_VEDOM_POSITIONS, kp_vedus_vedom_position)
		log.info("SpecComm_PVD: received command KP_VEDUS_VEDOM, set to "..position_name.." with value "..tostring(value))
		print_message_to_user("SpecComm_PVD: received command KP_VEDUS_VEDOM, set to "..position_name.." with value "..tostring(value))
	elseif command == device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL then
		para2_para1_guidance_gd_otkl_position = normalized_position(value, PARA2_PARA1_GUIDANCE_GD_OTKL_POSITIONS.OTKL.position)
		local position_name = lookup_enum_position(PARA2_PARA1_GUIDANCE_GD_OTKL_POSITIONS, para2_para1_guidance_gd_otkl_position)
		log.info("SpecComm_PVD: received command PARA2_PARA1_GUIDANCE_GD_OTKL, set to "..position_name.." with value "..tostring(value))
		print_message_to_user("SpecComm_PVD: received command PARA2_PARA1_GUIDANCE_GD_OTKL, set to "..position_name.." with value "..tostring(value))
	elseif command == device_commands.KP_VEDUS_VEDOM_CW then
		print_message_to_user("SpecComm_PVD: received command KP_VEDUS_VEDOM_CW with value "..tostring(value))
		log.info("SpecComm_PVD: KP_VEDUS_VEDOM position before CW command: "..tostring(kp_vedus_vedom_position))
		kp_vedus_vedom_position = math.min(kp_vedus_vedom_position + 1, KP_VEDUS_VEDOM_POSITIONS.VEDOM.position)
		local _, position = lookup_enum_position(KP_VEDUS_VEDOM_POSITIONS, kp_vedus_vedom_position)
		dev:performClickableAction(device_commands.KP_VEDUS_VEDOM, position.arg_value, false)
		log.info("SpecComm_PVD: KP_VEDUS_VEDOM position after CW command: "..tostring(kp_vedus_vedom_position))
	elseif command == device_commands.KP_VEDUS_VEDOM_CCW then
		print_message_to_user("SpecComm_PVD: received command KP_VEDUS_VEDOM_CCW with value "..tostring(value))
		log.info("SpecComm_PVD: KP_VEDUS_VEDOM position before CCW command: "..tostring(kp_vedus_vedom_position))
		kp_vedus_vedom_position = math.max(kp_vedus_vedom_position - 1, KP_VEDUS_VEDOM_POSITIONS.KP.position)
		local _, position = lookup_enum_position(KP_VEDUS_VEDOM_POSITIONS, kp_vedus_vedom_position)
		dev:performClickableAction(device_commands.KP_VEDUS_VEDOM, position.arg_value, false)
		log.info("SpecComm_PVD: KP_VEDUS_VEDOM position after CCW command: "..tostring(kp_vedus_vedom_position))
	elseif command == device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL_CW then
		print_message_to_user("SpecComm_PVD: received command PARA2_PARA1_GUIDANCE_GD_OTKL_CW with value "..tostring(value))
		para2_para1_guidance_gd_otkl_position = math.min(
			para2_para1_guidance_gd_otkl_position + 1,
			PARA2_PARA1_GUIDANCE_GD_OTKL_POSITIONS.OTKL.position
		)
		local _, position = lookup_enum_position(PARA2_PARA1_GUIDANCE_GD_OTKL_POSITIONS, para2_para1_guidance_gd_otkl_position)
		dev:performClickableAction(
			device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL,
			position.arg_value,
			false
		)
	elseif command == device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL_CCW then
		print_message_to_user("SpecComm_PVD: received command PARA2_PARA1_GUIDANCE_GD_OTKL_CCW with value "..tostring(value))
		para2_para1_guidance_gd_otkl_position = math.max(
			para2_para1_guidance_gd_otkl_position - 1,
			PARA2_PARA1_GUIDANCE_GD_OTKL_POSITIONS.PARA2.position
		)
		local _, position = lookup_enum_position(PARA2_PARA1_GUIDANCE_GD_OTKL_POSITIONS, para2_para1_guidance_gd_otkl_position)
		dev:performClickableAction(
			device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL,
			position.arg_value,
			false
		)
	end
end

function SetCommand(command, value)
	log.info("SpecComm_PVD: SetCommand: command="..tostring(command).." value="..tostring(value))
	if command >= first_command and command <= last_command then
		handle_panel_commands(command, value)
	else
		log.info("SpecComm_PVD: received unhandled command "..tostring(command).." with value "..tostring(value))
	end

	return 0
end

-- must be false in order to receive updates.
need_to_be_closed = false