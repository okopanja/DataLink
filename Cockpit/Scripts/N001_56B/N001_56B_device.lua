dofile(LockOn_Options.script_path.."common.lua")
local datalink_commands = dofile(LockOn_Options.script_path.."device_commands.lua")
local device_commands = datalink_commands.device_commands
local Keys = datalink_commands.keys
local first_command = datalink_commands.first_command
local last_command = datalink_commands.last_command
dofile(LockOn_Options.script_path.."animation_defs.lua")

-- ======================================================================
-- DataLink plugin – N001_56B_device.lua  (avLuaDevice backend)
--
-- N001-56B target-distribution panel: target, fighter, VVOD, SBROS,
-- KP/VEDUS/VEDOM and PARA2/PARA1/GD/OTKL controls.
-- ======================================================================

local dev = GetSelf()

-- Inital value
local kp_vedus_vedom_position = KP_VEDUS_VEDOM_POSITIONS.VEDOM.position
local para2_para1_guidance_gd_otkl_position = PARA2_PARA1_GUIDANCE_GD_OTKL_POSITIONS.PARA2.position

local CockpitLightPressAnimationParamHandles = {
	[device_commands.TARGET_01] = get_param_handle(LIGHT_ANIMATION_PARAMS.LIGHT_TARGET_01),
	[device_commands.TARGET_02] = get_param_handle(LIGHT_ANIMATION_PARAMS.LIGHT_TARGET_02),
	[device_commands.TARGET_03] = get_param_handle(LIGHT_ANIMATION_PARAMS.LIGHT_TARGET_03),
	[device_commands.TARGET_04] = get_param_handle(LIGHT_ANIMATION_PARAMS.LIGHT_TARGET_04),
	[device_commands.TARGET_05] = get_param_handle(LIGHT_ANIMATION_PARAMS.LIGHT_TARGET_05),
	[device_commands.TARGET_06] = get_param_handle(LIGHT_ANIMATION_PARAMS.LIGHT_TARGET_06),
	[device_commands.TARGET_07] = get_param_handle(LIGHT_ANIMATION_PARAMS.LIGHT_TARGET_07),
	[device_commands.TARGET_08] = get_param_handle(LIGHT_ANIMATION_PARAMS.LIGHT_TARGET_08),
	[device_commands.TARGET_09] = get_param_handle(LIGHT_ANIMATION_PARAMS.LIGHT_TARGET_09),
	[device_commands.TARGET_10] = get_param_handle(LIGHT_ANIMATION_PARAMS.LIGHT_TARGET_10),
	[device_commands.VVOD] = get_param_handle(LIGHT_ANIMATION_PARAMS.LIGHT_VVOD),
	[device_commands.SBROS] = get_param_handle(LIGHT_ANIMATION_PARAMS.LIGHT_SBROS),
	[device_commands.FIGHTER_01] = get_param_handle(LIGHT_ANIMATION_PARAMS.LIGHT_FIGHTER_01),
	[device_commands.FIGHTER_02] = get_param_handle(LIGHT_ANIMATION_PARAMS.LIGHT_FIGHTER_02),
	[device_commands.FIGHTER_03] = get_param_handle(LIGHT_ANIMATION_PARAMS.LIGHT_FIGHTER_03),
	[device_commands.FIGHTER_04] = get_param_handle(LIGHT_ANIMATION_PARAMS.LIGHT_FIGHTER_04),
	[device_commands.FIGHTER_GROUP] = get_param_handle(LIGHT_ANIMATION_PARAMS.LIGHT_FIGHTER_GROUP),
}

local function register_panel_commands()
	for id,command in pairs(device_commands) do
		dev:listen_command(command)
	end
	for id,key in pairs(Keys) do
		dev:listen_command(key)
	end
end

function post_initialize()
	register_panel_commands()
	dev:performClickableAction(device_commands.KP_VEDUS_VEDOM, KP_VEDUS_VEDOM_POSITIONS.VEDOM.arg_value, true)
	dev:performClickableAction(device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL, PARA2_PARA1_GUIDANCE_GD_OTKL_POSITIONS.PARA2.arg_value, true)
	log.info("N001-56B: post_initialize complete. Initial positions: KP_VEDUS_VEDOM="..tostring(kp_vedus_vedom_position)..", PARA2_PARA1_GUIDANCE_GD_OTKL="..tostring(para2_para1_guidance_gd_otkl_position))
end

