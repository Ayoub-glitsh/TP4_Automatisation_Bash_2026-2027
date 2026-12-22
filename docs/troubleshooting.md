# Troubleshooting

A reference for the most common errors encountered when running the TP4 scripts.

---

## Permission denied

**Symptom**
```
bash: ./diagnostic_poste.sh: Permission denied
```

**Cause**  
The script does not have the execute bit set.

**Solution**
```bash
chmod +x scripts/exercice-01/diagnostic_poste.sh
# Or for all scripts at once:
find scripts/ tests/ -name "*.sh" -exec chmod +x {} \;
```

---

## command not found

**Symptom**
```
bash: shellcheck: command not found
```

**Cause**  
The tool is not installed.

**Solution**
```bash
sudo apt update && sudo apt install shellcheck
```

For `tar`, `grep`, `du` (should never be missing on Ubuntu):
```bash
sudo apt install coreutils grep tar
```

---

## No such file or directory

**Symptom**
```
Erreur : Argument manquant ou cible introuvable
```
or
```
Boite_Reception/*.csv: No such file or directory
```

**Cause**  
You are running the script from the wrong directory, or the required input
directory / file does not exist yet.

**Solution**
- Always `cd` to your working directory (e.g. `~/TP4_SE`) before running scripts
  that expect relative paths like `Boite_Reception/`.
- Create the expected directory first:
  ```bash
  mkdir -p Boite_Reception
  echo "Donnees valides" > Boite_Reception/bilan_T1.csv
  ```

---

## Syntax error

**Symptom**
```
scripts/exercice-02/controle_fichier.sh: line 34: syntax error near unexpected token `fi'
```

**Cause**  
A `then`, `do`, `fi`, or `done` keyword is missing or misplaced.

**Solution**  
Run `bash -n` to check syntax without executing the script:
```bash
bash -n scripts/exercice-02/controle_fichier.sh
```

A silent return (exit 0) means the syntax is correct.

---

## Relative path issues

**Symptom**  
Scripts produce unexpected results when called from a different directory.

**Cause**  
Scripts like `tri_mensuel.sh` and `sauvegarde_service.sh` resolve paths relative
to the **current working directory**, not the script's location.

**Solution**  
Always run them from the directory that contains `Boite_Reception/`:

```bash
cd ~/TP4_SE
bash ~/tp4-automatisation-bash/scripts/exercice-03/tri_mensuel.sh
```

---

## File not readable (chmod u-r)

**Symptom**
```
Fichier rejeté (vide ou illisible)
```

**Cause**  
The `-r` test in `controle_fichier.sh` fails because the owner's read bit was removed.

**Solution**
```bash
chmod u+r ventes_mars.csv
```

**Note:** If you are running as `root`, the `-r` test always succeeds regardless of
file permissions. Test with a regular user account.

---

## Archive already exists and is read-only

**Symptom**
```
tar: archive_Compta_Validee_2026-12-22.tar.gz: Cannot open: Permission denied
```

**Cause**  
`sauvegarde_service.sh` applied `chmod 400` to the archive on the first run.
Running the script a second time on the same day tries to overwrite a read-only file.

**Solution**  
Either remove the existing archive or rename it before running again:
```bash
rm archive_Compta_Validee_2026-12-22.tar.gz
```

To support multiple daily backups, you could add the time to the filename — but that
modification is intentionally left out of this TP to keep the exercise straightforward.

---

## while loop runs forever (Exercise 4)

**Symptom**  
The script keeps asking for a number even after a valid input.

**Cause**  
Most likely a copy-paste issue where `i=$((i + 1))` is missing inside loop 2,
or the variable name in the condition does not match the variable being updated.

**Solution**  
Check that the counter variable is incremented inside the loop:
```bash
while [ "$i" -le "$n" ]; do
    # ... generate file ...
    i=$((i + 1))   # ← this line must be present
done
```

---

## Tests fail with "stat: illegal option"

**Symptom**  
```
stat: illegal option -- c
```

**Cause**  
You are running on macOS, which uses BSD `stat` instead of GNU `stat`.

**Solution**  
This project targets **Ubuntu/GNU Linux**. Use a Linux system or WSL on Windows.
