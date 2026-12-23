# Table fan: from an empty bench to the final build

Build the **51 mm perfboard fan first**. Run it on the bench, then on the protected battery, then with the case closed. Keep that working fan intact until the custom board passes its own bench test. **Order the board only after stage 7.** A working prototype does not validate the PCB's power converters or fan interface.

Use this file as the build log. Tick boxes only for things you physically checked. The links open the detailed drawings, conductor lengths and component lists. Dimensions are in mm. Plate numbers are slicer filenames, not queue positions.

| Stage | What to print or buy | Stop until |
|---|---|---|
| 1–2 | Nothing to print. Inventory and USB bench test | Dial, display, button and fan work |
| 3 | 01, 02, 02b fit samples | Real parts fit, including insert and pivot tests |
| 4 | 03 head, 04 grille, 05 handle + lid | Fan spins clear and handle locks |
| 5 | Prototype 06 plate + sled, 07 base + shelf, 08 OLED pod | Unpowered dry fit and rail tests pass |
| 6 | No new prints | Closed prototype runs, charges and reopens safely |
| 7–8 | Verify buffered PWM, then review v2.4 for ordering | Actual fab preview and parts list checked |
| 9–10 | After PCB bench test, print PCB plate and base only | Repeat acceptance tests before service |

## 1. Lay out the parts and tools

