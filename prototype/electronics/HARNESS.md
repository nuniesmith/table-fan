# Prototype harness · four-boss plate

Six plugs release the bottom plate: P1, P2, S1, S2, S3 and F1. P3 stays on the plate and disconnects the Zero's external 5 V feed for programming. These are **inline connectors**, not the custom PCB's J numbers. B3, J3 and similar labels are holes on the [perfboard map](perfboard.html).

![Harness branch locations, rear at top](harness.png)

The dial is on the left. Callouts mark exits, not final plug positions.

**Use the 51 mm prototype base.** Preview `models/assembly.scad` with `view="base_layout"`. Run `python3 tools/check_geometry.py --harness-only`. The charge corridor has only 0.25 mm nominal separation from P1 and F1. Measure mated plugs, fuse holders and insulated bundles before printing.

With the cells out, pre-thread 2.5 mm ties through the four roof bridges. Restrain the fan jacket at X 29 near the slot, leaving a relaxed bend. Use loose reusable retainers for the service folds: power at X −52, signals at −31 and −10. Verify the folds can slide out without pulling on the connectors.

The fan's own cable is listed at 400 mm, about 230 mm more than it needs. The harness model leaves this spare out, but the 51 mm base has room for it: for example, three flat turns centred 43 mm above the plate near X 39, Z 64, with a 10 mm bend radius. Tie the coil clear of the plugs and vents. Do not cut the cable.

Mount the [fuse shelf](../../models/fuse_shelf.scad) on the **sled lid**, not the roof. Bond its foot at X −58 to −28, Z 80–86 with 0.5 mm insulating mounting tape. The shelf projects forward above the BMS. Strap both holders side by side through the two slots, FL forward, FC rearward. Keep the heads clear of the roof stops and screw heads. Check the bond and the gap underneath with the ties installed. Reject any fit that loads the BMS or traps the plate. Both fuses must travel with the sled.

[Harness CAD](../../models/harness.scad) estimates package sizes and shared routing space, not conductor continuity or wire-to-wire clearance. Five separate U shapes reserve slack without modelling the transitions. Dry-fit the bends, latch access and plate removal. Check restraint, vibration and cooling before mounting anything over the BMS.

## Buy or match these pairs

Use stranded copper. P1 and P2: one each 3- and 2-position locking wire-to-wire power pair (e.g. single-row Micro-Fit 3.0), contacts for 18 AWG. P3: one insulated single-pole locking disconnect for 22 AWG. S1–S3: one each 3-, 2- and 4-position miniature polarized signal pair (e.g. JST SM with 26 AWG contacts). F1: keyed PC PWM extension with the mating **male pins** on the plate. Use pre-crimped tails or the matching crimp tool. Check voltage, DC current, insulation diameter and mated dimensions for the actual parts. Never use interchangeable pairs for different voltages.

Mark both halves with the ID and pin 1. Use the manufacturer's **cavity numbers** on each half, not left-to-right wire order. If unmarked, assign numbers on the plate half and transfer them with the halves mated. Recess the live contacts (plate for P1, socket side for P2, buck side for P3). Verify pin-to-pin with a meter before power. Colours below are for new leads; label both ends of substitutions.

## Connector pinout and first cuts

Lengths in mm **per conductor**, plate tail + fixed tail. These are generous starting blanks, not dimensions to crimp blind. They include about 100 mm of removable service slack per wall run and allowance for stripping. Start with string, trim after a dry closure, then crimp. Keep the loop only as long as needed to lower the plate and reach the latch. Do not stuff excess into the cell bay.

| ID / cavity | Colour · AWG | Plate end | Other end | mm |
|---|---|---|---|---:|
| P1.1 | red · 18 | 2 A load fuse output | dial switch input | 180 + 100 |
| P1.2 | red with white stripe · 18 | switched splice SW+ | dial switch output | 80 + 100 |
| P1.3 | empty | no contact | no contact | — |
| P2.1 | red, USB label · 18 | charger IN+ | charge socket VBUS | 80 + 100 |
| P2.2 | black · 18 | charger IN− | charge socket GND | 80 + 100 |
| P3.1 | pink · 22 | 5 V buck OUT+ via D5 | B3, use short 26 AWG tail if needed | 90 + 55 |
| S1.1 | orange, 3V3 label · 26 | B5 | dial clockwise end | 130 + 105 |
| S1.2 | white · 26 | B6 | dial wiper | 130 + 105 |
| S1.3 | black · 26 | A5 | dial counterclockwise end | 130 + 105 |
| S2.1 | grey · 26 | J7 | button contact | 70 + 100 |
| S2.2 | black · 26 | J8 | opposite contact group | 70 + 100 |
| S3.1 | black · 26 | J6 | OLED GND | 110 + 120 |
| S3.2 | orange, 3V3 label · 26 | J5 | OLED VCC | 110 + 120 |
| S3.3 | violet · 26 | J4 | OLED SCL | 110 + 120 |
| S3.4 | white, SDA label · 26 | J3 | OLED SDA | 110 + 120 |
| F1.1 | black · 22 | protected ground splice G | fan GND | 135 + stock |
| F1.2 | yellow · 22 | 12 V buck OUT+ via D12 | fan +12 V | 120 + stock |
| F1.3 | green · 26 | B9 | fan tach | 130 + stock |
| F1.4 | blue · 26 | buffer Y | fan PWM | 90 + stock |

