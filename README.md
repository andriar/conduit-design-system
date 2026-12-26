# Conduit Dot design system

The design language behind the Conduit family of [Omarchy](https://omarchy.org) bar widgets and its theme. Its idea: **the dot is the signature**. Headline numbers, status lights, icons and the texture of charts are drawn on a grid of round dots, in black, white and one red. What must be read exactly (chart lines, axes, text) stays precise.

This repository is the source of truth. The plugins and the theme take their rules from here.

## What is here

| Path | What it is |
|---|---|
| [`FOUNDATION.md`](FOUNDATION.md) | Principles, colour roles, dots and charts, components, views, motion, accessibility, copy. Start here. |
| [`tokens.json`](tokens.json) | Colour (dark and light), type, spacing, radius, timing and state tokens. |
| [`assets/Icons/icons.json`](assets/Icons/icons.json) | The dot icon set. |
| `components/<Name>/README.md` | One short spec per component. |
| `components/<Name>/preview.html` | The component drawn in a browser. Open the file; no server needed. |

## Components

[BarGlyph](components/BarGlyph) · [BarIcons](components/BarIcons) · [Battery](components/Battery) · [Controls](components/Controls) · [DotNumeral](components/DotNumeral) · [EqColumns](components/EqColumns) · [Form](components/Form) · [Icons](components/Icons) · [Interaction](components/Interaction) · [LatencyChart](components/LatencyChart) · [ListRow](components/ListRow) · [Places](components/Places) · [Segmented](components/Segmented) · [Slider](components/Slider) · [Spark](components/Spark) · [StatusLED](components/StatusLED) · [States](components/States) · [Theme](components/Theme)

`components/Cover` is the cover page of the previews and has no spec.

## The rules in short

- Dots are for states and headlines. A real line and real text are for what is read exactly.
- Black, white and one red. Red only means fault, on the few marks that `FOUNDATION.md` lists.
- Surfaces, not outlines.
- State is never colour alone.

## Who uses it

| Repo | Uses |
|---|---|
| [omarchy-conduit-vpn](https://github.com/andriar/omarchy-conduit-vpn) | the dot kit (`Conduit*.qml`), pinned by `ui.lock` |
| [omarchy-conduit-tunnel](https://github.com/andriar/omarchy-conduit-tunnel) | the same kit |
| [omarchy-conduit-sony-headphones](https://github.com/andriar/omarchy-conduit-sony-headphones) | the same kit |
| [omarchy-conduit-dot-theme](https://github.com/andriar/omarchy-conduit-dot-theme) | palette, wallpapers and icons |
| [omarchy-conduit](https://github.com/andriar/omarchy-conduit) | installer; links here |

The QML kit still lives in the plugins and is synced between them. Generating it, and CSS variables, from `tokens.json` is the next step and is not done yet.

## Checks

```
bash scripts/check.sh      # JSON is valid, every component has a spec and a preview
bash scripts/hygiene.sh    # no secrets, personal e-mail addresses or private names
```

Both run in CI on every pull request. The previews load two web fonts (Space Mono, Doto) from Google Fonts and fall back to a system monospace font offline; they load nothing else.

## Contributing

Change `main` only through a pull request. When you add a component, add its folder with a `README.md` and a `preview.html` and list it above. Use made-up sample data in previews (for example "Office VPN", `10.0.0.1`, `example.com`), never real names or addresses.

## Licence

MIT, see [`LICENSE`](LICENSE).
