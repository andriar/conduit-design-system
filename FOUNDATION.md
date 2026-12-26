# Conduit Dot

Conduit's design language, rebuilt around one idea borrowed from Nothing's phones: **the dot is the signature**. Headline numbers, status lights, the bar icon and the texture of charts are drawn on a 6 px grid of round dots, in black, white and one red. Everything that must be read exactly (chart lines, axes, text) stays precise.

It replaces the old Conduit rules (quiet, theme-native, one filled button) with a stricter set. It keeps the parts that were right: tokens come from the Omarchy theme, one main action per view, destructive actions apart, say what went wrong and what to do.

## Principles

1. **Dots are the signature, not the law.** Use dots for what is a *state or a headline*: the hero number, the status light, the bar icon, the texture under a chart, gridlines, busy states. Use precise vector (a real line, real text) for what is *read exactly*: the chart line, axes, tooltips, body text. Test: if someone must read a value or a trend off it, it is precise; if it only has to say "ok / fault / this big", it is dots. No gradients, no shadows, no blobs.
2. **Black, white, and one red.** `ink` on `ground`, `dim` for the rest. `signal` appears only on a fault: the fault status light or alert icon, the chart's lost-sample band and restart marks, the single dot of a fault banner, and the large `!` of a tool that cannot be reached. Never on text, numbers, buttons or filled areas, so when red shows up the eye goes there. Never for "warning", "slow" or decoration.
3. **State is never colour alone.** Every state also has its own shape: lit dot = ok, ring = off, dashed ring = waiting, dot with a halo = fault. Red text always has a red dot beside it.
4. **One glance, one number.** A row shows at most one figure. A detail view leads with one big dot numeral; everything else supports it. A list has no hero: its header counts in text.
5. **Six is the unit of anything drawn in dots.** Charts and numerals are multiples of `dot-pitch` (6 px). Layout uses half steps of 3; see *Layout*.
6. **Two kinds of motion.** Dot content (numeral, status light, chart) changes in whole steps of `t-tick` (120 ms), like a display refreshing, never eased. UI geometry (rows, buttons, switch, views) uses short ease-out transitions, 80-180 ms, nothing over 300 ms. With Reduce Motion nothing animates. Details in *Motion and interaction*.
7. **Surfaces, not outlines.** Controls are soft `ink` fills (7 to 24 %), never borders. A ring only ever means keyboard focus: 2 px `ink`, drawn inside the surface of the row or form line it is on (1 px on a field that stands alone). One solid element per view: the primary pill button. A selected range is a stronger tint. Danger actions are quiet text, sit apart at the left, and ask twice.

## Colour

Two themes, same roles. The hex values are the reference "Nothing" look; the widget maps the roles onto Omarchy tokens so any theme works.

| Role | Omarchy token | Reference dark / light |
|---|---|---|
| `ground` | `Commons.Color.background` | `#000000` / `#f2f2f2` |
| `ink` | `bar.foreground` | `#ffffff` / `#0a0a0a` |
| `dim` | 65 % `foreground` over `background` | `#a0a0a0` / `#595959` |
| `group` | `foreground` at 7.5 %; on a light ground white at 75 % | `#1a1a1a` / `#fafafa` |
| `dot-off` | `foreground` at 16 % | `#2b2b2b` / `#cfcfcf` |
| `signal` | `bar.urgent` | `#ff3b30` / `#d71921` |

The accent colour of the old Conduit is gone. "On" is white (or black in light), the way a lit dot is.

Setting `appearance: nothing` in the widget forces the reference values regardless of the Omarchy theme; `appearance: theme` (default) uses the table.

## Dots and charts

- Pitch 6 px, diameter 3 px; the big numeral uses a pitch of 7 units (`dot-pitch-hero`). Unlit dots stay faintly visible in `dot-off` wherever the matrix is the display (the numeral).
- A chart is a **line chart with dot accents**, never a bar field of dots: the line is exact, the dots are texture (see LatencyChart). A dotted fill under the line (30 % ink), dotted gridlines with the scale printed on the left (`36 ms`, `18`, `0`), a dotted red band for lost samples.
- Keep the line honest: no smoothing, no area gradients, the scale on the y axis, the latest sample marked. Time labels at the start, middle and end.
- A **lost sample** breaks the line and fills the gap with a `signal` dot field. A **restart** is a dotted `signal` rule with one dot on top.

### Numerals

