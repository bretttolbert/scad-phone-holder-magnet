include <BOSL2/std.scad>
include <BOSL2/screws.scad>
include <BOSL2/screw_drive.scad>

// Display and rendering for all parts.
$fn = 100;
parts = ["thread_boss_thread", "textured_handle", "handle_adapter_metal", "handle_adapter_plastic"]; // Any list of: layout, assembled, assembled_disc, top_lid, bottom_lid, ring_base, ring_disc_insert, textured_handle, thread_boss_thread, handle_adapter_metal, or handle_adapter_plastic.
show_magnet = false;
show_bottom_lid = false; // Show the bottom lid alongside the handle in assembled views.
epsilon = 0.01;
part_spacing = 120;

// Ring magnets and shared base dimensions.
ring_magnet_outer_diameter = 64.8649;
ring_magnet_inner_diameter = 35.1351;
ring_magnet_thickness = 18;
ring_magnet_stack_count = 1; // How many ring-magnets are stacked together.
magnet_clearance = 0.25; // Shared by ring-magnet and disc-magnet pockets.
base_thickness = 2.4;
wall_thickness = 2.5;

// Ring disc insert and matching holes in the ring-magnet base.
ring_disc_insert_magnet_diameter = 10;
ring_disc_insert_magnet_thickness = 3;
ring_disc_insert_magnets_per_stack = 4;
ring_disc_insert_stack_count = 12;
ring_disc_insert_through_holes = true; // False retains a floor below each magnet stack.
ring_disc_insert_plug_thread_diameter = 12;
ring_disc_insert_plug_thread_pitch = 1.75;
ring_disc_insert_plug_fit_clearance = 0.15;
ring_disc_insert_base_hole_diameter = ring_disc_insert_plug_thread_diameter + 2 * ring_disc_insert_plug_fit_clearance;
ring_disc_insert_plug_hex_key_size = 6; // Hex key size across flats, in mm.
ring_disc_insert_plug_hex_size_epsilon = 0.15; // Extra across-flats clearance, in mm.
ring_disc_insert_plug_drive_depth = 2.8;

// Lid dimensions.
cap_thickness = 0.5; // Thickness of the lid's top surface in mm.
cap_skirt_thickness = 2.5;
cap_fit_clearance = 0.15;
bottom_lid_textured_handle_clearance = 0.5; // Radial clearance around either handle.
bottom_lid_wide_opening = true; // Leave a 1 mm radial lip around the ring insert.

// Lid-to-base threaded connection.
cap_skirt_depth = 8;
thread_pitch = 2;

// Textured handle only (textured_handle_piece).
textured_handle_diameter = 34;
textured_handle_length = 89;
textured_handle_round_tip = false;
textured_handle_knurled = true;
textured_handle_knurl_size = 2.5;
textured_handle_knurl_depth = 1.2;
textured_handle_bottom_bevel = 3;
textured_handle_top_bevel = 0.5;

// Ring-base to handle threaded connection.
ring_base_handle_thread_diameter = 20;
ring_base_handle_thread_pitch = thread_pitch;
ring_base_handle_thread_length = 8;
ring_base_handle_thread_fit_clearance = 0.15;
ring_base_handle_socket_tip_clearance = 0.4;
ring_base_handle_thread_spec = str("M", ring_base_handle_thread_diameter, "x", ring_base_handle_thread_pitch);

// Separate thread boss (thread_boss_thread_piece).
thread_boss_thread_diameter = ring_base_handle_thread_diameter;
thread_boss_thread_height = 8;
thread_boss_thread_spec = ring_base_handle_thread_spec;
thread_boss_thread_interior_thread_depth = 8;
thread_boss_thread_adapter_thread_length = thread_boss_thread_interior_thread_depth;
thread_boss_pocket_depth = (thread_boss_thread_height + ring_base_handle_socket_tip_clearance) / 2;
thread_boss_pocket_diameter = thread_boss_thread_diameter + 2 * ring_base_handle_thread_fit_clearance;
textured_handle_thread_bottom_thickness = 4;
textured_handle_thread_bore_diameter = ring_base_handle_thread_diameter + 2 * ring_base_handle_thread_fit_clearance;
textured_handle_thread_bore_depth = textured_handle_length - textured_handle_thread_bottom_thickness;
thread_boss_thread_adapter_bevel = 1;
thread_boss_thread_handle_bevel = 1;

