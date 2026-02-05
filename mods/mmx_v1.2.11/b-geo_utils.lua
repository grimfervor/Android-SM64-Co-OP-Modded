local mtxf_inverse, mtxf_mul, coss, sins, hook_event, geo_get_current_camera,
geo_get_current_object, get_mario_state_from_object, mtxf_scale_vec3f,
mtxf_copy, obj_has_behavior_id, network_local_index_from_global, smlua_model_util_get_id,
smlua_anim_util_set_animation, obj_set_model_extended,
obj_mark_for_deletion, hook_behavior
=
mtxf_inverse, mtxf_mul, coss, sins, hook_event, geo_get_current_camera,
geo_get_current_object, get_mario_state_from_object, mtxf_scale_vec3f,
mtxf_copy, obj_has_behavior_id, network_local_index_from_global, smlua_model_util_get_id,
smlua_anim_util_set_animation, obj_set_model_extended,
obj_mark_for_deletion, hook_behavior

GRAPH_NODE_TO_STR = {
    [GRAPH_NODE_TYPE_FUNCTIONAL] = 'GRAPH_NODE_TYPE_FUNCTIONAL',
    [GRAPH_NODE_TYPE_400] = 'GRAPH_NODE_TYPE_400',
    [GRAPH_NODE_TYPE_ROOT] = 'GRAPH_NODE_TYPE_ROOT',
    [GRAPH_NODE_TYPE_ORTHO_PROJECTION] = 'GRAPH_NODE_TYPE_ORTHO_PROJECTION',
    [GRAPH_NODE_TYPE_PERSPECTIVE] = 'GRAPH_NODE_TYPE_PERSPECTIVE',
    [GRAPH_NODE_TYPE_MASTER_LIST] = 'GRAPH_NODE_TYPE_MASTER_LIST',
    [GRAPH_NODE_TYPE_START] = 'GRAPH_NODE_TYPE_START',
    [GRAPH_NODE_TYPE_LEVEL_OF_DETAIL] = 'GRAPH_NODE_TYPE_LEVEL_OF_DETAIL',
    [GRAPH_NODE_TYPE_SWITCH_CASE] = 'GRAPH_NODE_TYPE_SWITCH_CASE',
    [GRAPH_NODE_TYPE_CAMERA] = 'GRAPH_NODE_TYPE_CAMERA',
    [GRAPH_NODE_TYPE_TRANSLATION_ROTATION] = 'GRAPH_NODE_TYPE_TRANSLATION_ROTATION',
    [GRAPH_NODE_TYPE_TRANSLATION] = 'GRAPH_NODE_TYPE_TRANSLATION',
    [GRAPH_NODE_TYPE_ROTATION] = 'GRAPH_NODE_TYPE_ROTATION',
    [GRAPH_NODE_TYPE_OBJECT] = 'GRAPH_NODE_TYPE_OBJECT',
    [GRAPH_NODE_TYPE_ANIMATED_PART] = 'GRAPH_NODE_TYPE_ANIMATED_PART',
    [GRAPH_NODE_TYPE_BILLBOARD] = 'GRAPH_NODE_TYPE_BILLBOARD',
    [GRAPH_NODE_TYPE_DISPLAY_LIST] = 'GRAPH_NODE_TYPE_DISPLAY_LIST',
    [GRAPH_NODE_TYPE_SCALE] = 'GRAPH_NODE_TYPE_SCALE',
    [GRAPH_NODE_TYPE_SHADOW] = 'GRAPH_NODE_TYPE_SHADOW',
    [GRAPH_NODE_TYPE_OBJECT_PARENT] = 'GRAPH_NODE_TYPE_OBJECT_PARENT',
    [GRAPH_NODE_TYPE_GENERATED_LIST] = 'GRAPH_NODE_TYPE_GENERATED_LIST',
    [GRAPH_NODE_TYPE_BACKGROUND] = 'GRAPH_NODE_TYPE_BACKGROUND',
    [GRAPH_NODE_TYPE_HELD_OBJ] = 'GRAPH_NODE_TYPE_HELD_OBJ',
    [GRAPH_NODE_TYPE_CULLING_RADIUS] = 'GRAPH_NODE_TYPE_CULLING_RADIUS',
}

