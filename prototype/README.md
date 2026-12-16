# Perfboard prototype

Use the [current models](../models/assembly.scad) and [build guide](../docs/BUILD.md). The default is a socketed Zero and two MP1584 modules. The `models/` folder here is a historical snapshot from [3d28f02](https://github.com/nuniesmith/table-fan/commit/3d28f027c2851c827538c3aea346f684e1ca4435), **not print input**. Its narrow board and low USB opening are obsolete.

![Prototype layout, rear at top](../docs/images/prototype.png)

The purple Zero sits on the rear perfboard. The cyan boards are the 5 V buck at the front and the 12 V buck beside the green BMS. The blue charger sits on the vented plate.

## Check before slicing

- Cut 30 × 30 × 1.6 mm perfboard. Mark four M2 clearance holes 2 mm from each edge (26 × 26 mm centres). Check against the actual pad grid and keep copper clear of screw heads. Centre the Zero left to right, USB end flush with the rear edge. Dry-fit sockets and a cable before soldering. Trim insulated underside connections to clear the 5 mm standoffs.
- Measure the seated gap from perfboard top to Zero underside. The model assumes 10.5 mm, with USB centred 19.7 mm above the plate versus 9.2 mm for the later PCB. Adjust `header_gap` in [fan_housing.scad](../models/fan_housing.scad) before slicing the base. The shared opening accommodates both heights; support the cable separately when using the upper position.
- Check both MP1584 modules (17 × 22 × 5 mm), charger (25 × 35 × 8 mm) and BMS (46 × 60 × 8 mm). The model adds 0.5 mm insulating tape to each. The lid has 9.2 mm total headroom, leaving only 0.7 mm over the BMS. Include solder and route leads sideways. Don't force the case shut.
- Check `python3 tools/check_geometry.py` then slice per [PRINTING.md](../docs/PRINTING.md). Re-slice 06 and 07. For the future PCB add `--electronics pcb` to both commands. Only the bottom plate changes between these two new layouts; move the charger to the lid when removing the standalone bucks.

## Wire the prototype

Start with the [harness routing map and connector pinouts](electronics/HARNESS.md). Check the six detachable branches and the separate programming disconnect against your actual connectors before cutting wire.

Open the [interactive bench map](electronics/perfboard.html) in a browser. Select a connection, then switch to the mirrored solder side. The [wiring notes](electronics/ELECTRONICS_BOM_AND_WIRING.md) cover the external modules. Use the map over the historical schematic for the sockets, sense lead, PWM buffer and optional charger status. Verify the wiring and regulator outputs before connecting the Zero. The custom board's protection and test points are not built into standalone modules.
