Equalizer columns (`ConduitEqColumns`): the whole equalizer as one dot matrix. One column per band, 21 rows for −10 to +10 dB, drawn from the zero row outward. The shape of the curve reads at a glance, which a stack of sliders does not do.

- **Use it for 5 to 10 bands.** With more bands, or on a narrow popup, use a list of horizontal sliders (`Slider`, bipolar) with the band name on the left and the value on the right.
- **Per column:** drag up and down, or focus it and use ↑ ↓ (PageUp and PageDown ±5). The columns share the width. Row pitch 6 units, so all 21 rows fit in 136. The value is one large dot (9 units), the dots that lead to it from zero are 4, unlit ones 3 at 30 %, the zero row at 60 %.
- **Precision:** one step is 6 units, which is small for a mouse. The arrow keys move exactly 1 dB, and the value above the column changes while dragging.
- **Value above, band below each column.** The value is `ink`, `dim` at 0; the band name is `dim`, sentence case ("Bass", "2.5 kHz").
- **Preset above,** at the right of the "Equalizer" line: a dropdown, because there are more than four. Moving a band switches it to Custom, as the headset's phone app does. Choosing a preset moves the columns one after another, 40 ms apart, each flipping in whole ticks (the dot morph rule).
- **One write per drag.** The widget sends the band values when the pointer is released, not while it moves.
- **Reduce Motion:** a preset change swaps all columns at once.
