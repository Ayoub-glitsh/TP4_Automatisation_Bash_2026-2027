# Screenshots — Animated SVG terminals

Each file is a self-contained animated SVG that plays directly inside GitHub's
Markdown renderer without any external dependency.

## Files

| File | Exercise | Cases shown |
|------|----------|-------------|
| `ex1-first-run.svg` | Exercise 1 | 1st execution — `Archives_Compta` created, log entry appended |
| `ex1-second-run.svg` | Exercise 1 | 2nd execution — directory already exists, 2 log entries cumulated |
| `ex2-all-cases.svg` | Exercise 2 | All 4 branches: missing arg, directory, empty file, valid file, unreadable file |
| `ex3-tri.svg` | Exercise 3 | Before/after: non-empty CSV → Compta_Validee (640), empty → Quarantaine_Vides |
| `ex4-validation.svg` | Exercise 4 | Input validation loop (-3 refused, 50 refused, 4 accepted), 4 files generated |
| `ex5-backup.svg` | Exercise 5 | No arg → exit 1, empty dir → exit 0, valid dir → archive 400 + log |

## How animations work

Each SVG uses pure CSS `@keyframes` — no JavaScript.  
Lines appear one by one with staggered `animation-delay` values, then fade out
and loop, simulating a live terminal session.

```css
@keyframes appear {
  0%,4%   { opacity: 0; }   /* hidden at start  */
  7%,88%  { opacity: 1; }   /* visible           */
  95%,100%{ opacity: 0; }   /* fade out at end   */
}
```

## Colour scheme (Dracula)

| Class | Colour | Used for |
|-------|--------|----------|
| `.g` | `#50fa7b` | Prompt username, OK messages |
| `.c` | `#8be9fd` | Path, directory names |
| `.y` | `#f1fa8c` | Headers, warnings |
| `.p` | `#bd93f9` | Variables, special values |
| `.r` | `#ff5555` | Errors, alerts |
| `.m` | `#6272a4` | Comments, muted text |
| `.w` | `#f8f8f2` | Normal output |
