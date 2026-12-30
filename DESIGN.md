# Design

vespertine-84 is one drive in two moods. Nightdrive is neon on a midnight sky. Daybreak is the same city in its first morning light, with the neon turned into ink on warm paper.

Both flavors use the same roles. A color means the same thing in every tool, whether it's dark or light. The values are in [`palette.lua`](lua/vespertine/palette.lua).

## Colors

| Color | Interface | Code |
|---|---|---|
| Pink | Focus and the selected item | Keywords |
| Cyan | Links, normal mode | Functions |
| Purple | Second accent, such as the tmux session name | Types, preprocessor |
| Green | Added, success, insert mode | Strings |
| Orange | Conflicts, the current search match | Constants, numbers |
| Yellow | Warnings, search matches | Attributes, escapes |
| Red | Errors, deleted, replace mode | Exceptions, tags |
| Blue | Information, changed, folders | Modules |
| Teal | Hints, untracked | Built-in functions |
| Peach | Inline code in notes | Parameters |

## Text

| Role | Used for |
|---|---|
| `fg` | Main text, variables |
| `fg_secondary` | Operators, punctuation, properties, status lines |
| `fg_muted` | Anything that can wait, such as inactive tabs |
| `comment` | Comments |
| `line_number` | Line numbers, decoration only |

## Backgrounds

| Role | Used for |
|---|---|
| `bg_deep` | The lowest layer, such as the empty part of a tab bar |
| `bg_sidebar` | Sidebars and status lines |
| `bg` | The main area |
| `bg_float` | Floating windows, code blocks |
| `bg_popup` | Menus |
| `bg_highlight` | The current line |
| `bg_selection` | Selected text |

## Rules

- Pink shows where you are. Use it for one thing at a time.
- Keep everything that isn't focused quiet: muted text and thin borders.
- In the interface, red means an error or something deleted, and green means success or something added. Don't use them as decoration.
- Take colors from the palette by role. Don't pick them by eye or write hex codes by hand.
- A new flavor keeps the roles and changes the colors. It needs a retro name.

## Readability

vespertine-84 keeps the vibrant colors of 1980s retro-futurism without giving up readability.

### Nightdrive

A deep ultraviolet canvas provides the foundation for vibrant, high-contrast syntax highlighting. Saturated accent colors draw attention to meaningful code structures, while subdued interface elements minimize visual distraction.

### Daybreak

A warm ivory canvas paired with rich, carefully darkened pigments preserves the visual identity of Nightdrive. Colors maintain their semantic meaning without relying on excessive brightness or saturation.

### Contrast

Both flavors target the WCAG AA contrast of 4.5:1 for normal text.

| Metric | Nightdrive | Daybreak |
|---|---|---|
| Primary foreground | 15.89:1 | 14.43:1 |
| Minimum for syntax | 5.50:1 | 5.17:1 |
| Minimum on the cursor line | 4.88:1 | 4.56:1 |
| Minimum for diagnostics | 5.41:1 | 4.54:1 |

On selected text, a few colors fall slightly below this, to about 4:1.

These ratios reflect the tested palette combinations, rather than a comprehensive accessibility certification.

Decorative elements, such as inactive line numbers and indentation guides, intentionally use lower contrast to preserve visual hierarchy.
