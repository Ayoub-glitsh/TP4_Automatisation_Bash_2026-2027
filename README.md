




# TP4 — Automatisation complète en Bash

![Bash](https://img.shields.io/badge/Shell-Bash-4EAA25?logo=gnubash&logoColor=white)
![Linux](https://img.shields.io/badge/OS-Linux-FCC624?logo=linux&logoColor=black)
![Ubuntu](https://img.shields.io/badge/Ubuntu-24.04_LTS-E95420?logo=ubuntu&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-blue.svg)
![Status](https://img.shields.io/badge/Status-Complete-brightgreen)

> A collection of practical Bash scripting exercises covering system auditing,
> file validation, file permissions, loops, user input validation, and automated
> backups on Ubuntu Linux.

---

## Project Overview

This repository contains the five Bash scripts developed for **TP 4 — Automatisation
complète en Bash**, a lab session from the *Systèmes d'exploitation* module at
**Université Moulay Ismaïl, Faculté d'Économie et de Gestion — Errachidia**.

Each exercise isolates one or more core Bash concepts and builds toward a realistic
Linux administration scenario: auditing a workstation, validating accounting files,
sorting documents by batch, generating numbered purchase orders, and creating
compressed backups with an audit trail.

---

## Learning Objectives

By working through these exercises you will be able to:

- Use **environment variables** (`$USER`, `$HOME`, `$HOSTNAME`, `$RANDOM`, `$SECONDS`)
- Write **conditional statements** with `if / elif / else / fi`
- Apply **file and directory tests** (`-d`, `-f`, `-s`, `-r`, `-e`, `-z`)
- Combine conditions with **`&&` (AND)** and **`||` (OR)**
- Iterate over files with a **`for` loop**
- Validate user input with a **`while` loop**
- Use **command substitution** `$(...)` to capture command output
- Control **file permissions** with `chmod` (640, 400, u-r, u+r)
- Redirect output with `>` (overwrite) and `>>` (append)
- Create **compressed archives** with `tar -czf` and inspect them with `tar -tzf`
- Write **log files** that accumulate entries across multiple runs
- Build **reusable, argument-driven** scripts with `$1`

---

## Repository Structure

```
tp4-automatisation-bash/
│
├── README.md                   ← You are here
├── LICENSE                     ← MIT License
├── .gitignore                  ← Excludes logs, archives, generated dirs
├── .editorconfig               ← Consistent formatting across editors
│
├── scripts/
│   ├── exercice-01/
│   │   └── diagnostic_poste.sh      ← System audit and environment check
│   ├── exercice-02/
│   │   └── controle_fichier.sh      ← File integrity and permission check
│   ├── exercice-03/
│   │   └── tri_mensuel.sh           ← Batch CSV sorting with for loop
│   ├── exercice-04/
│   │   └── lot_bons_commande.sh     ← Purchase-order generation with while loop
│   └── exercice-05/
│       └── sauvegarde_service.sh    ← Compressed and logged backup (optional)
│
├── examples/
│   ├── ventes_mars.csv              ← Sample CSV for Exercise 2
│   └── sample-data/
│       └── README.md
│
├── docs/
│   ├── installation.md              ← Setup guide
│   ├── exercices.md                 ← Detailed explanation of each exercise
│   ├── commandes.md                 ← Glossary of all Bash commands used
│   ├── troubleshooting.md           ← Common errors and fixes
│   └── screenshots/
│       └── README.md
│
└── tests/
    ├── README.md                    ← Test suite documentation
    └── test_scripts.sh              ← Automated tests (no user files modified)
```

---

## Requirements

| Tool | Purpose | Check |
|------|---------|-------|
| Bash ≥ 4.0 | Script interpreter | `bash --version` |
| GNU Coreutils | `cp`, `mv`, `mkdir`, `chmod`, `date`, `cut`, `wc`, `basename` | `ls --version` |
| GNU grep | Pattern matching | `grep --version` |
| GNU tar | Archive creation | `tar --version` |
| Git | Clone the repository | `git --version` |

All tools are present by default on **Ubuntu 20.04 LTS and later**.  
ShellCheck is optional but recommended: `sudo apt install shellcheck`

---

## Installation

```bash
# 1. Clone the repository
git clone https://github.com/Ayoub-glitsh/TP4_Automatisation_Bash_2026-2027.git
cd TP4_Automatisation_Bash_2026-2027

# 2. Make all scripts executable
find scripts/ tests/ -name "*.sh" -exec chmod +x {} \;

# 3. Verify syntax
bash -n scripts/exercice-01/diagnostic_poste.sh
bash -n scripts/exercice-02/controle_fichier.sh
bash -n scripts/exercice-03/tri_mensuel.sh
bash -n scripts/exercice-04/lot_bons_commande.sh
bash -n scripts/exercice-05/sauvegarde_service.sh
```

See [docs/installation.md](docs/installation.md) for the full setup guide.

---

## Execution Guide

### Exercise 1 — System Audit (`diagnostic_poste.sh`)

**First run**
![Exercise 1 — first run](docs/screenshots/ex1-first-run.svg)

**Second run**
![Exercise 1 — second run](docs/screenshots/ex1-second-run.svg)

**What it does:**  
Displays a formatted header with `$USER`, `$HOSTNAME`, `$HOME`, and a random session ID.
Checks whether `$HOME/Archives_Compta` exists, creates it if not, then appends a
timestamped size/duration entry to `audit_poste.log`.

**Key concepts:** environment variables, `if/else`, `[ -d ]`, `du -sh`, `$()`, `>>`, `$SECONDS`

```bash
bash scripts/exercice-01/diagnostic_poste.sh
```

**First run — expected output:**
```
==========================================
          AUDIT DU POSTE — TP4
==========================================
Utilisateur      : ayoub
Machine          : ayoub-ThinkPad-X260
Dossier personnel: /home/ayoub
ID de session    : 20428
==========================================
Répertoire d'archives initialisé
------------------------------------------
Entrée ajoutée dans : /home/ayoub/Archives_Compta/audit_poste.log
Durée d'exécution   : 0s
==========================================
```

**Second run — expected output (directory already exists):**
```
Répertoire d'archives déjà prêt
```

**Log file** (`~/Archives_Compta/audit_poste.log`):
```
2026-12-22 14:13:49 | session 20428 | taille : 56K | durée : 0s
2026-12-22 14:13:52 | session 16213 | taille : 60K | durée : 0s
```

---

### Exercise 2 — File Integrity Check (`controle_fichier.sh`)

![Exercise 2 — all cases](docs/screenshots/ex2-all-cases.svg)

**What it does:**  
Takes one argument and applies a four-branch decision tree to validate the target
before any accounting process runs.

**Key concepts:** `$1`, `[ -z ]`, `[ ! -e ]`, `[ -d ]`, `[ -f ]`, `[ -s ]`, `[ -r ]`,
`if/elif/else`, `&&`, `||`, `grep`, `wc -l`, `exit 1`

```bash
bash scripts/exercice-02/controle_fichier.sh <target>
```

| Test case | Command | Expected output |
|-----------|---------|----------------|
| No argument | `bash ... controle_fichier.sh` | `Erreur : Argument manquant ou cible introuvable` |
| Non-existent | `bash ... controle_fichier.sh ghost.csv` | `Erreur : Argument manquant ou cible introuvable` |
| Directory | `bash ... controle_fichier.sh Dossier_Test/` | `Attention : Il s'agit d'un dossier, pas d'un fichier` |
| Empty file | `bash ... controle_fichier.sh vide.csv` | `Fichier rejeté (vide ou illisible)` |
| Valid CSV | `bash ... controle_fichier.sh examples/ventes_mars.csv` | `Fichier valide : 2 facture(s) impayée(s) détectée(s)` |
| Unreadable | after `chmod u-r file.csv` | `Fichier rejeté (vide ou illisible)` |

---

### Exercise 3 — Batch CSV Sorting (`tri_mensuel.sh`)

![Exercise 3 — tri mensuel](docs/screenshots/ex3-tri.svg)

**What it does:**  
Loops over all `.csv` files in `Boite_Reception/`. Non-empty files are copied to
`Compta_Validee/` with permissions `640`; empty files are moved to `Quarantaine_Vides/`.
Files with other extensions are ignored.

**Key concepts:** `for` loop, `*.csv` glob, `[ -s ]`, `cp`, `mv`, `chmod 640`, `basename`

**Setup:**
```bash
mkdir -p Boite_Reception
echo "Donnees valides" > Boite_Reception/bilan_T1.csv
echo "Donnees valides" > Boite_Reception/factures_avril.csv
touch Boite_Reception/releve_banque.csv
touch Boite_Reception/note_interne.txt Boite_Reception/affiche.pdf
```

**Run:**
```bash
bash scripts/exercice-03/tri_mensuel.sh
```

**Expected output:**
```
[OK] Archivé et sécurisé : bilan_T1.csv
[OK] Archivé et sécurisé : factures_avril.csv
[ALERTE] Fichier vide déplacé en quarantaine : releve_banque.csv

Tri terminé.
  Fichiers validés   → Compta_Validee/
  Fichiers en alerte → Quarantaine_Vides/
```

**Verify permissions:**
```bash
ls -l Compta_Validee/
# -rw-r----- 1 ayoub ayoub 16 Dec 22 14:14 bilan_T1.csv
# -rw-r----- 1 ayoub ayoub 16 Dec 22 14:14 factures_avril.csv
```

---

### Exercise 4 — Purchase Order Generation (`lot_bons_commande.sh`)

![Exercise 4 — validation and generation](docs/screenshots/ex4-validation.svg)

**What it does:**  
Loop 1 (validation) keeps prompting until the user enters an integer between 1 and 20.
Loop 2 (generation) creates `BC_2026_1.txt` through `BC_2026_N.txt` in `Bons_Commande/`.

**Key concepts:** `while`, `read -p`, `-le`, `-gt`, `||`, `$((i+1))`, `$USER`, `>`

```bash
bash scripts/exercice-04/lot_bons_commande.sh
```

**Interactive session:**
```
Nombre de bons de commande à générer (1 à 20) : -3
Valeur refusée (-3). Veuillez saisir un entier entre 1 et 20.
Nombre de bons de commande à générer (1 à 20) : 50
Valeur refusée (50). Veuillez saisir un entier entre 1 et 20.
Nombre de bons de commande à générer (1 à 20) : 4
Valeur acceptée : 4 bon(s) de commande à générer.
4 bon(s) de commande généré(s) dans Bons_Commande/
```

**Content of `Bons_Commande/BC_2026_3.txt`:**
```
Bon de commande N° 3 | Émis par : ayoub | Statut : En attente
```

---

### Exercise 5 — Compressed Backup (`sauvegarde_service.sh`) *(optional)*

![Exercise 5 — backup](docs/screenshots/ex5-backup.svg)

**What it does:**  
Receives a directory path, counts regular files, creates a `tar.gz` archive named
`archive_<dir>_<YYYY-MM-DD>.tar.gz`, locks it with `chmod 400`, and appends a line
to `historique_backups.log`.

**Key concepts:** `$1`, `[ -d ]`, `for` counter, `tar -czf`, `date +%F`,
`chmod 400`, `>>`, `exit 0/1`

```bash
bash scripts/exercice-05/sauvegarde_service.sh <directory>
```

| Test case | Command | Expected output |
|-----------|---------|----------------|
| No argument | `bash ... sauvegarde_service.sh` | `Usage : ./sauvegarde_service.sh <dossier>` |
| Empty directory | `bash ... sauvegarde_service.sh Dossier_Test` | `Sauvegarde annulée : le dossier est vide` |
| Valid directory | `bash ... sauvegarde_service.sh Compta_Validee` | `Sauvegarde réussie : archive_Compta_Validee_2026-12-22.tar.gz (2 fichier(s))` |

**Inspect the archive:**
```bash
tar -tzf archive_Compta_Validee_2026-12-22.tar.gz
# Compta_Validee/
# Compta_Validee/bilan_T1.csv
# Compta_Validee/factures_avril.csv
```

**Check permissions:**
```bash
ls -l archive_Compta_Validee_*.tar.gz
# -r-------- 1 ayoub ayoub 212 Dec 22 14:15 archive_Compta_Validee_2026-12-22.tar.gz
```

---

## Security and Permissions

### Why permissions matter

| Permission | Octal | String | Use case |
|------------|-------|--------|----------|
| Read + Write for owner, Read for group | 640 | `rw-r-----` | Validated accounting CSV files |
| Read-only for owner | 400 | `r--------` | Compressed backup archives |

### 640 — Validated accounting files

```
rw-r-----
^^^
|||__ others : no access       → external users cannot read the data
||___ group  : read only       → colleagues in the same group can consult
|____ owner  : read + write    → only the owner can modify
```

### 400 — Backup archives

```
r--------
^^^
|||__ others : no access       → nobody else can touch the archive
||___ group  : no access
|____ owner  : read only       → prevents accidental overwrite
```

### Never run unknown scripts with sudo

Running a script as root with `sudo` gives it unrestricted access to the entire system.
Always read and understand a script before executing it with elevated privileges.

---

## Running the Tests

```bash
bash tests/test_scripts.sh
```

The test suite performs syntax checks on all scripts, then runs functional tests for
Exercises 2, 3, and 5 inside a temporary directory. No user files are created or modified.

See [tests/README.md](tests/README.md) for a full description of what is tested.

---

## Documentation

| File | Contents |
|------|----------|
| [docs/installation.md](docs/installation.md) | Step-by-step setup guide |
| [docs/exercices.md](docs/exercices.md) | Concept explanations per exercise |
| [docs/commandes.md](docs/commandes.md) | Glossary of all Bash commands used |
| [docs/troubleshooting.md](docs/troubleshooting.md) | Common errors and solutions |

---

## Academic Context

| Field | Value |
|-------|-------|
| University | Université Moulay Ismaïl |
| Faculty | Faculté d'Économie et de Gestion — Errachidia |
| Programme | Licence : Informatique Appliquée à la Gestion (S5) |
| Module | Systèmes d'exploitation |
| Academic year | 2026/2027 |
| Author | Ayoub Aguear |
| Environment | Ubuntu 24.04 LTS — Bash — GNOME Terminal |

---

## Contributing

Contributions, corrections, and improvements are welcome.

1. Fork the repository.
2. Create a feature branch: `git checkout -b fix/exercise-2-edge-case`
3. Commit your changes with a clear message.
4. Open a pull request describing what you changed and why.

Please run `bash tests/test_scripts.sh` and `bash -n <script>` before submitting.

---

## License

This project is licensed under the **MIT License** — see [LICENSE](LICENSE) for details.

---

## Push to GitHub

```bash
cd /home/ayoub/Desktop/TP4_Automatisation_Bash_2026-2027
git init
git add .
git commit -m "Initial commit: TP4 Automatisation complète en Bash"
git remote add origin https://github.com/Ayoub-glitsh/TP4_Automatisation_Bash_2026-2027.git
git branch -M main
git push -u origin main
```
