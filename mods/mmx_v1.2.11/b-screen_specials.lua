local smlua_model_util_get_id, geo_get_current_camera, invert_camera_matrix,
calc_abs_dist, calculate_yaw, calculate_pitch, sins, coss, mtxf_copy,
obj_get_first, obj_get_next, obj_get_first_with_behavior_id, obj_get_next_with_same_behavior_id,
obj_set_model_extended, obj_scale, obj_mark_for_deletion, spawn_non_sync_object,
network_local_index_from_global,
cast_graph_node, gfx_parse, gfx_set_command,
obj_has_behavior_id, hook_event, hook_behavior
=
smlua_model_util_get_id, geo_get_current_camera, invert_camera_matrix,
calc_abs_dist, calculate_yaw, calculate_pitch, sins, coss, mtxf_copy,
obj_get_first, obj_get_next, obj_get_first_with_behavior_id, obj_get_next_with_same_behavior_id,
obj_set_model_extended, obj_scale, obj_mark_for_deletion, spawn_non_sync_object,
network_local_index_from_global,
cast_graph_node, gfx_parse, gfx_set_command,
obj_has_behavior_id, hook_event, hook_behavior

----------------------------------------------------------
--- Variables --------------------------------------------
----------------------------------------------------------

-- Those include per character config. I don't need custom fields per object
-- Because everything shows up only for the local player

E_model_shadow_speedlines = smlua_model_util_get_id("shadowspeedlines_geo")
E_model_rekkoha_speedlines = smlua_model_util_get_id("rekkohaspeedlines_geo")
E_model_screen_plane_purple = smlua_model_util_get_id("screenplanepurple_geo")
E_model_screen_plane_red = smlua_model_util_get_id("screenplanered_geo")

screenPlaneInFront = 0
renderStage = 1

LAST_MOVE_SHADOWGIGA = 'LAST_MOVE_SHADOWGIGA'
LAST_MOVE_REKKOHA = 'LAST_MOVE_REKKOHA'
lastActivatedMove = ''

affectObjsRadius = 0

screenPlaneOpacityModifier = 0
screenPlaneStartTransitionTime = 0

speedlinesScrollDir = 0
speedlinesDuration = 0
SCROLLDIR_HORIZONTAL = 0
SCROLLDIR_VERTICAL = 1

function set_screen_special_params_to_shadow_giga_attack()
    lastActivatedMove = LAST_MOVE_SHADOWGIGA
    affectObjsRadius = 750
    screenPlaneOpacityModifier = 15
    screenPlaneStartTransitionTime = 22
    speedlinesDuration = 72
    speedlinesScrollDir = SCROLLDIR_HORIZONTAL
end

function set_screen_special_params_to_rekkoha()
    lastActivatedMove = LAST_MOVE_REKKOHA
    affectObjsRadius = 2000
    screenPlaneOpacityModifier = 30
    screenPlaneStartTransitionTime = 10
    speedlinesDuration = 50
    speedlinesScrollDir = SCROLLDIR_VERTICAL
end

----------------------------------------------------------
--- Objects depth displacement ---------------------------
----------------------------------------------------------

local obj_list = {
    OBJ_LIST_EXT,
    OBJ_LIST_DESTRUCTIVE,
    OBJ_LIST_UNUSED_3,
    OBJ_LIST_GENACTOR,
    OBJ_LIST_PUSHABLE,
    OBJ_LIST_LEVEL,
    OBJ_LIST_UNUSED_7,
    OBJ_LIST_DEFAULT,
    OBJ_LIST_SURFACE,
    OBJ_LIST_POLELIKE,
    OBJ_LIST_SPAWNER,
    OBJ_LIST_UNIMPORTANT,
}

function action_is_screen_special_action(action)
    return action == ACT_SHADOW_GIGAATTACK or action == ACT_SHADOW_GIGAATTACK_AIR or action == ACT_ZERO_REKKOHA
end

hook_event(HOOK_BEFORE_GEO_PROCESS, function(node, matStackIndex)
    if node.hookProcess == HOOK_PROCESS_TRANSLATE_STAGE_MAT_OUT_OF_VIEW then
        gMatStack[matStackIndex].m31 = gMatStack[matStackIndex].m31 + 0x8000 * 2
        gMatStackPrev[matStackIndex].m31 = gMatStackPrev[matStackIndex].m31 + 0x8000 * 2
        node.hookProcess = 0
    end
end)

local distPlayerCam = 0

