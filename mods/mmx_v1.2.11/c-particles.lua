-----------------------------------------------------------------
----- LOCALIZED FUNCTIONS ---------------------------------------
-----------------------------------------------------------------
local sins, coss, cur_obj_resolve_wall_collisions, obj_mark_for_deletion, network_player_from_global_index,
 obj_scale, calculate_pitch, obj_move_xyz, spawn_non_sync_object, obj_build_transform_relative_to_parent,
 obj_set_throw_matrix_from_transform, active_player, gfx_set_command, gfx_parse, cast_graph_node = 
sins, coss, cur_obj_resolve_wall_collisions, obj_mark_for_deletion, network_player_from_global_index,
 obj_scale, calculate_pitch, obj_move_xyz, spawn_non_sync_object, obj_build_transform_relative_to_parent,
 obj_set_throw_matrix_from_transform, active_player, gfx_set_command, gfx_parse, cast_graph_node

-----------------------------------------------------------
--- FUNCTIONS ---------------------------------------------
-----------------------------------------------------------

function spawn_charge(m, charge_level)
    local mGfx = m.marioObj.header.gfx
    if (charge_level == 1) then
        spawn_non_sync_object(id_bhvChargeSpheres, E_model_energy_charge1, mGfx.pos.x, mGfx.pos.y + 80, mGfx.pos.z, function (obj)
            obj.oOwner = gNetworkPlayers[m.playerIndex].globalIndex
            obj.oMoveAngleRoll = 0
            obj.oChargeIndex = 1
        end)
    elseif (charge_level == 2) then
        spawn_non_sync_object(id_bhvCharge2Back, E_model_charge2_back, mGfx.pos.x, mGfx.pos.y + 80, mGfx.pos.z, function (obj)
            obj.oChargeMinSize = 1.1
            obj.oChargeScaleDownFactor = 0.14
            obj.oChargeSize = 2.1
            obj.oChargeRot = 300
            obj.oOwner = gNetworkPlayers[m.playerIndex].globalIndex
            obj.oChargeIndex = 2
        end)
        spawn_non_sync_object(id_bhvCharge2Back, E_model_charge2_front, mGfx.pos.x, mGfx.pos.y + 80, mGfx.pos.z, function (obj)
            obj.oChargeMinSize = 1.6
            obj.oChargeScaleDownFactor = 0.09
            obj.oChargeSize = 2.8
            obj.oChargeRot = 100
            obj.oOwner = gNetworkPlayers[m.playerIndex].globalIndex
            obj.oChargeIndex = 2
        end)
        spawn_non_sync_object(id_bhvChargeSpheres, E_model_energy_charge2, mGfx.pos.x, mGfx.pos.y + 80, mGfx.pos.z, function (obj)
            obj.oOwner = gNetworkPlayers[m.playerIndex].globalIndex
            obj.oMoveAngleRoll = 0
            obj.oChargeIndex = 2
        end)
    elseif (charge_level == 3) then
        spawn_non_sync_object(id_bhvCharge2Back, E_model_charge3_back_lightarmor, mGfx.pos.x, mGfx.pos.y + 80, mGfx.pos.z, function (obj)
            obj.oChargeMinSize = 1.1
            obj.oChargeScaleDownFactor = 0.14
            obj.oChargeSize = 2.1
            obj.oChargeRot = 300
            obj.oOwner = gNetworkPlayers[m.playerIndex].globalIndex
            obj.oChargeIndex = 3
        end)
        spawn_non_sync_object(id_bhvCharge2Back, E_model_charge3_front_lightarmor, mGfx.pos.x, mGfx.pos.y + 80, mGfx.pos.z, function (obj)
            obj.oChargeMinSize = 1.6
            obj.oChargeScaleDownFactor = 0.09
            obj.oChargeSize = 2.8
            obj.oChargeRot = 100
            obj.oOwner = gNetworkPlayers[m.playerIndex].globalIndex
            obj.oChargeIndex = 3
        end)
        spawn_non_sync_object(id_bhvChargeSpheres, E_model_energy_charge3_lightarmor, mGfx.pos.x, mGfx.pos.y + 80, mGfx.pos.z, function (obj)
            obj.oOwner = gNetworkPlayers[m.playerIndex].globalIndex
            obj.oMoveAngleRoll = 0
            obj.oChargeIndex = 3
        end)
    end