function get_normal_cap_root(sharedChild)
    return sharedChild.children.children.children.prev.prev.children.children.children
end

function get_metal_cap_root(sharedChild)
    return sharedChild.children.children.children.prev.prev.children.children.children.prev.prev
end

function get_vanish_cap_root(sharedChild)
    return sharedChild.children.children.children.prev.prev.children.children.children.prev.prev.prev
end

function get_metal_and_vanish_cap_root(sharedChild)
    return sharedChild.children.children.children.prev.prev.children.children.children.prev
end

--local nodes = {}
playerRootMats = {}
playerRootMatsFixed = {}
fxAnchorFixedMats = {}
fxAnchorFixedMats2 = {}

function mario_graph_node_is_ready(m)
    local root = m.marioObj.header.gfx.sharedChild
    return root.children.children.children.prev.prev.children ~= nil
end

function traverseGraphNode(startNode, graphNodeType, out)
    local visited = {}
    local found = 0

    local function traverse(node, path)
        if not node or visited[node] then
            return
        end
        visited[node] = true

        if node.type == graphNodeType then
            found = found + 1

            out[found] = {
                node = node,
                path = path,
            }
            return
        end

        traverse(node.children, path .. '.children')
        traverse(node.prev, path .. '.prev')
        traverse(node.next, path .. '.next')
    end

    traverse(startNode, 'root')
end

function invert_camera_matrix(cameraMat)
    if cameraMat == nil then return end
    -- Allocate matrices
    local out = {
        m00 = 1,
        m01 = 0,
        m02 = 0,
        m03 = 0,
        m10 = 0,
        m11 = 1,
        m12 = 0,
        m13 = 0,
        m20 = 0,
        m21 = 0,
        m22 = 1,
        m23 = 0,
        m30 = 0,
        m31 = 0,
        m32 = 0,
        m33 = 1,
    }
    -- Invert camera matrix
    mtxf_inverse(out, cameraMat)
    return out
end

function get_world_matrix(a, b)
    if a == nil or b == nil then return end
    -- Allocate matrices
    local out = {
        m00 = 1,
        m01 = 0,
        m02 = 0,
        m03 = 0,
        m10 = 0,
        m11 = 1,
        m12 = 0,
        m13 = 0,
        m20 = 0,
        m21 = 0,
        m22 = 1,
        m23 = 0,
        m30 = 0,
        m31 = 0,
        m32 = 0,
        m33 = 1,
    }

    mtxf_mul(out, a, b)
    return out
end

function rotate_x(angle)
    local c, s = coss(angle), sins(angle)
    return {
        m00 = 1,
        m01 = 0,
        m02 = 0,
        m03 = 0,
        m10 = 0,
        m11 = c,
        m12 = s,
        m13 = 0,
        m20 = 0,
        m21 = -s,
        m22 = c,
        m23 = 0,
        m30 = 0,
        m31 = 0,
        m32 = 0,
        m33 = 1
    }
end

function rotate_y(angle)
    local c, s = coss(angle), sins(angle)
    return {
        m00 = c,
        m01 = 0,
        m02 = -s,
        m03 = 0,
        m10 = 0,
        m11 = 1,
        m12 = 0,
        m13 = 0,
        m20 = s,
        m21 = 0,
        m22 = c,
        m23 = 0,
        m30 = 0,
        m31 = 0,
        m32 = 0,
        m33 = 1
    }
end