hook_event(HOOK_ON_GEO_PROCESS_CHILDREN, function(node, matStackIndex)
    if node.hookProcess == HOOK_PROCESS_TRANSLATE_OBJS_MATS_NEAR_CAMERA then
        local mat = gMatStack[matStackIndex]
        local matprev = gMatStackPrev[matStackIndex]

        local cam = geo_get_current_camera()

        local invertCamMat = invert_camera_matrix(cam.matrixPtr)
        local fixedMat = get_world_matrix(mat, invertCamMat)
        local fixedMatPrev = get_world_matrix(matprev, invertCamMat)

        local o = geo_get_current_object()

        local pos = {
            x = o.header.gfx.pos.x,
            y = o.header.gfx.pos.y,
            z = o.header.gfx.pos.z
        }

        local d = calc_abs_dist(pos, cam.pos)

        local camyaw = calculate_yaw(pos, cam.pos)
        local campitch = calculate_pitch(pos, cam.pos)

        local scaleRateWithDistDiff = 15
        if (distPlayerCam ~= 0) and get_id_from_behavior(o.behavior) ~= id_bhvMario then
            scaleRateWithDistDiff = scaleRateWithDistDiff + ((d - distPlayerCam) / distPlayerCam) * 5
        end

        fixedMat.m30 = cam.pos.x + sins(camyaw) * (0 - scaleRateWithDistDiff) * coss(campitch)
        fixedMat.m31 = cam.pos.y + sins(campitch) * (0 - scaleRateWithDistDiff)
        fixedMat.m32 = cam.pos.z + coss(camyaw) * (0 - scaleRateWithDistDiff) * coss(campitch)

        fixedMatPrev.m30 = cam.pos.x + sins(camyaw) * (0 - scaleRateWithDistDiff) * coss(campitch)
        fixedMatPrev.m31 = cam.pos.y + sins(campitch) * (0 - scaleRateWithDistDiff)
        fixedMatPrev.m32 = cam.pos.z + coss(camyaw) * (0 - scaleRateWithDistDiff) * coss(campitch)


        mtxf_copy(gMatStack[matStackIndex], get_world_matrix(fixedMat, cam.matrixPtr))
        mtxf_copy(gMatStackPrev[matStackIndex], get_world_matrix(fixedMatPrev, cam.matrixPtr))

        node.hookProcess = 0
    end
end)

local restoreTriggered = 1

hook_event(HOOK_UPDATE, function()
    if renderStage == 1 then
        if restoreTriggered == 0 then
            for i, list in ipairs(obj_list) do
                local o = obj_get_first(list)
                while o do
                    if not hitboxhurtableenemy[get_id_from_behavior(o.behavior)] then
                        if o.hookRender == HOOK_RENDER_INVISIBLE then
                            o.hookRender = 0
                            -- Restore previous render instead
                            o.header.gfx.node.flags = o.oOgFlags
                        end
                    end
                    o = obj_get_next(o)
                end
            end
        end
        restoreTriggered = 1
        return
    end
    restoreTriggered = 0
    for i, list in ipairs(obj_list) do
        local o = obj_get_first(list)
        while o do
            if not hitboxhurtableenemy[get_id_from_behavior(o.behavior)] then
                if o.hookRender ~= HOOK_RENDER_INVISIBLE then
                    o.oOgFlags = o.header.gfx.node.flags
                end
                o.hookRender = HOOK_RENDER_INVISIBLE
            end
            o = obj_get_next(o)
        end
    end
end)

local screenPlaneInFront_restored = 0

local screenPlaneInFront_plus_1_frame = 0

excludedObjsFromNearRender = {
    [id_bhvPokey] = true,
    [id_bhvPokeyBodyPart] = true,
    [id_bhvExclamationBox] = true,
    [id_bhvBreakableBoxSmall] = true,
    [id_bhvJumpingBox] = true,
    [id_bhvBreakableBox] = true,
    [id_bhvWfBreakableWallLeft] = true,
    [id_bhvWfBreakableWallRight] = true,
    [id_bhvMrBlizzard] = true,
    [id_bhvMrI] = true,
    [id_bhvMontyMole] = true,
    [id_bhvMontyMoleRock] = true,
    [id_bhvSnufitBalls] = true,
    [id_bhvWhitePuffExplosion] = true,
    [id_bhvWigglerHead] = true,
    [id_bhvWigglerBody] = true,
    [id_bhvBigBoulder] = true
}

