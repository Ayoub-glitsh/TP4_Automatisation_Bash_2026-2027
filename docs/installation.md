# Installation Guide

## Requirements

| Tool | Minimum version | Check command |
|------|----------------|---------------|
| Bash | 4.0 | `bash --version` |
| GNU Coreutils | any | `ls --version` |
| GNU grep | any | `grep --version` |
| GNU tar | any | `tar --version` |
| Git | 2.x | `git --version` |

All these tools are installed by default on **Ubuntu 20.04 LTS and later**.

---

## Step 1 — Clone the repository

```bash
git clone https://github.com/Ayoub-glitsh/TP4_Automatisation_Bash_2026-2027.git
cd TP4_Automatisation_Bash_2026-2027
```

If you do not have Git installed:

```bash
sudo apt update
sudo apt install git
```

---

## Step 2 — Make the scripts executable

```bash
chmod +x scripts/exercice-01/diagnostic_poste.sh
chmod +x scripts/exercice-02/controle_fichier.sh
chmod +x scripts/exercice-03/tri_mensuel.sh
chmod +x scripts/exercice-04/lot_bons_commande.sh
chmod +x scripts/exercice-05/sauvegarde_service.sh
chmod +x tests/test_scripts.sh
```

Or in one command:

```bash
find scripts/ tests/ -name "*.sh" -exec chmod +x {} \;
```

---

## Step 3 — Verify syntax before running

```bash
bash -n scripts/exercice-01/diagnostic_poste.sh
bash -n scripts/exercice-02/controle_fichier.sh
bash -n scripts/exercice-03/tri_mensuel.sh
bash -n scripts/exercice-04/lot_bons_commande.sh
bash -n scripts/exercice-05/sauvegarde_service.sh
```

A silent return (no output, exit code 0) means the syntax is correct.

---

## Step 4 — Optional: install ShellCheck

ShellCheck provides deeper static analysis beyond syntax checking.

```bash
sudo apt install shellcheck
shellcheck scripts/exercice-01/diagnostic_poste.sh
```

---

## Working directory

Exercises 3 and 5 expect certain directories (`Boite_Reception/`, `Compta_Validee/`) to exist
in the **current working directory** when the script runs. The recommended approach is to work
inside a dedicated TP directory:

```bash
mkdir -p ~/TP4_SE
cd ~/TP4_SE

# Then run scripts with their full path, e.g.:
bash ~/tp4-automatisation-bash/scripts/exercice-03/tri_mensuel.sh
```

The automated test suite (`tests/test_scripts.sh`) handles all directory setup automatically
inside a temporary directory — it never modifies your home folder.
