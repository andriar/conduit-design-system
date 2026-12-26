One item of a list (`ConduitRow`, kit v12), on the surface of its group. From the left: an optional mark, the name with an optional second line, a short status, the switch.

- **One line** (33 units) for an idle item: name, then its kind or port in `dim`. **Two lines** (45) when there is more to say, such as an address and a time online.
- **Surface:** rows of a group share one, with a hairline between them. `first` and `last` round its ends. No card per row, no left bar, no accent tint.
- **Mark:** a StatusLED for an item that is on or connecting, a red alert icon for a fault. Idle rows have none, so their names line up with the edge.
- **Status at the right:** `value` in `ink` ("23"), `meta` in `dim` ("ms", "WireGuard"). A long name is cut, the status is not.
- **Fault:** the second line says what is wrong and what to do, and may wrap to four lines (`wrapDetail`).
- **Hover or keyboard selection:** the row's other actions take the place of the status. A row never changes height for this. While it is busy the status stays.
- Tapping the row opens its detail or its form; only the switch toggles.
- Keyboard selection is a 2 px `ink` ring inside the surface.
- `below` adds content to the same surface: a Spark, or the buttons of a fault.