P1 carries **pack voltage** on both switch contacts when on. Identify the separate switch pair by continuity at the click. Never connect either to S1. At full clockwise the wiper should measure nearly zero ohms to S1.1. Follow OLED markings, not physical pin order. At the side USB-C socket verify one 5.1 kΩ pull-down each from CC1 and CC2 to socket GND for a passive 5 V sink. Don't duplicate existing resistors or assume this negotiates PD. Check the charger input current and source capability before use.

## Plate-only wiring

Use insulated crimp splices sized for the combined conductors. Keep the two fuses close to the protected positive source, accessible off the top of the BMS. Use DC-rated fuses with adequate interrupt capacity for the pack. Blank lengths include inline components; keep the unfused ends as short as possible.

| From → to | Colour · AWG | Start mm |
|---|---|---:|
| BMS P+ → load fuse FL (2 A) | red · 18 | 40 |
| BMS P− → G (protected ground distribution) | black · 18 | 90 |
| SW+ → 5 V buck IN+ / 12 V buck IN+ | red with white stripe · 18 | 75 / 140 |
| G → 5 V buck IN− / 12 V buck IN− | black · 18 | 140 / 90 |
| BMS charge positive → separate charge fuse FC → charger OUT+ | red, CHG label · 18 | 180 |
| BMS charge return → charger OUT− | black, CHG label · 18 | 180 |
| 5 V buck OUT− → B4 | black · 26 | 140 |
| SW+ → R1 (100 kΩ, 1%) at splice → B7 | brown · 26 after R1 | 150 |
| B8 → buffer A | blue, IN label · 26 | 110 |
| B5 branch → buffer VCC / A5 branch → buffer GND | orange, 3V3 label / black · 26 | 110 each |
| Optional isolated status collector → J9 / emitter → logic ground at B4 branch | violet, STAT label / black · 26 | 120 each |

- Fit D5 and D12 (1N5819) in their positive leads, bands toward P3 and F1 respectively. Heat-shrink each joint. Check both MP1584s share IN− and OUT− internally before relying on G for the fan return. Never route fan current through B4. Keep R1 insulated at the switched tap; the perfboard's 22 kΩ and 100 nF return to ground.
- Use the SN74LVC1G07 on an insulated breakout near F1, 100 nF VCC to GND and 10 kΩ A to VCC there. Tap the 3.3 V and ground leads **before** S1. No direct fan pull-up to GP15. Add OLED pull-ups at the module only if missing. Leave J9, R4 and both optional status jumpers open initially. No raw charger LED connection.
- Charging bypasses the dial, **not protection**. Common-port BMS: charge positive P+, return P−. Separate-port: use the manufacturer's charge terminals, typically shared positive and C−. Never bridge C− to P− through USB, status or another return. Check the charger's isolation and the BMS diagram first. Select FC against the verified maximum charge current, wire, connector and module ratings before connecting cells. The advertised 2 A is not a verified charge current.
- Keep the cell harness with the sled. From low to high potential label B− black, B1 brown (cells 1/2), B2 white (2/3), B3 blue (3/4), B+ red. These **BMS labels are not perfboard holes**. Use the supplied balance harness and BMS-specific connection sequence; do not infer pin order from colour. See [pack assembly](../../docs/BUILD.md#3c-the-battery-pack). No cell tap goes to the controller.

## Route and prove the fit

1. With no cells or USB, mark the plate front. Route P1 and S1 separately toward the front-facing dial lugs (Z 24). P2 exits beside the charger toward Z 46. S2 runs up the dial wall to Z 66. Stagger latches along the wall rather than stacking them under the pot. Keep power leads off the signal bundle.
2. Run S3 along the rear edge to the pod (X −27). Use the rear bridges at X 6 and 17, Z 93, for the display and perfboard leads respectively. Secure the harness, not connector latches. Keep the USB programming port and screw heads clear. Park P3 beside the perfboard so it can be unplugged before programming.
3. Feed the stock fan plug through the roof slot (X 14–26, Z 4–30) before mating F1. Keep the joint below the slot, clear of the grille and the 5 V adjuster. Route brown sense separately from PWM and switching nodes. Secure splices away from vents and sharp edges.
4. Dry-close without screws. Stop if the lid requires pressure, a wire can reach the fan, or insulation touches a screw or hot component. Lower the plate 100 mm, support it and unplug the six branches without pulling on solder joints. Adjust and label before trimming.
5. With power removed, check every cavity end-to-end, unused P1.3, polarity, switch isolation and no unintended shorts. Use the [bench checks](perfboard.html) with current limiting and no cells. At 15 V switched, expect about 2.70 V on C7 vs C2. Check 5 V and 12 V **before** their diodes and polarity after. Power down between loads. For USB programming remove external power and open P3. Dial OFF alone leaves the charger live.