end

-----------------------------------------------------------
--- PARTICLES ---------------------------------------------
-----------------------------------------------------------

--- DASH TRAILS
local trail_init = function(o)
    o.oFlags = (OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE | OBJ_FLAG_SET_FACE_ANGLE_TO_MOVE_ANGLE)
    o.oOpacity = 120
    cur_obj_hide()
    local np = network_player_from_global_index(o.oOwner)
    local m = gMarioStates[np.localIndex]
    if playerRootMats[m.playerIndex] then
        o.oM00 = playerRootMats[m.playerIndex].m00
        o.oM01 = playerRootMats[m.playerIndex].m01
        o.oM02 = playerRootMats[m.playerIndex].m02
        o.oM03 = playerRootMats[m.playerIndex].m03
        o.oM10 = playerRootMats[m.playerIndex].m10
        o.oM11 = playerRootMats[m.playerIndex].m11
        o.oM12 = playerRootMats[m.playerIndex].m12
        o.oM13 = playerRootMats[m.playerIndex].m13
        o.oM20 = playerRootMats[m.playerIndex].m20
        o.oM21 = playerRootMats[m.playerIndex].m21
        o.oM22 = playerRootMats[m.playerIndex].m22
        o.oM23 = playerRootMats[m.playerIndex].m23
        --o.oM30 = playerRootMats[m.playerIndex].m30
        --o.oM31 = playerRootMats[m.playerIndex].m31
        --o.oM32 = playerRootMats[m.playerIndex].m32
        o.oM33 = playerRootMats[m.playerIndex].m33
    end
end

local trail_loop = function(o)
    o.hookRender = 1

    local np = network_player_from_global_index(o.oOwner)
    local m = gMarioStates[np.localIndex]
    o.header.gfx.animInfo.curAnim = m.marioObj.header.gfx.animInfo.curAnim
    o.header.gfx.animInfo.animFrame = m.marioObj.header.gfx.animInfo.animFrame
    o.header.gfx.animInfo.animFrameAccelAssist = m.marioObj.header.gfx.animInfo.animFrameAccelAssist
    if o.oDashIsGrounded == 1 then
        o.oFlags = o.oFlags | OBJ_FLAG_SET_THROW_MATRIX_FROM_TRANSFORM
        cur_obj_align_gfx_with_floor()
    end

    if o.oTimer == 1 then
        cur_obj_unhide()
    end
    if o.oTimer >= 2 then
        o.oOpacity = o.oOpacity - 43
    end

    if o.oOpacity <= 0 then
        obj_mark_for_deletion(o)
    end
end



--- CHARGE 2 EFFECTS (highest charge level)
-- front
local charge2_front_init = function(o)
    o.oFlags = (OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE | OBJ_FLAG_SET_FACE_ANGLE_TO_MOVE_ANGLE)
    o.oOpacity = 0xA9
    obj_scale(o, 1.75)
    o.hookRender = 1
    local np = network_player_from_global_index(o.oOwner)
    local m = gMarioStates[np.localIndex]
    o.hookRender = 17
end

local charge2_front_loop = function(o)
    o.hookRender = 1
    local np = network_player_from_global_index(o.oOwner)
    local m = gMarioStates[np.localIndex]
    local s = gPlayerSyncTable[m.playerIndex]
    local mGfx = m.marioObj.header.gfx
    o.hookRender = 17
    o.oMoveAngleYaw = m.faceAngle.y - 16384 + 4096 * o.oTimer
    if o.oTimer >= 8 or not active_player(m) then
        obj_mark_for_deletion(o)
    end
end

-- back
local charge2_back_init = function(o)
    o.oFlags = (OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE | OBJ_FLAG_SET_FACE_ANGLE_TO_MOVE_ANGLE | OBJ_FLAG_SET_FACE_YAW_TO_MOVE_YAW)
    o.oOpacity = 255
    o.header.gfx.scale.x = o.oChargeSize
    o.header.gfx.scale.y = o.oChargeSize
    o.header.gfx.scale.z = o.oChargeSize
    cur_obj_hide()
    local np = network_player_from_global_index(o.oOwner)
    local m = gMarioStates[np.localIndex]
    o.hookRender = 17