function rotate_z(angle)
    local c, s = coss(angle), sins(angle)
    return {
        m00 = c,
        m01 = s,
        m02 = 0,
        m03 = 0,
        m10 = -s,
        m11 = c,
        m12 = 0,
        m13 = 0,
        m20 = 0,
        m21 = 0,
        m22 = 1,
        m23 = 0,
        m30 = 0,
        m31 = 0,
        m32 = 0,
        m33 = 1
    }
end

function mat4_to_forward(mat)
  if not mat then return { x = 0, y = 0, z = -1 } end
  -- Forward vector is negative Z row (for camera-facing direction)
  return {
    x = -mat.m20,
    y = -mat.m21,
    z = -mat.m22
  }
end

hook_event(HOOK_ON_GEO_PROCESS, function(node, matStackIndex)
    if node.hookProcess == HOOK_PROCESS_PLAYER then
        local partMat = gMatStack[matStackIndex]
        local cameraMat = geo_get_current_camera().matrixPtr
        local invertCamMat = invert_camera_matrix(cameraMat)
        local fixedMat = get_world_matrix(partMat, invertCamMat)
        local o = geo_get_current_object()
        local m = get_mario_state_from_object(o)
        if not m then   
            return
        end
        local idx = m.playerIndex
        local out = {
            m00 = 1,
            m01 = 0,
            m02 = 0,
            m03 = 0,
            m10 = 0,
            m11 = 1,
            m12 = 0,
            m13 = 0,
            m20 = 0,
            m21 = 0,
            m22 = 1,
            m23 = 0,
            m30 = 0,
            m31 = 0,
            m32 = 0,
            m33 = 1,
        }
        mtxf_scale_vec3f(out, fixedMat, { x = 5, y = 5, z = 5 })
        local out2 = {
            m00 = 1,
            m01 = 0,
            m02 = 0,
            m03 = 0,
            m10 = 0,
            m11 = 1,
            m12 = 0,
            m13 = 0,
            m20 = 0,
            m21 = 0,
            m22 = 1,
            m23 = 0,
            m30 = 0,
            m31 = 0,
            m32 = 0,
            m33 = 1,
        }
        mtxf_mul(out2, rotate_y(0x4000), out)
        local out3 = create_empty_mat()
        mtxf_mul(out3, rotate_y(0x8000), out2)
        local uh = create_empty_mat()
        mtxf_copy(uh, partMat)
        playerRootMats[idx] = uh
        playerRootMatsFixed[idx] = fixedMat
    end
end)

hook_event(HOOK_ON_OBJECT_RENDER, function(o)
    if obj_has_behavior_id(o, id_bhvMario) ~= 0 then
        local i = network_local_index_from_global(o.globalPlayerIndex)
        local m = gMarioStates[i]
        if not mario_graph_node_is_ready(m) then
            return
        end

        local sharedChild = m.marioObj.header.gfx.sharedChild
        local root = sharedChild
        if ((m.marioBodyState.modelState & MODEL_STATE_METAL) ~= 0) then
            if (m.marioBodyState.modelState & MODEL_STATE_NOISE_ALPHA) ~= 0 then
                root = get_metal_and_vanish_cap_root(sharedChild)
            else
                root = get_metal_cap_root(sharedChild)
            end
        elseif ((m.marioBodyState.modelState & MODEL_STATE_NOISE_ALPHA) ~= 0) then
            root = get_vanish_cap_root(sharedChild)
        else
            root = get_normal_cap_root(sharedChild)
        end

        root.children.hookProcess = HOOK_PROCESS_PLAYER
    end
end)

--- Effects anchor
E_model_dash_fx_anchor = smlua_model_util_get_id('dash_fx_anchor_geo')

function fx_anchor_init(o)
    o.oFlags = (OBJ_FLAG_UPDATE_GFX_POS_AND_ANGLE | OBJ_FLAG_SET_FACE_ANGLE_TO_MOVE_ANGLE)
    smlua_anim_util_set_animation(o, "x_dash")
    o.header.gfx.animInfo.animFrame = 6
    o.header.gfx.animInfo.animTimer = 0
    o.header.gfx.animInfo.animAccel = 0
    o.header.gfx.animInfo.animFrameAccelAssist = 0
    o.hookRender = HOOK_RENDER_FX_ANCHOR
    obj_set_model_extended(o, E_model_dash_fx_anchor)