- [ ] Ender-3 Neo, 0.4 mm nozzle, dry PLA, calipers, small drivers, soldering iron, flux, multimeter, current-limited DC supply, wire cutters, crimper or pre-crimped leads, heat-shrink, insulation, labels and eye protection. Use a nonconductive work surface. Remove jewellery and keep cells away from the soldering area.
- [ ] Noctua NF-F12 industrialPPC-3000 **12 V four-wire PWM**, Waveshare RP2040-Zero with headers and sockets, 30 × 30 × 1.6 isolated-pad perfboard, two adjustable MP1584 step-down modules, SSD1306 128 × 64 I²C OLED, switched 10 kΩ pot, knob and 6 × 6 tactile switch, 8–9.5 tall. Check the switch's DC and inrush ratings, not just the pot resistance.
- [ ] Protected 4S Li-ion system: four matched 18650s, balancing BMS matched to the cells, dedicated **4S 16.8 V CC/CV** charger, compatible USB-C input, load and charge fuse holders. A BMS is not a charger. If you do not build lithium packs routinely, have a pack builder supply a matched, insulated, protected assembly that fits the sled. Never solder directly to cells.
- [ ] Check off the [hardware quantities and insert locations](PRINTING.md#order-now), [prototype electronics](../prototype/electronics/ELECTRONICS_BOM_AND_WIRING.md) and [connector pairs, wire colours, diodes, buffer and fuses](../prototype/electronics/HARNESS.md). Set aside the custom PCB BOM for later. Count the button and both fuses even if the kit looks complete.

**Power rules for every stage:** remove all sources before changing wiring. Dial OFF does not disconnect charging. Never put the 4S rail on the fan, Zero or GPIO. Use only 3.3 V logic. Stop on reversed polarity, unexpected current limiting, rising heat, odour, damaged insulation or an unexplained reading. Never bypass the BMS or substitute a larger fuse to continue a test.

## 2. Prove the controls before printing

1. Leave the battery, charger, buck feeds and fan disconnected. Hold BOOT on the Zero, plug its data USB cable into the computer, release BOOT and copy the correct RP2040-Zero MicroPython UF2 to the boot drive. After reboot select MicroPython (RP2040) in Thonny. Save [fanlogic.py](../firmware/fanlogic.py), [ssd1306.py](../firmware/ssd1306.py), then [main.py](../firmware/main.py) **on the device**. Reset and check the shell for errors.
2. Unplug USB. Identify the pot switch with continuity mode. Keep those two contacts separate from the three analog lugs. Wire the following signals, checking names on the modules rather than assuming pin order. Reconnect USB to test. With no pack, a missing battery indication is expected.

| Signal | Connection | Expected result |
|---|---|---|
| Dial | 3V3 and GND at ends, GP27 wiper | Clockwise increases duty; swap only the ends if reversed |
| OLED | 3V3, GND, GP0 SDA, GP1 SCL | Display or serial output tracks dial |
| Button | GP11 to GND across opposite contact groups | One toggle per press |
| Fan speed | GP15 → SN74LVC1G07 input, open-drain output → fan PWM | 25 kHz, non-inverting; no fan pull-up directly on GP15 |
| Tach | GP14, 10 kΩ to 3V3 and 1 nF to GND | RPM follows speed, two pulses per revolution |
| Pack sense | GP26 via divider in stage 5 | No raw pack voltage on ADC |
| Charge indication | GP13 disconnected initially | Optional, not evidence of safe charging |

3. With power off, fit the [buffer and its supply bypass and pull-up](../prototype/electronics/HARNESS.md). Use the buffer even if older bench notes show a direct wire. Secure the fan behind a guard, join supply ground to logic ground and feed the fan from a separate current-limited 12 V source, never from USB. Keep fingers and loose leads clear. Power the logic before enabling the fan supply.
4. Sweep low, middle and high. Restart from rest at low speed several times. Raise `MIN_DUTY` if needed. Test 0% separately: some fans never stop. The dial switch must provide true OFF. Save the known-good files and settings. See [firmware tuning](../firmware/README.md#tuning).

**Pass:** stable USB boot, sensible RPM, reliable low-speed start, predictable controls and display. If the OLED is blank but serial works, check power, SDA/SCL, address and pull-ups before changing firmware.

## 3. Qualify the prints with real hardware

Use the root [models](../models/), never `prototype/models/` or `superseded/`. Use OpenSCAD, Python 3 and PrusaSlicer 2.8.1 with the [Ender profile](../slicing/ender3-neo-pla.ini). From the repository root:

```sh
python3 tools/check_geometry.py
python3 tools/slice.py --prusaslicer /path/to/prusa-slicer
```

This prepares files under `gcode/prototype/pla/`; it does not start the printer. Check the actual slicer preview and temperature commands: 0.2 mm layers, four walls, 25% gyroid, PLA 205/200 °C, bed 60 °C, except the draft fit sample. See [printing settings and exceptions](PRINTING.md). Any change to dimensions means recheck and re-slice affected parts.

**Print hold:** check what has already passed before repeating a plate. Each print needs Jordan's explicit approval and a SHA-1 match against manifest v4. Compare `sha1sum path/to/file.gcode` to the authorised entry. Missing or changed hash means stop for a reviewed manifest update. Never reuse obsolete G-code to get a match. Gate B remains held until explicitly released. The head also needs the roommate to confirm **more than 300 g** on the spool.

| Check | File prefix | What to do with the sample |
|---|---|---|
| ☐ | 01 | Test M2/M3/M4 inserts, fit an inert cell gauge and check the pot, charging socket and button in the side wall. Pick pilots that hold without cracking. |
| ☐ | 02 | Seat the actual fan on the ledges. Check its cable exit and four M3 × 30 screws. This is a draft coupon, not the head. |
| ☐ | 02b | Fit an M4 insert, thumb screw and washers. Verify the teeth lock at 15° steps and release when loosened. |

Record pilot diameters M2 ___ / M3 ___ / M4 ___, fan clearance ___ and any CAD changes ___. Repeat only failed samples after adjustment.

## 4. Build the reusable head

- [ ] **03 head** (about 28 h 09, 267 g). Inspect the grille, vents, floor groove, slot and insert bosses. Install the head inserts per the [insert table](PRINTING.md). Let them cool before loading.
- [ ] **04 front faceplate** and **05 bail + sled lid**. Black housing and orange bail are optional. Plate 05 prints both pieces in the same filament unless separated and reverified.
- [ ] Dry-fit the fan, cable and faceplate. Point the airflow arrow **out through the front grille**. Route the cable from a bottom corner through the floor groove and slot. Test the bail with M4 × 16 thumb screws, steel and wave washers. Keep access to the head floor: the four front base screws go in **before** final fan installation.

## 5. Make the removable prototype tray

![Prototype layout with the rear wall at the top](images/prototype.png)

### Measure first, then release these plates individually

| Part | CAD assumption | Actual |
|---|---|---|
| Perfboard mounting | Four holes on 26 × 26 centres, 2 from edges; four 5 mm standoffs | ___ |
| Seated Zero | 10.5 from perfboard top to Zero underside, USB flush at rear | ___ |
| MP1584, each | 17 × 22 × 5 | ___ |
| Charger / BMS | 25 × 35 × 8 / 46 × 60 × 8 plus tape | ___ |
| Fuse holders | Each 32 × 11 × 12 in CAD X/height/depth | ___ |
| OLED hole centres | 23.3 × 23.8 | ___ |

Measure solder tails, cable plugs, connector latches and wire bends too. The charge route has only **0.25 mm nominal clearance** near P1 and F1. Mock it up with real wire and move it if tight. Adjust `header_gap` and other dimensions in [fan_housing.scad](../models/fan_housing.scad) if needed. A clear CAD intersection is not clearance for fingers or insulation.

- [ ] **06 prototype bottom plate + sled:** four carrier bosses. Fit the empty sled, lid and unpowered boards. Keep screw heads off copper. Do not drill into an installed pack.
- [ ] **07 prototype base + fuse shelf:** 51 internal height. The shelf prints flat, separately on the same plate. Confirm both objects in preview. Install four top and four lower M3 inserts. Test rear USB access with the actual cable.
- [ ] **08 OLED pod:** only after measuring the display. Screw the display to its posts before attaching the pod to the rear wall with two M2 × 10 screws.

### Wire and test without cells

1. Open the [interactive perfboard map](../prototype/electronics/perfboard.html) locally in a browser. Start on the component side; use its mirrored solder view after flipping. Fit sockets, passives and insulated links with the Zero removed. Check each connection and adjacent pads with a meter. Keep the underside within the standoff gap.
2. Follow the [pin-by-pin harness and cut sheet](../prototype/electronics/HARNESS.md), not the historical schematic. Label both ends before cutting. **P1** switches fused pack power, **P2** feeds the charger input, **P3** isolates the Zero's 5 V feed, **S1/S2/S3** serve dial/button/OLED, **F1** serves the fan. Leave P1.3 empty. Dry-route with string before crimping. Keep the six plate-release plugs reachable.
3. Set each standalone buck separately on a current-limited 15 V supply with outputs unloaded. Label 12.0 V fan and 5.0 V logic **before** D12 and D5. Bands point toward F1 and P3. Verify output polarity after the diodes. Never use a boost module here.
4. Disconnect power. Wire switched positive to both buck inputs and the 100 kΩ top of the battery divider. Fit 22 kΩ and 100 nF from the sense node to ground. Use a common protected load return, not the perfboard as the fan current path. Verify no short or crossed rails and switch isolation. Leave charge fuse FC out.
5. With no pack, USB, fan or Zero, simulate the protected load output with the current-limited supply through the 2 A load fuse FL and switch. At 15 V expect about 2.70 V from C7 to C2; at 16.8 V about 3.03 V. Verify both rails at the load ends. Stop if the ADC could exceed 3.3 V. Power down between changes. Fit the programmed Zero, check controls, then add the fan last. Allow for fan startup current within component ratings.
6. Mount 5 V converter and charger on the plate, 12 V converter and BMS on the lid with insulation. Attach the fuse shelf to the **lid**, not the roof. Pre-thread the roof bridges, separate power and signal folds, restrain the fan jacket and keep ties off latches and vents. Follow the [shelf coordinates and routing](../prototype/electronics/HARNESS.md). Check with the lid closed and without squeezing the wiring.

**Pass:** no reset on startup, no pinched leads, and the supported plate lowers about 100 mm so you can unplug six branches without tugging joints. For USB programming disconnect external power and open P3 first.

## 6. Run the battery prototype and close it

- [ ] Verify cell chemistry, matching, polarity, balance leads, insulation and the exact BMS manufacturer's connection sequence. For this design cells should be 3.0–4.2 V each and within 0.02 V of one another before assembly. Reject damaged or mismatched cells. Use professionally tabbed or welded interconnects. Check protected output against the pack voltage before attaching any load.
- [ ] With both fuses out and dial OFF, check the [protected charging and load paths](../prototype/electronics/HARNESS.md). Keep both fuses close to source. Check common-port versus separate C− wiring. Never bridge C− to P− via status, USB or test equipment. Fit FL only. Repeat the rail checks unloaded, then connect logic and finally fan with power off between changes.
- [ ] Set `BATT_CAL` from the multimeter reading divided by the displayed voltage with calibration initially 1.000. Disconnect and isolate programming power as above to update the file. Recheck at another voltage. Test the software threshold with a variable supply **instead of draining cells**: below 13.2 V for 5 s requests zero duty; above 14.0 V clears it. Confirm actual fan behaviour. The electronics may still draw power. Use the hard OFF switch.
- [ ] Check charger 4S setting, input requirements, correct CC resistors, polarity and rated current. Two 5.1 kΩ pull-downs on a passive USB-C sink do not negotiate PD. Select FC from verified charger, wiring and connector ratings. With input disconnected and dial off, fit FC. Supervise the first charge on a nonflammable surface. Monitor individual cell voltages and temperatures and confirm termination within manufacturer limits. Do not assume simultaneous charging and running is supported. Leave GP13 open unless isolated appropriately and verified safe charging, full, unplugged and logic unpowered.
- [ ] Remove power and follow [mechanical assembly](BUILD.md): head to base with four M3 × 14 countersunk screws from inside the cavity, two rear M3 × 8 pan heads from below. Fit the fan with four M3 × 30 screws and faceplate with four M2 × 6. Check free rotation unpowered. Fasten the plate with four M3 × 8 countersunk screws only if it sits flush without force. Add feet.

## 7. Decide whether to spend money on a PCB

Use the same log again for the final unit. Record readings, not just ticks. Run supervised on a clear bench. Compare temperatures with each part's rating. Stop if temperature keeps climbing or the case softens.

| Acceptance test | Prototype | Final |
|---|---|---|
| OFF actually cuts load; five cold starts at minimum succeed | ___ | ___ |
| Low / medium / high RPM and stable display, button and dial | ___ | ___ |
| Meter vs OLED voltage at two points; cutoff and recovery | ___ | ___ |
| Closed case at maximum speed for 30 min and until temperature stabilises; record ambient, buck, BMS, cell and case temperatures | ___ | ___ |
| Supervised charge with dial OFF, termination and cell balance | ___ | ___ |
| USB programming, plug access, no backfeed, no resets | ___ | ___ |
| Reopen and inspect for rubbing, loose connectors or tape, hot spots and obstructed vents | ___ | ___ |
| Guard secure, handle locks, bench runtime meets your target | ___ | ___ |

**Wait to order** if any row fails, dimensions changed, connector orientation is uncertain or you're still changing the circuit. Record firmware revision ___, lowest reliable duty ___, calibration ___, measured fan PWM pull-up ___ and outstanding changes ___. Keep the prototype running as a reference.

**PCB-specific decision:** reject v2.3 and earlier files. Check that the preview shows V2.4 and the assembly list includes U_PWM (SN74LVC1G07DBVR), C_PWM (100 nF) and R_PWM (10 kΩ). Verify that the fan's own pull-up is within the buffer's 5.5 V limit and that the prototype responds correctly without inverting duty. Check the compact layout with real fuses and wiring before paying. Bench-test one 12 V buck with its bootstrap diode fitted at **13.2 V input**: minimum fan duty, fan unplugged, then a step to full speed. MPS asks for over 3 V between input and output at light load, and here there is only 1.2 V.

## 8. Prepare and order the custom board

Use [carrier + PSU v2.4](../electronics/pcb/README.md) and its [manufacturing folder](../electronics/pcb/gerber/). Buy a small first batch, not a production run. A bare PCB has no components. For assembly service review the [BOM](../electronics/pcb/gerber/bom.csv), [placement file](../electronics/pcb/gerber/pick_and_place.csv) and [assembly drawing](../electronics/pcb/assembly.png) separately. Confirm exclusions, stock, rotation, polarity and hand-fit parts. Plan for a castellated Zero without headers, ideally a second one.

From a clean checkout of the reviewed revision, install Node/npm, Python 3 with Shapely 2, OpenSCAD and unzip. Build the circuit JSON, check the committed Gerbers and verify the **PCB** enclosure. Stop on any failure.

```sh
npm --prefix electronics/pcb ci
npm --prefix electronics/pcb run build
python3 tools/check_pcb.py
python3 tools/check_geometry.py --electronics pcb
```

For unchanged v2.4, make a bare-board ZIP from the checked files only. Run from the repository root. The script overwrites the named ZIP, so keep older revisions separately.

```sh
python3 - <<'PY'
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
p = Path('electronics/pcb/gerber')
files = sorted([*p.glob('*.gbr'), *p.glob('*.drl')])
assert len(files) == 11 and all(f.stat().st_size for f in files)
with ZipFile('table-fan-v2.4-fab.zip', 'w', ZIP_DEFLATED) as z:
    for f in files:
        z.write(f, f.name)
PY
```

If the circuit changed, follow the [PCB regeneration instructions](../electronics/pcb/README.md) first, including `npm run gerbers`, updated carrier geometry, assembly drawing and repeat checks. Use a new revision name. A successful geometry or copper check is not an electrical load test.

1. Upload the ZIP to the fabricator's Gerber viewer. Choose **2 layers, FR4, 1.6 mm, 1 oz copper**, standard routed outline. Confirm front and back copper, mask, silk, paste, outline and both plated and non-plated drill files. Keep CSVs out of the bare-board ZIP.
2. Inspect the **top** view: 40.5 × 93 outline, 15 × 20 notch toward the pot at the front, not the sled. Check eight M2 holes, fan header locating hole, rear USB end and connector pin 1. Compare a 1:1 paper outline with real hardware. Resolve any fab warning before paying.
3. Record reviewed commit ___, ZIP checksum ___, vendor ___, quantity ___, order date ___ and manual-fit parts ___. Order only when the preview matches. Keep the approved files and vendor confirmation together.

## 9. Bring up one board before dismantling the prototype

1. Inspect the bare board against the drawing. Verify notch, holes and connector faces. Check for shorts. Follow the [assembly order](../electronics/pcb/README.md#assembly): MP1584EN chips and exposed pads, passives, diodes, inductors, electrolytic, castellated Zero and headers. Inspect pin 1, bands, polarity, solder bridges and pad wetting under magnification. The fixed converters replace both mini modules.
2. No pack, no USB, J2–J7 empty. Connect **15 V limited to 100 mA** at J1 with verified polarity. Against TP_GND check TP_VIN near input, TP_12V 11.8–12.0 V unloaded, TP_5V about 4.6–4.8 V and TP_3V3 about 3.3 V with Zero fitted. Stop on sustained current limit, heat or wrong voltage. There are no trim pots.
3. Power down and disconnect J1 before USB programming. Load the known-good files. Remove USB. On bench power, add the controls, then the protected PWM interface and fan last, powering down between steps. Adjust the supply current limit for the verified load. Expect roughly 11.6–11.7 V at the running fan. Repeat the controls and cutoff checks. Keep the prototype intact until this passes.

| PCB connector | Final wiring, in pin order unless marked |
|---|---|
| J1 | Switched fused positive to +, protected load return to −. Use ferrules, no tinned strands under screws. |
| J2 | GND, fan supply, tach, buffered PWM. Plug the fan directly into v2.4. |
| J3 | 3V3, GP27 wiper, GND |
| J4 | GND, 3V3, GP1 SCL, GP0 SDA |
| J5 | GP11, GND |
| J6 | Optional verified STAT, GND. Leave empty if isolation or voltage is uncertain. **Not charging power.** |
| J7 | Bench-only 12 V, GND. Leave empty in service. |

## 10. Convert to the compact final build

```sh
python3 tools/check_geometry.py --electronics pcb
python3 tools/slice.py --electronics pcb --prusaslicer /path/to/prusa-slicer
```

- [ ] Select **`gcode/pcb/pla/`**. The slicer prepares the whole set. You need the **eight-boss bottom plate from 06** and **39 mm cavity base from 07**. Plate 06 also contains a sled. To avoid printing a spare, slice the PCB bottom plate alone and obtain fresh manifest review. Apply the same individual print approvals. Do not reuse the four-boss plate.
- [ ] Reuse the head, grille, fan, handle, sled, lid, controls and OLED pod if undamaged. Fit new inserts in the new base. Remove the prototype fuse shelf, perfboard and both converter modules. Move the charger to the lid beside the BMS. Retain both protected fuse paths. **8.7 mm** remains above the assumed taped BMS. Route leads sideways, never across the BMS. Coil the fan cable's spare under the roof as [BUILD.md](BUILD.md#3d-the-harness) shows; don't cut it. The geometry check covers the fuses, service loops, fan cable and leads, but it assumes the BMS, charger and fuse sizes (fuses at most 30 × 8 × 8 mm). Measure yours and dry-fit before printing plate 07. If it cannot close freely, keep the prototype and revise the layout.
- [ ] Fit the PCB on eight M2 × 6 screws with USB facing rear. Use [PCB harness lengths and fitting order](BUILD.md) and [final wiring](../electronics/ELECTRONICS_BOM_AND_WIRING.md). Check every pin against the silkscreen. Do not transplant plugs by colour alone. Keep switch leads clear of J1 and the USB opening clear of strain.
- [ ] Repeat the staged battery connection, unloaded rail checks, calibration, charging test and mechanical closure from stage 6 with the PCB pinout. Complete the **Final** column in stage 7. Save measured results, photos of the open unit, the final firmware and the actual fabrication revision.

**In service:** secure the fan against movement in the truck. Do not rely on a printed handle as crash restraint. Keep vents clear, inspect screws and J1 after the first trips, and keep PLA and lithium cells out of a hot parked cab. Stop using the unit if the case distorts, cells heat abnormally or wiring loosens.