hook_event(HOOK_UPDATE, function()
    if screenPlaneInFront == 0 then
        screenPlaneInFront_plus_1_frame = 0
        if screenPlaneInFront_restored < 2 then
            for key, _ in pairs(hitboxhurtableenemy) do
                local o = obj_get_first_with_behavior_id(key)
                while o do
                    if hitboxhurtableenemy[get_id_from_behavior(o.behavior)]
                    and not excludedObjsFromNearRender[get_id_from_behavior(o.behavior)] then
                        if screenPlaneInFront_restored == 0 then
                            o.hookRender = 73
                        elseif screenPlaneInFront_restored == 1 then
                            o.hookRender = 0
                        end
                    end
                    o = obj_get_next_with_same_behavior_id(o)
                end
            end
            screenPlaneInFront_restored = screenPlaneInFront_restored + 1
        end
        return
    end
    if screenPlaneInFront_plus_1_frame < 2 then
        screenPlaneInFront_plus_1_frame = screenPlaneInFront_plus_1_frame + 1
    end
    screenPlaneInFront_restored = 0
    for key, _ in pairs(hitboxhurtableenemy) do
        local o = obj_get_first_with_behavior_id(key)
        while o do
            if hitboxhurtableenemy[get_id_from_behavior(o.behavior)]
            and not excludedObjsFromNearRender[get_id_from_behavior(o.behavior)] then
                if o.hookRender ~= HOOK_RENDER_NEAR_CAMERA then
                    o.oObjScaleX = o.header.gfx.scale.x
                    o.oObjScaleY = o.header.gfx.scale.y
                    o.oObjScaleZ = o.header.gfx.scale.z
                end
                o.hookRender = HOOK_RENDER_NEAR_CAMERA
            end
            o = obj_get_next_with_same_behavior_id(o)
        end
    end
end)

hook_event(HOOK_UPDATE, function()
    local m0 = gMarioStates[0]
    if not action_is_screen_special_action(m0.action) then
        screenPlaneInFront = 0
        renderStage = 1
    end
end)

function mmx_char_render_screenPlaneInFront(o)
    if renderStage == 0 then
        geo_get_current_camera().fnNode.node.children.hookProcess = HOOK_PROCESS_TRANSLATE_STAGE_MAT_OUT_OF_VIEW
    end

    if screenPlaneInFront == 0 or screenPlaneInFront_plus_1_frame == 0 then
        return
    end

    o.header.gfx.skipInViewCheck = true

    local i = network_local_index_from_global(o.globalPlayerIndex)
    local m = gMarioStates[i]

    local pos = {
        x = m.marioObj.header.gfx.pos.x,
        y = m.marioObj.header.gfx.pos.y,
        z = m.marioObj.header.gfx.pos.z
    }
    local cam = geo_get_current_camera()

    local d = calc_abs_dist(pos, cam.pos)
    distPlayerCam = d

    local size = get_mmx_character_size(m)
    m.marioObj.header.gfx.prevScale.x = (15 / d) * size
    m.marioObj.header.gfx.prevScale.y = (15 / d) * size
    m.marioObj.header.gfx.prevScale.z = (15 / d) * size
    m.marioObj.header.gfx.scale.x = (15 / d) * size
    m.marioObj.header.gfx.scale.y = (15 / d) * size
    m.marioObj.header.gfx.scale.z = (15 / d) * size
    o.header.gfx.sharedChild.hookProcess = HOOK_PROCESS_TRANSLATE_OBJS_MATS_NEAR_CAMERA
end

-- These are the allowed objects, other than the ones in the loaded interaction tables
local allowedObjsDuringSpecial = {}

-- On mods loaded because otherwise the custom objs would not be properly indexed
hook_event(HOOK_ON_MODS_LOADED, function()
    allowedObjsDuringSpecial = {
        [id_bhvSpeedlinesBackground] = true,
        [id_bhvHitbox] = true,
        [id_bhvSaber] = true,
        [id_bhvShadowGiga] = true,
        [id_bhvRekkoha] = true,
        [id_bhvShot] = true,
        [id_bhvSingleCoinGetsSpawned] = true,
        [id_bhvMovingYellowCoin] = true,
        [id_bhvExplosion] = true,
        [id_bhvWhitePuffSmoke2] = true,
        [id_bhvWhitePuffSmoke] = true,
        [id_bhvWhitePuffExplosion] = true,
        [id_bhvBreakBoxTriangle] = true,
        [id_bhvWallspark] = true,
        [id_bhvMrIBlueCoin] = true,
        [id_bhvBlueCoinJumping] = true,
    }
end)

