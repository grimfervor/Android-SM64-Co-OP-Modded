local smlua_anim_util_get_current_animation_name, gPlayerSyncTable, gMarioStates, network_local_index_from_global, obj_has_behavior_id, cast_graph_node, math_abs, calc_abs_dist
                                                                                                                                                                                 = smlua_anim_util_get_current_animation_name,
    gPlayerSyncTable, gMarioStates, network_local_index_from_global, obj_has_behavior_id, cast_graph_node, math.abs,
    calc_abs_dist

local indexToScarf                                                                                                                                                               = {
    [0] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.children.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.children.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.children.children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.children.children.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.children.children.children.prev.children.prev.children.prev
                .children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.children.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.children.prev.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.children.prev.children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.children.prev.children.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.children.prev.children.children.prev.children.prev.children.prev
                .children.prev,
        }
    end,
    [15] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.children.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.children.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.children.children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.children.children.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.children.children.children.prev.children.prev.children.prev
                .children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.children.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.children.prev.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.children.prev.children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.children.prev.children.children.prev.children.prev.children
                .prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.children.prev.children.children.prev.children.prev.children
                .prev.children.prev,
        }
    end,
    [14] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.children.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.children.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.children.children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.children.children.children.prev.children.prev.children
                .prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.children.children.children.prev.children.prev.children
                .prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.children.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.children.prev.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.children.prev.children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.children.prev.children.children.prev.children.prev
                .children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.children.prev.children.children.prev.children.prev
                .children.prev.children.prev,
        }
    end,
    [13] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.children.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.children.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.children.children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.children.children.children.prev.children.prev
                .children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.children.children.children.prev.children.prev
                .children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.children.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.children.prev.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.children.prev.children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.children.prev.children.children.prev.children.prev
                .children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.children.prev.children.children.prev.children.prev
                .children.prev.children.prev,
        }
    end,
    [12] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.children.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.children.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.children.children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.children.children.children.prev.children.prev
                .children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.children.children.children.prev.children.prev
                .children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.children.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.children.prev.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.children.prev.children.children.prev.children
                .prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.children.prev.children.children.prev.children
                .prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.children.prev.children.children.prev.children
                .prev.children.prev.children.prev,
        }
    end,
    [11] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.children.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.children.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.children.children.children.prev.children
                .prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.children.children.children.prev.children
                .prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.children.children.children.prev.children
                .prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.children.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.children.prev.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.children.prev.children.children.prev
                .children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.children.prev.children.children.prev
                .children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.children.prev.children.children.prev
                .children.prev.children.prev.children.prev,
        }
    end,
    [10] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.children.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.children.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.children.children.children.prev
                .children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.children.children.children.prev
                .children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.children.children.children.prev
                .children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.children.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.children.prev.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.children.prev.children.children.prev
                .children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.children.prev.children.children.prev
                .children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.children.prev.children.children.prev
                .children.prev.children.prev.children.prev,
        }
    end,
    [9] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.children.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.children.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.children.children.children.prev
                .children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.children.children.children.prev
                .children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.children.children.children.prev
                .children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.children.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.children.prev.children.children
                .prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.children.prev.children.children
                .prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.children.prev.children.children
                .prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.children.prev.children.children
                .prev.children.prev.children.prev.children.prev,
        }
    end,
    [8] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.children.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.children.children.children
                .prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.children.children.children
                .prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.children.children.children
                .prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.children.children.children
                .prev.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.children.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.children.prev.children
                .children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.children.prev.children
                .children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.children.prev.children
                .children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.children.prev.children
                .children.prev.children.prev.children.prev.children.prev,
        }
    end,
    [7] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.children.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.children.children
                .children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.children.children
                .children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.children.children
                .children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.children.children
                .children.prev.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.children.prev
                .children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.children.prev
                .children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.children.prev
                .children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.children.prev
                .children.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.children.prev
                .children.children.prev.children.prev.children.prev.children.prev,
        }
    end,
    [6] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children
                .children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children
                .children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children
                .children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children
                .children.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children
                .children.children.prev.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children.prev
                .children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children.prev
                .children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children.prev
                .children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children.prev
                .children.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children.prev
                .children.children.prev.children.prev.children.prev.children.prev,
        }
    end,
    [5] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children
                .children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children
                .children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children
                .children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children
                .children.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children
                .children.children.prev.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children
                .prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children
                .prev.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children
                .prev.children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children
                .prev.children.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children
                .prev.children.children.prev.children.prev.children.prev.children.prev,
        }
    end,
    [4] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.children.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.children.children.prev.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.prev.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.prev.children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.prev.children.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.prev.children.children.prev.children.prev.children.prev.children.prev,
        }
    end,
    [3] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.children.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.children.children.prev.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.prev.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.prev.children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.prev.children.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.prev.children.children.prev.children.prev.children.prev.children.prev,
        }
    end,
    [2] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.children.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.children.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.children.children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.children.children.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.children.children.children.prev.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.children.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.children.prev.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.children.prev.children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.children.prev.children.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.children.prev.children.children.prev.children.prev.children.prev.children.prev,
        }
    end,
    [1] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.prev.children.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.prev.children.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.prev.children.children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.prev.children.children.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.prev.children.children.children.prev.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.prev.children.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.prev.children.prev.children.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.prev.children.prev.children.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.prev.children.prev.children.children.prev.children.prev.children.prev,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.prev.children.prev.children.children.prev.children.prev.children.prev.children.prev,
        }
    end,
}

