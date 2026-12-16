module textured_handle_piece(round_tip=textured_handle_round_tip, knurled=textured_handle_knurled,
                    length=textured_handle_length, diameter=textured_handle_diameter,
                    add_insert_socket=true) {
    tip_offset = round_tip ? diameter / 2 : 0;
    difference() {
        union() {
            translate([0, 0, -length + tip_offset]) {
                cyl(h = length - tip_offset + epsilon,
                    d = diameter, anchor=BOTTOM,
                    texture=knurled ? "diamonds" : undef,
                    tex_size=[textured_handle_knurl_size, textured_handle_knurl_size],
                    tex_depth=textured_handle_knurl_depth, tex_inset=true, tex_taper=0.03,
                    chamfer2=textured_handle_bottom_bevel);
                if (round_tip)
                    sphere(d = diameter);
            }
        }
        if (add_insert_socket) {
            translate([0, 0, -length - epsilon]) {
                screw_hole(thread_boss_thread_spec, head="none",
                           length=thread_boss_thread_interior_thread_depth + epsilon,
                           anchor=BOTTOM, thread=true, tolerance="2B",
                           $slop=thread_boss_thread_slop,
                           bevel1=false, bevel2=true);
                translate([0, 0, thread_boss_thread_interior_thread_depth])
                    cylinder(h=textured_handle_thread_bore_depth
                                - thread_boss_thread_interior_thread_depth
                                + epsilon,
                             d=textured_handle_thread_bore_diameter,
                             anchor=BOTTOM);
            }
        }
    }
}

module thread_boss_thread_piece() {
    union() {
        cyl(h=thread_boss_thread_height,
            d=thread_boss_thread_diameter,
            anchor=BOTTOM,
            chamfer1=thread_boss_thread_handle_bevel,
            chamfer2=thread_boss_thread_adapter_bevel);
        translate([0, 0, thread_boss_thread_height - 1])
            screw(thread_boss_thread_spec, head="none",
                  length=thread_boss_thread_adapter_thread_length + 1, anchor=BOTTOM,
                  thread=true, tolerance="2A", $slop=thread_boss_thread_slop,
                  bevel1=false, bevel2=true);
        translate([0, 0, 1])
            rotate([180, 0, 0])
                screw(thread_boss_thread_spec, head="none",
                      length=thread_boss_thread_interior_thread_depth + 1, anchor=BOTTOM,
                      thread=true, tolerance="2A", $slop=thread_boss_thread_slop,
                      bevel1=false, bevel2=true);
    }
}

module handle_adapter_piece() {
    union() {
        difference() {
            textured_handle_piece(round_tip=false, knurled=false, length=handle_adapter_length,
                         diameter=handle_adapter_diameter, add_insert_socket=false);
            translate([0, 0, -handle_adapter_length - epsilon])
                screw_hole(handle_adapter_thread_spec, head="none",
                           length=handle_adapter_thread_depth + epsilon, anchor=BOTTOM,
                           thread=true, tolerance="2B", $slop=handle_adapter_thread_slop,
                           bevel1=false, bevel2=false);
        }
        translate([0, 0, -handle_adapter_length - handle_adapter_shroud_height])
            difference() {
                cylinder(h=handle_adapter_shroud_height + epsilon,
                         d=handle_adapter_diameter);
                translate([0, 0, -epsilon])
                    cylinder(h=handle_adapter_shroud_height + 3 * epsilon,
                             d=handle_adapter_shroud_inner_diameter);
            }
    }
}

module textured_handle_for_print() {
    rotate([180, 0, 0]) textured_handle_piece();
}

module handle_adapter_for_print() {
    rotate([180, 0, 0]) handle_adapter_piece();
}

module thread_boss_thread_for_print() {
    translate([0, 0, thread_boss_thread_interior_thread_depth])
        thread_boss_thread_piece();
}
