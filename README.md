# Magnetic Grip for Mobile Phones

# About

This project is a modular magnetic phone-holder system designed to hold a ring of disc-magnet stacks. By default, it uses 12 stacks of four 10 mm disc magnets, arranged around the ring with alternating polarity.

The ring diameter is sized to align with popular magnetic phone holders, making the assembly compatible with common magnetic mounting layouts. The separate textured handle, thread boss, handle adapter, lids, ring base, and disc insert allow the mechanism to be configured, assembled, and printed in sections.

# Parts

## Top Lid

Covers the top of the assembled ring and provides the threaded center connection to the handle. [Source: lid_piece](src/scad/lids.scad)

![Top lid](screenshots/top_lid.png)

## Bottom Lid

Covers the bottom opening while leaving clearance for the selected handle or adapter assembly. [Source: lid_piece](src/scad/lids.scad)

![Bottom lid](screenshots/bottom_lid.png)

## Ring Base

Provides the structural ring, magnet pocket, and handle-side base connection. [Source: ring_magnet_base](src/scad/ring_base.scad)

![Ring base](screenshots/ring_base.png)

## Ring Disc Insert

Holds the default ring of 12 stacks of 10 mm disc magnets, with pockets for the alternating-polarity arrangement. [Source: ring_disc_insert_piece](src/scad/disc_parts.scad)

![Ring disc insert](screenshots/ring_disc_insert.png)

## Disc Plug

Closes and retains each magnet stack with a threaded, hex-drive plug. [Source: ring_disc_insert_plug_piece](src/scad/disc_parts.scad)

![Disc plug](screenshots/disc_plug.png)

## Textured Handle

Provides the primary 89 mm textured grip with smooth beveled ends and an M20x2 socket recessed for half of the thread boss. [Source: textured_handle_piece](src/scad/handles.scad)

![Textured handle](screenshots/textured_handle.png)

## Metal Handle Adapter

Provides an M20x2 male thread and the original 18 mm deep 1/2-13 socket for a metal threaded connection. Select `handle_adapter_metal`. [Source: handle_adapter_piece](src/scad/handles.scad)

![Metal handle adapter](screenshots/handle_adapter_metal.png)

## Plastic Handle Adapter

Provides an M20x2 male thread and a matching socket recessed for half of the thread boss, with tip clearance and a smooth bore extending to the same depth as the metal socket. Select `handle_adapter_plastic`. [Source: handle_adapter_piece](src/scad/handles.scad)

![Plastic handle adapter](screenshots/handle_adapter_plastic.png)

## Thread Boss Thread

A removable boss with two 8 mm M20x2 threaded ends that connects the textured handle to the plastic adapter. It does not fit the metal adapter's 1/2-13 socket. [Source: thread_boss_thread_piece](src/scad/handles.scad)

![Thread boss thread](screenshots/thread_boss_thread.png)

## Layout

Shows all printable pieces arranged together for inspection and export. [Source: render_layout](src/scad/render.scad)

![Layout](screenshots/layout.png)

## Assembly

Previews the complete magnetic holder assembly with the handle and lids. [Source: render_assembled](src/scad/render.scad)

![Assembly](screenshots/assembled.png)

## Disc Assembly

Previews the complete assembly including the ring disc insert and magnet plugs. [Source: render_assembled](src/scad/render.scad)

![Disc assembly](screenshots/assembled_disc.png)

# License

This project is licensed under the GNU General Public License v3.0. See [LICENSE](LICENSE) for the full terms.

# Development

## Updating Screenshots

Run `./dev/scripts/update_screenshots.sh` to regenerate all PNG previews.

Pass part names to regenerate specific previews, for example `./dev/scripts/update_screenshots.sh textured_handle handle_adapter_plastic`.

Edit `dev/scripts/screenshots.conf` to customize the OpenSCAD camera angle for each part. The script also supports `-c`, `-o`, `-w`, and `-H` options. PNG rendering requires a working graphical display (or a virtual display such as `xvfb-run`).
