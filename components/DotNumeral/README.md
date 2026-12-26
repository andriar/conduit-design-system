The one big number of a view, drawn from a 5 × 7 dot font at the hero pitch of 7 units (`dot-pitch-hero`). Unlit dots stay visible in `dot-off`, light enough that lit dots read first.

- Glyphs: `0-9`, `-` (no data), `.`; one blank column between glyphs. Units (`MS`) are `label` text beside it.
- Colour is always `ink`. Never `signal`: a fault shows as `--`, not as a red number.
- Accessible name carries the plain value: "Latency 12 milliseconds".
- The widget keeps the same bitmaps in `Dots.js`.
