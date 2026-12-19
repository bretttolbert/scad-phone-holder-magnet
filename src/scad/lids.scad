module lid_piece(is_bottom_lid=false) {
    color(is_bottom_lid ? "pink" : "skyblue")
    difference() {
        union() {
            difference() {
                cylinder(h = cap_thickness, d = cap_outer_diameter);
                if (is_bottom_lid)
                    translate([0, 0, -epsilon])
                        cylinder(h = cap_thickness + 2 * epsilon,
                                 d = bottom_lid_inner_diameter);
            }
            translate([0, 0, -cap_skirt_depth])
                difference() {
                    cylinder(h = cap_skirt_depth + epsilon, d = cap_outer_diameter);
                    translate([0, 0, cap_skirt_depth])
                        screw_hole(thread_spec, head="none", length=cap_skirt_depth,
                                   anchor=TOP, thread=true, tolerance=0,
                                   hole_oversize=2 * cap_fit_clearance,
                                   bevel1=false, bevel2=false);
                    cylinder(h = cap_skirt_depth + epsilon,
                             d = is_bottom_lid ? bottom_lid_inner_diameter : top_lid_inner_diameter);
                }
            if (!is_bottom_lid)
                translate([0, 0, -ring_base_handle_thread_length])
                    cylinder(h = ring_base_handle_thread_length + epsilon,
                             d = top_lid_connector_outer_diameter);
        }
        if (!is_bottom_lid)
            screw_hole(ring_base_handle_thread_spec, head="none", length=ring_base_handle_thread_length,
                       anchor=TOP, thread=true, tolerance=0,
                       hole_oversize=2 * ring_base_handle_thread_fit_clearance,
                       bevel1=false, bevel2=false);
    }
}

module lid_for_print(is_bottom_lid=false) {
    translate([0, 0, cap_thickness])
        rotate([180, 0, 0]) lid_piece(is_bottom_lid=is_bottom_lid);
}
