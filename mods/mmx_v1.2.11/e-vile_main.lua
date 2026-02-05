-----------------------------------------------------------------
----- LOCALIZED FUNCTIONS ---------------------------------------
-----------------------------------------------------------------
local network_send, network_player_set_override_palette_color, network_player_get_palette_color, mmx_update_local_intro_timer,
mmx_update_props, mmx_update_sleeping, mmx_update_idle, mmx_update_walking, mmx_update_jump_fall, mmx_update_landing, mmx_update_brake_stop,
mmx_update_stop_crouch, mmx_update_butt_slide, mmx_update_punching, mmx_update_groundpound, mmx_update_turnaround, mmx_update_grab,
smlua_anim_util_set_animation, mmx_update_water_jump, mmx_resize_char, act_dash, mmx_update_rollout, transition_into_idle_or_walk =
network_send, network_player_set_override_palette_color, network_player_get_palette_color, mmx_update_local_intro_timer,
mmx_update_props, mmx_update_sleeping, mmx_update_idle, mmx_update_walking, mmx_update_jump_fall, mmx_update_landing, mmx_update_brake_stop,
mmx_update_stop_crouch, mmx_update_butt_slide, mmx_update_punching, mmx_update_groundpound, mmx_update_turnaround, mmx_update_grab,
smlua_anim_util_set_animation, mmx_update_water_jump, mmx_resize_char, act_dash, mmx_update_rollout, transition_into_idle_or_walk

---------------------------------------------------------------
--- INIT ------------------------------------------------------
---------------------------------------------------------------
E_model_mmx_vile = smlua_model_util_get_id("vile_geo")
E_model_mmx_vile_mk2 = smlua_model_util_get_id("vile_mk2_geo")
E_model_mmx_vile_animated_alpha = smlua_model_util_get_id("vile_animated_alpha_geo")
local VILE_SHOOT_DURATION = 3
local VILE_WEAK_SHOT_METER = 0.55

vile_defaultcolors = {
    -- PANTS
    [0] = {r = 56, g = 72, b = 85},
    -- SHIRT
    [1] = {r = 106, g = 95, b = 190},
    -- GLOVES
    [2] = {r = 255, g = 255, b = 255},
    -- SHOES
    [3] = {r = 50, g = 178, b = 220},
    -- HAIR
    [4] = {r = 111, g = 177, b = 13},
    -- SKIN
    [5] = {r = 255, g = 215, b = 72},
    -- CAP
    [6] = {r = 254, g = 53, b = 43},
    -- EMBLEM
    [7] = {r = 121, g = 121, b = 121}
}

vile_mk2_defaultcolors = {
    -- PANTS
    [0] = {r = 45, g = 42, b = 163},
    -- SHIRT
    [1] = {r = 58, g = 86, b = 255},
    -- GLOVES
    [2] = {r = 255, g = 255, b = 255},
    -- SHOES
    [3] = {r = 255, g = 146, b = 0},
    -- HAIR
    [4] = {r = 233, g = 0, b = 23},
    -- SKIN
    [5] = {r = 81, g = 169, b = 255},
    -- CAP
    [6] = {r = 255, g = 215, b = 0},
    -- EMBLEM
    [7] = {r = 165, g = 6, b = 86}
}

---------------------------------------------------------------
--- ACTIONS ---------------------------------------------------
---------------------------------------------------------------

-- DECLARATION
ACT_SHOULDER_CANNON = allocate_mario_action(ACT_GROUP_MOVING | ACT_FLAG_MOVING)
ACT_AIR_SHOULDER_CANNON = allocate_mario_action(ACT_GROUP_AIRBORNE | ACT_FLAG_AIR | ACT_FLAG_MOVING | ACT_FLAG_ALLOW_VERTICAL_WIND_ACTION)
ACT_LEG_NAPALM = allocate_mario_action(ACT_GROUP_MOVING | ACT_FLAG_MOVING)
ACT_AIR_LEG_NAPALM = allocate_mario_action(ACT_GROUP_AIRBORNE | ACT_FLAG_AIR | ACT_FLAG_MOVING | ACT_FLAG_ALLOW_VERTICAL_WIND_ACTION)


