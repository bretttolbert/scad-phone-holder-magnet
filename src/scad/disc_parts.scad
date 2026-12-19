module ring_disc_insert_stack_positions() {
    for (i = [0 : ring_disc_insert_stack_count - 1])
        rotate([0, 0, i * 360 / ring_disc_insert_stack_count])
            translate([ring_disc_insert_ring_radius, 0, 0]) children();
}

module ring_disc_insert_piece() {
    difference() {
        ring_magnet_shape();
        ring_disc_insert_stack_positions() {
            if (ring_disc_insert_through_holes) {
                screw_hole(ring_disc_insert_plug_thread_spec, head="none", length=ring_disc_insert_thread_depth,
                           anchor=BOTTOM, thread=true, tolerance=0,
                           hole_oversize=2 * ring_disc_insert_plug_fit_clearance,
                           bevel1=false, bevel2=false);
                translate([0, 0, ring_disc_insert_thread_depth])
                    cylinder(h=ring_disc_insert_stack_height + epsilon, d=ring_disc_insert_pocket_diameter);
            } else {
                translate([0, 0, ring_disc_insert_pocket_floor])
                    cylinder(h=ring_disc_insert_stack_height + magnet_clearance + epsilon,
                             d=ring_disc_insert_pocket_diameter);
            }
        }
    }
}

module ring_disc_insert_plug_piece() {
    assert(ring_disc_insert_plug_thread_pitch > 0 && ring_disc_insert_thread_depth >= 2 * ring_disc_insert_plug_thread_pitch
        && ring_disc_insert_plug_height > ring_disc_insert_plug_drive_depth,
        "Disc stacks must leave enough insert depth for the plug threads and hex recess.");
    difference() {
        screw(ring_disc_insert_plug_thread_spec, head="none", length=ring_disc_insert_plug_height,
              anchor=BOTTOM, thread=true, tolerance=0, bevel1=true, bevel2=false);
        translate([0, 0, ring_disc_insert_plug_height - ring_disc_insert_plug_drive_depth])
            hex_drive_mask(size=ring_disc_insert_plug_hex_key_size, $slop=ring_disc_insert_plug_hex_size_epsilon / 2,
                           length=ring_disc_insert_plug_drive_depth + epsilon, anchor=BOTTOM);
    }
}
