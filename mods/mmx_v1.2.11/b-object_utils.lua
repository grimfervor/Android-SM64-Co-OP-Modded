local math_abs, tostring = math.abs, tostring

objs_marked_for_deletion_next_frame = {}

function obj_mark_for_deletion_next_frame(o)
    o.header.gfx.node.flags = o.header.gfx.node.flags | GRAPH_RENDER_INVISIBLE
    o.oDestroyNextFrame = 1
    objs_marked_for_deletion_next_frame[tostring(o)] = o
end

function obj_has_parent_bhv(o, bhv)
    local parentObj = o.parentObj
    if parentObj ~= nil and get_id_from_behavior(parentObj.behavior) == bhv and parentObj.activeFlags ~= 0 then
        return true
    end
    return false
end

function obj_get_mariostate_from_owner(owner)
    local np = network_player_from_global_index(owner)
    local m = gMarioStates[np.localIndex]
    return m
end

---@param m MarioState
function obj_get_owner_from_mariostate(m)
    return gNetworkPlayers[m.playerIndex].globalIndex
end

function move_object_to_limb(o, limb, up, side, front)
    local np = network_player_from_global_index(o.oOwner)
    local m = gMarioStates[np.localIndex]
    local mmx = gMmxStates[m.playerIndex]

    local yawSin = sins(m.marioObj.header.gfx.angle.y)
    local yawSideSin = sins(m.marioObj.header.gfx.angle.y - 0x4000)

    local yawCos = coss(m.marioObj.header.gfx.angle.y)
    local yawSideCos = coss(m.marioObj.header.gfx.angle.y - 0x4000)

    local pitchSin = sins(m.marioObj.header.gfx.angle.x)
    local pitchCos = coss(m.marioObj.header.gfx.angle.x)

    local xOffset = mmx.dPrevPos.x
    local yOffset = mmx.dPrevPos.y
    local zOffset = mmx.dPrevPos.z

    o.oPosX = get_hand_foot_pos_x(m, limb) + side * yawSideSin + front * yawSin * pitchCos + xOffset
    o.oPosY = get_hand_foot_pos_y(m, limb) + up + front * pitchSin + yOffset 
    o.oPosZ = get_hand_foot_pos_z(m, limb) + side * yawSideCos + front * yawCos * pitchCos + zOffset

    if m.marioBodyState.updateTorsoTime ~= gMarioStates[0].marioBodyState.updateTorsoTime then
        o.oPosX = m.pos.x
        o.oPosY = m.pos.y
        o.oPosZ = m.pos.z
    end

    o.header.gfx.pos.x = o.oPosX
    o.header.gfx.pos.y = o.oPosY
    o.header.gfx.pos.z = o.oPosZ
end

function move_hitboxpos_to_limb(o, limb, up, side, front)
    local np = network_player_from_global_index(o.oOwner)
    local m = gMarioStates[np.localIndex]
    local mmx = gMmxStates[m.playerIndex]

    local yawSin = sins(m.marioObj.header.gfx.angle.y)
    local yawSideSin = sins(m.marioObj.header.gfx.angle.y - 0x4000)

    local yawCos = coss(m.marioObj.header.gfx.angle.y)
    local yawSideCos = coss(m.marioObj.header.gfx.angle.y - 0x4000)

    local pitchSin = sins(m.marioObj.header.gfx.angle.x)
    local pitchCos = coss(m.marioObj.header.gfx.angle.x)

    local xOffset = mmx.dPrevPos.x
    local yOffset = mmx.dPrevPos.y
    local zOffset = mmx.dPrevPos.z

    o.oHitboxPosX = get_hand_foot_pos_x(m, limb) + side * yawSideSin + front * yawSin * pitchCos + xOffset
    o.oHitboxPosY = get_hand_foot_pos_y(m, limb) + up + front * pitchSin + yOffset
    o.oHitboxPosZ = get_hand_foot_pos_z(m, limb) + side * yawSideCos + front * yawCos * pitchCos + zOffset
end

hook_event(HOOK_UPDATE, function()
    for key, value in pairs(objs_marked_for_deletion_next_frame) do
        obj_mark_for_deletion(value)
        objs_marked_for_deletion_next_frame[key] = nil
    end
end)