end

local charge2_back_loop = function(o)
    if (o.oTimer == 1) then
        cur_obj_unhide()
    end
    o.hookRender = 1
    local np = network_player_from_global_index(o.oOwner)
    local m = gMarioStates[np.localIndex]
    local s = gPlayerSyncTable[m.playerIndex]

    if (o.header.gfx.scale.x >= o.oChargeMinSize) then
        o.header.gfx.scale.x = o.header.gfx.scale.x - o.oChargeScaleDownFactor
        o.header.gfx.scale.y = o.header.gfx.scale.y - o.oChargeScaleDownFactor
        o.header.gfx.scale.z = o.header.gfx.scale.z - o.oChargeScaleDownFactor
    else
        o.header.gfx.scale.x = o.oChargeSize
        o.header.gfx.scale.y = o.oChargeSize
        o.header.gfx.scale.z = o.oChargeSize
    end

    local m0 = gMarioStates[0]
    o.oMoveAngleYaw = m0.area.camera.yaw

    local pitch = calculate_pitch(m0.area.camera.focus, m0.area.camera.pos)
    o.oMoveAnglePitch = -pitch
    
    o.oMoveAngleRoll = o.oMoveAngleRoll + o.oChargeRot

    o.hookRender = 17
    
    if (s.x_charge_spawned ~= o.oChargeIndex or not active_player(m)) then
        obj_mark_for_deletion(o)
    end  
end

--- CHARGE SPHERES (both charge levels)
local charge_spheres_init = function(o)
    o.oFlags = (OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE | OBJ_FLAG_SET_FACE_ANGLE_TO_MOVE_ANGLE | OBJ_FLAG_SET_FACE_YAW_TO_MOVE_YAW)
    --o.header.gfx.node.flags = o.header.gfx.node.flags | GRAPH_RENDER_BILLBOARD
    o.header.gfx.scale.x = 2.4
    o.header.gfx.scale.y = 2.4
    o.header.gfx.scale.z = 2.4
    if (o.oMoveAngleRoll == 8192) then
        o.header.gfx.scale.x = 2.15
        o.header.gfx.scale.y = 2.15
        o.header.gfx.scale.z = 2.15
    end
    cur_obj_hide()
    local np = network_player_from_global_index(o.oOwner)
    local m = gMarioStates[np.localIndex]
    o.hookRender = 17
end

local charge_spheres_loop = function(o)
    if (o.oTimer == 1) then
        cur_obj_unhide()
    end
    o.hookRender = 1
    local np = network_player_from_global_index(o.oOwner)
    local m = gMarioStates[np.localIndex]
    local m0 = gMarioStates[0]
    local s = gPlayerSyncTable[m.playerIndex]

    -- CHECK IN MULTIPLAYER
    o.oMoveAngleYaw = m0.area.camera.yaw
    local pitch = calculate_pitch(m0.area.camera.focus, m0.area.camera.pos)
    o.oMoveAnglePitch = -pitch
    
    --o.oMoveAngleRoll = o.oMoveAngleRoll + 700
    o.hookRender = 17
    o.header.gfx.scale.x = o.header.gfx.scale.x - 0.175
    o.header.gfx.scale.y = o.header.gfx.scale.y - 0.175
    o.header.gfx.scale.z = o.header.gfx.scale.z - 0.175
    if o.oTimer >= 10 then
        cur_obj_hide()
    end

    if (s.x_charge_spawned ~= o.oChargeIndex) or o.oTimer >= 11 or not active_player(m) then
        obj_mark_for_deletion(o)
    end 

    if o.oTimer == 6 then

        if (o.oChargeIndex == 1) then
            spawn_non_sync_object(id_bhvChargeSpheres, E_model_energy_charge1, 0, 0, 0, function (obj)
                obj.oOwner = gNetworkPlayers[m.playerIndex].globalIndex
                if o.oMoveAngleRoll == 8192 then
                    obj.oMoveAngleRoll = 0
                else
                    obj.oMoveAngleRoll = 8192
                end
                obj.oChargeIndex = 1
            end)
        elseif (o.oChargeIndex == 2) then
            spawn_non_sync_object(id_bhvChargeSpheres, E_model_energy_charge2, 0, 0, 0, function (obj)
                obj.oOwner = gNetworkPlayers[m.playerIndex].globalIndex
                if o.oMoveAngleRoll == 8192 then
                    obj.oMoveAngleRoll = 0
                else
                    obj.oMoveAngleRoll = 8192
                end
                obj.oChargeIndex = 2
            end)
        elseif (o.oChargeIndex == 3) then
            spawn_non_sync_object(id_bhvChargeSpheres, E_model_energy_charge3_lightarmor, 0, 0, 0, function (obj)
                obj.oOwner = gNetworkPlayers[m.playerIndex].globalIndex
                if o.oMoveAngleRoll == 8192 then
                    obj.oMoveAngleRoll = 0
                else
                    obj.oMoveAngleRoll = 8192
                end
                obj.oChargeIndex = 3
            end)
        end
    end
