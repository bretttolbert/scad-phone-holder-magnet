module render_assembled(disc_assembly=false) {
    color("DimGray") ring_magnet_base();
    if (show_bottom_lid)
        rotate([0, 0, ring_disc_insert_plug_preview_phase]) rotate([180, 0, 0])
            lid_piece(is_bottom_lid=true);
    color("Gray") textured_handle_piece();
    translate([0, 0, body_height]) rotate([0, 0, 180]) lid_piece();
    for (stack = [0 : ring_magnet_stack_count - 1])
        translate([0, 0, base_thickness + stack * ring_magnet_thickness]) {
            if (disc_assembly) {
                color("SlateGray") ring_disc_insert_piece();
                if (ring_disc_insert_through_holes)
                    color("DarkGray") ring_disc_insert_stack_positions()
                        translate([0, 0, ring_disc_insert_thread_depth])
                            rotate([0, 0, 180]) rotate([180, 0, 0])
                            ring_disc_insert_plug_piece();
                if (show_magnet)
                    color("silver") ring_disc_insert_stack_positions()
                        for (i = [0 : ring_disc_insert_magnets_per_stack - 1])
                            translate([0, 0, ring_disc_insert_pocket_floor + i * ring_disc_insert_magnet_thickness])
                                cylinder(h=ring_disc_insert_magnet_thickness, d=ring_disc_insert_magnet_diameter);
            } else if (show_magnet) ring_magnet();
        }
}

module render_layout() {
    color("DimGray") ring_magnet_base();
    color("SlateGray")
        translate([0, (body_diameter + ring_magnet_outer_diameter) / 2 + 12, 0]) ring_disc_insert_piece();
    if (ring_disc_insert_through_holes)
        color("DarkGray")
            translate([-(ring_magnet_outer_diameter + ring_disc_insert_plug_thread_diameter) / 2 - 12,
                       (body_diameter + ring_magnet_outer_diameter) / 2 + 12, 0])
                ring_disc_insert_plug_piece();
    color("Gray")
        translate([-(body_diameter + textured_handle_diameter) / 2 - 12, 0, 0])
            textured_handle_for_print();
    color("Silver")
        translate([-(body_diameter + textured_handle_diameter) / 2 - 12
                   - (textured_handle_diameter + handle_adapter_diameter) / 2 - 12, 0, 0])
            handle_adapter_for_print();
    color("LightSteelBlue")
        translate([-(body_diameter + textured_handle_diameter) / 2 - 12
                   - (textured_handle_diameter + handle_adapter_diameter) / 2 - 12,
                   -handle_adapter_diameter - 12, 0])
            handle_adapter_for_print(plastic=true);
    color("Gold")
        translate([-(body_diameter + textured_handle_diameter) / 2 - 12,
                   -(textured_handle_diameter + thread_boss_thread_diameter) / 2 - 12, 0])
            thread_boss_thread_for_print();
    translate([(body_diameter + cap_outer_diameter) / 2 + 12, 0, 0])
        lid_for_print();
    translate([(body_diameter + cap_outer_diameter) / 2 + 12,
               -cap_outer_diameter - 12, 0])
        lid_for_print(is_bottom_lid=true);
}

module render_part(selected_part) {
    if (selected_part == "assembled" || selected_part == "assembled_disc")
        render_assembled(disc_assembly=selected_part == "assembled_disc");
    else if (selected_part == "layout")
        render_layout();
    else if (selected_part == "top_lid")
        lid_for_print();
    else if (selected_part == "bottom_lid")
        lid_for_print(is_bottom_lid=true);
    else if (selected_part == "ring_base" || selected_part == "bottom")
        ring_magnet_base();
    else if (selected_part == "ring_disc_insert" || selected_part == "disc_base")
        ring_disc_insert_piece();
    else if (selected_part == "disc_plug")
        ring_disc_insert_plug_piece();
    else if (selected_part == "textured_handle")
        textured_handle_for_print();
    else if (selected_part == "handle_adapter_metal" || selected_part == "handle_adapter_plastic")
        handle_adapter_for_print(plastic=selected_part == "handle_adapter_plastic");
    else if (selected_part == "thread_boss_thread")
        thread_boss_thread_for_print();
}

for (i = [0 : len(parts) - 1]) {
    selected_part = parts[i];
    if (selected_part == "layout" || selected_part == "assembled" || selected_part == "assembled_disc")
        render_part(selected_part);
    else
        translate([i * part_spacing, 0, 0])
            render_part(selected_part);
}