Drawn from a 5 × 7 dot font at the hero pitch of 7 units, one blank column between glyphs. The unlit matrix is `dot-off`, kept light enough that the lit dots read first in both themes. Glyphs needed: `0-9`, `-` (no data), `.`. Units (`ms`, `%`) are `dim` text next to it, not dots. The table lives in `Dots.js` of the widget (see the DotNumeral card for the bitmaps).

## Components

| Component | Use |
|---|---|
| DotNumeral | The one big number of a view, drawn in dots. |
| LatencyChart | Latency history in the detail view: precise line, dotted texture, crosshair on hover. |
| Spark | The last hour as a line, 30 units high, below the only connected row of a list. |
| EmptyState | Loading, empty and unreachable, in place of a list. |
| StatusLED | State of one VPN: ok, off, waiting, fault. |
| Switch | On/off. ON is filled `ink` with a `ground` knob; OFF is a soft `ink` tint (16 %) with an `ink` knob. No outline. 33 x 18 units; the area that takes the click is 6 larger on every side. |
| Button | Pill, 36 px. Primary = solid `ink`; secondary = `ink` tint 10 % (hover 16 %, press 22 %). |
| Header | `ConduitHeader`: the top line of every view. Title, short status beside it, icon buttons at the right; with `backText` it starts with a back button. |
| Form line | `ConduitFieldRow`: label left, bare field right, on the surface of its group. The focus ring goes around the whole line. |
| Setting line | `ConduitToggleRow` with `surface`: title, one line of explanation, a switch. |
| Message | `ConduitMessage`: the line below a list or form. An error has the red mark and `ink` text, anything else is `dim`; at most one button. |
| Field | `ConduitField`, a field on its own (search): radius 12, `ink` tint 7 % (hover 10 %, focus 12 %) with a 1 px `ink` ring only while focused. In a form use the form line. |
| Stat | Value in `ink` with its label in `dim` below, two side by side on the surface of the chart they belong to. No card of its own. |
| Surface | `ConduitSurface`: the fill behind the rows of one group. `first` and `last` round its ends; the keyboard ring is drawn inside it. |
| Icon | `ConduitIcon`: a line icon by name, for buttons and row marks. A sender without a known drawing gets its first letter on a small tile. |
| Bar icon | `ConduitBarIcon`: 14 x 14 square dots at a 1 px pitch (14 px), one pattern per state, lit dots only, always the bar foreground. Replaces icon-font glyphs in the bar. |
| Slider | A value on a line of dots, one dot per step. Unipolar or bipolar (zero dot larger). Snaps in whole steps, one write on release. |
| Equalizer columns | 5 to 10 dot columns, −10 to +10, drawn from the zero row. Value above, band below. The curve reads at a glance. |
| Segmented | One of 2 to 4 options on a track that fills its surface; the selected pill slides in 140 ms. Range and mode pickers. More options: a dropdown. |
| Battery | Dot numeral plus ten-dot gauge, for a view about one device. In a header the level is text ("84%"). Charging blinks the next dot; low turns the dots into rings, never red. |
| Folder and file icons | 11 × 11 dots, `ink` on transparent. See Places. |
| ListRow | `ConduitRow`: optional mark, name, short status, switch, on the surface of its group. Tap the row for detail. |
| BarGlyph | 9 × 11 dot shield outline in the bar: filled when connected, dim outline when idle, a red `!` inside on a fault. |

## Loading, empty and unreachable

