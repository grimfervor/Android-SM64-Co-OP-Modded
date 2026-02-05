local ime = 0
local inactive_orig = {}
local inactive_orig1 = {}

-- dj's vtx scroll tech
-- i actually changed only one value of vtx.tu and somehow ended up looking ever better for speedlines
function vertex_scroll(tex, dir)
    -- dir = 0 is horiztonal
    -- dir = 1 is vertical

    -- why lag?
    --local inactive_root = vtx_get_from_name('shadowspeedlines2_Sphere_034_mesh_layer_5_vtx_0')
    local inactive_root = vtx_get_from_name(tex)
    local vtx = inactive_root
    
    -- use the timer continuously for smooth motion
    --local global_timer = get_global_timer() * 0.3
    --djui_chat_message_create("uh")
    local i = 0
    while vtx ~= nil do
        if dir == 1 then
            if not inactive_orig[i] then inactive_orig[i] = vtx.tu end
            vtx.tv = inactive_orig[i] + ime * 256
        elseif dir == 0 then
            if not inactive_orig1[i] then inactive_orig1[i] = vtx.tv end
            vtx.tu = inactive_orig1[i] + ime * 256
        end
        
        --djui_chat_message_create("" .. vtx.tv)
        i = i + 1
        vtx = vtx_get_next_vertex(vtx)
    end
    ime = ime + 1
    if ime * 256 > 0x4000 then
        ime = 0
    end
end