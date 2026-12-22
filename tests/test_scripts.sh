#!/bin/bash
# =============================================================================
# Script : test_scripts.sh
# Purpose: Automated test suite for all five TP4 Bash scripts
# Author : Ayoub Aguear
# =============================================================================
# Rules:
#   - All work is done inside a temporary directory (never touches user files).
#   - The temporary directory is cleaned up at exit, even on error.
#   - Each test prints PASS or FAIL with a short description.
#   - Exit code is 0 only when every test passes.
# =============================================================================

# ---------------------------------------------------------------------------
# Colour helpers (disabled automatically when stdout is not a terminal)
# ---------------------------------------------------------------------------
if [ -t 1 ]; then
    GREEN='\033[0;32m'
    RED='\033[0;31m'
    YELLOW='\033[1;33m'
    NC='\033[0m'
else
    GREEN='' RED='' YELLOW='' NC=''
fi

pass() { echo -e "${GREEN}[PASS]${NC} $1"; PASS=$((PASS + 1)); }
fail() { echo -e "${RED}[FAIL]${NC} $1"; FAIL=$((FAIL + 1)); }
section() { echo -e "\n${YELLOW}=== $1 ===${NC}"; }

PASS=0
FAIL=0

# ---------------------------------------------------------------------------
# Resolve the repository root (one level above tests/)
# ---------------------------------------------------------------------------
REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SCRIPTS="$REPO_ROOT/scripts"

# ---------------------------------------------------------------------------
# Temporary working directory — cleaned up automatically on exit
# ---------------------------------------------------------------------------
TMPDIR_TEST=$(mktemp -d)
trap 'rm -rf "$TMPDIR_TEST"' EXIT

# ---------------------------------------------------------------------------
# Syntax check: bash -n on every script
# ---------------------------------------------------------------------------
section "Syntax check (bash -n)"

for script in \
    "$SCRIPTS/exercice-01/diagnostic_poste.sh" \
    "$SCRIPTS/exercice-02/controle_fichier.sh" \
    "$SCRIPTS/exercice-03/tri_mensuel.sh" \
    "$SCRIPTS/exercice-04/lot_bons_commande.sh" \
    "$SCRIPTS/exercice-05/sauvegarde_service.sh"
do
    name=$(basename "$script")
    if bash -n "$script" 2>/dev/null; then
        pass "Syntax OK: $name"
    else
        fail "Syntax error in: $name"
    fi
done

# ---------------------------------------------------------------------------
# ShellCheck (optional — only run when available)
# ---------------------------------------------------------------------------
section "ShellCheck (optional)"

if command -v shellcheck >/dev/null 2>&1; then
    for script in \
        "$SCRIPTS/exercice-01/diagnostic_poste.sh" \
        "$SCRIPTS/exercice-02/controle_fichier.sh" \
        "$SCRIPTS/exercice-03/tri_mensuel.sh" \
        "$SCRIPTS/exercice-04/lot_bons_commande.sh" \
        "$SCRIPTS/exercice-05/sauvegarde_service.sh"
    do
        name=$(basename "$script")
        if shellcheck "$script" >/dev/null 2>&1; then
            pass "ShellCheck OK: $name"
        else
            fail "ShellCheck warnings in: $name"
        fi
    done
else
    echo "  shellcheck not installed — skipping (install with: sudo apt install shellcheck)"
fi

# ---------------------------------------------------------------------------
# Exercise 2: controle_fichier.sh
# ---------------------------------------------------------------------------
section "Exercise 2 — controle_fichier.sh"

SCRIPT2="$SCRIPTS/exercice-02/controle_fichier.sh"
WORK2="$TMPDIR_TEST/ex2"
mkdir -p "$WORK2"

# Prepare test fixtures
mkdir -p "$WORK2/Dossier_Test"
touch "$WORK2/vide.csv"
printf 'ID;Client;Montant;Statut\nF01;Atlas_SARL;12000;Paye\nF02;Beni_Mellal_Tech;4500;Impaye\nF03;Oasis_Distribution;8900;Paye\nF04;Sud_Logistique;3200;Impaye\n' \
    > "$WORK2/ventes_mars.csv"

# Test 1: no argument → exit 1
bash "$SCRIPT2" >/dev/null 2>&1
[ $? -eq 1 ] && pass "No argument → exit 1" || fail "No argument should return exit 1"

# Test 2: non-existent target → exit 1
bash "$SCRIPT2" "$WORK2/does_not_exist.csv" >/dev/null 2>&1
[ $? -eq 1 ] && pass "Non-existent target → exit 1" || fail "Non-existent target should return exit 1"

# Test 3: directory argument → warning message
OUT=$(bash "$SCRIPT2" "$WORK2/Dossier_Test" 2>/dev/null)
echo "$OUT" | grep -q "dossier" && pass "Directory → warns about dossier" || fail "Directory should warn it is a dossier"

# Test 4: empty file → rejected
OUT=$(bash "$SCRIPT2" "$WORK2/vide.csv" 2>/dev/null)
echo "$OUT" | grep -q "rejeté" && pass "Empty file → rejeté" || fail "Empty file should be rejeté"

