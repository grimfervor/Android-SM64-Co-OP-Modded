function render_object_with_fixed_z_offset_from_camera(o, zoffset)
    local pos = { 
        x = o.header.gfx.pos.x, 
        y = o.header.gfx.pos.y, 
        z = o.header.gfx.pos.z
    }
    local cam = geo_get_current_camera()
    local camyaw = calculate_yaw(pos, cam.pos)
    local campitch = calculate_pitch(pos, cam.pos)

    local d = calc_abs_dist(pos, cam.pos)
    
    o.header.gfx.pos.x = cam.pos.x + sins(camyaw) * -zoffset * coss(campitch)
    o.header.gfx.pos.y = cam.pos.y + sins(campitch) * -zoffset
    o.header.gfx.pos.z = cam.pos.z + coss(camyaw) * -zoffset * coss(campitch)
end

function render_object_with_z_depth_from_object_position(o, zdepth)
    local pos = { 
        x = o.header.gfx.pos.x, 
        y = o.header.gfx.pos.y, 
        z = o.header.gfx.pos.z
    }
    local cam = geo_get_current_camera()
    local camyaw = calculate_yaw(pos, cam.pos)
    local campitch = calculate_pitch(pos, cam.pos)

    local d = calc_abs_dist(pos, cam.pos)

    --djui_chat_message_create("" .. sins(camyaw) * (d - zdepth) * coss(campitch))
    
    o.header.gfx.pos.x = cam.pos.x - sins(camyaw) * (d - zdepth) * coss(campitch)
    o.header.gfx.pos.y = cam.pos.y - sins(campitch) * (d - zdepth)
    o.header.gfx.pos.z = cam.pos.z - coss(camyaw) * (d - zdepth) * coss(campitch)

    o.header.gfx.scale.x = ((d + zdepth) / d)
    o.header.gfx.scale.y = ((d + zdepth) / d)
    o.header.gfx.scale.z = ((d + zdepth) / d)
end