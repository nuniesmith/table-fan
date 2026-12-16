# Electronics – Bill of Materials, Wiring & Notes
**Prototype circuit, pending bench verification.** Follow the [pad-by-pad bench map](perfboard.html) and [current mechanical layout](../README.md). The older SVG is historical only.

**MCU: Waveshare RP2040-Zero** (the small board in the photo – RP2040, USB-C,
23.5 × 18 mm, castellated edges, onboard BOOT/RESET buttons and WS2812 RGB LED).
It replaces the earlier Pico 2 W plan. Note: the Zero has **no wireless**
(RP2040, no Wi-Fi/Bluetooth) – none of the responsibilities below need it, so
nothing is lost.

**Mounting:** socket the headered Zero on a **30 × 30 mm perfboard**.
Allow for the 100k/22k battery divider (+100 nF), the 10k tach pull-up (+1 nF)
and insulated leads to the 4-pin fan connector. The carrier
screws to 4× M2 bosses on the bottom plate. The Zero's USB-C faces the cutout
in the base's rear wall (with a printed strain-relief collar) – it is the **firmware /
programming port**, not the charger. (Friction-fit mounting was rejected:
vibration would walk the board loose and stress the USB-C.)

## Core Components
| Item | Qty | Notes / Example Part | Purpose |
|------|-----|----------------------|---------|
| Waveshare RP2040-Zero | 1 | RP2040, USB-C, 23.5 × 18 mm | Brain: PWM speed control, battery monitoring, status LED |
| Perfboard carrier | 1 | 30 × 30 × 1.6 mm, 26 × 26 mm hole centres | Matching sockets for the Zero's headers, divider and tach filter |
| Noctua NF-F12 iPPC-3000 PWM | 1 | Amazon link provided | Main 120 mm fan (12 V, max 3.6 W) |
| 4-pin PC Fan Header | 1 | Cut a 4-pin PWM fan extension cable in half | Plug-and-play fan connection on the carrier |
| Dial switch (speed + power) | 1 | **WH138 B10K linear with ON/OFF switch** (confirmed) – 24 mm body, 6 mm × 13.5 mm shaft, aluminum knob 21×17 mm included ×2; printed knob (`models/knob.scad`) is backup only | **The single user control.** Full CCW clicks OFF (hard power cut); CW sweeps slowest → fastest. Pot element is 0.2 W – fine, the wiper only drives the ADC (µA); the switch contacts carry ~0.5 A pack current |
| 18650 cells | 4 (or 8) | Samsung INR18650-35E 3500 mAh flat-top, unprotected | 4S1P pack (~52 Wh). 8 cells = 4 for the pack + 4 spares (4S2P does not fit the current bay – see below) |
| Battery sled (printed) | 1 | `models/battery_sled.scad` | Holds the 4 cells. Series straps: **tabbed cells or spot-welded nickel strip, never solder to the cell** (the heat damages its seal and vent) |
| 4S BMS | 1 | **4S 40A *Balance* version** (the one labelled "4S 40A Balance", not the plain "4S 40A") | Balance + over-charge/discharge/current/short protection. The balance function keeps the 4 cells even – take the balance variant. 40 A is overkill for ~1 A load but harmless. **A BMS is NOT a charger (see next row).** Many of these boards are **common-port** (no C− pad): the charger then connects to P+/P− (see "Protection and sensing") |
| 4S charger module | 1 | Selectable Type-C boost charger, 16.8 V CC/CV out | Verify 4S and input specs before first charge. Use FC on the positive charge branch. Leave STAT disconnected initially. |
| 0.96" OLED display | 1 | SSD1306 128×64 I2C module, 3.3–5 V, 3.3 V logic compatible | Battery %, charging, fan speed – small pod on the base's rear wall. **No level shifter needed** (unlike the 1602). Its listing gives the header as **GND, VCC, SCL, SDA** (check the silkscreen anyway: these modules come both ways round), a 27.3 × 27.8 mm board, and −20 to 60 °C |
| Buck converter (12 V) | 1 | **MP1584 mini** module set to **12.0 V** | Fan rail from the 4S pack (fan draws only 0.3 A – the mini is plenty) |
| Buck converter (5 V) | 1 | **MP1584 mini** module set to **5.0 V** | **Powers the RP2040-Zero via its 5V pin.** The Zero exposes no VSYS pin, and 14.8–16.8 V straight from the 4S pack would destroy it (5.5 V max on any logic supply) |
| Boost converter (bench) | 1 | **MT3608** module set to 12.0 V | USB-powered bench testing only – does NOT live in the fan |
| Schottky diodes | 2 | **1N5819** (from diode kit) | Diode-OR the two 12 V sources (pack buck + bench boost) |
| USB-C charge port | 1 | USB-C power socket that brings out **CC1/CC2** (6-pin or more), with **5.1k from each CC pin to GND** (some breakouts have them fitted), wired to charger module input | +X side wall (left, dial side) – moved from -X for truck access. A two-wire socket gets no power from a C-to-C charger |
| Voltage divider (battery sense) | 1 set | 100k and 22k (1%) + 100 nF | Insulate R1 (100k) at the switched positive tap before the wire to B7. R2 and Cdiv on the carrier. 16.8 V → 3.03 V. |
| Pull-up resistor (tach) | 1 | 10k to 3.3 V + 1 nF to GND – on the carrier | Noctua tach is open-collector; the 1 nF keeps PWM crosstalk out of the count |
| Branch fuses | 2 | FL: 2 A load; FC: size for the actual charge circuit | At the BMS positive outputs. See the [harness guide](HARNESS.md). |
| Schottky (Zero 5 V feed) | 1 | 1N5819, band toward B3 | Include a programming disconnect |
| PWM buffer | 1 | SN74LVC1G07 breakout, 100 nF, 10k | External to carrier, non-inverting, see bench map |
| Optional charger status | 0–1 | Isolated open collector plus R4 (10k) | Omit for initial build |
| M2 screws + heat-set inserts | 4+4 | M2×6 countersunk | The front faceplate |
| M2 screws | 4 | M2×6 | Zero carrier to the bottom-plate bosses |
| M3 screws + heat-set inserts | 10+10 | 4× M3×14 + 4× M3×8 countersunk, 2× M3×8 pan head | Head to base, front and rear; bottom plate |
| M3 screws + heat-set inserts | 4+4 | M3×30 | Fan, through its corner holes into the head's corner columns |
| M4 thumb screws + heat-set inserts | 2+2 | M4×16 knurled (DIN 464) + 2 wave and 2 steel washers | Bail pivots; teeth round them hold the angle |
| Other fixings | – | M2 self-tapping: sled 2× M2×8 + lid 4× M2×6, OLED pod 2× M2×10 + module 4× M2×5; 4 stick-on feet | See `docs/DESIGN_OVERVIEW.md` |
| Wiring, heat-shrink | - | 18 AWG power, 26 AWG signal (on hand) | - |
| 18650 slot charger | 1 | 2-slot standalone charger (bench) | Check/top-up cells before install – not part of the build |
| Tactile button 6×6mm | 1 | 6×6 mm tactile switch, **8–9.5 mm tall** (**to order** – not in the current parts order) | Screen on/off toggle: pushed into a pocket in the +X wall from outside, legs through to the inside; wired to GP11 + GND. A shorter switch's stem won't reach out of the pocket |