// Handle adapter only (handle_adapter_piece).
handle_adapter_thread_spec = "1/2-13";
handle_adapter_thread_depth = 18;
handle_adapter_thread_slop = 0.05;
handle_adapter_diameter = 34;
handle_adapter_bottom_bevel = 1.5;
handle_adapter_wall_height = 2;
handle_adapter_shroud_height = 7;
handle_adapter_shroud_inner_diameter = 18;

// Derived dimensions: base, lid, and their shared connection.
pocket_outer_diameter = ring_magnet_outer_diameter + 2 * magnet_clearance;
pocket_inner_diameter = ring_magnet_inner_diameter - 2 * magnet_clearance;
body_diameter = pocket_outer_diameter + 2 * wall_thickness;
ring_magnet_stack_height = ring_magnet_stack_count * ring_magnet_thickness;
body_height = base_thickness + ring_magnet_stack_height + magnet_clearance;
ring_disc_insert_stack_height = ring_disc_insert_magnets_per_stack * ring_disc_insert_magnet_thickness;
ring_disc_insert_thread_depth = ring_magnet_thickness - ring_disc_insert_stack_height;
ring_disc_insert_plug_height = ring_disc_insert_thread_depth;
ring_disc_insert_plug_thread_spec = str("M", ring_disc_insert_plug_thread_diameter, "x", ring_disc_insert_plug_thread_pitch);
ring_disc_insert_plug_preview_phase = 180 + 360 * ring_disc_insert_thread_depth / ring_disc_insert_plug_thread_pitch;
ring_disc_insert_pocket_floor = ring_disc_insert_through_holes ? ring_disc_insert_thread_depth
    : ring_magnet_thickness - ring_disc_insert_stack_height - magnet_clearance;
ring_disc_insert_ring_radius = (ring_magnet_outer_diameter + ring_magnet_inner_diameter) / 4;
ring_disc_insert_pocket_diameter = ring_disc_insert_magnet_diameter + 2 * magnet_clearance;
top_lid_inner_diameter = pocket_inner_diameter + 2 * cap_fit_clearance;
top_lid_connector_outer_diameter = pocket_inner_diameter;
center_thread_embed_depth = thread_pitch;
bottom_lid_inner_diameter = bottom_lid_wide_opening ? ring_magnet_outer_diameter - 2
    : max(top_lid_inner_diameter,
          max(textured_handle_diameter, handle_adapter_diameter) + 2 * bottom_lid_textured_handle_clearance);
skirt_inner_diameter = body_diameter + 2 * cap_fit_clearance;
cap_outer_diameter = skirt_inner_diameter + 2 * cap_skirt_thickness;
thread_spec = str("M", body_diameter, "x", thread_pitch);

// Derived dimensions: handle connections and threaded-adapter handle.
handle_adapter_length = handle_adapter_thread_depth + handle_adapter_wall_height;

assert(ring_magnet_inner_diameter > 2 * magnet_clearance);
assert(ring_magnet_outer_diameter > ring_magnet_inner_diameter);
assert(ring_magnet_thickness > 0);
assert(is_num(ring_magnet_stack_count) && ring_magnet_stack_count >= 1
    && ring_magnet_stack_count == floor(ring_magnet_stack_count),
    "ring_magnet_stack_count must be a positive integer.");
assert(ring_disc_insert_magnet_diameter > 0 && ring_disc_insert_magnet_thickness > 0 && magnet_clearance >= 0);
assert(is_num(ring_disc_insert_magnets_per_stack) && ring_disc_insert_magnets_per_stack >= 1
    && ring_disc_insert_magnets_per_stack == floor(ring_disc_insert_magnets_per_stack),
    "ring_disc_insert_magnets_per_stack must be a positive integer.");
assert(is_num(ring_disc_insert_stack_count) && ring_disc_insert_stack_count >= 1
    && ring_disc_insert_stack_count == floor(ring_disc_insert_stack_count),
    "ring_disc_insert_stack_count must be a positive integer.");
assert(ring_disc_insert_ring_radius > 0);
assert(ring_disc_insert_stack_count == 1
    || 2 * ring_disc_insert_ring_radius * sin(180 / ring_disc_insert_stack_count) > ring_disc_insert_pocket_diameter,
    "Disc magnet pockets overlap; reduce ring_disc_insert_stack_count or pocket diameter.");
assert(is_bool(ring_disc_insert_through_holes), "ring_disc_insert_through_holes must be true or false.");
assert(ring_disc_insert_through_holes || ring_disc_insert_pocket_floor > 0,
    "Disc magnet stacks must fit within the ring magnet thickness for blind pockets.");