end

--- WALL SPARK
local wallspark_init = function(o)
    o.oFlags = (OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE | OBJ_FLAG_SET_FACE_ANGLE_TO_MOVE_ANGLE)
    o.hookRender = 1
end

local wallspark_loop = function(o)
    obj_scale(o, o.header.gfx.scale.x + 0.55)
    o.hookRender = 1

    if o.oTimer > 4 then
        obj_mark_for_deletion(o)
    end
end



--- SHOT RING
local shot_ring_init = function(o)
    o.oFlags = (OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE | OBJ_FLAG_SET_FACE_ANGLE_TO_MOVE_ANGLE)
    o.oOpacity = 255
    obj_scale(o, 0.3)
    if obj_get_model_id_extended(o) == E_model_shot3_ring then
        o.hookRender = 1
    end
end

local shot_ring_loop = function(o)
    if obj_get_model_id_extended(o) == E_model_shot3_ring then
        o.hookRender = 1
    end
    o.oVelX = o.oForwardVel * sins(o.oMoveAngleYaw) * coss(o.oMoveAnglePitch)
    o.oVelY = o.oForwardVel * sins(o.oMoveAnglePitch)
    o.oVelZ = o.oForwardVel * coss(o.oMoveAngleYaw) * coss(o.oMoveAnglePitch)

    if cur_obj_resolve_wall_collisions() == 0 then
        obj_move_xyz(o, o.oVelX, o.oVelY, o.oVelZ)
    end

    obj_scale(o, o.header.gfx.scale.x + 0.45)

    if o.oTimer >= 3 then
        o.oOpacity = o.oOpacity - 12
    end

    if o.oTimer > 4 then
        obj_mark_for_deletion(o)
    end
end



--- SHOT TRAIL
local shot_trail_ball_init = function(o)
    o.oFlags = (OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE | OBJ_FLAG_SET_FACE_ANGLE_TO_MOVE_ANGLE)
    o.oOpacity = 255
    if (o.oShotType == SHOT_TYPE_X_GIGA_SMALL or o.oShotType == SHOT_TYPE_X_LIGHT_SMALL) then
        obj_scale(o, 1.05)
    else
        obj_scale(o, 0.7)
    end
    if obj_get_model_id_extended(o) ~= E_model_shot_gaea_trail then
        o.hookRender = 1
    end
end

local shot_trail_ball_loop = function(o)
    if obj_get_model_id_extended(o) ~= E_model_shot_gaea_trail then
        o.hookRender = 1
    end

    if cur_obj_resolve_wall_collisions() == 0 then
        obj_move_xyz(o, o.oVelX, o.oVelY, o.oVelZ)
    end

    if (o.oShotType == SHOT_TYPE_X_GIGA_SMALL or o.oShotType == SHOT_TYPE_X_LIGHT_SMALL) then
        obj_scale(o, o.header.gfx.scale.x - 0.08)
        if o.oTimer > 5 then
            obj_mark_for_deletion(o)
        end
    else
        obj_scale(o, o.header.gfx.scale.x - 0.1)
        if o.oTimer > 4 then
            obj_mark_for_deletion(o)
        end
    end
