local smlua_model_util_get_id, network_send, spawn_non_sync_object,
set_anim_to_frame, set_environmental_camera_shake,
sins, coss, obj_set_model_extended, obj_scale,
obj_scale_xyz, obj_mark_for_deletion, hook_behavior, set_hitbox_pos_and_angle_to_obj_pos_angle,
obj_has_parent_bhv, hook_event, geo_get_current_object, obj_has_behavior_id,
invert_camera_matrix, cast_graph_node, gfx_get_from_name, gfx_delete,
gfx_get_length, gfx_create, gfx_copy, gfx_get_command, gfx_set_command
=
smlua_model_util_get_id, network_send, spawn_non_sync_object,
set_anim_to_frame, set_environmental_camera_shake,
sins, coss, obj_set_model_extended, obj_scale,
obj_scale_xyz, obj_mark_for_deletion, hook_behavior, set_hitbox_pos_and_angle_to_obj_pos_angle,
obj_has_parent_bhv, hook_event, geo_get_current_object, obj_has_behavior_id,
invert_camera_matrix, cast_graph_node, gfx_get_from_name, gfx_delete,
gfx_get_length, gfx_create, gfx_copy, gfx_get_command, gfx_set_command

E_model_shadowgiga = smlua_model_util_get_id("shadowgiga_geo")
E_model_shadow_crescent1 = smlua_model_util_get_id("shadowcrescent1_geo")
E_model_shadow_crescent2 = smlua_model_util_get_id("shadowcrescent2_geo")
E_model_shadow_crescent3 = smlua_model_util_get_id("shadowcrescent3_geo")
E_model_shadow_crescent4 = smlua_model_util_get_id("shadowcrescent4_geo")
E_model_shadow_crescent5 = smlua_model_util_get_id("shadowcrescent5_geo")

function spawn_shadow_gigaattack(m, id)
    local hitboxId
    if id == nil then
        hitboxId = assign_id_to_hitbox(m)
        network_send(true, { type = 'shadow_gigaattack', id = hitboxId, m = gNetworkPlayers[m.playerIndex].globalIndex})
    else
        hitboxId = id
    end
    spawn_non_sync_object(id_bhvShadowGiga, E_MODEL_NONE, m.pos.x, m.pos.y + 100, m.pos.z, function(obj)
        obj.oMoveAngleRoll = 0x2000
        obj.oMoveAngleYaw = m.faceAngle.y
        obj.oHitboxPosX = 0
        obj.oHitboxPosY = 0
        obj.oHitboxPosZ = 1
        obj.oHitboxGlobalIndex = hitboxId
        obj.oUnk94 = 1
        obj.oOwner = obj_get_owner_from_mariostate(m)
    end)
    spawn_non_sync_object(id_bhvShadowGiga, E_MODEL_NONE, m.pos.x, m.pos.y + 100, m.pos.z, function(obj)
        obj.oMoveAngleRoll = 0x6000
        obj.oMoveAngleYaw = m.faceAngle.y
        obj.oHitboxPosX = 0
        obj.oHitboxPosY = 0
        obj.oHitboxPosZ = 1
        obj.oHitboxGlobalIndex = hitboxId
        obj.oUnk94 = 2
        obj.oOwner = obj_get_owner_from_mariostate(m)
    end)
    spawn_non_sync_object(id_bhvShadowGiga, E_MODEL_NONE, m.pos.x, m.pos.y + 100, m.pos.z, function(obj)
        obj.oMoveAngleRoll = 0x2000
        obj.oMoveAnglePitch = obj.oMoveAnglePitch + 0x8000
        obj.oMoveAngleYaw = m.faceAngle.y + 0x8000
        obj.oHitboxPosX = 0
        obj.oHitboxPosY = 0
        obj.oHitboxPosZ = -1
        obj.oHitboxGlobalIndex = hitboxId
        obj.oUnk94 = 3
        obj.oOwner = obj_get_owner_from_mariostate(m)
    end)
    spawn_non_sync_object(id_bhvShadowGiga, E_MODEL_NONE, m.pos.x, m.pos.y + 100, m.pos.z, function(obj)
        obj.oMoveAngleRoll = 0x6000
        obj.oMoveAnglePitch = obj.oMoveAnglePitch + 0x8000
        obj.oMoveAngleYaw = m.faceAngle.y + 0x8000
        obj.oHitboxPosX = 0
        obj.oHitboxPosY = 0
        obj.oHitboxPosZ = -1
        obj.oHitboxGlobalIndex = hitboxId
        obj.oUnk94 = 4
        obj.oOwner = obj_get_owner_from_mariostate(m)
    end)

    set_anim_to_frame(m, 0)
    set_environmental_camera_shake(SHAKE_ENV_EXPLOSION)
    mmx_play_sound(SOUND_X_SHADOW_GIGA_MAIN, m.pos, 0.7)
    mmx_play_sound(SOUND_X_SHADOW_SABER, m.pos, 0.7)
    mmx_play_sound(SOUND_X_SHADOW_GIGA_BG, m.pos, 0.7)
