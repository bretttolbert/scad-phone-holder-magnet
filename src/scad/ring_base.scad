module ring_magnet_shape() {
    difference() {
        cylinder(h = ring_magnet_thickness, d = ring_magnet_outer_diameter);
        translate([0, 0, -epsilon])
            cylinder(h = ring_magnet_thickness + 2 * epsilon, d = ring_magnet_inner_diameter);
    }
}

module ring_magnet() {
    color("silver") ring_magnet_shape();
}

module base_body(height) {
    difference() {
        union() {
            translate([0, 0, cap_skirt_depth - epsilon])
                cylinder(h = height - 2 * cap_skirt_depth + 2 * epsilon,
                         d = body_diameter);
            translate([0, 0, height])
                screw(thread_spec, head="none", length=cap_skirt_depth,
                      anchor=TOP, thread=true, tolerance=0,
                      bevel1=false, bevel2=false);
            rotate([180, 0, 0])
                screw(thread_spec, head="none", length=cap_skirt_depth,
                      anchor=TOP, thread=true, tolerance=0,
                      bevel1=false, bevel2=false);
        }
        screw_hole(ring_base_handle_thread_spec, head="none", length=ring_base_handle_thread_length,
                   anchor=BOTTOM, thread=true, tolerance=0,
                   hole_oversize=2 * ring_base_handle_thread_fit_clearance,
                   bevel1=false, bevel2=false);
        translate([0, 0, ring_base_handle_thread_length - epsilon])
            cylinder(h = ring_base_handle_socket_tip_clearance + epsilon,
                     d = ring_base_handle_thread_diameter + 2 * ring_base_handle_thread_fit_clearance);
    }
}

module ring_magnet_base() {
    union() {
        difference() {
            base_body(body_height);
            translate([0, 0, base_thickness])
                difference() {
                    cylinder(h = ring_magnet_stack_height + magnet_clearance + epsilon,
                             d = pocket_outer_diameter);
                    translate([0, 0, -epsilon])
                        cylinder(h = ring_magnet_stack_height + magnet_clearance + 3 * epsilon,
                                 d = pocket_inner_diameter);
                }
            ring_disc_insert_stack_positions()
                translate([0, 0, -epsilon])
                    cylinder(h=base_thickness + 2 * epsilon, d=ring_disc_insert_base_hole_diameter);
            translate([0, 0, body_height - ring_base_handle_thread_length])
                cylinder(h = ring_base_handle_thread_length + epsilon,
                         d = top_lid_inner_diameter);
        }
        translate([0, 0, body_height])
            screw(ring_base_handle_thread_spec, head="none",
                length=ring_base_handle_thread_length + center_thread_embed_depth,
                  anchor=TOP, thread=true, tolerance=0,
                  bevel1=false, bevel2=false);
    }
}