A view with nothing to list says which of three things is true: **loading** (first read only, dashed ring turning), **empty** (what to do to get the first item) or **unreachable** (what to check, the tool's own message, "Try again"). Never claim empty before the first read finishes. A refresh the person asked for turns its icon in quarter steps and completes a full turn; background polling turns nothing. See the States card.

## Layout

These rules apply to every view of every plugin. A view that needs an exception changes this section first. Sizes are layout units, `Style.space(n)`: with the Conduit Dot theme (base font 13) a unit is 1.08 px on screen.

The rules changed in kit v11, after a readability review and a look at Nothing OS. Kit v12 adds the parts for forms, messages and headers. All five widgets are drawn to these rules:

| Widget | Since version | Kit |
|---|---|---|
| Docker | 0.6.0 | v11 |
| Notifications | 0.2.0 | v11 |
| VPN | 1.8.0 | v12 |
| Tunnel | 0.7.0 | v12 |
| Sony Headphones | 0.8.0 | v12 |

Each repo pins its own copy of the kit, so v11 and v12 can live side by side. A new view starts from v12.


- **One width.** Every popup is `panel-width`, 351 units (380 px). A plugin does not pick its own.
- **One outer padding.** 15 units, set on the panel. Groups fill the whole width inside it.
- **Spacing is 3, 6, 9, 12, 15, 18 or 24.** No other gaps or margins.
- **Rows that belong together share one surface** (`ConduitSurface`): rounded 15, no outline, a hairline between rows, 6 between groups. A project and its containers are one surface. A label sits above a group only when the group cannot name itself ("Today").
- **One line when one line is enough.** 33 units for a name with a short status at the right, 37 for a form line, 39 for the head of a group, 42 or more for a title with text below (45 in `ConduitRow`). Long names are cut, never the status.
- **Idle items share one surface, active ones may have their own.** Give a running item its own surface only when it shows more than one line (an address, a chart). The last used item comes first when nothing is active.
- **Every view starts with a header** (`ConduitHeader`): the title and, in text beside it, one short status: "VPN 1 of 3 connected", "WH-1000XM5 84%". Small dot numerals are slow to read. A drill-down has a back button and the name of the item.
- **Long lists have no hero.** What needs attention comes first, on its own surface, without a label. A fault row has a red mark and says in words what is wrong; that text may wrap to four lines.
- **One control per row.** A list row shows its switch. Other actions appear on the hovered or keyboard-selected row, stay reachable from the keyboard, and keep a fixed order, so no button lands where another one was. They take the place of the status. The row never changes height under the pointer, so a row with wrapped text keeps room for them.
- **Asking and working win over actions.** While a row asks for a second click or is busy, its status line stays in view and the other actions step aside.
- **Settings of the whole widget sit in the header** as a button that fills while it is on (Do not disturb). It stays there when the list is empty.
- **Messages go in one strip below the list or form** (`ConduitMessage`), outside the part that scrolls: what failed, what was copied, Undo. What the person just did in the popup is answered there, not with a notification.
- **Forms.** Label left (84 units), field right. Fields share one surface, switches the next; a section label only when the group cannot explain itself. Leave out fields that do not apply, instead of disabling them.
- **The cursor is always somewhere.** A form opens with the cursor in its first field. When that field goes away, the cursor moves to the first one that is left. Enter goes on or saves, Esc goes back.
- **Form actions share one row:** delete as quiet text on the left, save buttons on the right, the primary one last. The delete question replaces the word "Delete" in the same place, so it is one word ("Sure?", "Yakin?"). Check the row in every language: a longer question ran under the Save button in Indonesian.
- **Type.** Adwaita Sans. What you read first is `Style.font.subtitle` (14 px), everything beside or below it `Style.font.body` (13 px). Nothing smaller.
- **Dots** are for moments large enough to read as dots: the hero numeral of a detail view, empty and unreachable states, the status light, sliders, chart texture and the 14 x 14 bar icons. Buttons and row marks are line icons (`ConduitIcon`, 1.6 px line in an 18 px box).
- **Height.** A view fits in `panel-max-height` (552). Only a list of the user's own items may scroll.

**Review before merging a view:** left and right edges line up; no spacing outside the scale; the width is `panel-width`; it was seen in a dark and a light theme; every state (nothing, one, several, fault) has been looked at; the screenshot in the repo shows the current look. The plugin's `scripts/layout-check.sh` covers width and spacing.

## Views

- **List.** Header (name, count, add). What needs attention, then each connected item on its own surface: status light, name with address and time, latency, switch; the last hour as a line below it when it is the only one. The rest share one surface, one line each. Settings and other actions appear on hover or keyboard selection.
- **Detail.** Header (back, name, settings), then the numeral with status light, state and address on one surface; the range control (15 min / 1 h / 24 h), LatencyChart and two stats on the next; one action. The stats follow the selected range ("Lost · 1 h").
- **Connecting and rejected.** Connecting: dashed-ring light, "Connecting...", no chart. Login rejected: said in the message below the list, with a button to the settings of that item. Neither uses red text.
- **Settings.** Header (back, name), fields on one surface, switches on the next, then `Delete`, `Save` and `Save & connect` (the one solid button) in one row.
- **Fault.** The same views. In a list the row has the red alert mark, in the detail view the light gets its halo. The lost stretch becomes a red dotted band, one sentence explains, and `Reconnect now` becomes solid. Numbers and text stay `ink`.
- **One device** (Sony Headphones). The header names the device and its battery. One surface per subject: noise control with its level and switches, then the equalizer with its preset. No device: the header and an empty state.

## Motion and interaction

Two layers. **Geometry** (panels, rows, buttons, view changes) uses short ease-out transitions. **Dots** (numeral, LED, chart) change in whole ticks of `t-tick` and are never eased. In the widget every duration goes through `Style.duration()`, so it is 0 when the user turns animations off, and easing is `Easing.OutCubic` or the shell's `easeOut` bezier. Entrances take about 180 ms, exits about 120 ms. Scale starts at 0.97, never at 0.

### Element states

| Element | Hover | Pressed | Focus (keyboard) |
|---|---|---|---|
| Row | `ink` 6 % over its surface, fade 90 ms | no change: the surface is shared, so a row does not scale | 2 px `ink` ring inside the surface, instant |
| Switch | OFF tint 16 % to 24 % | knob stretches, 80 ms | the ring of its row |
| Primary button | fill 88 % `ink` | fill 76 % `ink` + scale 0.97 | 2 px `ink` outline |
| Secondary button | tint 10 % to 16 % | tint 22 % + scale 0.97 | same outline |
| Form line | none | none | 2 px `ink` ring around the whole line, instant |
| Icon button (30 units, 22 to 26 inside a row) | round background `ink` 10 % | 16 % + scale 0.97 | same outline, round |
| Any, disabled or busy | no hover | no press | not focusable; 45 % opacity |

A toggled switch slides its knob in 140 ms (ease-out) while the track fill fades in 120 ms. A busy switch blinks its knob in 2 ticks.

### Transitions

- **List to detail, and back.** The incoming view fades in over 180 ms, slides 12 px from the side it came from and scales 0.97 to 1. The outgoing view fades out over 120 ms. Back reverses the direction. Opening the popup itself and keyboard navigation inside it do not animate.
- **Range control.** The selected pill slides to the new segment in 140 ms; the chart redraws in 2 ticks.
- **Chart hover or keyboard focus.** The crosshair snaps to the nearest sample in whole steps, no easing. The tooltip card fades in over 90 ms and out over 120 ms.
- **Dot morph (numerals and icons).** Content made of dots never crossfades: it morphs dot by dot (see below).
- **Success.** When a reconnect succeeds, one ring grows on the LED from 12 to 24 px and fades out over 280 ms, once. No sound.

### Dot morph

Applies to every numeral (5 x 7 grid) and every icon (11 x 11 grid): `1` to `2`, play to pause, shield to shield-alert.

- Compare the old and new pattern. **Only dots whose on/off state differs animate**; unchanged dots stay still.
- A changed dot flips in 2 steps of `t-dot-flip` (60 ms): step 1 shrinks to `s-dot-flip` (0.4) in `dot-off` colour, step 2 grows back to 1 in the new state (on = `ink`, off = `dot-off`). Stepped, never eased.
- Columns start left to right, `t-dot-stagger` apart. Numerals (5 columns): 40 ms, so the last column starts at 160 ms. Icons (11 columns): stagger = min(40, 160 / (columns - 1)) ms, about 16 ms. Total is never more than `t-morph-max` (280 ms).
- **No queue.** A value that changes often (latency) must not queue morphs. A new value restarts from the dots as they are now, and if values arrive faster than the animation, the dots skip straight to the latest one.
- Reduce Motion: the pattern swaps instantly.

### Ambient light

Only while the popup is open. Closed, the widget runs no timers, and the bar glyph is always static: a fault shows as a shape, not as an animation, so an idle bar costs nothing.

- **Connected LED** breathes in 4 steps of 700 ms (halo alpha 0.10, 0.16, 0.22, 0.16, in `ink`).
- **Healthy numeral** has a very faint radial `ink` glow behind it, at most `a-glow` (0.10). A fault has no glow: red stays on the LED, the chart marks and the banner dot.
- **Connecting.** The dashed ring advances 1/8 turn every 125 ms.
- **Fault LED.** The halo steps out and back over `t-blink` (1 s).

### Reduce Motion

Every animation above, including the dot morph, becomes an instant change of state. Breathing and blinking stop and show their final look (steady halo on a connected LED, dashed ring on a connecting one, halo out on a fault).

### Do not

- No bounce, overshoot or ease-in. No easing at all on dots, and no crossfade of a numeral or icon: morph the dots that differ.
- No looping decoration while the popup is closed, and none in the bar.
- Nothing longer than 300 ms; exits shorter than entrances.
- Do not animate what a keystroke opens many times a day.
- Do not start a scale from 0, and do not animate colour changes of text.

## Copy

- Sentence case everywhere, also for section, axis and stat labels. No trailing period on labels and buttons.
- A confirm question is one word in the place of the action it confirms ("Sure?").
- A state label is short ("Not responding"); a banner explains ("The tunnel is up but nothing passes").
- Say what is happening, not a countdown the code does not have: "Reconnecting...", never "in 4 s".
- Faults say what and what to do: "The tunnel looks connected but nothing passes. Reconnecting automatically."

## Accessibility

- Text 4.5:1 or better (`dim` is 6:1). Red text is always paired with a red dot and a word.
- Every graph and numeral has an `aria-label` / `Accessible.name` with the plain value ("Latency 12 milliseconds") and, for a graph, a one-line summary ("steady, 1 restart in the last hour").
- Hit targets in the widget: rows and the switch are at least 33 units; header buttons are 30, buttons inside a row at least 22.

## Implementation notes

- Dots (numeral, LED, bar glyph, chart texture) come from one QML `Canvas` helper; no dot font is shipped. Chart lines use `Shape`/`Canvas` paths with the same theme colours.
- Sampling: ping every refresh (3 s), keep the last 24 h at 1-minute averages in `~/.local/state/omarchy-conduit/` (ring buffer, ~1,440 numbers per VPN).
- A VPN whose probe is `unknown` shows no graph: a dim line "No address to measure", never an empty matrix.

## What changed from the old Conduit rules

| Old | New |
|---|---|
| Quiet, short labels | Same, plus numbers are dots |
| Theme accent for active | `ink` for active; no accent |
| `urgent` for errors | `signal`, now only for faults |
| 52 px rows, 380 px popup | 33-unit rows on shared surfaces, 380 px popup |
| Gear on every row | Settings in the detail header, and on the row only on hover or selection |
| Switch track fills with accent | Switch fills with `ink` |

## Places: folders and file types

The `ConduitDot` icon theme (GTK and Qt, inherits Adwaita for the rest) draws folders and file types on the same 11 × 11 dot grid as the widget icons. A plain folder is the outline; special folders carry a 5 × 5 glyph inside (Documents lines, Download arrow, Music note, Pictures hill, Videos play, Templates frame, Share arrows). Home, Desktop and Trash have their own shapes. File types use the sheet shape with the same glyphs (text, PDF, zip, audio, video, executable). Dots are `ink` (#ececec) with the unlit grid at 14 %.

## App icons

The `Conduit Dot` Omarchy icon set redraws every app icon as a dot icon on a `surface` tile (radius 116 of 512). Apps with a known category get a pictogram (terminal, browser, chat, editor, folder, player, lock); the rest get their first two letters in a 5 × 7 dot font.

## Omarchy theme

The theme ships a palette and a `shell.toml` so the chrome follows this system: filled controls (normal 8 %, hover 14 %, focus 12 % + 1 px ring at 70 %, selected 18 %), a 1 px popup frame at 12 % white, popup padding 18, row gap 10, base font 13. Only `red` (#d71921) is saturated; the other accents are desaturated greys. A theme hook keeps the ConduitDot icon theme, because Omarchy resets icons to Adwaita on each switch.

## Sliders, equalizer and mode pickers (Sony Headphones)

The Sony Headphones widget needs four controls the VPN and Tunnel widgets do not have. This is how each maps to the kit:

| Need in the widget | Component | Notes |
|---|---|---|
| Ambient level 0 to 20 | Slider, unipolar | value shown right, written on release |
| Equalizer band −10 to +10 dB | Slider, bipolar (list) or Equalizer columns | columns for 5 to 10 bands |
| Noise control: Noise canceling, Ambient, Off | Segmented | fills the surface; a long label widens its cell |
| Equalizer preset | Dropdown, at the right of the "Equalizer" line | more than 4 presets; moving a band switches to Custom |
| Voice focus, Speak to chat | Switch | as everywhere |
| Battery | text | beside the name in the popup header, and in the tooltip |

Rules that carry over: values are read as numbers next to the control; dots move in whole steps and never ease; the headset gets one write per gesture; focus is a 2 px `ink` ring; nothing is red unless something is broken.