local indexToScarfScale                                                                                                                                                          = {
    [0] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.children.prev,
        }
    end,
    [15] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.children.prev,
        }
    end,
    [14] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.children.prev,
        }
    end,
    [13] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.children.prev,
        }
    end,
    [12] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.children.prev,
        }
    end,
    [11] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.children.prev,
        }
    end,
    [10] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.children.prev,
        }
    end,
    [9] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.children.prev,
        }
    end,
    [8] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.children.prev,
        }
    end,
    [7] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.children.prev,
        }
    end,
    [6] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children.prev,
        }
    end,
    [5] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.children
                .prev,
        }
    end,
    [4] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.prev,
        }
    end,
    [3] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .children.prev,
        }
    end,
    [2] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.children.prev,
        }
    end,
    [1] = function(root)
        return {
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.prev.children,
            root.children.children.children.prev.prev
                .prev.children.children.prev.children.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev.prev
                .prev.prev.children.prev,
        }
    end,
}

local NOSCARF_ACTIONS                                                                                                                                                            = {
    [ACT_IDLE] = true,
    [ACT_PANTING] = true,
    [ACT_PUNCHING] = true,
    [ACT_MOVE_PUNCHING] = true,
    [ACT_STANDING_AGAINST_WALL] = true,
    [ACT_CROUCHING] = true,
    [ACT_CROUCH_SLIDE] = true,
    [ACT_START_CROUCHING] = true,
    [ACT_STOP_CROUCHING] = true,
}