end



--- DASH EFFECT (not trails)
local dash_fx_init = function(o)
    o.oFlags = (OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE | OBJ_FLAG_SET_THROW_MATRIX_FROM_TRANSFORM)
    if o.oUnkBC == 1 then
        obj_set_model_extended(o, E_model_mmx_vile_dash_fx)
    elseif o.oUnkBC == 2 then
        obj_set_model_extended(o, E_model_mmx_x_dash_fx)
    else
        obj_set_model_extended(o, E_model_mmx_zero_dash_fx)
    end
    local np = network_player_from_global_index(o.oOwner)
    local m = gMarioStates[np.localIndex]
    o.hookRender = 183
    o.parentObj = m.marioObj
end

local dash_fx_loop = function(o)
    
    local np = network_player_from_global_index(o.oOwner)
    local m = gMarioStates[np.localIndex]
    o.hookRender = 183

    if o.oTimer == 5 or (m.action ~= ACT_DASH and m.action ~= ACT_AIR_DASH) then
        obj_mark_for_deletion(o)
    end
end

hook_event(HOOK_ON_OBJECT_RENDER, function(o)
    if o.hookRender == 183 then
        if is_game_paused() == true then
            obj_scale(o, 0)
        end
        local m = obj_get_mariostate_from_owner(o.oOwner)
        if o.oUnkBC == 1 then
            mtxf_copy(o.transform, fxAnchorFixedMats2[m.playerIndex])
        else
            mtxf_copy(o.transform, fxAnchorFixedMats[m.playerIndex])
        end

        if m.marioBodyState.updateTorsoTime ~= gMarioStates[0].marioBodyState.updateTorsoTime then
            o.transform.m30 = m.pos.x
            o.transform.m31 = m.pos.y
            o.transform.m32 = m.pos.z
        end
        
        local out = create_empty_mat()

        local sx = 0.2
        local sy = 0.2
        local sz = 0.2
        if o.oTimer % 2 == 0 and o.oTimer < 3 then
            sx = 0.45
            sy = 0.45
            sz = 0.45
        else
            sx = 0.7
            sy = 0.8
            sz = 0.7
        end
        if o.oTimer == 3 then
            sx = 0.4
            sy = 0.9
            sz = 0.4
            if o.oUnkBC == 1 then
                sx, sz = 0.55, 0.55
                --obj_set_model_extended(o, E_model_mmx_zero_dash_fx)
            end
        elseif o.oTimer == 4 then
            sx = 0.35
            sy = 0.8
            sz = 0.35
            if o.oUnkBC == 1 then
                sx, sy, sz = 0.45, 0.7, 0.45
                --obj_set_model_extended(o, E_model_mmx_vile_dash_fx)
            end
        end

        local angle = 0x0200
        if o.oUnkBC == 1 then
            angle = 0
        end
        if o.oTimer == 3 then
            angle = -0x1000
        end

        if o.oTimer > 3 then
            angle = -0x1500
        end

        

        local out2 = create_empty_mat()
        if o.oUnkBC == 1 then
            angle = angle + 0x2500
        end
        mtxf_mul(out2, rotate_z(angle), o.transform)
        local out3 = create_empty_mat()
        if o.oUnkBC == 1 then
            mtxf_mul(out3, rotate_y(-0x0500), out2)
        else
            mtxf_mul(out3, rotate_x(0x0500), out2)
        end
        

        if o.oUnkBC == 1 then
            mtxf_scale_vec3f(out, out3, { x = sy * 3, y = sx * 3, z = sz * 3 })
        else
            mtxf_scale_vec3f(out, out3, { x = sx * 3, y = sy * 3, z = sz * 3 })
        end
        

        mtxf_copy(o.transform, out)
    end
end)

--------------------------------------------------
--- REGISTRING BEHAVIORS -------------------------
--------------------------------------------------


