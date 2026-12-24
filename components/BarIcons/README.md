Bar icons (`ConduitBarIcon`, kit v7): the icon of a widget in the bar, drawn in dots instead of an icon-font glyph.

- **14 x 14 square dots at a 1 px pitch = 14 px**, so every dot lands on a pixel and the shape stays readable.
- **Only lit dots are drawn.** No dark grid behind the icon in the bar.
- **One pattern per state**, never a colour change: shield-off is an outline, shield-on has a lit centre; headphones-off has open cups, headphones-on has filled cups. When the state changes the dots morph (stepped, never eased).
- **Always the bar's foreground colour.** Not the accent, not red. A connecting or busy widget dims to 50 %.
- **Tooltip, hover, press and click** come from the bar's own button; a label such as "91 %" sits beside the icon on a horizontal bar and is dropped on a vertical bar (it stays in the tooltip).
- Popup header buttons use `ConduitIconButton`: a round 34 px button with a 16 x 16 icon of square 1 px dots (`Glyphs.SMALL_ICONS`), lit dots only, 6 % tint on hover, 12 % pressed, 2 px ring on keyboard focus.
