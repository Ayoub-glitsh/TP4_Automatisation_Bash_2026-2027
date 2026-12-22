#!/bin/bash
# =============================================================================
# Script   : tri_mensuel.sh
# Exercise : 3 — Batch File Sorting and Securing (for loop)
# Author   : Ayoub Aguear
# Course   : Systèmes d'exploitation — Université Moulay Ismaïl, FEG Errachidia
# Year     : 2026/2027
# =============================================================================
# Description:
#   Processes all CSV files found in Boite_Reception/ using a for loop.
#   - Non-empty CSV files are copied to Compta_Validee/ with permissions 640.
#   - Empty CSV files are moved to Quarantaine_Vides/.
#   Non-CSV files (.txt, .pdf, …) are intentionally ignored.
#
# Usage:
#   bash scripts/exercice-03/tri_mensuel.sh
#
# Prerequisites:
#   A Boite_Reception/ directory must exist in the current working directory.
#   Run from the root of the repository or from a TP4_SE working directory.
#
# Permissions applied:
#   640 → rw-r----- : owner read/write, group read, others none
# =============================================================================

# ---------------------------------------------------------------------------
# 1. Create destination directories if they do not already exist
#    -p : no error if directory is already present
# ---------------------------------------------------------------------------
mkdir -p Compta_Validee Quarantaine_Vides

# ---------------------------------------------------------------------------
# 2. Loop over CSV files only
#    The glob pattern Boite_Reception/*.csv restricts iteration to CSV files.
#    .txt, .pdf and other extensions are automatically excluded.
# ---------------------------------------------------------------------------
for fichier in Boite_Reception/*.csv; do

    # Guard: if the glob expands to a literal string (no CSV found), skip
    [ -e "$fichier" ] || continue

    # Extract the filename without its directory path
    nom=$(basename "$fichier")

    # -------------------------------------------------------------------------
    # 3. Decision: non-empty vs empty
    #    -s "$fichier" : true if the file has a size greater than zero
    # -------------------------------------------------------------------------
    if [ -s "$fichier" ]; then
        # Non-empty: copy to validated folder and secure it
        cp "$fichier" Compta_Validee/
        chmod 640 "Compta_Validee/$nom"
        echo "[OK] Archivé et sécurisé : $nom"
    else
        # Empty: move to quarantine
        mv "$fichier" Quarantaine_Vides/
        echo "[ALERTE] Fichier vide déplacé en quarantaine : $nom"
    fi

done

echo ""
echo "Tri terminé."
echo "  Fichiers validés   → Compta_Validee/"
echo "  Fichiers en alerte → Quarantaine_Vides/"
