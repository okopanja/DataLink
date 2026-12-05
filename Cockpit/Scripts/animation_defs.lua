ANIMATION_ARGS = {
    PANEL_VISIBILITY  =  0,
    BTN_TARGET_01  	  = 11,
    BTN_TARGET_02  	  = 12,
    BTN_TARGET_03  	  = 13,
    BTN_TARGET_04  	  = 14,
    BTN_TARGET_05  	  = 15,
    BTN_TARGET_06  	  = 16,
    BTN_TARGET_07  	  = 17,
    BTN_TARGET_08  	  = 18,
    BTN_TARGET_09  	  = 19,
    BTN_TARGET_10  	  = 20,
    BTN_VVOD      	  = 21,
    BTN_SBROS     	  = 22,
    BTN_FIGHTER_01    = 31,
    BTN_FIGHTER_02	  = 32,
    BTN_FIGHTER_03 	  = 33,
    BTN_FIGHTER_04 	  = 34,
    BTN_FIGHTER_GROUP = 35,
    ROT_KP_VEDUS_VEDOM = 70,
    ROT_PARA2_PARA1_GD_OTKL = 71,
}

ANIMATION_PARAMS = {
    PANEL_VISIBILITY    =  "PANEL_VISIBILITY",
    BTN_TARGET_01  	    =  "BTN_TARGET_01",
    BTN_TARGET_02  	    =  "BTN_TARGET_02",
    BTN_TARGET_03  	    =  "BTN_TARGET_03",
    BTN_TARGET_04  	    =  "BTN_TARGET_04",
    BTN_TARGET_05  	    =  "BTN_TARGET_05",
    BTN_TARGET_06  	    =  "BTN_TARGET_06",
    BTN_TARGET_07  	    =  "BTN_TARGET_07",
    BTN_TARGET_08  	    =  "BTN_TARGET_08",
    BTN_TARGET_09  	    =  "BTN_TARGET_09",
    BTN_TARGET_10  	    =  "BTN_TARGET_10",
    BTN_VVOD      	    =  "BTN_VVOD",
    BTN_SBROS     	    =  "BTN_SBROS",
    BTN_FIGHTER_01      =  "BTN_FIGHTER_01",
    BTN_FIGHTER_02	    =  "BTN_FIGHTER_02",
    BTN_FIGHTER_03 	    =  "BTN_FIGHTER_03",
    BTN_FIGHTER_04 	    =  "BTN_FIGHTER_04",
    BTN_FIGHTER_GROUP   =  "BTN_FIGHTER_GROUP",
    ROT_KP_VEDUS_VEDOM      =  "ROT_KP_VEDUS_VEDOM",
    ROT_PARA2_PARA1_GD_OTKL =  "ROT_PARA2_PARA1_GD_OTKL",
}

LIGHT_ANIMATION_ARGS = {
    LIGHT_TARGET_01 = 41,
    LIGHT_TARGET_02 = 42,
    LIGHT_TARGET_03 = 43,
    LIGHT_TARGET_04 = 44,
    LIGHT_TARGET_05 = 45,
    LIGHT_TARGET_06 = 46,
    LIGHT_TARGET_07 = 47,
    LIGHT_TARGET_08 = 48,
    LIGHT_TARGET_09 = 49,
    LIGHT_TARGET_10 = 50,

    LIGHT_VVOD       = 51,
    LIGHT_SBROS      = 52,

    LIGHT_FIGHTER_01 = 61,
    LIGHT_FIGHTER_02 = 62,
    LIGHT_FIGHTER_03 = 63,
    LIGHT_FIGHTER_04 = 64,
    LIGHT_FIGHTER_GROUP = 65,
}

LIGHT_ANIMATION_PARAMS = {
    LIGHT_TARGET_01 = "LIGHT_TARGET_01",
    LIGHT_TARGET_02 = "LIGHT_TARGET_02",
    LIGHT_TARGET_03 = "LIGHT_TARGET_03",
    LIGHT_TARGET_04 = "LIGHT_TARGET_04",
    LIGHT_TARGET_05 = "LIGHT_TARGET_05",
    LIGHT_TARGET_06 = "LIGHT_TARGET_06",
    LIGHT_TARGET_07 = "LIGHT_TARGET_07",
    LIGHT_TARGET_08 = "LIGHT_TARGET_08",
    LIGHT_TARGET_09 = "LIGHT_TARGET_09",
    LIGHT_TARGET_10 = "LIGHT_TARGET_10",
    LIGHT_VVOD       = "LIGHT_VVOD",
    LIGHT_SBROS      = "LIGHT_SBROS",
    LIGHT_FIGHTER_01 = "LIGHT_FIGHTER_01",
    LIGHT_FIGHTER_02 = "LIGHT_FIGHTER_02",
    LIGHT_FIGHTER_03 = "LIGHT_FIGHTER_03",
    LIGHT_FIGHTER_04 = "LIGHT_FIGHTER_04",
    LIGHT_FIGHTER_GROUP = "LIGHT_FIGHTER_GROUP",
}

-- Position is the discrete detent index; arg_value is the normalized
-- value sent to the clickable element.
KP_VEDUS_VEDOM_POSITIONS = {
    ["KP"] = { position = 0, arg_value = 0 },
    ["VEDUS"] = { position = 1, arg_value = 0.5 },
    ["VEDOM"] = { position = 2, arg_value = 1 },
}

PARA2_PARA1_GD_OTKL_POSITIONS = {
    ["PARA2"] = { position = 0, arg_value = 0 },
    ["PARA1"] = { position = 1, arg_value = 0.25 },
    ["GUIDANCE"] = { position = 2, arg_value = 0.5 },
    ["GD"] = { position = 3, arg_value = 0.75 },
    ["OTKL"] = { position = 4, arg_value = 1 },
}

function lookup_enum_position(enum_table, position)
    for name, entry in pairs(enum_table) do
        if entry.position == position then
            return name, entry
        end
    end
    return nil, nil
end