end

function spawn_shadow_crescent(m, id, isAir)
    local hitboxId
    if id == nil then
        hitboxId = assign_id_to_hitbox(m)
        network_send(true, { type = 'shadow_crescent', id = hitboxId, isAir = isAir, m = gNetworkPlayers[m.playerIndex].globalIndex})
    else
        hitboxId = id
    end
    local xOffset
    local yOffset
    local zOffset
    if isAir then
        xOffset = sins(m.faceAngle.y) * 210
        yOffset = 75
        zOffset = coss(m.faceAngle.y) * 210
    else
        xOffset = sins(m.faceAngle.y) * 230
        yOffset = 85
        zOffset = coss(m.faceAngle.y) * 230
    end
    spawn_non_sync_object(id_bhvShadowCrescent, E_MODEL_NONE, m.pos.x + xOffset, m.pos.y + yOffset, m.pos.z + zOffset, function(obj)
        obj.oMoveAngleYaw = m.faceAngle.y
        obj.oHitboxGlobalIndex = hitboxId
        obj.oOwner = obj_get_owner_from_mariostate(m)
    end)
    if m.playerIndex ~= 0 then
        mmx_play_sound(SOUND_X_SHADOW_SABER, m.pos, 0.7)
    end
end

function shadowcrescent_init(o)
    obj_set_model_extended(o, E_model_shadow_crescent1)
    o.oFlags = (OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE | OBJ_FLAG_SET_FACE_ANGLE_TO_MOVE_ANGLE)
    obj_scale(o, 2)
    local hitboxId = assign_id_to_hitbox(obj_get_mariostate_from_owner(o.oOwner))
    local m = obj_get_mariostate_from_owner(o.oOwner)
    local xOffset = -90 * sins(m.faceAngle.y)
    local zOffset = -90 * coss(m.faceAngle.y)
    spawn_non_sync_object(id_bhvShadowCrescentHitboxAnchor, E_MODEL_NONE,
    o.oPosX + xOffset, o.oPosY, o.oPosZ + zOffset, function(obj)
        obj.oHitboxGlobalIndex = hitboxId
        obj.oOwner = o.oOwner
        obj.parentObj = o
    end)
end

function shadowcrescent_loop(o)
    if o.oTimer == 1 then
        obj_set_model_extended(o, E_model_shadow_crescent2)
    end
    if o.oTimer == 2 then
        obj_scale(o, 2.1)
        obj_set_model_extended(o, E_model_shadow_crescent3)
    end
    if o.oTimer == 3 then
        obj_set_model_extended(o, E_model_shadow_crescent4)
    end
    if o.oTimer > 3 then
        obj_scale_xyz(o, 2 / (1 + o.oTimer / 8), 2, 2)
    end
    if o.oTimer == 8 then
        obj_scale_xyz(o, 2 / (1 + o.oTimer / 8), 1.85, 1.85)
        obj_set_model_extended(o, E_model_shadow_crescent5)
    end
    if o.oTimer == 9 then
        obj_scale_xyz(o, 1.8 / (1 + o.oTimer / 8), 1.4, 1.4)
    end
    if o.oTimer == 10 then
        obj_mark_for_deletion(o)
    end