assert(!ring_disc_insert_through_holes || (ring_disc_insert_plug_thread_pitch > 0
    && ring_disc_insert_thread_depth >= 2 * ring_disc_insert_plug_thread_pitch
    && ring_disc_insert_plug_height > ring_disc_insert_plug_drive_depth),
    "Disc stacks must leave enough insert depth for the plug threads and hex recess.");
assert(ring_disc_insert_plug_fit_clearance >= 0
    && ring_disc_insert_base_hole_diameter > 0
    && ring_disc_insert_plug_drive_depth > 0);
assert(ring_disc_insert_plug_hex_key_size > 0 && ring_disc_insert_plug_hex_size_epsilon >= 0);
assert((1.0072 * ring_disc_insert_plug_hex_key_size + 0.0341 + ring_disc_insert_plug_hex_size_epsilon)
    / cos(30) < ring_disc_insert_plug_thread_diameter - 1.3 * ring_disc_insert_plug_thread_pitch,
    "Hex recess must fit inside the plug's threaded core.");
assert(ring_disc_insert_plug_thread_diameter > ring_disc_insert_pocket_diameter
    && 2 * ring_disc_insert_ring_radius - ring_disc_insert_plug_thread_diameter
        - 2 * ring_disc_insert_plug_fit_clearance > ring_magnet_inner_diameter
    && 2 * ring_disc_insert_ring_radius + ring_disc_insert_plug_thread_diameter
        + 2 * ring_disc_insert_plug_fit_clearance < ring_magnet_outer_diameter
    && (ring_disc_insert_stack_count == 1
        || 2 * ring_disc_insert_ring_radius * sin(180 / ring_disc_insert_stack_count)
        > ring_disc_insert_plug_thread_diameter + 2 * ring_disc_insert_plug_fit_clearance),
    "Plug threads must fit within the insert and not overlap neighboring holes.");
assert(2 * ring_disc_insert_ring_radius - ring_disc_insert_base_hole_diameter > pocket_inner_diameter
    && 2 * ring_disc_insert_ring_radius + ring_disc_insert_base_hole_diameter < pocket_outer_diameter
    && (ring_disc_insert_stack_count == 1
        || 2 * ring_disc_insert_ring_radius * sin(180 / ring_disc_insert_stack_count)
        > ring_disc_insert_base_hole_diameter),
    "Base clearance holes must remain within the magnet pocket and not overlap.");
assert(2 * ring_disc_insert_ring_radius - ring_disc_insert_pocket_diameter > ring_magnet_inner_diameter,
    "Disc magnet pockets must stay outside the insert's center opening.");
assert(2 * ring_disc_insert_ring_radius + ring_disc_insert_pocket_diameter < ring_magnet_outer_diameter,
    "Disc magnet pockets must stay inside the insert's outer wall.");
assert(cap_thickness > 0 && base_thickness > 0 && wall_thickness > 0);
assert(cap_skirt_depth > 0 && 2 * cap_skirt_depth < body_height);
assert(thread_pitch > 0 && cap_skirt_depth >= 2 * thread_pitch);
assert(thread_pitch == ring_base_handle_thread_pitch,
    "Outer ring and center connector threads must have the same pitch.");
assert(top_lid_connector_outer_diameter > ring_base_handle_thread_diameter
    && top_lid_connector_outer_diameter < top_lid_inner_diameter,
    "Top lid center connector must fit within the ring opening.");
assert(wall_thickness > thread_pitch);
assert(cap_fit_clearance >= 0 && cap_skirt_thickness > 0);
assert(is_bool(bottom_lid_wide_opening), "bottom_lid_wide_opening must be true or false.");
assert(bottom_lid_textured_handle_clearance > 0
    && bottom_lid_inner_diameter > max(textured_handle_diameter, handle_adapter_diameter)
    && bottom_lid_inner_diameter < skirt_inner_diameter,
    "Bottom lid opening must clear the handles and fit inside the skirt.");
assert(!bottom_lid_wide_opening || bottom_lid_inner_diameter
    > 2 * ring_disc_insert_ring_radius + ring_disc_insert_base_hole_diameter,
    "Wide bottom lid opening must not cover the plug holes.");
