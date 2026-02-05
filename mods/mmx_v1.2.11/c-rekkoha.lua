local smlua_model_util_get_id, obj_set_model_extended,
spawn_non_sync_object, network_send, sins, coss,
obj_mark_for_deletion, hook_behavior, set_hitbox_pos_and_angle_to_obj_pos_angle,
calc_abs_dist, hook_event, table_insert, table_remove, table_sort,
set_environmental_camera_shake
=
smlua_model_util_get_id, obj_set_model_extended,
spawn_non_sync_object, network_send, sins, coss,
obj_mark_for_deletion, hook_behavior, set_hitbox_pos_and_angle_to_obj_pos_angle,
calc_abs_dist, hook_event, table.insert, table.remove, table.sort,
set_environmental_camera_shake

E_model_rekkoha1 = smlua_model_util_get_id('rekkoha1_geo')
E_model_rekkoha2 = smlua_model_util_get_id('rekkoha2_geo')
E_model_rekkoha3 = smlua_model_util_get_id('rekkoha3_geo')

---@param o Object
function rekkoha_init(o)
    obj_set_model_extended(o, E_model_rekkoha1)
    o.oFlags = (OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE | OBJ_FLAG_SET_FACE_ANGLE_TO_MOVE_ANGLE)
    o.header.gfx.scale.x = 4
    o.header.gfx.scale.y = 3
    o.header.gfx.scale.z = 3
    o.oMoveAngleRoll = 0x4000
    o.oMoveAnglePitch = 0
    o.oPosY = o.oPosY + 1500
    -- Cycling between models
    o.oUnk94 = 0
    local m = obj_get_mariostate_from_owner(o.oOwner)
    local mmx = gMmxStates[m.playerIndex]
    local anchor = mmx.zero_active_rekkoha_anchors[o.oUnkBC]
    if anchor then
        o.oPosX = anchor.oPosX
        o.oPosY = anchor.oPosY
        o.oPosZ = anchor.oPosZ
    end
    o.hookRender = 166
end

---@param o Object
function rekkoha_loop(o)
    --o.oPosY = o.oPosY - 120

    local m = obj_get_mariostate_from_owner(o.oOwner)
    local mmx = gMmxStates[m.playerIndex]
    local anchor = mmx.zero_active_rekkoha_anchors[o.oUnkBC]
    if anchor then
        o.oPosX = anchor.oPosX
        o.oPosY = anchor.oPosY
        o.oPosZ = anchor.oPosZ
    end

    if o.oUnk94 == 1 then
        obj_set_model_extended(o, E_model_rekkoha2)
    elseif o.oUnk94 == 2 then
        obj_set_model_extended(o, E_model_rekkoha3)
    elseif o.oUnk94 == 3 then
        o.oUnk94 = 0
        obj_set_model_extended(o, E_model_rekkoha1)
    end

    o.oUnk94 = o.oUnk94 + 1
    
    if o.oTimer == 56 or m.action ~= ACT_ZERO_REKKOHA then
        obj_mark_for_deletion(o)
    end

    o.hookRender = 166
end

hook_event(HOOK_ON_OBJECT_RENDER, function (o)
    if o.hookRender == 166 then
        o.header.gfx.pos.x = o.oPosX
        o.header.gfx.pos.y = o.oPosY
        o.header.gfx.pos.z = o.oPosZ
        o.header.gfx.prevPos.x = o.oPosX
        o.header.gfx.prevPos.y = o.oPosY + 120
        o.header.gfx.prevPos.z = o.oPosZ
    end
end)

---@param o Object
function rekkoha_anchor_init(o)
    o.oPosY = o.oPosY + 1500
    o.hitboxRadius            = 175
    o.hitboxHeight            = 1300
    o.hitboxDownOffset        = 300
    o.oHitboxDamage         = 9
end

