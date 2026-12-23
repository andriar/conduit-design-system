Bar icons (`ConduitBarIcon`, kit v7): the icon of a widget in the bar, drawn in dots instead of an icon-font glyph.

- **6 x 6 dots at a 2 px pitch = 12 px**, the bar's icon size, so every dot lands on a pixel. The 11 x 11 icons are for popups; at 12 px they blur into a grey square.
- **Only lit dots are drawn.** No dark grid behind the icon in the bar.
- **One pattern per state**, never a colour change: shield-off is an outline, shield-on has a lit centre; headphones-off has open cups, headphones-on has filled cups. When the state changes the dots morph (stepped, never eased).
- **Always the bar's foreground colour.** Not the accent, not red. A connecting or busy widget dims to 50 %.
- **Tooltip, hover, press and click** come from the bar's own button; a label such as "91 %" sits beside the icon on a horizontal bar and is dropped on a vertical bar (it stays in the tooltip).
- Popup header buttons use `ConduitIconButton`: a round 34 px button with an 8 x 8 dot icon (16 px, in proportion to the text beside it; `Glyphs.SMALL_ICONS`), lit dots only, 6 % tint on hover, 12 % pressed, 2 px ring on keyboard focus.