assert(textured_handle_length > textured_handle_diameter / 2);
assert(textured_handle_diameter < body_diameter);
assert(textured_handle_knurl_size > 0);
assert(textured_handle_knurl_depth > 0 && 2 * textured_handle_knurl_depth < textured_handle_diameter);
assert(textured_handle_bottom_bevel >= 0 && textured_handle_bottom_bevel < textured_handle_diameter / 2);
assert(textured_handle_top_bevel >= 0 && textured_handle_top_bevel < textured_handle_diameter / 2);
assert(textured_handle_length - (textured_handle_round_tip ? textured_handle_diameter / 2 : 0)
    > textured_handle_bottom_bevel + textured_handle_top_bevel);
assert(ring_base_handle_thread_pitch > 0
    && ring_base_handle_thread_length >= 2 * ring_base_handle_thread_pitch);
assert(ring_base_handle_thread_diameter > 2 * ring_base_handle_thread_pitch);
assert(ring_base_handle_thread_diameter < textured_handle_diameter);
assert(ring_base_handle_thread_fit_clearance >= 0
    && ring_base_handle_socket_tip_clearance > 0);
assert(ring_base_handle_thread_diameter + 2 * ring_base_handle_thread_fit_clearance
        + 2 * wall_thickness < pocket_inner_diameter);
assert(ring_base_handle_thread_length + ring_base_handle_socket_tip_clearance
        + base_thickness < body_height);
assert(thread_boss_thread_diameter >= ring_base_handle_thread_diameter
    && thread_boss_thread_diameter <= ring_base_handle_thread_diameter + 2 * ring_base_handle_thread_fit_clearance);
assert(thread_boss_thread_height > 0
    && thread_boss_thread_adapter_thread_length > 0
    && thread_boss_thread_interior_thread_depth > 0);
assert(textured_handle_thread_bottom_thickness > 0
    && textured_handle_thread_bottom_thickness < textured_handle_length);
assert(textured_handle_thread_bore_diameter + 2 * wall_thickness < textured_handle_diameter);
assert(textured_handle_thread_bore_depth
    >= thread_boss_pocket_depth + ring_base_handle_thread_length);
assert(thread_boss_pocket_diameter + 2 * wall_thickness < textured_handle_diameter
    && thread_boss_pocket_diameter + 2 * wall_thickness < handle_adapter_diameter);
assert(thread_boss_thread_adapter_bevel >= 0);
assert(thread_boss_thread_handle_bevel >= 0);
assert(thread_boss_thread_adapter_thread_length + textured_handle_length > textured_handle_diameter);
assert(handle_adapter_thread_depth > 0 && handle_adapter_wall_height > 0);
assert(handle_adapter_bottom_bevel >= 0 && handle_adapter_bottom_bevel < handle_adapter_diameter / 2);
assert(handle_adapter_thread_slop >= 0);
assert(12.7 + 4 * handle_adapter_thread_slop + 2 * wall_thickness < handle_adapter_diameter);
assert(handle_adapter_shroud_height > 0);
assert(thread_boss_pocket_depth + thread_boss_thread_adapter_thread_length + ring_base_handle_socket_tip_clearance
    <= handle_adapter_thread_depth + handle_adapter_shroud_height);
assert(handle_adapter_shroud_inner_diameter > 12.7 + 4 * handle_adapter_thread_slop);
assert(handle_adapter_shroud_inner_diameter < handle_adapter_diameter);
assert(thread_boss_pocket_depth + ring_base_handle_thread_length + ring_base_handle_socket_tip_clearance
    < handle_adapter_thread_depth + handle_adapter_shroud_height);
assert(ring_base_handle_thread_diameter + 2 * ring_base_handle_thread_fit_clearance
    + 2 * wall_thickness < handle_adapter_diameter);
assert(is_list(parts) && len(parts) > 0, "parts must be a non-empty list.");
for (selected_part = parts)
    assert(selected_part == "layout" || selected_part == "assembled" || selected_part == "assembled_disc"
        || selected_part == "top_lid" || selected_part == "bottom_lid" || selected_part == "bottom" || selected_part == "ring_base"
        || selected_part == "ring_disc_insert" || selected_part == "disc_base" || selected_part == "disc_plug"
        || selected_part == "textured_handle" || selected_part == "handle_adapter_metal"
        || selected_part == "handle_adapter_plastic"
        || selected_part == "thread_boss_thread",
        str("Unknown part: ", selected_part));

include <src/ring_base.scad>
include <src/disc_parts.scad>

include <src/handles.scad>
include <src/lids.scad>

include <src/render.scad>
