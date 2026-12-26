Segmented control (`ConduitSegmented`): pick one of 2 to 4 options. It is the range control of the VPN detail view and the mode picker of the headphones (Noise canceling, Ambient, Off).

- A pill-shaped track (`ink` 6 %) holds the options; the selected option sits on a pill of `ink` 20 %. No outlines.
- The pill slides to the new option in 140 ms with the standard ease-out. Reduce Motion: it jumps.
- **Width:** it fills the surface it is on (kit v12). Each cell is as wide as its label needs, plus an equal share of what is left. A long label ("Noise canceling") widens its own cell.
- Labels are sentence case, 13 px, `dim`; the selected one and the hovered one are `ink`, the selected one bold. Height 36 units, the pill 30. Choosing an option moves no label.
- Left and Right move and select (roving focus); only the selected option is in the tab order. Role `radiogroup` with `radio` options.
- Do not use it for more than 4 options (use a dropdown, as the equalizer presets do) or for on/off (use the switch).