hook_event(HOOK_ON_OBJECT_RENDER, function(o)
    if o.hookRender == HOOK_RENDER_INVISIBLE and not allowedObjsDuringSpecial[get_id_from_behavior(o.behavior)] then
        o.header.gfx.node.flags = o.header.gfx.node.flags | GRAPH_RENDER_INVISIBLE
    elseif o.hookRender == HOOK_RENDER_NEAR_CAMERA then
        local ppos = gMarioStates[0].pos
        local opos = { x = o.oPosX, y = o.oPosY, z = o.oPosZ }
        local distp = calc_abs_dist(ppos, opos)

        if distp < affectObjsRadius then
            o.header.gfx.skipInViewCheck = true

            local pos = {
                x = o.header.gfx.pos.x,
                y = o.header.gfx.pos.y,
                z = o.header.gfx.pos.z
            }
            local cam = geo_get_current_camera()
            local camyaw = calculate_yaw(pos, cam.pos)
            local campitch = calculate_pitch(pos, cam.pos)

            local d = calc_abs_dist(pos, cam.pos)

            local scaleRateWithDistDiff = 15
            if (distPlayerCam ~= 0) then
                scaleRateWithDistDiff = scaleRateWithDistDiff + ((d - distPlayerCam) / distPlayerCam) * 5
            end


            if o.header.gfx.sharedChild then
                o.header.gfx.prevScale.x = (scaleRateWithDistDiff / d) * o.oObjScaleX
                o.header.gfx.prevScale.y = (scaleRateWithDistDiff / d) * o.oObjScaleY
                o.header.gfx.prevScale.z = (scaleRateWithDistDiff / d) * o.oObjScaleZ
                o.header.gfx.scale.x = (scaleRateWithDistDiff / d) * o.oObjScaleX
                o.header.gfx.scale.y = (scaleRateWithDistDiff / d) * o.oObjScaleY
                o.header.gfx.scale.z = (scaleRateWithDistDiff / d) * o.oObjScaleZ
                o.header.gfx.sharedChild.hookProcess = HOOK_PROCESS_TRANSLATE_OBJS_MATS_NEAR_CAMERA
                return
            end

            o.header.gfx.scale.x = (scaleRateWithDistDiff / d) * o.oObjScaleX
            o.header.gfx.scale.y = (scaleRateWithDistDiff / d) * o.oObjScaleY
            o.header.gfx.scale.z = (scaleRateWithDistDiff / d) * o.oObjScaleZ

            o.header.gfx.pos.x = cam.pos.x + sins(camyaw) * (0 - scaleRateWithDistDiff) * coss(campitch)
            o.header.gfx.pos.y = cam.pos.y + sins(campitch) * (0 - scaleRateWithDistDiff)
            o.header.gfx.pos.z = cam.pos.z + coss(camyaw) * (0 - scaleRateWithDistDiff) * coss(campitch)
        end
    elseif o.hookRender == HOOK_RENDER_RESTORE_FROM_NEAR_CAMERA then
        o.header.gfx.prevScale.x = o.oObjScaleX
        o.header.gfx.prevScale.y = o.oObjScaleY
        o.header.gfx.prevScale.z = o.oObjScaleZ
        o.header.gfx.scale.x = o.oObjScaleX
        o.header.gfx.scale.y = o.oObjScaleY
        o.header.gfx.scale.z = o.oObjScaleZ
    end
end)


----------------------------------------------------------
--- Behaviors --------------------------------------------
----------------------------------------------------------

--- Screen plane

function screenplane_init(o)
    screenPlaneInFront = 1
    if lastActivatedMove == LAST_MOVE_REKKOHA then
        obj_set_model_extended(o, E_model_screen_plane_red)
    else
        obj_set_model_extended(o, E_model_screen_plane_purple)
    end
    o.oFlags = (OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE | OBJ_FLAG_SET_FACE_ANGLE_TO_MOVE_ANGLE)
    o.header.gfx.node.flags = o.header.gfx.node.flags | GRAPH_RENDER_BILLBOARD
    o.oAnimState = 0
    o.hookRender = 1
end