local ALLOWED_SHOOT_ACTIONS = {
    [ACT_WALKING_CUSTOM] = true,
    [ACT_WALKING] = true,
    [ACT_IDLE] = true,
    [ACT_DECELERATING] = true,
    [ACT_BRAKING] = true,
    [ACT_BRAKING_STOP] = true,
    [ACT_JUMP_CUSTOM] = true,
    [ACT_FREEFALL_CUSTOM] = true,
    [ACT_FREEFALL_LAND] = true,
    [ACT_FREEFALL_LAND_STOP] = true,
    [ACT_PUNCHING] = true,
    [ACT_MOVE_PUNCHING] = true,
    [ACT_WALL_KICK_CUSTOM] = true,
    [ACT_AIR_HIT_WALL_CUSTOM] = true,
    [ACT_WALL_SLIDE] = true,
    [ACT_WATER_JUMP] = true,
    [ACT_PANTING] = true,
    [ACT_TURNING_AROUND] = true,
}


-- DEFINITION
function act_shoulder_cannon(m)
    local s = gPlayerSyncTable[m.playerIndex]
    if m.playerIndex == 0 then
        if (m.actionTimer < 11) then
            s.vile_lowered_cannon = 1
        else
            s.vile_lowered_cannon = 0
        end
    end
    set_mario_animation(m, MARIO_ANIM_IDLE_HEAD_CENTER)
    if (m.actionTimer == 1) then
        math.random()
        local sound_rng = math.random(0, 1)
        if sound_rng == 0 then
            if (enable_sounds) then
                play_character_sound(m, CHAR_SOUND_SNORING2)
            end
        else
            play_mario_action_sound(m, CHAR_SOUND_PUNCH_HOO, 1)
        end
        spawn_shot(m, 100, 60, -5000, 2)
    end
    m.actionTimer = m.actionTimer + 1
    smlua_anim_util_set_animation(m.marioObj, "vile_shoulder_cannon")
    set_anim_to_frame(m, m.actionTimer)
    if m.actionTimer == 15 then
        return transition_into_idle_or_walk(m, 43)
    end
    if (m.input & INPUT_OFF_FLOOR) ~= 0 then
        return set_mario_action(m, ACT_FREEFALL_CUSTOM, 0)
    end
    stationary_ground_step(m)
    return false
end

function act_air_shoulder_cannon(m)
    local s = gPlayerSyncTable[m.playerIndex]
    if m.playerIndex == 0 then
        if (m.actionTimer < 11) then
            s.vile_lowered_cannon = 1
        else
            s.vile_lowered_cannon = 0
        end
    end
    set_mario_animation(m, MARIO_ANIM_SINGLE_JUMP)
    if (m.actionTimer == 1) then
        math.random()
        local sound_rng = math.random(0, 1)
        if sound_rng == 0 then
            if (enable_sounds) then
                play_character_sound(m, CHAR_SOUND_SNORING2)
            end
        else
            play_mario_action_sound(m, CHAR_SOUND_PUNCH_HOO, 1)
        end
        local mGfx = m.marioObj.header.gfx
        spawn_shot(m, 100, 60, -5000, 2)
    end
    smlua_anim_util_set_animation(m.marioObj, "vile_air_shoulder_cannon")
    set_anim_to_frame(m, m.actionTimer)
    m.actionTimer = m.actionTimer + 1

    m.vel.y = 0
    mario_set_forward_vel(m, 0.0)
    if perform_air_step(m, 0) == AIR_STEP_LANDED then
        if check_fall_damage_or_get_stuck(m, ACT_HARD_BACKWARD_GROUND_KB) == 0 then
            return set_mario_action(m, ACT_FREEFALL_LAND_STOP, 0)
        end
    end
    if m.actionTimer == 15 then
        return set_mario_action(m, ACT_FREEFALL_CUSTOM, 0)
    end