end

id_bhvShadowCrescent = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, false, shadowcrescent_init, shadowcrescent_loop)

function shadowcrescenthitboxanchor_init(o)
    spawn_non_sync_object(id_bhvHitbox, E_MODEL_NONE, o.oPosX, o.oPosY, o.oPosZ, function(obj)
        obj.oOwner = o.oOwner
        obj.oHitboxType = HITBOX_MELEE_SHADOW_CRESCENT
        obj.oHitboxGlobalIndex = o.oHitboxGlobalIndex
        obj.oHitboxDamage = 2
        obj.hitboxRadius = 110
        obj.hitboxHeight = 250
        obj.oHitboxPositionIndex = 1
        obj.oFurthestHitbox = 1
        obj.hitboxDownOffset = 125
        obj.oHitboxIsMultiHit = true
        obj.oHitboxWaitTimesBetweenHits = 3
        obj.parentObj = o
        obj.oHitboxHitstop = 2
    end)
end

function shadowcrescenthitboxanchor_loop(o)
    if o.oTimer == 7 then
        obj_mark_for_deletion(o)
    end
    set_hitbox_pos_and_angle_to_obj_pos_angle(o)
end

id_bhvShadowCrescentHitboxAnchor = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, false, shadowcrescenthitboxanchor_init, shadowcrescenthitboxanchor_loop)

local function get_obj_identifier(obj)
    return tostring(obj._pointer)
end

function shadowgiga_init(o)
    obj_set_model_extended(o, E_model_shadowgiga)
    o.oFlags = (OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE | OBJ_FLAG_SET_FACE_ANGLE_TO_MOVE_ANGLE)
    o.hookRender = 1
    for i = 0, 5, 1 do
        spawn_non_sync_object(id_bhvShadowGigaHitboxAnchor, E_MODEL_NONE, o.oM30, o.oM31, o.oM32, function(obj)
            obj.oHitboxPositionIndex = i
            obj.oHitboxGlobalIndex = o.oHitboxGlobalIndex
            obj.oMoveAngleYaw = o.oMoveAngleYaw
            obj.oOwner = o.oOwner
            obj.oUnk94 = o.oUnk94
            obj.parentObj = o
        end)
    end
end

function shadowgiga_loop(o)
    o.hookRender = 1
    -- these actually have nothing to do with hitboxes, they're just for rotating the blades
    -- i didn't want to declare new fields
    o.oHitboxPosX = o.oHitboxPosX + 0x0750
    o.oHitboxPosY = o.oHitboxPosY + 0x2000
    obj_scale(o, 2.3)
    local m = obj_get_mariostate_from_owner(o.oOwner)
    if o.oTimer == 72 or (m.action ~= ACT_SHADOW_GIGAATTACK and m.action ~= ACT_SHADOW_GIGAATTACK_AIR) then
        obj_mark_for_deletion(o)
        local gfx = gfx_get_from_name("crescent_gfx_" .. get_obj_identifier(o))
        local gfx_dark = gfx_get_from_name("crescent_gfx_dark_" .. get_obj_identifier(o))
        local gfx_mid = gfx_get_from_name("crescent_gfx_mid_" .. get_obj_identifier(o))
        local gfx_light = gfx_get_from_name("crescent_gfx_light_" .. get_obj_identifier(o))
        if gfx then gfx_delete(gfx) end
        if gfx_dark then gfx_delete(gfx_dark) end
        if gfx_mid then gfx_delete(gfx_mid) end
        if gfx_light then gfx_delete(gfx_light) end
    end
