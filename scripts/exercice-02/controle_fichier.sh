#!/bin/bash
# =============================================================================
# Script   : controle_fichier.sh
# Exercise : 2 — File Integrity and Permission Check
# Author   : Ayoub Aguear
# Course   : Systèmes d'exploitation — Université Moulay Ismaïl, FEG Errachidia
# Year     : 2026/2027
# =============================================================================
# Description:
#   Receives a target path as its first positional argument ($1) and applies
#   a four-branch decision tree to validate the target before any processing.
#
#   Case 1 : No argument supplied  OR  target does not exist  → error + exit 1
#   Case 2 : Target is a directory                             → warning message
#   Case 3 : Regular file, non-empty, and readable            → count "Impaye" lines
#   Case 4 : All other situations (empty or unreadable file)  → reject message
#
# Usage:
#   bash scripts/exercice-02/controle_fichier.sh <target>
#
# Examples:
#   bash scripts/exercice-02/controle_fichier.sh
#   bash scripts/exercice-02/controle_fichier.sh some_directory/
#   bash scripts/exercice-02/controle_fichier.sh examples/ventes_mars.csv
# =============================================================================

# ---------------------------------------------------------------------------
# Case 1: missing argument OR non-existent target
#   -z "$1"   : true if $1 is empty (no argument given)
#   ! -e "$1" : true if the path does not exist on the filesystem
#   ||        : OR — either condition is enough to trigger this branch
# ---------------------------------------------------------------------------
if [ -z "$1" ] || [ ! -e "$1" ]; then
    echo "Erreur : Argument manquant ou cible introuvable"
    exit 1

# ---------------------------------------------------------------------------
# Case 2: target is a directory
#   -d "$1" : true if $1 exists and is a directory
# ---------------------------------------------------------------------------
elif [ -d "$1" ]; then
    echo "Attention : Il s'agit d'un dossier, pas d'un fichier"

# ---------------------------------------------------------------------------
# Case 3: regular file AND non-empty AND readable
#   -f "$1" : regular file (not a directory, symlink, device, …)
#   -s "$1" : size greater than zero (non-empty)
#   -r "$1" : read permission is set for the current user
#   &&      : AND — all three conditions must be true simultaneously
# ---------------------------------------------------------------------------
elif [ -f "$1" ] && [ -s "$1" ] && [ -r "$1" ]; then
    # Count lines containing the exact string "Impaye"
    # grep filters matching lines; wc -l counts them
    nb=$(grep "Impaye" "$1" | wc -l)
    echo "Fichier valide : $nb facture(s) impayée(s) détectée(s)"

# ---------------------------------------------------------------------------
# Case 4: catch-all — file exists but is empty or unreadable
# ---------------------------------------------------------------------------
else
    echo "Fichier rejeté (vide ou illisible)"
fi