---@param o Object
function rekkoha_anchor_loop(o)
    local m = obj_get_mariostate_from_owner(o.oOwner)
    o.oPosY = o.oPosY - 120

    if (o.oTimer == 2) then
        spawn_non_sync_object(id_bhvHitbox, E_MODEL_NONE, o.oPosX, o.oPosY, o.oPosZ, function(obj)
            obj.oOwner = o.oOwner
            obj.oHitboxType = HITBOX_SHOT_REKKOHA
            obj.oHitboxGlobalIndex = o.oHitboxGlobalIndex
            obj.oHitboxDamage = o.oHitboxDamage
            obj.hitboxRadius = o.hitboxRadius
            obj.hitboxHeight = o.hitboxHeight
            obj.hitboxDownOffset = o.hitboxDownOffset
            obj.oHitboxIsMultiHit = true
            obj.oHitboxWaitTimesBetweenHits = 4
            obj.parentObj = o
        end)
    end
    set_hitbox_pos_and_angle_to_obj_pos_angle(o)

    if o.oTimer == 56 or m.action ~= ACT_ZERO_REKKOHA then
        local mmx = gMmxStates[m.playerIndex]
        for i, obj in ipairs(mmx.zero_active_rekkoha_anchors) do
            if obj == o then
                table_remove(mmx.zero_active_rekkoha_anchors, i)
                break
            end
        end
        obj_mark_for_deletion(o)
    end
end

id_bhvRekkoha = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, false, rekkoha_init, rekkoha_loop)
id_bhvRekkohaAnchor = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, false, rekkoha_anchor_init, rekkoha_anchor_loop)