id_bhvTrail = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, false, trail_init, trail_loop)
id_bhvCharge2Front = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, false, charge2_front_init, charge2_front_loop)
id_bhvCharge2Back = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, false, charge2_back_init, charge2_back_loop)
id_bhvChargeSpheres = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, false, charge_spheres_init, charge_spheres_loop)
id_bhvShotRing = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, false, shot_ring_init, shot_ring_loop)
id_bhvShotTrailBall = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, false, shot_trail_ball_init, shot_trail_ball_loop)
id_bhvWallspark = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, false, wallspark_init, wallspark_loop)
id_bhvDashFx = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, false, dash_fx_init, dash_fx_loop)

--------------------------------------------------
--- RENDER ---------------------------------------
--------------------------------------------------

local combinerFixModels = {
    [E_model_shot3_ring] = true,
    [E_model_shot3_particle] = true,
    [E_model_shot_max] = true,
    [E_model_shot_dmg] = true,
    [E_model_saber_dmg] = true,
    [E_model_wallspark] = true,
}

local chargeModelColor = {
    [E_model_energy_charge1] = { r = 100, g = 220, b = 255, a = 255},
    [E_model_energy_charge2] = { r = 255, g = 245, b = 170, a = 255},
    [E_model_charge2_back] = { r = 255, g = 245, b = 170, a = 255},
    [E_model_charge2_front] = { r = 255, g = 245, b = 170, a = 255},
    [E_model_energy_charge3_lightarmor] = { r = 255, g = 210, b = 240, a = 255},
    [E_model_charge3_back_lightarmor] = { r = 255, g = 210, b = 240, a = 255},
    [E_model_charge3_front_lightarmor] = { r = 255, g = 210, b = 240, a = 255},
    [E_model_shot_max_bubble] = { r = 255, g = 210, b = 240, a = 150}
}

hook_event(HOOK_ON_GEO_PROCESS_CHILDREN, function(node, matStackIndex)
    if node.hookProcess == 122 then

        local o = geo_get_current_object()

        gMatStack[matStackIndex].m00 = o.oM00
        gMatStack[matStackIndex].m01 = o.oM01
        gMatStack[matStackIndex].m02 = o.oM02
        gMatStack[matStackIndex].m03 = o.oM03
        gMatStack[matStackIndex].m10 = o.oM10
        gMatStack[matStackIndex].m11 = o.oM11
        gMatStack[matStackIndex].m12 = o.oM12
        gMatStack[matStackIndex].m13 = o.oM13
        gMatStack[matStackIndex].m20 = o.oM20
        gMatStack[matStackIndex].m21 = o.oM21
        gMatStack[matStackIndex].m22 = o.oM22
        gMatStack[matStackIndex].m23 = o.oM23
        --gMatStack[matStackIndex].m30 = o.oM30
        --gMatStack[matStackIndex].m31 = o.oM31
        --gMatStack[matStackIndex].m32 = o.oM32
        gMatStack[matStackIndex].m33 = o.oM33

        gMatStackPrev[matStackIndex].m00 = o.oM00
        gMatStackPrev[matStackIndex].m01 = o.oM01
        gMatStackPrev[matStackIndex].m02 = o.oM02
        gMatStackPrev[matStackIndex].m03 = o.oM03
        gMatStackPrev[matStackIndex].m10 = o.oM10
        gMatStackPrev[matStackIndex].m11 = o.oM11
        gMatStackPrev[matStackIndex].m12 = o.oM12
        gMatStackPrev[matStackIndex].m13 = o.oM13
        gMatStackPrev[matStackIndex].m20 = o.oM20
        gMatStackPrev[matStackIndex].m21 = o.oM21
        gMatStackPrev[matStackIndex].m22 = o.oM22
        gMatStackPrev[matStackIndex].m23 = o.oM23
        --gMatStackPrev[matStackIndex].m30 = o.oM30
        --gMatStackPrev[matStackIndex].m31 = o.oM31
        --gMatStackPrev[matStackIndex].m32 = o.oM32
        gMatStackPrev[matStackIndex].m33 = o.oM33
        node.hookProcess = 0
    end
end)