## Pinout – Waveshare RP2040-Zero (from the board in the photo)
Use the printed pin names, checking the mirrored orientation on the solder side.
Fit sockets for all used pins, including the short edge. Keep BOOT/RESET accessible.

### Assigned pins for the fan
| Zero pin | Connects to | Notes |
|----------|-------------|-------|
| 5V | MP1584 #2 (5 V) output | MCU power in (from the 4S pack via the 5 V buck) |
| GND | Common ground | Star-ground the high-current paths at BMS P- |
| 3V3 (out) | Dial pot top, 10k tach pull-up | Onboard regulator output, logic only |
| GP15 | B8 → SN74LVC1G07 → fan pin 4 | ~25 kHz PWM for the Noctua |
| GP14 | Fan header Pin 3 (Green / Tach) | Input + 10k pull-up to 3V3 (on carrier) |
| GP26 (ADC0) | Battery divider tap | 100k (switched VCC bus) / 22k (GND) + 100 nF → 3.03 V at full charge (on carrier) |
| GP13 | Optional isolated status via R4 | Do not connect raw STAT or LED voltage |
| GP27 (ADC1) | Dial pot wiper | Speed setting (pot ends: 3V3 / GND) |
| GP0 | OLED SDA | I2C0 SDA direct to the SSD1306 (3.3 V logic, no shifter) |
| GP1 | OLED SCL | I2C0 SCL direct to the SSD1306 |
| GP16 | Onboard WS2812 | Status LED – no extra parts needed |
| GP11 | Screen button (tactile, to GND) | Manual OLED on/off toggle (internal pull-up) |

