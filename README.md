# Magnetic Grip for Mobile Phones

# About

This project is a modular magnetic phone-holder system designed to hold a ring of disc-magnet stacks. By default, it uses 12 stacks of four 10 mm disc magnets, arranged around the ring with alternating polarity.

The ring diameter is sized to align with popular magnetic phone holders, making the assembly compatible with common magnetic mounting layouts. The separate textured handle, thread boss, handle adapter, lids, ring base, and disc insert allow the mechanism to be configured, assembled, and printed in sections.

# Parts

## Top Lid

Covers the top of the assembled ring and provides the threaded center connection to the handle. [Source: lid_piece](src/lids.scad)

![Top lid](screenshots/top_lid.png)

## Bottom Lid

Covers the bottom opening while leaving clearance for the selected handle or adapter assembly. [Source: lid_piece](src/lids.scad)

![Bottom lid](screenshots/bottom_lid.png)

## Ring Base

Provides the structural ring, magnet pocket, and handle-side base connection. [Source: ring_magnet_base](src/ring_base.scad)

![Ring base](screenshots/ring_base.png)

## Ring Disc Insert

Holds the default ring of 12 stacks of 10 mm disc magnets, with pockets for the alternating-polarity arrangement. [Source: ring_disc_insert_piece](src/disc_parts.scad)

![Ring disc insert](screenshots/ring_disc_insert.png)

## Disc Plug

Closes and retains each magnet stack with a threaded, hex-drive plug. [Source: ring_disc_insert_plug_piece](src/disc_parts.scad)

![Disc plug](screenshots/disc_plug.png)

## Textured Handle

Provides the primary 89 mm textured grip and accepts the removable thread boss. [Source: textured_handle_piece](src/handles.scad)

![Textured handle](screenshots/textured_handle.png)

## Handle Adapter

Connects the handle system to the 1/2-13 threaded adapter side. [Source: handle_adapter_piece](src/handles.scad)

![Handle adapter](screenshots/handle_adapter.png)

## Thread Boss Thread

A removable dual-sided 1/2-13 boss that joins the textured handle to the handle adapter. [Source: thread_boss_thread_piece](src/handles.scad)

![Thread boss thread](screenshots/thread_boss_thread.png)

## Layout

Shows all printable pieces arranged together for inspection and export. [Source: render_layout](src/render.scad)

![Layout](screenshots/layout.png)

## Assembly

Previews the complete magnetic holder assembly with the handle and lids. [Source: render_assembled](src/render.scad)

![Assembly](screenshots/assembled.png)

## Disc Assembly

Previews the complete assembly including the ring disc insert and magnet plugs. [Source: render_assembled](src/render.scad)

![Disc assembly](screenshots/assembled_disc.png)

# License

This project is licensed under the GNU General Public License v3.0. See [LICENSE](LICENSE) for the full terms.

# Development

## Updating Screenshots

Run `./dev/scripts/update_screenshots.sh` to regenerate all PNG previews.

Edit `dev/scripts/screenshots.conf` to customize the OpenSCAD camera angle for each part. The script also supports `-c`, `-o`, `-w`, and `-H` options.