end

function act_leg_napalm(m)
    set_mario_animation(m, MARIO_ANIM_IDLE_HEAD_CENTER)
    if (m.actionTimer == 1) then
        math.random()
        local sound_rng = math.random(0, 1)
        if sound_rng == 0 then
            play_character_sound(m, CHAR_SOUND_PUNCH_WAH)
        else
            if (enable_sounds) then
                play_character_sound(m, CHAR_SOUND_SNORING1)
            end
        end
        if m.playerIndex == 0 then
            spawn_leg_bomb(m, true, nil)
        end
    end
    m.actionTimer = m.actionTimer + 1
    smlua_anim_util_set_animation(m.marioObj, "vile_leg_napalm")
    set_anim_to_frame(m, m.actionTimer)
    if m.actionTimer == 13 then
        return transition_into_idle_or_walk(m, 43)
    end
    if (m.input & INPUT_OFF_FLOOR) ~= 0 then
        return set_mario_action(m, ACT_FREEFALL_CUSTOM, 0)
    end
    stationary_ground_step(m)
    return false
end

function act_air_leg_napalm(m)
    set_mario_animation(m, MARIO_ANIM_SINGLE_JUMP)
    if (m.actionTimer == 1) then
        math.random()
        local sound_rng = math.random(0, 1)
        if sound_rng == 0 then
            play_character_sound(m, CHAR_SOUND_PUNCH_WAH)
        else
            if (enable_sounds) then
                play_character_sound(m, CHAR_SOUND_SNORING1)
            end
        end
        if m.playerIndex == 0 then
            spawn_leg_bomb(m, false, nil)
        end
    end
    smlua_anim_util_set_animation(m.marioObj, "vile_air_leg_napalm")
    set_anim_to_frame(m, m.actionTimer)
    m.actionTimer = m.actionTimer + 1

    m.vel.y = 0
    mario_set_forward_vel(m, 0.0)
    if perform_air_step(m, 0) == AIR_STEP_LANDED then
        if check_fall_damage_or_get_stuck(m, ACT_HARD_BACKWARD_GROUND_KB) == 0 then
            return set_mario_action(m, ACT_FREEFALL_LAND_STOP, 0)
        end
    end
    if m.actionTimer == 13 then
        return set_mario_action(m, ACT_FREEFALL_CUSTOM, 0)
    end
end


-- ACTION HOOKS
hook_mario_action(ACT_SHOULDER_CANNON,                       { every_frame = act_shoulder_cannon})
hook_mario_action(ACT_AIR_SHOULDER_CANNON,                       { every_frame = act_air_shoulder_cannon})
hook_mario_action(ACT_LEG_NAPALM,                       { every_frame = act_leg_napalm})
hook_mario_action(ACT_AIR_LEG_NAPALM,                       { every_frame = act_air_leg_napalm})

---------------------------------------------------------------
--- FUNCTIONS -------------------------------------------------
---------------------------------------------------------------