hook_event(HOOK_ON_OBJECT_RENDER, function(o)
    if o.hookRender == 17 then
        local np = network_player_from_global_index(o.oOwner)
        local m = gMarioStates[np.localIndex]
        o.header.gfx.pos.x = playerRootMatsFixed[m.playerIndex].m30
        o.header.gfx.pos.y = playerRootMatsFixed[m.playerIndex].m31 + 10
        o.header.gfx.pos.z = playerRootMatsFixed[m.playerIndex].m32
        if m.marioBodyState.updateTorsoTime ~= gMarioStates[0].marioBodyState.updateTorsoTime then
            o.oPosX = m.pos.x
            o.oPosY = m.pos.y + 10
            o.oPosZ = m.pos.z
        end
    end
end)

hook_event(HOOK_ON_OBJECT_RENDER, function(o)
    if o == nil or o.behavior == nil then
        return
    end
    if combinerFixModels[obj_get_model_id_extended(o)] then
        local mat = 0
        local dl = cast_graph_node(o.header.gfx.sharedChild.children)
        gfx_parse(dl.displayList, function(cmd, op)
            if op == G_SETCOMBINE then             
                if mat == 2 then
                    gfx_set_command(cmd, "gsDPSetCombineLERP(0, 0, 0, 1, 0, 0, 0, ENVIRONMENT, 0, 0, 0, 1, 0, 0, 0, ENVIRONMENT)")
                else
                    gfx_set_command(cmd, "gsDPSetCombineLERP(0, 0, 0, PRIMITIVE, 0, 0, 0, ENVIRONMENT, 0, 0, 0, PRIMITIVE, 0, 0, 0, ENVIRONMENT)")
                end
                mat = mat + 1   
            end   
        end)
    elseif chargeModelColor[obj_get_model_id_extended(o)] then
        local dl = cast_graph_node(o.header.gfx.sharedChild.children)
        gfx_parse(dl.displayList, function(cmd, op)
            if op == G_SETPRIMCOLOR then
                local r = chargeModelColor[obj_get_model_id_extended(o)].r
                local g = chargeModelColor[obj_get_model_id_extended(o)].g
                local b = chargeModelColor[obj_get_model_id_extended(o)].b
                local a = chargeModelColor[obj_get_model_id_extended(o)].a
                gfx_set_command(cmd, "gsDPSetPrimColor(%i, %i, %i, %i, %i, %i)", 255, 255, r, g, b, a)
            elseif op == G_SETCOMBINE then
                if obj_get_model_id_extended(o) == E_model_shot_max_bubble then
                    gfx_set_command(cmd, "gsDPSetCombineLERP(PRIMITIVE, 0, ENVIRONMENT, 0, 1, 0, PRIMITIVE, 0, PRIMITIVE, 0, ENVIRONMENT, 0, 1, 0, PRIMITIVE, 0)")
                else
                    gfx_set_command(cmd, "gsDPSetCombineLERP(PRIMITIVE, 0, ENVIRONMENT, 0, 1, 0, TEXEL0, 0, PRIMITIVE, 0, ENVIRONMENT, 0, 1, 0, TEXEL0, 0)")
                end         
            end   
        end)
    elseif get_id_from_behavior(o.behavior) == id_bhvTrail then
        local pos = {
            x = o.oPosX,
            y = o.oPosY,
            z = o.oPosZ,
        }

        local cam = geo_get_current_camera()
        local camyaw = calculate_yaw(pos, cam.pos)
        local campitch = calculate_pitch(pos, cam.pos)

        local np = network_player_from_global_index(o.oOwner)
        local m = gMarioStates[np.localIndex]
        local mPos = m.marioObj.header.gfx.pos

        local extradist
        
        local playerToCamPos = {
            x = mPos.x - cam.pos.x,
            y = mPos.y - cam.pos.y,
            z = mPos.z - cam.pos.z
        }

        local playerToCamDist = calc_abs_dist(mPos, cam.pos)

        local trailToCamPos = {
            x = pos.x - cam.pos.x,
            y = pos.y - cam.pos.y,
            z = pos.z - cam.pos.z
        }

        local projectedTrailToCamPos = vec3f_dot(playerToCamPos, trailToCamPos) / playerToCamDist

        extradist = playerToCamDist - projectedTrailToCamPos

        if o.oDashIsGrounded == 1 then
            local playerToTrailYaw = calculate_yaw(mPos, pos)
            local playerToTrailPitch = calculate_pitch(mPos, pos)

            local dYaw = coss(camyaw - playerToTrailYaw)
            local dPitch = coss(campitch - playerToTrailPitch)

            extradist = extradist * math.abs(dPitch) * math.abs(dYaw)
            
        end
        if extradist < 5 then
            extradist = 5
        end

        local d = calc_abs_dist(pos, cam.pos)
        local new_d = d + 30 + extradist
        
        local sin_yaw = sins(camyaw - o.oMoveAngleYaw)
        local cos_yaw = coss(camyaw - o.oMoveAngleYaw)

        local sin_pitch = sins(campitch - o.oMoveAnglePitch)
        local cos_pitch = coss(campitch - o.oMoveAnglePitch)


        local fx = sin_yaw * cos_pitch
        local fy = sin_pitch
        local fz = cos_yaw * cos_pitch

        local normalization = math.abs(fx) + math.abs(fz) + math.abs(fy)
        normalization = normalization * normalization
        local scale = new_d / d
        local sx = scale * (1 - (fx * fx) / normalization)
        local sy = scale *  (1 - (fy * fy) / normalization)
        local sz = scale * (1 - (fz * fz) / normalization)

        -- add check for non zero scale
        if sx < 0.05 then
            sx = 0.05
        end
        if sy < 0.05 then
            sy = 0.05
        end
        if sz < 0.05 then
            sz = 0.05
        end

        if o.oDashIsGrounded == 1 then
            o.transform.m30 = cam.pos.x + sins(camyaw) * (-new_d) * coss(campitch)
            o.transform.m31 = cam.pos.y + sins(campitch) * (-new_d)
            o.transform.m32 = cam.pos.z + coss(camyaw) * (-new_d) * coss(campitch)
            local out = create_empty_mat()
            mtxf_scale_vec3f(out, o.transform, { x = sx, y = sy, z = sz })
            mtxf_copy(o.transform, out)
        else
            o.header.gfx.pos.x = cam.pos.x + sins(camyaw) * (-new_d) * coss(campitch)
            o.header.gfx.pos.y = cam.pos.y + sins(campitch) * (-new_d)
            o.header.gfx.pos.z = cam.pos.z + coss(camyaw) * (-new_d) * coss(campitch)
            o.header.gfx.scale.x = sx
            o.header.gfx.scale.y = sy
            o.header.gfx.scale.z = sz
        end
    end
end)

