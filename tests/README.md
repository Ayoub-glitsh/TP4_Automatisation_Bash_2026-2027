# Tests

## Overview

`test_scripts.sh` is a self-contained automated test suite that verifies the
five TP4 scripts without touching any user files.

## How it works

1. All work is performed inside a `mktemp -d` temporary directory.
2. The directory is deleted automatically on exit (even after errors).
3. Each test prints `[PASS]` or `[FAIL]` with a description.
4. The final exit code is `0` only when every test passes.

## Running the tests

```bash
# From the repository root
bash tests/test_scripts.sh
```

Expected output on a clean installation:

```
=== Syntax check (bash -n) ===
[PASS] Syntax OK: diagnostic_poste.sh
[PASS] Syntax OK: controle_fichier.sh
[PASS] Syntax OK: tri_mensuel.sh
[PASS] Syntax OK: lot_bons_commande.sh
[PASS] Syntax OK: sauvegarde_service.sh

=== ShellCheck (optional) ===
  shellcheck not installed — skipping

=== Exercise 2 — controle_fichier.sh ===
[PASS] No argument → exit 1
[PASS] Non-existent target → exit 1
[PASS] Directory → warns about dossier
[PASS] Empty file → rejeté
[PASS] Valid file → 2 impayées detected
[PASS] Unreadable file → rejeté

=== Exercise 3 — tri_mensuel.sh ===
[PASS] bilan_T1.csv copied to Compta_Validee
[PASS] factures_avril.csv copied to Compta_Validee
[PASS] releve_banque.csv moved to Quarantaine_Vides
[PASS] note_interne.txt left untouched
[PASS] bilan_T1.csv permissions = 640

=== Exercise 5 — sauvegarde_service.sh ===
[PASS] No argument → exit 1
[PASS] Empty directory → exit 0 (cancelled)
[PASS] Archive created for Compta_Validee
[PASS] Archive permissions = 400
[PASS] historique_backups.log created

============================================
  Results: 16 passed, 0 failed
============================================
```

## What is tested

| Script | Cases covered |
|--------|--------------|
| All scripts | Syntax (`bash -n`) |
| All scripts | Static analysis (ShellCheck, if installed) |
| `controle_fichier.sh` | No argument, non-existent target, directory, empty file, valid file, unreadable file |
| `tri_mensuel.sh` | Non-empty CSV → Compta_Validee, empty CSV → Quarantaine_Vides, non-CSV ignored, permissions 640 |
| `sauvegarde_service.sh` | No argument → exit 1, empty dir → exit 0, archive created, permissions 400, log appended |

> **Note:** Exercises 1 and 4 are interactive (they write to `$HOME` or read from stdin)
> and are therefore covered by syntax check only. Test them manually.