end


id_bhvShadowGiga = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, false, shadowgiga_init, shadowgiga_loop)

function shadowgigahitboxanchor_init(o)
    spawn_non_sync_object(id_bhvHitbox, E_MODEL_NONE, o.oPosX, o.oPosY, o.oPosZ, function(obj)
        obj.oOwner = o.oOwner
        obj.oHitboxType = HITBOX_MELEE_SHADOW_GIGA
        obj.oHitboxGlobalIndex = o.oHitboxGlobalIndex
        obj.oHitboxDamage = 4
        obj.hitboxRadius = 100
        obj.hitboxHeight = 100
        obj.hitboxDownOffset = 50
        obj.oHitboxIsMultiHit = true
        obj.oHitboxWaitTimesBetweenHits = 4
        obj.parentObj = o
        obj.oHitboxHitstop = 0
    end)
    set_hitbox_pos_and_angle_to_obj_pos_angle(o)
end

function shadowgigahitboxanchor_loop(o)
    if o.oHitboxPositionIndex == 0 then
        o.oPosX = o.parentObj.oM30
        o.oPosY = o.parentObj.oM31
        o.oPosZ = o.parentObj.oM32
    else
        local i = (0x8000 / 5) * o.oHitboxPositionIndex * 2
        local incline = 0x2000
        local phase = 1
        if o.oUnk94 == 2 or o.oUnk94 == 3 then
            phase = -1
        end
        --djui_chat_message_create('' .. o.oMoveAngleYaw)
        o.oPosX = o.parentObj.oM30 + 160 * sins(o.oMoveAngleYaw + i) * coss(incline)
        o.oPosY = o.parentObj.oM31 + 160 * sins(incline) * coss(-i * phase + 0x4000)
        o.oPosZ = o.parentObj.oM32 + 160 * coss(o.oMoveAngleYaw + i) * coss(incline)
    end
    
    set_hitbox_pos_and_angle_to_obj_pos_angle(o)
    if obj_has_parent_bhv(o, id_bhvShadowGiga) == false then
        obj_mark_for_deletion(o)
    end
end

id_bhvShadowGigaHitboxAnchor = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, false, shadowgigahitboxanchor_init, shadowgigahitboxanchor_loop)

hook_event(HOOK_ON_GEO_PROCESS, function(node, matStackIndex)
    if node.hookProcess == 30 then
        local o = geo_get_current_object()
        if obj_has_behavior_id(o, id_bhvShadowGiga) ~= 0 then
            --djui_chat_message_create('here')
            local mat = gMatStack[matStackIndex]
            local cameraMat = geo_get_current_camera().matrixPtr
            local invertCamMat = invert_camera_matrix(cameraMat)
            local fixedMat = get_world_matrix(mat, invertCamMat)
            o.oM30 = fixedMat.m30
            o.oM31 = fixedMat.m31
            o.oM32 = fixedMat.m32
        end
    end
end)