function mmx_vile_apply_colors(m)
    local s = gPlayerSyncTable[m.playerIndex] 
    local colors = {
        -- PANTS
        [0] = {r = 56, g = 72, b = 85},
        -- SHIRT
        [1] = {r = 106, g = 95, b = 190},
        -- GLOVES
        [2] = {r = 255, g = 255, b = 255},
        -- SHOES
        [3] = {r = 50, g = 178, b = 220},
        -- HAIR
        [4] = {r = 111, g = 177, b = 13},
        -- SKIN
        [5] = {r = 255, g = 215, b = 72},
        -- CAP
        [6] = {r = 254, g = 53, b = 43},
        -- EMBLEM
        [7] = {r = 121, g = 121, b = 121}
    }

    local vile_mk2_colors = {
        -- PANTS
        [0] = {r = 45, g = 42, b = 163},
        -- SHIRT
        [1] = {r = 58, g = 86, b = 255},
        -- GLOVES
        [2] = {r = 255, g = 255, b = 255},
        -- SHOES
        [3] = {r = 255, g = 146, b = 0},
        -- HAIR
        [4] = {r = 233, g = 0, b = 23},
        -- SKIN
        [5] = {r = 81, g = 169, b = 255},
        -- CAP
        [6] = {r = 255, g = 215, b = 0},
        -- EMBLEM
        [7] = {r = 165, g = 6, b = 86}
    }

    if s.vile_form == 1 then
        colors = vile_mk2_colors
    end
    for i = 0, PLAYER_PART_MAX - 1 do
        local color = network_player_get_palette_color(gNetworkPlayers[m.playerIndex], i)
        if (_G.charSelectExists) then
            if m.playerIndex == 0 then
                if _G.charSelect.character_get_current_palette() then
                    s.enable_color = true
                else
                    s.enable_color = false
                end
            end
        end
        if (s.enable_color and s.enable_model) then
            color = colors[i]
        end
        network_player_set_override_palette_color(gNetworkPlayers[m.playerIndex], i, color)
    end
end

function geo_switch_vile_cannon(node, _)
    local m = geo_get_mario_state()
    local s = gPlayerSyncTable[m.playerIndex]
    local asSwitchNode = cast_graph_node(node)
    asSwitchNode.selectedCase = s.vile_lowered_cannon
end

function geo_switch_vile_kneecap(node, _)
    local m = geo_get_mario_state()
    local s = gPlayerSyncTable[m.playerIndex]
    local asSwitchNode = cast_graph_node(node)
    asSwitchNode.selectedCase = s.vile_open_kneecap
end

function geo_switch_vile_lefthand(node, _)
    local m = geo_get_mario_state()
    local s = gPlayerSyncTable[m.playerIndex]
    local asSwitchNode = cast_graph_node(node)
    asSwitchNode.selectedCase = s.vile_open_lefthand
end

----------------------------------------------------
--- LOOP -------------------------------------------
----------------------------------------------------

local ALLOW_AIR_ATK_FROM = {
    [ACT_JUMP_CUSTOM] = true,
    [ACT_GROUND_POUND] = true,
    [ACT_FREEFALL_CUSTOM] = true,
    [ACT_WATER_JUMP] = true,
    [ACT_WALL_KICK_CUSTOM] = true,
    [ACT_WALL_SLIDE] = true,
}

function vile_update_local(m)
    local s = gPlayerSyncTable[m.playerIndex]

    --- INTRO ----------------------------------------------
    mmx_update_local_intro_timer(m)

    --- AIR ------------------------------------------------
    mmx_local_update_air(m)

    --- WALL JUMPING ---------------------------------------
    mmx_local_update_walljump(m)

    --- DASHING --------------------------------------------
    if s.ground_dash_cooldown > 0 then
        s.ground_dash_cooldown = s.ground_dash_cooldown - 1
    end

    --- NO DASH --------------------------------------------
    s.jump_dash_state = false
    s.jumped_from_ground_dash = false

    --------------------------------------------------------
    --- SHOOTING -------------------------------------------
    --------------------------------------------------------

    if s.vile_shooting > 0 then
        s.vile_shooting = s.vile_shooting - 1
    end
    if (m.controller.buttonDown & B_BUTTON) ~= 0 and ALLOWED_SHOOT_ACTIONS[m.action] 
    and s.vile_shooting == 0 and s.vile_meter >= VILE_WEAK_SHOT_METER and s.menu_open == false then
        s.vile_shooting = VILE_SHOOT_DURATION
    end

    --------------------------------------------------------
    --- METER ----------------------------------------------
    --------------------------------------------------------
    
    s.vile_meter = s.vile_meter + 0.105
    
    if (s.vile_meter >= 10) then
        s.vile_meter = 10
    end
    if (s.vile_meter <= 0) then
        s.vile_meter = 0
    end

