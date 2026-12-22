# Exercises — Detailed Explanation

## Exercise 1: System Audit and Environment Check

### Objective
Verify the user environment before deploying an application.

### Key concepts
| Concept | Example |
|---------|---------|
| Environment variables | `$USER`, `$HOSTNAME`, `$HOME` |
| Bash-specific variables | `$RANDOM`, `$SECONDS` |
| Directory test | `[ -d "$path" ]` |
| Command substitution | `taille=$(du -sh "$HOME" \| cut -f1)` |
| Append redirection | `echo "..." >> file.log` |

### How it works
1. `SECONDS=0` resets the built-in timer.
2. The header is printed using `echo` with `$USER`, `$HOSTNAME`, `$HOME`, and `$RANDOM`.
3. `if [ -d "$archives" ]` checks whether the directory exists.
   - If yes → prints "already ready".
   - If no → `mkdir -p` creates it, then prints "initialised".
4. `du -sh "$HOME" 2>/dev/null | cut -f1` measures home size; `2>/dev/null` suppresses
   permission-denied messages from `du`.
5. `>>` appends to the log without erasing previous audit lines.

### Run
```bash
bash scripts/exercice-01/diagnostic_poste.sh
```

---

## Exercise 2: File Integrity and Permission Check

### Objective
Reject invalid, empty, or unreadable files before any accounting process runs.

### Decision tree

```
Argument missing OR path does not exist?  → error, exit 1
Target is a directory?                    → warning message
Regular file, non-empty, AND readable?    → count "Impaye" lines
Otherwise (empty or unreadable file)?     → reject message
```

### Key concepts
| Test flag | Meaning |
|-----------|---------|
| `-z "$1"` | String is empty (no argument) |
| `! -e "$1"` | Path does not exist |
| `-d "$1"` | Is a directory |
| `-f "$1"` | Is a regular file |
| `-s "$1"` | File size > 0 |
| `-r "$1"` | File is readable by current user |

### Run
```bash
bash scripts/exercice-02/controle_fichier.sh examples/ventes_mars.csv
```

---

## Exercise 3: Batch File Sorting with `for`

### Objective
Automatically sort incoming CSV files at month-end: archive valid ones, quarantine empty ones.

### Key concepts
| Concept | Code |
|---------|------|
| for loop over glob | `for fichier in Boite_Reception/*.csv; do` |
| Non-empty test | `[ -s "$fichier" ]` |
| Copy with permissions | `cp` then `chmod 640` |
| Move to quarantine | `mv "$fichier" Quarantaine_Vides/` |
| Extract filename | `nom=$(basename "$fichier")` |

### Permissions 640
```
rw-r-----
 6  4  0
```
- `6` (owner): read + write
- `4` (group): read only
- `0` (others): no access

### Run
```bash
# From your working directory containing Boite_Reception/
bash /path/to/scripts/exercice-03/tri_mensuel.sh
```

---

## Exercise 4: Controlled Generation with `while`

### Objective
Force the user to enter a valid integer (1–20) and generate numbered purchase-order files.

### Two-loop structure

**Loop 1 — validation:**
```bash
n=0
while [ "$n" -le 0 ] || [ "$n" -gt 20 ]; do
    read -p "Nombre (1 à 20) : " n
done
```

**Loop 2 — generation:**
```bash
i=1
while [ "$i" -le "$n" ]; do
    echo "Bon de commande N° $i ..." > "Bons_Commande/BC_2026_$i.txt"
    i=$((i + 1))
done
```

### Key concepts
| Concept | Detail |
|---------|--------|
| `read -p` | Display prompt and read input |
| `-le`, `-gt` | Arithmetic comparisons (≤, >) |
| `$((i + 1))` | Arithmetic expansion for increment |
| Regex test `=~` | `[[ "$n" =~ ^-?[0-9]+$ ]]` validates integer input |

### Run
```bash
bash scripts/exercice-04/lot_bons_commande.sh
# Enter -3 → refused
# Enter 50 → refused
# Enter 4  → accepted; generates BC_2026_1.txt … BC_2026_4.txt
```

---

## Exercise 5 (optional): Compressed and Logged Backup

### Objective
Create a reusable backup utility that validates its input, counts files, archives, locks, and logs.

### Workflow
```
1. Validate argument → must be an existing directory
2. Count regular files with for loop
3. If 0 files → cancel (exit 0)
4. tar -czf → create compressed archive
5. chmod 400 → lock archive read-only
6. >> historique_backups.log → append log entry
```

### Key concepts
| Concept | Code |
|---------|------|
| Argument validation | `[ -z "$1" ] \|\| [ ! -d "$1" ]` |
| Strip trailing slash | `dossier="${1%/}"` |
| Date in filename | `jour=$(date +%F)` |
| Archive creation | `tar -czf "$archive" "$dossier"` |
| Read-only lock | `chmod 400 "$archive"` |
| Append log | `echo "..." >> historique_backups.log` |

### Permissions 400
```
r--------
 4  0  0
```
- `4` (owner): read only
- `0` (group): no access
- `0` (others): no access

### Run
```bash
bash scripts/exercice-05/sauvegarde_service.sh Compta_Validee
```
