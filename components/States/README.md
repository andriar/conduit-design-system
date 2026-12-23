What a view shows when it has no content yet, or none to show, and how it says it is working. In the kit: `ConduitEmptyState` and the `busy` property of `ConduitIconButton` (kit v8).

| State | Mark | Title | Below it |
|---|---|---|---|
| Loading (first read only) | dashed ring, turning (the StatusLED "connecting" shape) | what is being read | nothing |
| Empty | 11 × 11 dot icon of the thing, `dim` | "No tunnels yet" | how to make the first one, and a button when the widget can |
| Unreachable | `cloud-off`, or an icon of the missing thing, `dim` | what cannot be reached | what to check, then the tool's own message, and "Try again" |

- Centred, 32 px mark, title in bold `ink`, one or two lines of `dim` text. No red: a state is not a fault.
- **Loading is for the first read.** Later refreshes keep the old content on screen.
- Never show "empty" before the first read has finished: it is a claim the widget cannot make yet.

## Working

A refresh or restart button the person pressed turns its icon in **quarter steps of 120 ms**, so the dots stay on the grid, and always completes a full turn, even when the answer is instant. Background polling turns nothing. A busy button ignores clicks and is not dimmed. The action of an empty or unreachable view is reachable from the keyboard: Enter presses it, and it shows the 2 px focus ring once a movement key has been used. With animations off the icon stays still.