**No pin for power on/off** – the dial's integrated switch breaks pack+ in
hardware (BMS P+ → fuse → switch → VCC bus), so OFF is a true hard cut and the Zero
simply boots at whatever speed the dial is set to.

**Screen sleep (for truck sleeping):** the OLED turns off automatically 15 s
after the dial stops moving (no light while you sleep). It wakes on dial
movement, on USB plug-in (charger status pin), or on the screen button.
The button toggles the screen manually. Remaining GPIOs (GP28/ADC2, etc.)
are spare for later (second fan, etc.).

## Pinout – Standard 4-pin PC Fan (Noctua)
Looking at the connector (or cable end):
- Pin 1 (Black) : GND
- Pin 2 (Yellow): +12 V (Vcc)
- Pin 3 (Green) : Tach / RPM signal (open-collector, needs pull-up)
- Pin 4 (Blue)  : PWM control (25 kHz recommended, 3.3–5 V logic OK on most Noctua)

Use the keyed male-pin end of a PWM extension for F1, matching the fan plug.

## High-Level Wiring Diagram (text)
See the [perfboard and harness map](perfboard.html). Text summary:
```
USB-C charge port (5.1k on CC1/CC2) ──► 4S charger module ──► BMS charge terminals (FC on positive)
                          │                (common-port BMS: P+/P-, independent of load fuse FL)
                          └─ optional isolated open collector → J9 → R4 → GP13

4×18650 (sled, series straps) ──► BMS B-/B1/B2/B3/B+ (balance taps)

BMS P+ ──► 2 A fuse ──► DIAL SWITCH (hard cut) ──► VCC bus ──► MP1584 #1 (12 V) ──► 1N5819 ──► fan header pin 2
                                                      ├─► MP1584 #2 (5 V) ──► [Schottky*] ──► Zero 5V pin
                                                      └─► 100k/22k divider (+100 nF) ──► Zero GP26
                                                          (switched: 0 V on GP26 while the Zero is off)

USB 5V (bench cable) ──► MT3608 (12 V, bench only) ──► 1N5819 ──► fan header pin 2 (diode-OR with pack buck)

* fit the diode and disconnect the feed before USB programming

BMS P- ──► GND rail ──► Zero GND, fan header pin 1, buck grounds, pot bottom, divider bottom

Zero GP15 ──► B8 → non-inverting open-drain buffer → fan header pin 4 (PWM, ~25 kHz)
Zero GP14 ──► fan header pin 3 (tach) + 10k pull-up to 3V3 (on carrier)
Dial pot: ends to 3V3/GND, wiper ──► Zero GP27
Zero 3V3 ──► OLED VCC (check GND/VCC order on the silkscreen!)
Zero GND ──► OLED GND
Zero GP0 ──► OLED SDA, Zero GP1 ──► OLED SCL (direct, 3.3 V – no level shifter)
Zero GP16 ──► onboard WS2812 (status)
Zero GP11 ──► tactile button ──► GND (screen toggle, internal pull-up)
Zero USB-C ──► rear-panel cutout + collar (firmware/programming port)
```

