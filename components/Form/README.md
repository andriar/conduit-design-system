The parts of a form view (kit v12): `ConduitHeader`, `ConduitFieldRow`, `ConduitToggleRow` on a surface, and `ConduitMessage`.

- **Header** (33 units): back button, name of the item, icon buttons at the right. In a list view it has no back button and a short status beside the title. A long title is cut, the status is not.
- **Form line** (37 units): `dim` label of 84 units, then a bare field that fills the rest. A second, short field (a port) sits at the right end. The focus ring goes around the whole line, not around the field.
- **Groups:** fields share one surface, switches the next, 6 units apart. Fields that do not apply are left out.
- **Setting line:** title, one line that says what the current choice does, a switch.
- **Message** (below the form): an error has the red alert mark and `ink` text; a result ("Copied") is `dim`. At most one button. Red text is never used.
- **Actions**, one row: `Delete` as quiet text at the left, then the secondary and the primary button. The delete question is one word in the place of "Delete" ("Sure?"), so it cannot reach the next button in any language.
- **Keyboard:** the first field has the cursor when the form opens. Enter goes to the next field or saves, Esc goes back. If the focused field goes away, the cursor moves to the first one that is left.
