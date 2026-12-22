# Screenshots

Place your terminal screenshots here to illustrate expected outputs.

## Naming convention

| Filename | Exercise |
|----------|----------|
| `ex1-first-run.png` | Exercise 1 — first execution (directory created) |
| `ex1-second-run.png` | Exercise 1 — second execution (directory already present) |
| `ex2-all-cases.png` | Exercise 2 — all four decision branches |
| `ex3-tri.png` | Exercise 3 — before and after sorting |
| `ex4-validation.png` | Exercise 4 — rejected inputs then accepted |
| `ex5-backup.png` | Exercise 5 — archive created and logged |

## How to capture a screenshot on Ubuntu

```bash
# Save the terminal output to a text file for reference
./scripts/exercice-01/diagnostic_poste.sh | tee docs/screenshots/ex1-output.txt
```

For actual PNG screenshots, use **GNOME Screenshot** (Print Screen key) or
the `scrot` command-line tool:

```bash
sudo apt install scrot
scrot docs/screenshots/ex1-first-run.png
```