**Do NOT use a boost module between the 4S pack and the fan.** The pack runs
14.8–16.8 V; a boost converter cannot step *down*, so a "3.7–18 V to 12 V"
boost set to 12 V would pass ~16 V straight to the fan. The MP1584 bucks are
the correct step-down parts. (MT3608 is for USB 5 V → 12 V bench power only.)

> **Review note (carried over):** an earlier revision of this doc routed the 4S
> pack straight to the Pico's VSYS pin. 4S Li-ion runs 14.8–16.8 V; the Pico
> family's logic supply tops out at 5.5 V. That path would have destroyed the
> MCU on first power-up. The dedicated 5 V buck above is the fix – never feed
> pack voltage directly into the Zero's 5V/3V3 pins.

## Protection and sensing
Added after the 2026-10-18 review. None of it changes the architecture; each
item stops a part from being damaged or the pack from being drained.

**Fuses.** Use separate load and charge branch protection at the BMS as shown in the [harness guide](HARNESS.md). The dial only switches the load. Removing FL does not isolate the charger.

**Battery sense (GP26).** The divider hangs on the **switched** VCC bus. On
unswitched P+ it fed up to 3.25 V into GP26 while the Zero was off, through the
pin's protection diode into the dead 3V3 rail: outside the RP2040's ratings, and
it half-powers the board. The switch drops millivolts, so the reading is still
the pack voltage. 100k/22k puts a full 16.8 V pack at 3.03 V, which leaves room
under the 3.3 V reference. The ADC measures against the Zero's 3V3 rail, and
±2 % on that rail is ±0.34 V at the pack, so calibrate once: compare the screen
with a multimeter on the pack and set `BATT_CAL` in `firmware/main.py` to
multimeter ÷ screen. 100 nF from GP26 to GND filters the noise.

**Charger STAT (GP13).** Many 4S Type-C boost modules have no logic-level status
pin; the "status" is their LED, and an LED node can sit at 5 V or more. GP13
tolerates 3.3 V. Before connecting it:
1. With GP13 unconnected, charge a real pack from USB and measure the status
   pin to GND while charging, again when full, **and with the USB unplugged**.
   The unplugged reading matters most: it is the normal running state, and an
   unpowered module can pull its pin low, which would read as "charging".
2. Leave J9 open unless a verified isolated open collector is available. Connect its emitter to logic ground and collector to J9. R4 alone cannot limit input voltage.
3. Set `CHARGER_ACTIVE_LOW` in `firmware/main.py` from what you measured.

**The Zero's 5V pin and USB.** Treat 5V as USB VBUS. The diode blocks reverse current into the buck, not into the computer. Disconnect battery power and the buck feed before attaching USB.

**Charging rate.** 2 A into a 16.8 V pack is about 34 W; a 5 V USB source
gives at most 15 W (3 A). On 5 V the module charges at roughly 0.8 A, so a full
charge of 3.5 Ah cells takes about 5 hours (longer from a 2 A source). Only a
module that negotiates USB PD at a higher voltage can do better, and this one
is listed as 5 V in. The 5.1k CC pull-downs matter twice: without them a C-to-C
charger supplies nothing, and with them a PD charger stays at 5 V.

**Charging while the fan runs.** The charger and the fan share P+. The fan's
load keeps the CC/CV charger from reaching its termination current, so the
cells sit at 4.2 V and STAT reads "charging" all night. Harmless now and then;
for a routine overnight top-up, click the dial off. Don't charge in a hot cab:
the 35E charges at 0–45 °C and the module has no temperature sensing.

**BMS.** Many 40 A "balance" boards are common-port (no C− pad): the charger
connects to P+ and P−. Their over-discharge cutoff (about 2.5–2.7 V per cell)
sits below the firmware's 3.3 V per cell, so the firmware cuts first. Balancing
is tens of mA and only near 4.2 V per cell: it keeps matched cells matched but
won't rescue a mismatched pack, so check all four cells read within 0.02 V of
each other before building it.

