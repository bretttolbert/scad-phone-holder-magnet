module textured_handle_piece(round_tip=textured_handle_round_tip, knurled=textured_handle_knurled,
                    length=textured_handle_length, diameter=textured_handle_diameter,
                    add_insert_socket=true, bottom_bevel=textured_handle_bottom_bevel,
                    top_bevel=textured_handle_top_bevel) {
    tip_offset = round_tip ? diameter / 2 : 0;
    smooth_bevel = knurled && bottom_bevel > 0;
    smooth_top_bevel = knurled && top_bevel > 0;
    difference() {
        union() {
            translate([0, 0, -length + tip_offset]) {
                translate([0, 0, smooth_top_bevel ? top_bevel : 0])
                    cyl(h = length - tip_offset - (smooth_bevel ? bottom_bevel : 0)
                                - (smooth_top_bevel ? top_bevel : 0) + epsilon,
                        d = diameter, anchor=BOTTOM,
                        texture=knurled ? "diamonds" : undef,
                        tex_size=[textured_handle_knurl_size, textured_handle_knurl_size],
                        tex_depth=textured_handle_knurl_depth, tex_inset=true, tex_taper=0.03,
                        chamfer1=!smooth_top_bevel && top_bevel > 0 ? top_bevel : undef,
                        chamfer2=smooth_bevel ? 0 : bottom_bevel);
                if (smooth_top_bevel)
                    cylinder(h=top_bevel + epsilon,
                             d1=diameter - 2 * top_bevel, d2=diameter);
                if (smooth_bevel)
                    translate([0, 0, length - tip_offset - bottom_bevel])
                        cylinder(h=bottom_bevel + epsilon,
                                 d1=diameter, d2=diameter - 2 * bottom_bevel);
                if (round_tip)
                    sphere(d = diameter);
            }
        }
        if (add_insert_socket) {
            translate([0, 0, -length - epsilon]) {
                cylinder(h=thread_boss_pocket_depth + epsilon, d=thread_boss_pocket_diameter);
                translate([0, 0, thread_boss_pocket_depth])
                    screw_hole(ring_base_handle_thread_spec, head="none",
                               length=ring_base_handle_thread_length + epsilon,
                               anchor=BOTTOM, thread=true, tolerance=0,
                               hole_oversize=2 * ring_base_handle_thread_fit_clearance,
                               bevel1=false, bevel2=true);
                translate([0, 0, thread_boss_pocket_depth + ring_base_handle_thread_length])
                    cylinder(h=textured_handle_thread_bore_depth
                                - thread_boss_pocket_depth - ring_base_handle_thread_length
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
                thread=true, tolerance=0,
                  bevel1=false, bevel2=true);
        translate([0, 0, 1])
            rotate([180, 0, 0])
                screw(thread_boss_thread_spec, head="none",
                      length=thread_boss_thread_interior_thread_depth + 1, anchor=BOTTOM,
                        thread=true, tolerance=0,
                      bevel1=false, bevel2=true);
    }
}

module handle_adapter_piece(plastic=false) {
    difference() {
        union() {
            translate([0, 0, -epsilon])
                screw(ring_base_handle_thread_spec, head="none",
                      length=ring_base_handle_thread_length + epsilon, anchor=BOTTOM,
                      thread=true, tolerance=0, bevel1=false, bevel2=false);
            difference() {
                textured_handle_piece(round_tip=false, knurled=false, length=handle_adapter_length,
                             diameter=handle_adapter_diameter, add_insert_socket=false,
                             bottom_bevel=handle_adapter_bottom_bevel, top_bevel=0);
                if (!plastic)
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
                    if (!plastic)
                        translate([0, 0, -epsilon])
                            cylinder(h=handle_adapter_shroud_height + 3 * epsilon,
                                     d=handle_adapter_shroud_inner_diameter);
                }
        }
        if (plastic)
            translate([0, 0, -handle_adapter_length - handle_adapter_shroud_height - epsilon]) {
                cylinder(h=thread_boss_pocket_depth + epsilon, d=thread_boss_pocket_diameter);
                translate([0, 0, thread_boss_pocket_depth])
                    screw_hole(ring_base_handle_thread_spec, head="none",
                               length=ring_base_handle_thread_length + ring_base_handle_socket_tip_clearance + epsilon,
                               anchor=BOTTOM, thread=true, tolerance=0,
                               hole_oversize=2 * ring_base_handle_thread_fit_clearance,
                               bevel1=false, bevel2=false);
                translate([0, 0, thread_boss_pocket_depth + ring_base_handle_thread_length
                                    + ring_base_handle_socket_tip_clearance])
                    cylinder(h=handle_adapter_thread_depth + handle_adapter_shroud_height
                               - thread_boss_pocket_depth - ring_base_handle_thread_length
                               - ring_base_handle_socket_tip_clearance + epsilon,
                             d=ring_base_handle_thread_diameter + 2 * ring_base_handle_thread_fit_clearance);
            }
    }
}

module textured_handle_for_print() {
    rotate([180, 0, 0]) textured_handle_piece();
}

module handle_adapter_for_print(plastic=false) {
    translate([0, 0, ring_base_handle_thread_length])
        rotate([180, 0, 0]) handle_adapter_piece(plastic=plastic);
}

module thread_boss_thread_for_print() {
    translate([0, 0, thread_boss_thread_interior_thread_depth])
        thread_boss_thread_piece();
}