local function animate_panel_controls(command, value)
	-- Button press/release animation is handled by the clickable element
	-- itself (see clickabledata.lua); this only toggles the associated
	-- indicator light.
	if CockpitLightPressAnimationParamHandles[command] ~= nil then
		if value == 1.0 then
			-- Light: toggle on press
			if command >= device_commands.TARGET_01 and command <= device_commands.TARGET_10 then
				-- togle light on/off
				CockpitLightPressAnimationParamHandles[command]:set(1.0 - CockpitLightPressAnimationParamHandles[command]:get(1.0))
				-- turn off all other target lights
				for current_command = device_commands.TARGET_01, device_commands.TARGET_10 do
					if current_command ~= command then
						CockpitLightPressAnimationParamHandles[current_command]:set(0)
					end
				end
			elseif command == device_commands.VVOD or command == device_commands.SBROS then
				-- turn on VVOD or SBROS light
				CockpitLightPressAnimationParamHandles[command]:set(1.0)
				-- turn off all other target lights
				for current_command = device_commands.TARGET_01, device_commands.TARGET_10 do
					CockpitLightPressAnimationParamHandles[current_command]:set(0)
				end
				-- turn off all fighter lights, including group
				for current_command = device_commands.FIGHTER_01, device_commands.FIGHTER_GROUP do
					CockpitLightPressAnimationParamHandles[current_command]:set(0)
				end
			elseif command >= device_commands.FIGHTER_01 and command <= device_commands.FIGHTER_GROUP then
				-- toggle fighter light on/off
				CockpitLightPressAnimationParamHandles[command]:set(1.0 - CockpitLightPressAnimationParamHandles[command]:get(1.0))
				-- turn off all other fighter lights, including group
				for current_command = device_commands.FIGHTER_01, device_commands.FIGHTER_GROUP do
					if current_command ~= command then
						CockpitLightPressAnimationParamHandles[current_command]:set(0)
					end
				end
			end
			-- TODO: consider adding a light-on sound here (e.g. if asynchronous)
		elseif value == 0 then
			-- Light: release logic
			if command >= device_commands.TARGET_01 and command <= device_commands.TARGET_10 then
				-- do nothing, the light stays on
			elseif command == device_commands.VVOD or command == device_commands.SBROS then
				-- VVOD or SBROS always go off when released
				CockpitLightPressAnimationParamHandles[command]:set(0)
			elseif command >= device_commands.FIGHTER_01 and command <= device_commands.FIGHTER_GROUP then
				-- do nothing, the light stays on
			end
			-- TODO: consider adding a light-off sound here (e.g. if asynchronous)
		end
	end
end

local function normalized_position(value, last_position)
	return math.max(0, math.min(math.floor(value * last_position + 0.5), last_position))
end