end

---@param o Object
function fx_anchor_loop(o)
    --o.header.gfx.animInfo.curAnim = m.marioObj.header.gfx.animInfo.curAnim
    smlua_anim_util_set_animation(o, "x_dash")
    o.header.gfx.animInfo.animFrame = 6
    o.header.gfx.animInfo.animTimer = 0
    o.header.gfx.animInfo.animAccel = 0
    o.header.gfx.animInfo.animFrameAccelAssist = 0
    o.hookRender = HOOK_RENDER_FX_ANCHOR
    local m = obj_get_mariostate_from_owner(o.oOwner)
    if m.action ~= ACT_DASH and m.action ~= ACT_AIR_DASH then
        obj_mark_for_deletion(o)
    end
end

id_bhvFxAnchor = hook_behavior(nil, OBJ_LIST_UNIMPORTANT, false, fx_anchor_init, fx_anchor_loop)

hook_event(HOOK_ON_GEO_PROCESS_CHILDREN, function(node, matStackIndex)
    if node.hookProcess == HOOK_PROCESS_TRANS_FX_ANCHOR then
        local o = geo_get_current_object()
        local m = obj_get_mariostate_from_owner(o.oOwner)

        if not playerRootMats[m.playerIndex] then
            node.hookProcess = 0
            return
        end
        mtxf_copy(gMatStack[matStackIndex], playerRootMats[m.playerIndex])
        mtxf_copy(gMatStackPrev[matStackIndex], playerRootMats[m.playerIndex])

        node.hookProcess = 0
    end
end)

hook_event(HOOK_ON_GEO_PROCESS, function(node, matStackIndex)
    if node.hookProcess == HOOK_PROCESS_SAVE_RIGHTLEG_BOOST_MAT then
        local partMat = gMatStack[matStackIndex]
        local o = geo_get_current_object()
        local m = obj_get_mariostate_from_owner(o.oOwner)
        local cameraMat = geo_get_current_camera().matrixPtr
        local invertCamMat = invert_camera_matrix(cameraMat)
        local fixedMat = get_world_matrix(partMat, invertCamMat)
        fxAnchorFixedMats[m.playerIndex] = fixedMat
    end

    if node.hookProcess == HOOK_PROCESS_SAVE_BACK_BOOST_MAT then
        local partMat = gMatStack[matStackIndex]
        local o = geo_get_current_object()
        local m = obj_get_mariostate_from_owner(o.oOwner)
        local cameraMat = geo_get_current_camera().matrixPtr
        local invertCamMat = invert_camera_matrix(cameraMat)
        local fixedMat = get_world_matrix(partMat, invertCamMat)
        fxAnchorFixedMats2[m.playerIndex] = fixedMat
    end
end)

hook_event(HOOK_ON_OBJECT_RENDER, function(o)
    if o.hookRender == HOOK_RENDER_FX_ANCHOR then
        o.header.gfx.skipInViewCheck = true

        local rootAnchor = o.header.gfx.sharedChild.children.children
        if rootAnchor then
            rootAnchor.hookProcess = HOOK_PROCESS_TRANS_FX_ANCHOR
        end

        local rightLegAnchor = o.header.gfx.sharedChild.children.children.children.children.prev.prev.children.children.children.children
        if rightLegAnchor then
            rightLegAnchor.hookProcess = HOOK_PROCESS_SAVE_RIGHTLEG_BOOST_MAT
        end

        local backAnchor = o.header.gfx.sharedChild.children.children.children.children.children.children.prev.prev.prev
        if backAnchor then
            backAnchor.hookProcess = HOOK_PROCESS_SAVE_BACK_BOOST_MAT
        end
    end
end)