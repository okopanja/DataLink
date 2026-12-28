dofile(folder..[[../../Cockpit/Scripts/devices.lua]])
local datalink_commands = dofile(folder..[[../../Cockpit/Scripts/device_commands.lua]])
local device_commands = datalink_commands.device_commands
local Keys = datalink_commands.keys
dofile(folder..[[../../Cockpit/Scripts/animation_defs.lua]])

local profile = {
    keyCommands = {
        -- Start: KP_VEDUS_VEDOM
        {
            down = device_commands.KP_VEDUS_VEDOM_CW,
            value_down = 1,
            cockpit_device_id = SPEC_COMM_PVD_INPUT_DEVICE_ID,
            name = _("DataLink Role Selector - CW"),
            category = {
                _('Instrument Panel'),
            }
        },
        {
            down = device_commands.KP_VEDUS_VEDOM_CCW,
            value_down = 1,
            cockpit_device_id = SPEC_COMM_PVD_INPUT_DEVICE_ID,
            name = _("DataLink Role Selector - CCW"),
            category = {
                _('Instrument Panel'),
            }
        },
        {
            down = device_commands.KP_VEDUS_VEDOM,
            value_down = KP_VEDUS_VEDOM_POSITIONS.KP.arg_value,
            cockpit_device_id = SPEC_COMM_PVD_INPUT_DEVICE_ID,
            name = _("DataLink Role Selector - KP"),
            category = {
                _('Instrument Panel'),
            }
        },
        {
            down = device_commands.KP_VEDUS_VEDOM,
            value_down = KP_VEDUS_VEDOM_POSITIONS.VEDUS.arg_value,
            cockpit_device_id = SPEC_COMM_PVD_INPUT_DEVICE_ID,
            name = _("DataLink Role Selector - VEDUS"),
            category = {
                _('Instrument Panel'),
            }
        },
        {
            down = device_commands.KP_VEDUS_VEDOM,
            value_down = KP_VEDUS_VEDOM_POSITIONS.VEDOM.arg_value,
            cockpit_device_id = SPEC_COMM_PVD_INPUT_DEVICE_ID,
            name = _("DataLink Role Selector - VEDOM"),
            category = {
                _('Instrument Panel'),
            }
        },
        -- End: KP_VEDUS_VEDOM
        -- Start: PARA2_PARA1_GUIDANCE_GD_OTKL
        {
            down = device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL_CW,
            value_down = 1,
            cockpit_device_id = SPEC_COMM_PVD_INPUT_DEVICE_ID,
            -- combos = {{key = ']', reformers = {'LCtrl', 'LShift'}}},
            name = _("DataLink Para2/Para1/Guidance/GD/Otkl Selector - CW"),
            category = {
                _('Instrument Panel'),
            }
        },
        {
            down = device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL_CCW,
            value_down = 1,
            cockpit_device_id = SPEC_COMM_PVD_INPUT_DEVICE_ID,
            -- combos = {{key = '[', reformers = {'LCtrl', 'LShift'}}},
            name = _("DataLink Para2/Para1/Guidance/GD/Otkl Selector - CCW"),
            category = {
                _('Instrument Panel'),
            }
        },
        {
            down = device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL,
            value_down = PARA2_PARA1_GUIDANCE_GD_OTKL_POSITIONS.PARA2.arg_value,
            cockpit_device_id = SPEC_COMM_PVD_INPUT_DEVICE_ID,
            name = _("DataLink Para2/Para1/Guidance/GD/Otkl Selector - PARA2"),
            category = {
                _('Instrument Panel'),
            }
        },
        {
            down = device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL,
            value_down = PARA2_PARA1_GUIDANCE_GD_OTKL_POSITIONS.PARA1.arg_value,
            cockpit_device_id = SPEC_COMM_PVD_INPUT_DEVICE_ID,
            name = _("DataLink Para2/Para1/Guidance/GD/Otkl Selector - PARA1"),
            category = {
                _('Instrument Panel'),
            }
        },
        {
            down = device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL,
            value_down = PARA2_PARA1_GUIDANCE_GD_OTKL_POSITIONS.GUIDANCE.arg_value,
            cockpit_device_id = SPEC_COMM_PVD_INPUT_DEVICE_ID,
            name = _("DataLink Para2/Para1/Guidance/GD/Otkl Selector - GUIDANCE"),
            category = {
                _('Instrument Panel'),
            }
        },
        {
            down = device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL,
            value_down = PARA2_PARA1_GUIDANCE_GD_OTKL_POSITIONS.GD.arg_value,
            cockpit_device_id = SPEC_COMM_PVD_INPUT_DEVICE_ID,
            name = _("DataLink Para2/Para1/Guidance/GD/Otkl Selector - GD"),
            category = {
                _('Instrument Panel'),
            }
        },
        {
            down = device_commands.PARA2_PARA1_GUIDANCE_GD_OTKL,
            value_down = PARA2_PARA1_GUIDANCE_GD_OTKL_POSITIONS.OTKL.arg_value,
            cockpit_device_id = SPEC_COMM_PVD_INPUT_DEVICE_ID,
            name = _("DataLink Para2/Para1/Guidance/GD/Otkl Selector - OTKL"),
            category = {
                _('Instrument Panel'),
            }
        },
        -- End: PARA2_PARA1_GUIDANCE_GD_OTKL
    },
    -- axisCommands = {
    -- }
}

return profile