**Fan PWM drive.** The fan's pull-up may reach 5.25 V. Use the non-inverting open-drain buffer in the bench map to protect GP15 without changing firmware polarity. Insulate and secure the breakout separately; it is not in the enclosure model.

**After a low-battery cutoff, click the dial off.** The fan stops, but the Zero
keeps drawing about 15 mA, and a fan that doesn't stop at 0 % PWM keeps
turning slowly, until the BMS disconnects at about 10–11 V.

## RP2040-Zero Responsibilities (locked in)
1. **Fan speed**: Read dial (GP27) → generate ~25 kHz PWM on GP15 for the Noctua. Full CCW = hard OFF via the dial switch (Zero unpowered); any CW position boots straight into that speed.
2. **Battery monitoring**: Read pack voltage via divider on GP26 (ADC0) → estimate %, enforce low-voltage cutoff, show status on the WS2812.
3. **Charging management**: Detect charger status on GP13 → indicate charging on the WS2812, optionally pause the fan while charging.
4. **USB-C ports**: the Zero's own USB-C is the programming/data port (rear cutout + collar); the panel-mount USB-C is charge-only via the charger module. Keep the two ports' roles separate.
5. Optional: tach feedback on GP14, small OLED on spare GPIOs (battery %, charging, speed).
6. Low-power sleep when the dial is at minimum (fan effectively off but pack connected).

## Power Budget & Runtime (4S + MP1584 bucks)
- Fan at regulated 12 V: ~3.6 W max
- Zero + BMS + LEDs + buck losses: ~0.6–1.2 W (no Wi-Fi radio to feed)
- Conservative system total at full speed: **≈ 4.5–5.5 W**

**Runtime estimate (4S1P, 3500 mAh cells, ~52 Wh nominal / ~41 Wh usable):**
- Full speed (~4.6 W) → **~9 hours**
- 70 % speed (~2.2 W) → **~18 hours**
- 50 % speed (~1.5 W) → **~28 hours**

Verdict: 4S1P covers the 12-hour target for anything short of full-blast-all-day.
Go 4S2P (8 cells, ~380 g) only if you want 12+ h guaranteed at max speed.
Cell weight: ~48 g each → 4S1P ≈ 190 g.
**Note:** the base and sled fit 4S1P. 4S2P would need a taller base (a second
layer of cells where the BMS now sits) – keep the extra 4 cells as spares for now.

## Mechanical Layout (matches fan_housing.scad)
Since 2026-10-18 everything lives in the **base** under the fan; nothing sits
behind the fan but the head's duct, which since 2026-10-20 runs back over the
whole base. Positions are X across
(+X = left when facing the fan) and Z front to back, in mm; `models/assembly.scad`
with `view = "base_layout"` shows them from above.
- **Sled** (`models/battery_sled.scad`) on the bottom plate against the -X wall
  (X -67..17, Z 11..88): 4 cells side by side, axes front to back, lid screwed on.
- **On the sled's lid**: the 4S BMS (46 × 60 footprint at X -64..-18) and the 12 V buck.
  Measure the BMS on arrival: up to about 50 × 75 fits the lid beside the buck.
- **On the plate, +X side**, on foam tape:
  - the 5 V buck (X 20..37, Z 4..26), under the head;
  - the charger (X 18..43, Z 30..65), under the vent slots in the base's top, which open into the head's duct, so the fan draws air past it;
  - the Zero carrier on 4 M2 bosses (X 22.5..52.5, Z 66.5..96.5), its USB-C at the rear wall.
- **+X wall**:
  - the dial pot (Z 24): a ring inside makes the wall 3 mm under the nut, and the knob recess is cut from the outside;
  - the USB-C charge port (Z 46);
  - the screen button (Z 66), in a pocket with a floor, so a press bears on plastic, not glue.