function calculate_scarf_rotation_prev(m)
    local mmx = gMmxStates[m.playerIndex]
    local curPos = { x = m.pos.x, y = 0, z = m.pos.z }
    local prevPos = { x = m.pos.x - mmx.dPrevPos.x, y = 0, z = m.pos.z - mmx.dPrevPos.z }
    local mVelSign = 1
    if m.forwardVel < 0 then
        mVelSign = -1
    end
    local diffdist = calc_abs_dist(curPos, prevPos)


    -- read previous scarf rotations, calculate new rotations intensities based on that and udpate the value

    -- zRotation
    local zRotation = mmx.x_scarf_prev.zRotation
    local rootRot = 120
    if (zRotation > (rootRot - diffdist * 1.25 * mVelSign)) then
        rootRot = zRotation - 8
    elseif (zRotation < rootRot - diffdist * 1.25 * mVelSign) then
        rootRot = zRotation + 8
    end
    mmx.x_scarf_prev.zRotation = rootRot

    -- rotation before landing
    if (m.action & ACT_FLAG_AIR) == 0 then
        if mmx.x_scarf_prev.rotBeforeLand > 0 then
            mmx.x_scarf_prev.rotBeforeLand = mmx.x_scarf_prev.rotBeforeLand - 400
        else
            mmx.x_scarf_prev.rotBeforeLand = 0
        end
    else
        mmx.x_scarf_prev.rotBeforeLand = rootRot * (-mmx.dPrevPos.y * 1.1)
    end

    -- xRotation
    local xRotation = mmx.x_scarf_prev.xRotation
    local angleDiff = mmx.dPrevFaceAngleYaw
    if math_abs(angleDiff) <= math_abs(xRotation) then
        if math_abs(xRotation) <= 900 then
            xRotation = 0
        else
            if xRotation > 0 then
                xRotation = xRotation - 800
            else
                xRotation = xRotation + 800
            end
        end
    elseif math_abs(angleDiff) > math_abs(xRotation) then
        xRotation = xRotation + angleDiff / 3
        if xRotation > 32768 then
            xRotation = 32768
        elseif xRotation < -32768 then
            xRotation = -32768
        end
    end
    mmx.x_scarf_prev.xRotation = xRotation

    -- wave rotation
    if (diffdist < 100) then
        local waveRot = mmx.x_scarf_prev.waveRot + diffdist * 200 * mmx.x_scarf_prev.waveRotDirection
        local waveRotDirection = mmx.x_scarf_prev.waveRotDirection
        mmx.x_scarf_prev.waveRot = waveRot
        if waveRot > 16000 and waveRotDirection == 1 then
            mmx.x_scarf_prev.waveRotDirection = -1
        elseif waveRot < -16000 and waveRotDirection == -1 then
            mmx.x_scarf_prev.waveRotDirection = 1
        end
    end
end