function spawn_rekkoha(m, id)
    local hitboxId
    if id == nil then
        hitboxId = assign_id_to_hitbox(m)
        network_send(true, { type = 'rekkoha', id = hitboxId, m = gNetworkPlayers[m.playerIndex].globalIndex})
    else
        hitboxId = id
    end
    local mmx = gMmxStates[m.playerIndex]
    mmx.zero_active_rekkoha_anchors = {}

    local xOffsetMain = sins(m.faceAngle.y) * 100
    local zOffsetMain = coss(m.faceAngle.y) * 100
    
    local idx = 0
    local o1 = spawn_non_sync_object(id_bhvRekkohaAnchor, E_MODEL_NONE, m.pos.x + xOffsetMain,
    m.pos.y + 425, m.pos.z + zOffsetMain, function(obj)
        obj.oOwner = obj_get_owner_from_mariostate(m)
        obj.oHitboxGlobalIndex = hitboxId
    end)
    table_insert(mmx.zero_active_rekkoha_anchors, o1)
    idx = idx + 1
    spawn_non_sync_object(id_bhvRekkoha, E_model_rekkoha1, m.pos.x + xOffsetMain,
    m.pos.y + 425, m.pos.z + zOffsetMain, function(obj)
        obj.oOwner = obj_get_owner_from_mariostate(m)
        obj.oUnkBC = idx
    end)

    for i = 0, 0x8000 * 2 - 0x8000 / 3, 0x8000 / 3 do
        local xOffset = sins(m.faceAngle.y + i)
        local zOffset = coss(m.faceAngle.y + i)
        --hitboxId = assign_id_to_hitbox(m)
        local o2 = spawn_non_sync_object(id_bhvRekkohaAnchor, E_MODEL_NONE, m.pos.x - 400 * xOffset + xOffsetMain
        , m.pos.y + 1125, m.pos.z - 400 * zOffset + zOffsetMain, function(obj)
            obj.oOwner = obj_get_owner_from_mariostate(m)
            obj.oHitboxGlobalIndex = hitboxId
        end)
        table_insert(mmx.zero_active_rekkoha_anchors, o2)
        idx = idx + 1
        spawn_non_sync_object(id_bhvRekkoha, E_model_rekkoha1, m.pos.x - 400 * xOffset + xOffsetMain
        , m.pos.y + 1125, m.pos.z - 400 * zOffset + zOffsetMain, function(obj)
            obj.oOwner = obj_get_owner_from_mariostate(m)
            obj.oUnkBC = idx
        end)
    end

    for i = 0, 0x8000 * 2 - 0x8000 / 4, 0x8000 / 4 do
        local xOffset = sins(m.faceAngle.y + i)
        local zOffset = coss(m.faceAngle.y + i)
        --hitboxId = assign_id_to_hitbox(m)
        local o2 = spawn_non_sync_object(id_bhvRekkohaAnchor, E_MODEL_NONE, m.pos.x - 800 * xOffset + xOffsetMain
        , m.pos.y + 1825, m.pos.z - 800 * zOffset + zOffsetMain, function(obj)
            obj.oOwner = obj_get_owner_from_mariostate(m)
            obj.oHitboxGlobalIndex = hitboxId
        end)
        table_insert(mmx.zero_active_rekkoha_anchors, o2)
        idx = idx + 1
        spawn_non_sync_object(id_bhvRekkoha, E_model_rekkoha1, m.pos.x - 800 * xOffset + xOffsetMain
        , m.pos.y + 1825, m.pos.z - 800 * zOffset + zOffsetMain, function(obj)
            obj.oOwner = obj_get_owner_from_mariostate(m)
            obj.oUnkBC = idx
        end)
    end

    for i = 0, 0x8000 * 2 - 0x8000 / 5, 0x8000 / 5 do
        local xOffset = sins(m.faceAngle.y + i)
        local zOffset = coss(m.faceAngle.y + i)
        --hitboxId = assign_id_to_hitbox(m)
        local o2 = spawn_non_sync_object(id_bhvRekkohaAnchor, E_MODEL_NONE, m.pos.x - 1200 * xOffset + xOffsetMain
        , m.pos.y + 2525, m.pos.z - 1200 * zOffset + zOffsetMain, function(obj)
            obj.oOwner = obj_get_owner_from_mariostate(m)
            obj.oHitboxGlobalIndex = hitboxId
        end)
        table_insert(mmx.zero_active_rekkoha_anchors, o2)
        idx = idx + 1
        spawn_non_sync_object(id_bhvRekkoha, E_model_rekkoha1, m.pos.x - 1200 * xOffset + xOffsetMain
        , m.pos.y + 2525, m.pos.z - 1200 * zOffset + zOffsetMain, function(obj)
            obj.oOwner = obj_get_owner_from_mariostate(m)
            obj.oUnkBC = idx
        end)
    end

    mmx_play_sound(SOUND_ZERO_REKKOHA, m.pos, 0.6)
    set_environmental_camera_shake(SHAKE_ENV_BOWSER_THROW_BOUNCE)
end

hook_event(HOOK_UPDATE, function()
    for i = 0, (MAX_PLAYERS - 1) do
        local mmx = gMmxStates[i]
        if #mmx.zero_active_rekkoha_anchors > 0 then
            table_sort(mmx.zero_active_rekkoha_anchors, function(a, b)
                -- possible error here when switching levels
                local campos = gMarioStates[0].area.camera.pos
                local apos = {
                    x = a.oPosX,
                    y = a.oPosY,
                    z = a.oPosZ
                }
                local bpos = {
                    x = b.oPosX,
                    y = b.oPosY,
                    z = b.oPosZ
                }
                return calc_abs_dist(apos, campos) > calc_abs_dist(bpos, campos)
            end)
        end
    end
end)

function clear_beam_anchors()
    for i = 0, (MAX_PLAYERS - 1) do
        local mmx = gMmxStates[i]
        mmx.zero_active_rekkoha_anchors = {}
    end
end

hook_event(HOOK_ON_EXIT, clear_beam_anchors)
hook_event(HOOK_ON_PAUSE_EXIT, clear_beam_anchors)
hook_event(HOOK_ON_WARP, clear_beam_anchors)
hook_event(HOOK_ON_LEVEL_INIT, clear_beam_anchors)