hook_event(HOOK_ON_OBJECT_RENDER, function(o)
    if obj_has_behavior_id(o, id_bhvShadowGiga) ~= 0 then
        local m = obj_get_mariostate_from_owner(o.oOwner)
        local root = o.header.gfx.sharedChild
        local part1 = root.children.children
        local part2 = part1.children
        
        cast_graph_node(part1).rotation.y = o.oHitboxPosX
        local zvar = 0
        if o.oHitboxPosZ < 0 then
            zvar = 0x8000
        end
        cast_graph_node(part2).rotation.y = -o.oHitboxPosX + zvar + o.oHitboxPosY * o.oHitboxPosZ
        part2.hookProcess = 30

        local gfx_name = "crescent_gfx_" .. get_obj_identifier(o)
        local gfx = gfx_get_from_name(gfx_name)
        if gfx == nil then
            local gfx_template = gfx_get_from_name("shadowgiga_Bone_001_mesh_layer_1")
            local gfx_template_length = gfx_get_length(gfx_template)
            gfx = gfx_create(gfx_name, gfx_template_length)
            gfx_copy(gfx, gfx_template, gfx_template_length)
        end
        
        local gfx_name_dark = "crescent_gfx_dark_" .. get_obj_identifier(o)
        local gfx_dark = gfx_get_from_name(gfx_name_dark)
        if gfx_dark == nil then
            local gfx_template_dark = gfx_get_from_name("mat_shadowgiga_dark")
            local gfx_template_length_dark = gfx_get_length(gfx_template_dark)
            gfx_dark = gfx_create(gfx_name_dark, gfx_template_length_dark)
            gfx_copy(gfx_dark, gfx_template_dark, gfx_template_length_dark)
        end

        local gfx_name_mid = "crescent_gfx_mid_" .. get_obj_identifier(o)
        local gfx_mid = gfx_get_from_name(gfx_name_mid)
        if gfx_mid == nil then
            local gfx_template_mid = gfx_get_from_name("mat_shadowgiga_mid")
            local gfx_template_length_mid = gfx_get_length(gfx_template_mid)
            gfx_mid = gfx_create(gfx_name_mid, gfx_template_length_mid)
            gfx_copy(gfx_mid, gfx_template_mid, gfx_template_length_mid)
        end

        local gfx_name_light = "crescent_gfx_light_" .. get_obj_identifier(o)
        local gfx_light = gfx_get_from_name(gfx_name_light)
        if gfx_light == nil then
            local gfx_template_light = gfx_get_from_name("mat_shadowgiga_light")
            local gfx_template_length_light = gfx_get_length(gfx_template_light)
            gfx_light = gfx_create(gfx_name_light, gfx_template_length_light)
            gfx_copy(gfx_light, gfx_template_light, gfx_template_length_light)
        end

        local lightvalueplus = math.abs(sins(0x1000 * o.oTimer)) * 80
        local r = 255 + lightvalueplus > 255 and 255 or 255 + lightvalueplus
        local g = 163 + lightvalueplus > 255 and 255 or 163 + lightvalueplus
        local b = 20 + lightvalueplus > 255 and 255 or 20 + lightvalueplus

        local dark_cmd = gfx_get_command(gfx_dark, 3)
        gfx_set_command(dark_cmd, "gsDPSetPrimColor(%i, %i, %i, %i, %i, %i)", 0, 0, r, g, b, 255)

        r = 255 + lightvalueplus > 255 and 255 or 255 + lightvalueplus
        g = 195 + lightvalueplus > 255 and 255 or 195 + lightvalueplus
        b = 85 + lightvalueplus > 255 and 255 or 85 + lightvalueplus

        local mid_cmd = gfx_get_command(gfx_mid, 3)
        gfx_set_command(mid_cmd, "gsDPSetPrimColor(%i, %i, %i, %i, %i, %i)", 0, 0, r, g, b, 255)

        r = 255 + lightvalueplus > 255 and 255 or 255 + lightvalueplus
        g = 222 + lightvalueplus > 255 and 255 or 222 + lightvalueplus
        b = 146 + lightvalueplus > 255 and 255 or 146 + lightvalueplus

        local light_cmd = gfx_get_command(gfx_light, 3)
        gfx_set_command(light_cmd, "gsDPSetPrimColor(%i, %i, %i, %i, %i, %i)", 0, 0, r, g, b, 255)

        gfx_set_command(gfx_get_command(gfx, 0), "gsSPDisplayList(%g)", gfx_dark)
        gfx_set_command(gfx_get_command(gfx, 2), "gsSPDisplayList(%g)", gfx_mid)
        gfx_set_command(gfx_get_command(gfx, 4), "gsSPDisplayList(%g)", gfx_light)

        cast_graph_node(part2).displayList = gfx
    end
end)