hook_event(HOOK_ON_OBJECT_RENDER, function(o)
    if o ~= nil and obj_has_behavior_id(o, id_bhvMario) ~= 0 then
        local i = network_local_index_from_global(o.globalPlayerIndex)
        local s = gPlayerSyncTable[i]
        local mmx = gMmxStates[i]
        local m = gMarioStates[i]
        if m.playerIndex == 0 then
            s.x_cm_in_mirror_room = m.marioBodyState.mirrorMario
        end
        if s.character == 'x' and s.x_cm == 1 and obj_get_model_id_extended(o) == E_model_mmx_x_cm then
            local obj = o.header.gfx
            local sharedChild = obj.sharedChild
            local root = sharedChild
            if not sharedChild.children.children.children.prev.prev.children or 
            not sharedChild.children.children.children.prev.prev.children.children.children.prev.prev.children.children.children.prev.prev.prev.children.children.prev.children.children then
                return
            end
            local checkBone = sharedChild.children.children.children.prev.prev.children.children.children.prev.prev.children.children.children.prev.prev.prev.children.children.prev.children.children.children
            if (checkBone and checkBone.type == 21) then
                local firstBoneRot = { x = 0, z = 0 }
                local secondBoneRot = { x = 0, z = 0 }
                local thirdBoneRot = { x = 0, z = 0 }
                local fourthBoneRot = { x = 0, z = 0 }
                local fifthBoneRot = { x = 0, z = 0 }


                local tiltAngle = obj.angle.x

                local curPos = { x = m.pos.x, y = 0, z = m.pos.z }
                local prevPos = { x = m.pos.x - mmx.dPrevPos.x, y = 0, z = m.pos.z - mmx.dPrevPos.z }
                local diffdist = calc_abs_dist(curPos, prevPos)
                local airRotation = -mmx.dPrevPos.y


                -- read previous scarf rotations, calculate new rotations intensities based on that and udpate the value
                local zRotation = mmx.x_scarf_prev.zRotation
                local rootRot = 120
                if (zRotation > (rootRot - diffdist * 1.5)) then
                    rootRot = zRotation - 0.5
                elseif (zRotation < rootRot - diffdist * 1.5) then
                    rootRot = zRotation + 0.5
                end

                -- This one is only applied if grounded
                local gravityRotation = 0
                local rotBeforeLand = 0
                if (m.action & ACT_FLAG_AIR) == 0 then
                    if (diffdist < 40) then
                        gravityRotation = -1100 * (40 - diffdist) / 10
                    end
                    rotBeforeLand = mmx.x_scarf_prev.rotBeforeLand
                end
                local prevZRotForSecondBone = mmx.x_scarf_prev.zRotation
                if prevZRotForSecondBone > 55 then
                    prevZRotForSecondBone = 55
                end
                local ascensionMultiplier = 1
                if airRotation < 0 then
                    ascensionMultiplier = 1 - (airRotation / 60)
                end
                firstBoneRot.z = airRotation * mmx.x_scarf_prev.zRotation * ascensionMultiplier - tiltAngle +
                    gravityRotation + rotBeforeLand
                secondBoneRot.z = airRotation * prevZRotForSecondBone * (52 / 55) * ascensionMultiplier +
                    gravityRotation * 0.8 + rotBeforeLand * 0.625
                thirdBoneRot.z = airRotation * 29 * ascensionMultiplier + gravityRotation * 0.6 + rotBeforeLand * 0.375
                fourthBoneRot.z = airRotation * 17 * ascensionMultiplier + gravityRotation * 0.4 + rotBeforeLand * 0.21
                fifthBoneRot.z = airRotation * 10 * ascensionMultiplier + gravityRotation * 0.2 + rotBeforeLand * 0.05

                firstBoneRot.x = -mmx.x_scarf_prev.xRotation * 1.1
                secondBoneRot.x = -mmx.x_scarf_prev.xRotation / 1.1
                thirdBoneRot.x = -mmx.x_scarf_prev.xRotation / 1.8
                fourthBoneRot.x = -mmx.x_scarf_prev.xRotation / 2.7
                fifthBoneRot.x = -mmx.x_scarf_prev.xRotation / 3.6
                local curAnim = smlua_anim_util_get_current_animation_name(m.marioObj)
                if curAnim == 'x_running' or curAnim == 'x_running_shoot' then
                    --2500.0, 3380.0, 3960.0, 4320.0, 4800.0, 5280.0, 5880.0,
                    --    5880.0, 6000.0, 6240.0, 6480.0, 7080.0, 7680.0, 8680.0,
                    --    8920.0, 8920.0, 8780.0, 8780.0, 8540.0, 8280.0, 7200.0,
                    --    6600.0, 5880.0, 5160.0, 3720.0, 3240.0, 1800.0, 1200.0,
                    --    600.0, 0.0, -720.0, -1440.0, -1920.0, -2400.0, -3000.0,
                    --    -3600.0, -4200.0, -4800.0, -5400.0, -6000.0, -7200.0,
                    --    -7440.0, -7560.0, -7680.0, -7680.0, -7680.0, -7680.0,
                    --    -7680.0, -7680.0, -7680.0, -7680.0, -7680.0, -7560.0,
                    --    -7560.0, -7440.0, -7080.0, -6000.0, -5400.0, -4800.0,
                    --    -4200.0, -3000.0, -2000.0, -1000.0, -340.0, 0,
                    --    580.0, 1200.0, 1520.0, 2160.0, 2500
                    local animFrame = o.header.gfx.animInfo.animFrame
                    local frameTable = {
                        4966, 3655, 2345, 1034, -276, -1587, -2897, -4121, -4561, -5002,
                        -5442, -5883, -6323, -6764, -7185, -7530, -7876, -8221, -8566, -8912,
                        -9257, -9417, -9142, -8868, -8594, -8320, -8046, -7771, -7450, -7057,
                        -6664, -6271, -5878, -5485, -5092, -4241, -2932, -1623, -314, 995,
                        2304, 3613, 4396, 4828, 5260, 5691, 6123, 6555, 6987, 7358,
                        7703, 8048, 8394, 8739, 9084, 9430, 9273, 8990, 8707, 8425,
                        8142, 7859, 7577, 7222, 6860, 6498, 6136, 5774, 5412, 5049,
                    }
                    local waveRot = mmx.x_scarf_prev.waveRot
                    firstBoneRot.z = firstBoneRot.z - 3500 + waveRot / 12
                    secondBoneRot.z = secondBoneRot.z - waveRot / 12
                    thirdBoneRot.z = thirdBoneRot.z - waveRot / 12
                    fourthBoneRot.z = fourthBoneRot.z + waveRot / 12
                    fifthBoneRot.z = fifthBoneRot.z + waveRot / 12
                    if animFrame > 0 then
                        firstBoneRot.x = firstBoneRot.x + frameTable[animFrame] / 2.3
                        thirdBoneRot.x = thirdBoneRot.x + frameTable[animFrame] / 1.9
                        fourthBoneRot.x = fourthBoneRot.x + frameTable[animFrame] / 2.5
                    end
                elseif m.action == ACT_DASH or m.action == ACT_AIR_DASH then
                    local waveRot = mmx.x_scarf_prev.waveRot
                    firstBoneRot.z = firstBoneRot.z - 10000 + waveRot / 5
                    secondBoneRot.z = secondBoneRot.z - waveRot / 5
                    thirdBoneRot.z = thirdBoneRot.z - waveRot / 5
                    fourthBoneRot.z = fourthBoneRot.z + waveRot / 5
                    fifthBoneRot.z = fifthBoneRot.z + waveRot / 5
                    firstBoneRot.x = firstBoneRot.x + 5000
                end

                local graphTable = {}
                local scaleGraphTable = {}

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

                graphTable = indexToScarf[o.oAnimState](root)
                scaleGraphTable = indexToScarfScale[o.oAnimState](root)

                if (NOSCARF_ACTIONS[m.action]) then
                    if mmx.x_scarf_prev.scale > 0 then
                        mmx.x_scarf_prev.scale = mmx.x_scarf_prev.scale - 0.15
                    else
                        mmx.x_scarf_prev.scale = 0
                    end
                else
                    if mmx.x_scarf_prev.scale < 1.07 then
                        mmx.x_scarf_prev.scale = mmx.x_scarf_prev.scale + 0.25
                    else
                        mmx.x_scarf_prev.scale = 1.07
                    end
                end

                cast_graph_node(scaleGraphTable[1]).scale = mmx.x_scarf_prev.scale
                cast_graph_node(scaleGraphTable[2]).scale = mmx.x_scarf_prev.scale

                for j = 1, 10, 5 do
                    cast_graph_node(graphTable[j]).rotation.x = firstBoneRot.x
                    cast_graph_node(graphTable[j + 1]).rotation.x = secondBoneRot.x
                    cast_graph_node(graphTable[j + 2]).rotation.x = thirdBoneRot.x
                    cast_graph_node(graphTable[j + 3]).rotation.x = fourthBoneRot.x
                    cast_graph_node(graphTable[j + 4]).rotation.x = fifthBoneRot.x

                    cast_graph_node(graphTable[j]).rotation.z = firstBoneRot.z
                    cast_graph_node(graphTable[j + 1]).rotation.z = secondBoneRot.z
                    cast_graph_node(graphTable[j + 2]).rotation.z = thirdBoneRot.z
                    cast_graph_node(graphTable[j + 3]).rotation.z = fourthBoneRot.z
                    cast_graph_node(graphTable[j + 4]).rotation.z = fifthBoneRot.z
                end
            end
        end
    end
end)