function screenplane_loop(o)
    o.hookRender = 1
    if o.oTimer < screenPlaneStartTransitionTime then
        o.oAnimState = 0
    end
    if o.oTimer == screenPlaneStartTransitionTime then
        o.oAnimState = 1
    end
    if o.oTimer >= screenPlaneStartTransitionTime + 1 and o.oTimer < screenPlaneStartTransitionTime + 6 then
        o.oAnimState = o.oTimer - screenPlaneStartTransitionTime
    end
    if o.oTimer == screenPlaneStartTransitionTime + 5 then
        screenPlaneInFront = 0
        renderStage = 0
        local m = gMarioStates[0]
        spawn_non_sync_object(id_bhvSpeedlinesBackground, E_MODEL_NONE, m.pos.x, m.pos.y, m.pos.z, nil)
    end
    local m0 = gMarioStates[0]
    if o.oTimer == screenPlaneStartTransitionTime + 6 or not action_is_screen_special_action(m0.action) then
        obj_mark_for_deletion(o)
    end
end

id_bhvScreenPlane = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, false, screenplane_init, screenplane_loop)

--- Speedlines

function speedlinesbackground_init(o)
    if lastActivatedMove == LAST_MOVE_SHADOWGIGA then
        obj_set_model_extended(o, E_model_shadow_speedlines)
    else
        obj_set_model_extended(o, E_model_rekkoha_speedlines)
    end
    obj_scale(o, 30)
    o.oFlags = (OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE | OBJ_FLAG_SET_FACE_ANGLE_TO_MOVE_ANGLE)
end

function speedlinesbackground_loop(o)
    obj_scale(o, 30)
    if o.oTimer == speedlinesDuration then
        renderStage = 1
    end
    local m0 = gMarioStates[0]
    if o.oTimer == speedlinesDuration + 1 
    or not action_is_screen_special_action(m0.action) then
        obj_mark_for_deletion(o)
    end
    o.hookRender = HOOK_RENDER_SPEEDLINES
end

id_bhvSpeedlinesBackground = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, false, speedlinesbackground_init, speedlinesbackground_loop)


hook_event(HOOK_ON_OBJECT_RENDER, function(o)
    if obj_has_behavior_id(o, id_bhvScreenPlane) ~= 0 then
        local mpos = gMarioStates[0].marioObj.header.gfx.pos
        o.header.gfx.pos.x = mpos.x
        o.header.gfx.pos.y = mpos.y + 40
        o.header.gfx.pos.z = mpos.z
        o.header.gfx.skipInViewCheck = true
        if o.oTimer >= screenPlaneStartTransitionTime + 3 and o.oTimer < screenPlaneStartTransitionTime + 5 then
            render_object_with_fixed_z_offset_from_camera(o, 7)
        else
            render_object_with_fixed_z_offset_from_camera(o, 20)
        end

        if o.oTimer == screenPlaneStartTransitionTime then
            obj_scale(o, 0.75)
        end
        local size = 1.25
        if o.oTimer == screenPlaneStartTransitionTime + 1 then
            obj_scale(o, 1.25 * size)
        end
        if o.oTimer == screenPlaneStartTransitionTime + 2 then
            obj_scale(o, 1.4 * size)
        end
        if o.oTimer == screenPlaneStartTransitionTime + 3 then
            obj_scale(o, 0.5 * size)
        end
        if o.oTimer == screenPlaneStartTransitionTime + 4 then
            obj_scale(o, 1.25 * size)
        end
        if o.oTimer == screenPlaneStartTransitionTime + 5 then
            obj_scale(o, 3 * size)
        end

        local screenPlaneNode = o.header.gfx.sharedChild.children.children.children
        if screenPlaneNode then
            local dl = cast_graph_node(screenPlaneNode)

            gfx_parse(dl.displayList, function(cmd, op)
                if op == G_SETENVCOLOR then
                    local opacity = o.oTimer * screenPlaneOpacityModifier
                    if opacity > 255 then
                        opacity = 255
                    end
                    gfx_set_command(cmd, "gsDPSetEnvColor(%i, %i, %i, %i)", 0, 0, 0, opacity)
                end
            end)
        end

    elseif o.hookRender == HOOK_RENDER_SPEEDLINES then
        local campos = geo_get_current_camera().pos
        local mpos = gMarioStates[0].marioObj.header.gfx.pos
        o.header.gfx.angle.y = calculate_yaw(campos, mpos)
        if lastActivatedMove == LAST_MOVE_REKKOHA then
            vertex_scroll('rekkohaspeedlines_Sphere_039_mesh_layer_5_vtx_0', 1)
        else
            vertex_scroll('shadowspeedlines_Sphere_034_mesh_layer_5_vtx_0', 0)
        end
    end
end)