local function handle_panel_commands(command, value)
	if command == device_commands.TARGET_01 then
		print_message_to_user("N001-56B: received command TARGET_01 with value "..tostring(value))
	elseif command == device_commands.TARGET_02 then
		print_message_to_user("N001-56B: received command TARGET_02 with value "..tostring(value))
	elseif command == device_commands.TARGET_03 then
		print_message_to_user("N001-56B: received command TARGET_03 with value "..tostring(value))
	elseif command == device_commands.TARGET_04 then
		print_message_to_user("N001-56B: received command TARGET_04 with value "..tostring(value))
	elseif command == device_commands.TARGET_05 then
		print_message_to_user("N001-56B: received command TARGET_05 with value "..tostring(value))
	elseif command == device_commands.TARGET_06 then
		print_message_to_user("N001-56B: received command TARGET_06 with value "..tostring(value))
	elseif command == device_commands.TARGET_07 then
		print_message_to_user("N001-56B: received command TARGET_07 with value "..tostring(value))
	elseif command == device_commands.TARGET_08 then
		print_message_to_user("N001-56B: received command TARGET_08 with value "..tostring(value))
	elseif command == device_commands.TARGET_09 then
		print_message_to_user("N001-56B: received command TARGET_09 with value "..tostring(value))
	elseif command == device_commands.TARGET_10 then
		print_message_to_user("N001-56B: received command TARGET_10 with value "..tostring(value))
	elseif command == device_commands.VVOD then
		print_message_to_user("N001-56B: received command VVOD with value "..tostring(value))
	elseif command == device_commands.SBROS then
		print_message_to_user("N001-56B: received command SBROS with value "..tostring(value))
	elseif command == device_commands.FIGHTER_01 then
		print_message_to_user("N001-56B: received command FIGHTER_01 with value "..tostring(value))
	elseif command == device_commands.FIGHTER_02 then
		print_message_to_user("N001-56B: received command FIGHTER_02 with value "..tostring(value))
	elseif command == device_commands.FIGHTER_03 then
		print_message_to_user("N001-56B: received command FIGHTER_03 with value "..tostring(value))
	elseif command == device_commands.FIGHTER_04 then
		print_message_to_user("N001-56B: received command FIGHTER_04 with value "..tostring(value))
	elseif command == device_commands.FIGHTER_GROUP then
		print_message_to_user("N001-56B: received command FIGHTER_GROUP with value "..tostring(value))
	elseif command == device_commands.KP_VEDUS_VEDOM then
		log.info("N001-56B: received command KP_VEDUS_VEDOM with value "..tostring(value))
		kp_vedus_vedom_position = normalized_position(value, KP_VEDUS_VEDOM_POSITIONS.VEDOM.position)
		local position_name = lookup_enum_position(KP_VEDUS_VEDOM_POSITIONS, kp_vedus_vedom_position)
		log.info("N001-56B: received command KP_VEDUS_VEDOM, set to "..position_name.." with value "..tostring(value))
		print_message_to_user("N001-56B: received command KP_VEDUS_VEDOM, set to "..position_name.." with value "..tostring(value))
	elseif command == device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL then
		para2_para1_guidance_gd_otkl_position = normalized_position(value, PARA2_PARA1_GUIDANCE_GD_OTKL_POSITIONS.OTKL.position)
		local position_name = lookup_enum_position(PARA2_PARA1_GUIDANCE_GD_OTKL_POSITIONS, para2_para1_guidance_gd_otkl_position)
		log.info("N001-56B: received command PARA2_PARA1_GUIDANCE_GD_OTKL, set to "..position_name.." with value "..tostring(value))
		print_message_to_user("N001-56B: received command PARA2_PARA1_GUIDANCE_GD_OTKL, set to "..position_name.." with value "..tostring(value))
	elseif command == device_commands.KP_VEDUS_VEDOM_CW then
		print_message_to_user("N001-56B: received command KP_VEDUS_VEDOM_CW with value "..tostring(value))
		log.info("N001-56B: KP_VEDUS_VEDOM position before CW command: "..tostring(kp_vedus_vedom_position))
		kp_vedus_vedom_position = math.min(kp_vedus_vedom_position + 1, KP_VEDUS_VEDOM_POSITIONS.VEDOM.position)
		local _, position = lookup_enum_position(KP_VEDUS_VEDOM_POSITIONS, kp_vedus_vedom_position)
		dev:performClickableAction(device_commands.KP_VEDUS_VEDOM, position.arg_value, false)
		log.info("N001-56B: KP_VEDUS_VEDOM position after CW command: "..tostring(kp_vedus_vedom_position))
	elseif command == device_commands.KP_VEDUS_VEDOM_CCW then
		print_message_to_user("N001-56B: received command KP_VEDUS_VEDOM_CCW with value "..tostring(value))
		log.info("N001-56B: KP_VEDUS_VEDOM position before CCW command: "..tostring(kp_vedus_vedom_position))
		kp_vedus_vedom_position = math.max(kp_vedus_vedom_position - 1, KP_VEDUS_VEDOM_POSITIONS.KP.position)
		local _, position = lookup_enum_position(KP_VEDUS_VEDOM_POSITIONS, kp_vedus_vedom_position)
		dev:performClickableAction(device_commands.KP_VEDUS_VEDOM, position.arg_value, false)
		log.info("N001-56B: KP_VEDUS_VEDOM position after CCW command: "..tostring(kp_vedus_vedom_position))
	elseif command == device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL_CW then
		print_message_to_user("N001-56B: received command PARA2_PARA1_GUIDANCE_GD_OTKL_CW with value "..tostring(value))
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
		print_message_to_user("N001-56B: received command PARA2_PARA1_GUIDANCE_GD_OTKL_CCW with value "..tostring(value))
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
	log.info("N001-56B: SetCommand: command="..tostring(command).." value="..tostring(value))
	if command >= first_command and command <= last_command then
		print_message_to_user("N001-56B: trying to animate and sound for command "..tostring(command).." with value "..tostring(value))
		animate_panel_controls(command, value)
		handle_panel_commands(command, value)
	else
		log.info("N001-56B: received unhandled command "..tostring(command).." with value "..tostring(value))
	end

	return 0
end

-- must be false in order to receive updates.
need_to_be_closed = false
