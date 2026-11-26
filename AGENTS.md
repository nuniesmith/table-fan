# AGENTS.md — table-fan

A battery-powered 120 mm table fan for the truck sleeper: 3D-printed enclosure (Ender-3 Neo) + electronics (Waveshare RP2040-Zero, 4S 18650 pack, MP1584 bucks, SSD1306 OLED). Design phase done 2026-10-18; the print queue is at **GATE B**.

## Shared context

Read the shared agent context first: `soul.md` and `memory.md` (especially §8) in the [agents repo](https://github.com/nuniesmith/agents). Start with `docs/PRINTING.md` (what to print, settings, what to order), then `docs/BUILD.md`.

## The print hold — overrides everything

- **Standing rule (Jordan, 2026-11-17): "I'll let you know when to print things."** No print starts without Jordan's word *for that print* — not a general go-ahead, not a finished previous print, not a clear bed. The 15-minute monitor cron only watches and reports.
- **Never print the old versions in `superseded/`.** Every start needs a **SHA-1 match against manifest v4**.
- The head print (#4, table time 28 h 09, 267 g) additionally needs the roommate's confirmation of **>300 g** on the spool. Print order and gates are in the runbook (memory.md §8); state lives in the monitor's `state.json`, not here.

## Traps already paid for

- The 4S pack (14.8–16.8 V) must **never** feed the Pico's VSYS (5.5 V max). A boost can't step 16.8 V down — the MP1584 bucks are the pack→fan choice.
- The dial pot is on **GP27** (GP12 has no ADC on the RP2040).
- Slicing profile (Ender-3 Neo, PLA 205/200 °C, bed 60 °C, 0.2 mm, 4 perimeters, 25% gyroid): the shared profile file is a *commented config dump* — loading it as-is silently falls back to defaults with **no bed heat**. De-comment and dedupe it first.
- Still to order: the 6×6 mm tactile button (not in the 2026-10-17 AliExpress order).