- **Rear wall**: the Zero's USB-C cutout + strain-relief collar, and the **OLED pod**:
  a separate part on 2 screws, glass facing rear, which can be reprinted to fit the
  real module (`oled_*` parameters).
- **Fan cable**:
  - from whichever bottom corner it leaves the fan, along the groove across the cavity floor (there is no room beside the fan);
  - down through the slot in the head's floor and the base's roof (X 14..26);
  - to the F1 pigtail under the slot.
- Bottom plate: 4× M3 countersunk into inserts, vent slots under the charger, and two rear zip-tie bridges.

### Fan mounting
4× M3 × 30 from the front, through the fan's corner holes (105 mm pattern), into M3
heat-set inserts in the front faces of the head's four corner columns, which run
from the fan back to the rear grille, outside the blades. Run the bolts through the
Noctua's rubber anti-vibration pads if yours has them. The front grille is a
separate part and doesn't hold the fan.

## Assembly Notes
- Set both MP1584 outputs **before** connecting anything: 12.0 V (fan) and 5.0 V (Zero).
- Set the MT3608 to 12.0 V on the bench (bench use only – not installed in the fan).
- Keep high-current 12 V paths short; star-ground at BMS P-.
- Solder the sockets to the carrier with the Zero removed. Check for shorts before seating it.
- The dial switch carries full pack current on its switch contacts – fine for a
  ~0.5 A load, no relay needed.
- Charging works with the dial OFF (charger feeds the BMS directly).
- Never run the pack buck and the MT3608 into the fan without the 1N5819 diodes.
- Label the 4-pin header; key it if possible.
- Leave FL and FC out until their respective branches have been checked.
- Measure the charger's status pin before it goes anywhere near GP13 (above).
- Use stranded wire and strain-relieve leads near the perfboard without gluing the Zero into its sockets.
- Solder the OLED's wires; a pushed-on header works loose.
- A strip of 1 mm EVA foam under the sled's lid and at each end of the pack stops it rattling.
- Dial pot: snap off its small locating tab (or drill a hole for it), so its face sits flat on the wall's ring, and tighten the nut firmly.

### First power-up, in this order
1. Set both MP1584s on a bench supply, with nothing on their outputs: 12.0 V and 5.0 V.
2. Pack:
   - check that every cell reads 3.0–4.2 V, all within 0.02 V of each other;
   - connect the BMS's **B− first, then B1, B2, B3, B+ in order**, and disconnect in reverse: a wrong order can kill its balance chip;
   - the BMS output should read the pack voltage.
3. FL and FC out, dial OFF: connect the switch, VCC bus and bucks. After checking polarity and insulation, insert FL only. Switch on with the fan and Zero unplugged and verify 12 V and 5 V. Leave FC out until the charge circuit is verified separately.
4. Zero: bench-test it on USB first (`firmware/README.md`), then unplug USB before connecting the diode-protected 5 V feed.
5. Fan last. Then calibrate `BATT_CAL` against a multimeter.

## Verify on arrival (electrical)
- **Charger module**: set to 4S; its input spec (5 V only, or USB PD); its
  status pin's voltage while charging, when full and unplugged.
- **USB-C socket**: it brings out CC1/CC2, and has 5.1k pull-downs (fit them if not).
- **BMS**: the balance version; common-port or a separate C− charge pad.
- **Cells**: all four within 0.02 V of each other; whether they came with tabs.
- **RP2040-Zero**: verify 5V polarity and the programming disconnect.
- **MP1584 bucks**: set to 12.0 V and 5.0 V before anything is connected.
- **Fan**: whether it starts at low duty (`MIN_DUTY`), whether it stops at 0 %,
  and its PWM pin's voltage when powered with the pin unconnected.
- **WH138**: the switch's current rating (the load is under 0.5 A).

## Remaining Decisions
- Whether to include a small LED light bar like the commercial example

Firmware for the RP2040-Zero (PWM + ADC dial + battery sense + I2C OLED) is in
`firmware/`; see its README for the bench test and calibration.