function geo_asm_custom_transparency_update(node, matStackIndex)

    local obj = geo_get_current_object()
    local gfx_name = "vile_alpha_" .. obj.oTimer
    local gfx = gfx_get_from_name(gfx_name)
    if gfx == nil then

        -- Get and copy the template to the newly created display list
        local gfx_template = gfx_get_from_name("mat_vile_alpha_purple_layer1")
        local gfx_template_length = gfx_get_length(gfx_template)
        gfx = gfx_create(gfx_name, gfx_template_length)
        gfx_copy(gfx, gfx_template, gfx_template_length)
    end
    local cmd = gfx_get_command(gfx, 7)

    local opacity = 120
    if obj.oTimer >= 2 then
        opacity = 120 - (obj.oTimer - 1) * 43
    end
    if opacity < 0 or obj.oTimer == 0 then
        opacity = 0
    end
    gfx_set_command(cmd, "gsDPSetEnvColor(%i, %i, %i, %i)", 0, 0, 0, opacity)








    local outsideGfx_OG = cast_graph_node(node.next).displayList
    local outsideLength = gfx_get_length(outsideGfx_OG)
    local gfx_name_outside = "vile_alpha_" .. obj.oTimer .. "_outside_" .. tostring(matStackIndex)
    local gfx_outside = gfx_get_from_name(gfx_name_outside)
    if gfx_outside == nil then
        gfx_outside = gfx_create(gfx_name_outside, outsideLength)
        gfx_copy(gfx_outside, outsideGfx_OG, outsideLength)
    end



    gfx_set_command(gfx_outside, "gsSPDisplayList(%g)", gfx)


    cast_graph_node(node.next).displayList = gfx_outside

    --local outsideCmd = gfx_get_command(outsideGfx, 0)
    --gfx_set_command(outsideCmd, "gsSPDisplayList(%g)", gfx)
end