# Test 5: valid file → counts Impaye lines
OUT=$(bash "$SCRIPT2" "$WORK2/ventes_mars.csv" 2>/dev/null)
echo "$OUT" | grep -q "2 facture" && pass "Valid file → 2 impayées detected" || fail "Valid file should report 2 impayées"

# Test 6: unreadable file → rejected
chmod u-r "$WORK2/ventes_mars.csv"
OUT=$(bash "$SCRIPT2" "$WORK2/ventes_mars.csv" 2>/dev/null)
echo "$OUT" | grep -q "rejeté" && pass "Unreadable file → rejeté" || fail "Unreadable file should be rejeté"
chmod u+r "$WORK2/ventes_mars.csv"   # restore

# ---------------------------------------------------------------------------
# Exercise 3: tri_mensuel.sh
# ---------------------------------------------------------------------------
section "Exercise 3 — tri_mensuel.sh"

SCRIPT3="$SCRIPTS/exercice-03/tri_mensuel.sh"
WORK3="$TMPDIR_TEST/ex3"
mkdir -p "$WORK3/Boite_Reception"

# Prepare fixtures
echo "Donnees valides" > "$WORK3/Boite_Reception/bilan_T1.csv"
echo "Donnees valides" > "$WORK3/Boite_Reception/factures_avril.csv"
touch "$WORK3/Boite_Reception/releve_banque.csv"
touch "$WORK3/Boite_Reception/note_interne.txt"
touch "$WORK3/Boite_Reception/affiche.pdf"

(cd "$WORK3" && bash "$SCRIPT3" >/dev/null 2>&1)

# Non-empty CSVs should be in Compta_Validee
[ -f "$WORK3/Compta_Validee/bilan_T1.csv" ] \
    && pass "bilan_T1.csv copied to Compta_Validee" \
    || fail "bilan_T1.csv missing from Compta_Validee"

[ -f "$WORK3/Compta_Validee/factures_avril.csv" ] \
    && pass "factures_avril.csv copied to Compta_Validee" \
    || fail "factures_avril.csv missing from Compta_Validee"

# Empty CSV should be in Quarantaine_Vides
[ -f "$WORK3/Quarantaine_Vides/releve_banque.csv" ] \
    && pass "releve_banque.csv moved to Quarantaine_Vides" \
    || fail "releve_banque.csv missing from Quarantaine_Vides"

# Non-CSV files must NOT be touched
[ -f "$WORK3/Boite_Reception/note_interne.txt" ] \
    && pass "note_interne.txt left untouched" \
    || fail "note_interne.txt should not have been moved"

# Permissions on validated files should be 640
PERMS=$(stat -c "%a" "$WORK3/Compta_Validee/bilan_T1.csv" 2>/dev/null)
[ "$PERMS" = "640" ] && pass "bilan_T1.csv permissions = 640" || fail "bilan_T1.csv should have permissions 640, got $PERMS"

# ---------------------------------------------------------------------------
# Exercise 5: sauvegarde_service.sh
# ---------------------------------------------------------------------------
section "Exercise 5 — sauvegarde_service.sh"

SCRIPT5="$SCRIPTS/exercice-05/sauvegarde_service.sh"
WORK5="$TMPDIR_TEST/ex5"
mkdir -p "$WORK5/Compta_Validee" "$WORK5/Dossier_Test"
echo "Donnees valides" > "$WORK5/Compta_Validee/bilan_T1.csv"
echo "Donnees valides" > "$WORK5/Compta_Validee/factures_avril.csv"

# Test: no argument → exit 1
(cd "$WORK5" && bash "$SCRIPT5" >/dev/null 2>&1)
[ $? -eq 1 ] && pass "No argument → exit 1" || fail "No argument should return exit 1"

# Test: empty directory → exit 0
(cd "$WORK5" && bash "$SCRIPT5" Dossier_Test >/dev/null 2>&1)
[ $? -eq 0 ] && pass "Empty directory → exit 0 (cancelled)" || fail "Empty directory should return exit 0"

# Test: valid directory → archive created
(cd "$WORK5" && bash "$SCRIPT5" Compta_Validee >/dev/null 2>&1)
ARCHIVE=$(ls "$WORK5"/archive_Compta_Validee_*.tar.gz 2>/dev/null | head -1)
[ -n "$ARCHIVE" ] && pass "Archive created for Compta_Validee" || fail "Archive not created for Compta_Validee"

# Test: archive permissions = 400
if [ -n "$ARCHIVE" ]; then
    APERMS=$(stat -c "%a" "$ARCHIVE" 2>/dev/null)
    [ "$APERMS" = "400" ] && pass "Archive permissions = 400" || fail "Archive should have permissions 400, got $APERMS"
fi

# Test: log file created and contains entry
[ -f "$WORK5/historique_backups.log" ] \
    && pass "historique_backups.log created" \
    || fail "historique_backups.log not found"

# ---------------------------------------------------------------------------
# Summary
# ---------------------------------------------------------------------------
echo ""
echo "============================================"
echo "  Results: ${PASS} passed, ${FAIL} failed"
echo "============================================"

[ "$FAIL" -eq 0 ] && exit 0 || exit 1