end

local DEFAULTHANDS_TABLE = DEFAULTHANDS_TABLE
local GROUND_ACTIONS_TABLE = GROUND_ACTIONS_TABLE
local GROUND_HOLD_ACTIONS_TABLE = GROUND_HOLD_ACTIONS_TABLE

local SHOOT_CANCEL_ACTIONS = {
    [ACT_FREEFALL_LAND] = true,
    [ACT_FREEFALL_LAND_STOP] = true,
    [ACT_MOVE_PUNCHING] = true,
    [ACT_PUNCHING] = true
}

function vile_update_all(m)
    local s = gPlayerSyncTable[m.playerIndex]
    local mmx = gMmxStates[m.playerIndex]
    local mGfx = m.marioObj.header.gfx
    local animFrame = mGfx.animInfo.animFrame

    if s.vile_form == 0 then
        if _G.charSelectExists and m.playerIndex == 0 then
            _G.charSelect.character_edit(VILE_CS, nil, nil, nil, nil, E_model_mmx_vile, nil, nil)
        else
            gPlayerSyncTable[m.playerIndex].modelId = E_model_mmx_vile
        end 
    elseif s.vile_form == 1 then
        if _G.charSelectExists and m.playerIndex == 0 then
            _G.charSelect.character_edit(VILE_CS, nil, nil, nil, nil, E_model_mmx_vile_mk2, nil, nil)
        else
            gPlayerSyncTable[m.playerIndex].modelId = E_model_mmx_vile_mk2
        end 
    end

    if m.playerIndex == 0 then
        s.vile_open_kneecap = 0
    end
    
    if m.playerIndex == 0 then
        if (m.action == ACT_LEG_NAPALM or m.action == ACT_AIR_LEG_NAPALM) then
            s.vile_open_kneecap = 1
        else
            s.vile_open_kneecap = 0
        end
    end

    --------------------------------------------------------
    --- GENERAL --------------------------------------------
    --------------------------------------------------------

    mmx_update_props(m)
    mmx_resize_char(m)

    --------------------------------------------------------
    --- IDLE -----------------------------------------------
    --------------------------------------------------------
    
    mmx_update_sleeping(m)
    mmx_update_idle(m, s.vile_shooting)

    --------------------------------------------------------
    --- WATER JUMP -----------------------------------------
    --------------------------------------------------------
    
    mmx_update_water_jump(m)

    --------------------------------------------------------
    --- WALKING --------------------------------------------
    --------------------------------------------------------

    mmx_update_walking(m, s.vile_shooting)

    --------------------------------------------------------
    --- JUMPING AND FALLING --------------------------------
    --------------------------------------------------------

    mmx_update_jump_fall(m, 43, 58, 49, s.vile_shooting)

    --------------------------------------------------------
    --- COLOR ----------------------------------------------
    --------------------------------------------------------

    mmx_vile_apply_colors(m)

    --------------------------------------------------------
    --- SHOULDER CANNON ------------------------------------
    --------------------------------------------------------
    if (m.controller.buttonPressed & X_BUTTON) ~= 0 and (GROUND_ACTIONS_TABLE[m.action] or m.action == ACT_WALKING_CUSTOM) 
    and s.vile_meter >= 4 then
        if (m.playerIndex == 0) then
            s.vile_meter = s.vile_meter - 3.85
        end
        m.faceAngle.y = m.intendedYaw
        set_mario_action(m, ACT_SHOULDER_CANNON, 0)
    end

    --------------------------------------------------------
    --- AIR SHOULDER CANNON --------------------------------
    --------------------------------------------------------

    if (m.controller.buttonPressed & X_BUTTON) ~= 0 and ALLOW_AIR_ATK_FROM[m.action] and
    ((s.vile_meter >= 4 and m.action ~= ACT_GROUND_POUND) or (s.vile_meter >= 7 and m.action == ACT_GROUND_POUND)) then
        if m.action == ACT_GROUND_POUND then
            s.vile_meter = s.vile_meter - 7
        else
            s.vile_meter = s.vile_meter - 3.85
        end
        m.faceAngle.y = m.intendedYaw
        set_mario_action(m, ACT_AIR_SHOULDER_CANNON, 0)
    end

    --------------------------------------------------------
    --- LEG NAPALM -----------------------------------------
    --------------------------------------------------------
    if (m.controller.buttonPressed & Y_BUTTON) ~= 0 and (GROUND_ACTIONS_TABLE[m.action] or m.action == ACT_WALKING_CUSTOM) 
    and s.vile_meter >= 4 then
        if (m.playerIndex == 0) then
            s.vile_meter = s.vile_meter - 3.85
        end
        m.faceAngle.y = m.intendedYaw
        set_mario_action(m, ACT_LEG_NAPALM, 0)
    end

    --------------------------------------------------------
    --- AIR LEG NAPALM -------------------------------------
    --------------------------------------------------------
    if (m.controller.buttonPressed & Y_BUTTON) ~= 0 and ALLOW_AIR_ATK_FROM[m.action] and 
    ((s.vile_meter >= 4 and m.action ~= ACT_GROUND_POUND) or (s.vile_meter >= 7 and m.action == ACT_GROUND_POUND)) then
        if (m.playerIndex == 0) then
            if m.action == ACT_GROUND_POUND then
                s.vile_meter = s.vile_meter - 7
            else
                s.vile_meter = s.vile_meter - 3.85
            end
        end
        m.faceAngle.y = m.intendedYaw
        set_mario_action(m, ACT_AIR_LEG_NAPALM, 0)
    end

    --------------------------------------------------------
    --- DASH ATTACK ----------------------------------------
    --------------------------------------------------------
    if ((m.input & INPUT_Z_PRESSED) ~= 0) and 
    (GROUND_ACTIONS_TABLE[m.action] or m.action == ACT_RIDING_SHELL_GROUND or GROUND_HOLD_ACTIONS_TABLE[m.action] or m.action == ACT_WALKING_CUSTOM)
    and s.ground_dash_cooldown == 0
    then
        m.faceAngle.y = m.intendedYaw
        set_anim_to_frame(m, 0)
        set_mario_action(m, ACT_DASH, 0)
    end

    --------------------------------------------------------
    --- LANDING --------------------------------------------
    --------------------------------------------------------

    mmx_update_landing(m, s.vile_shooting)

    --------------------------------------------------------
    --- BRAKE STOP -----------------------------------------
    --------------------------------------------------------

    mmx_update_brake_stop(m)

    --------------------------------------------------------
    --- STOP CROUCH ----------------------------------------
    --------------------------------------------------------

    mmx_update_stop_crouch(m)

    --------------------------------------------------------
    --- BUTT SLIDE -----------------------------------------
    --------------------------------------------------------

    mmx_update_butt_slide(m)

    --------------------------------------------------------
    --SHOOTING----------------------------------------------
    --------------------------------------------------------
    
    if m.playerIndex == 0 then
        s.vile_open_lefthand = 0
    end

    if s.vile_shooting > 0 then
        if (m.action == ACT_BRAKING or m.action == ACT_BRAKING_STOP or SHOOT_CANCEL_ACTIONS[m.action]) then
            if m.input & INPUT_NONZERO_ANALOG ~= 0 then
                set_mario_action(m, ACT_WALKING_CUSTOM, 0)
            else
                set_mario_action(m, ACT_IDLE, 0)
            end
        end
        if (m.action == ACT_JUMP_CUSTOM 
        or m.action == ACT_FREEFALL_CUSTOM 
        or m.action == ACT_WATER_JUMP or m.action == ACT_WALL_KICK_CUSTOM) then
            if (s.enable_model) then
                m.marioBodyState.handState = 5
            end
            if s.vile_shooting == VILE_SHOOT_DURATION then
                if (m.playerIndex == 0) then
                    s.vile_meter = s.vile_meter - VILE_WEAK_SHOT_METER
                end
                spawn_shot(m, 75, 60, -5000, 0)
            end
        elseif (m.action == ACT_DASH) then
            if m.playerIndex == 0 then
                s.vile_open_lefthand = 1
            end
            smlua_anim_util_set_animation(m.marioObj, "vile_dash_shoot")
            if s.vile_shooting == VILE_SHOOT_DURATION then
                if (m.playerIndex == 0) then
                    s.vile_meter = s.vile_meter - VILE_WEAK_SHOT_METER
                end
                spawn_shot(m, 20, 120, 1800, 0) 
            end
        elseif (m.action == ACT_WALL_SLIDE or m.action == ACT_AIR_HIT_WALL_CUSTOM) then
            if m.playerIndex == 0 then
                s.vile_open_lefthand = 1
            end
            smlua_anim_util_set_animation(m.marioObj, "vile_wall_slide_shoot")
            if s.vile_shooting == VILE_SHOOT_DURATION then
                if (m.playerIndex == 0) then
                    s.vile_meter = s.vile_meter - VILE_WEAK_SHOT_METER
                end
                spawn_shot(m, 70, 85, 3000, 0)                     
            end
        elseif (m.action == ACT_WALKING_CUSTOM or m.action == ACT_DECELERATING) then
            mGfx.angle.x = 0
            m.marioBodyState.torsoAngle.x = 0
            m.marioBodyState.torsoAngle.z = 0
            if (s.enable_model) then
                m.marioBodyState.handState = 5
            end
            smlua_anim_util_set_animation(m.marioObj, "vile_running_shoot")
            if s.vile_shooting == VILE_SHOOT_DURATION then
                if (m.playerIndex == 0) then
                    s.vile_meter = s.vile_meter - VILE_WEAK_SHOT_METER
                end
                spawn_shot(m, 75, 90, -2000, 0)
            end
        elseif (m.action == ACT_IDLE or m.action == ACT_PANTING) then
            set_character_animation(m, CHAR_ANIM_IDLE_HEAD_CENTER)
            if (s.enable_model) then
                m.marioBodyState.handState = 5
            end
            smlua_anim_util_set_animation(m.marioObj, "vile_idle_shoot")
            if s.vile_shooting == VILE_SHOOT_DURATION then
                set_anim_to_frame(m, 1)
                if (m.playerIndex == 0) then
                    s.vile_meter = s.vile_meter - VILE_WEAK_SHOT_METER
                end
                spawn_shot(m, 75, 90, -2000, 0)
            end
        end
    end

    --------------------------------------------------------
    --GROUND POUND------------------------------------------
    --------------------------------------------------------

    if (m.input & INPUT_Z_PRESSED) ~= 0 and 
    (m.action == ACT_JUMP_CUSTOM or m.action == ACT_FREEFALL_CUSTOM or m.action == ACT_WALL_KICK_CUSTOM or m.action == ACT_FLYING) then
        if m.action == ACT_FLYING and m.playerIndex == 0 then
            set_camera_mode(m.area.camera, m.area.camera.defMode, 1)
        end
        return set_mario_action(m, ACT_GROUND_POUND, 0)
    end

    --------------------------------------------------------
    --GROUND TURNAROUND-------------------------------------
    --------------------------------------------------------
    
    mmx_update_turnaround(m, s.vile_shooting)

    --------------------------------------------------------
    --ROLLOUT-----------------------------------------------
    --------------------------------------------------------
    mmx_update_rollout(m)
end
