#!/bin/bash
# =============================================================================
# Script   : diagnostic_poste.sh
# Exercise : 1 — System Audit and Environment Check
# Author   : Ayoub Aguear
# Course   : Systèmes d'exploitation — Université Moulay Ismaïl, FEG Errachidia
# Year     : 2026/2027
# =============================================================================
# Description:
#   Displays a formatted header with environment variables, checks whether
#   $HOME/Archives_Compta exists (creates it if not), measures the size of
#   the home directory, and appends a timestamped audit entry to
#   $HOME/Archives_Compta/audit_poste.log without overwriting previous runs.
#
# Usage:
#   bash scripts/exercice-01/diagnostic_poste.sh
#
# Output files:
#   $HOME/Archives_Compta/audit_poste.log
# =============================================================================

# Reset the built-in Bash seconds counter
SECONDS=0

# Directory to audit
archives="$HOME/Archives_Compta"

# Generate a random session identifier (0–32767)
session=$RANDOM

# ---------------------------------------------------------------------------
# 1. Formatted header
# ---------------------------------------------------------------------------
echo "=========================================="
echo "          AUDIT DU POSTE — TP4            "
echo "=========================================="
echo "Utilisateur      : $USER"
echo "Machine          : $HOSTNAME"
echo "Dossier personnel: $HOME"
echo "ID de session    : $session"
echo "=========================================="

# ---------------------------------------------------------------------------
# 2. Check / create the archives directory
# ---------------------------------------------------------------------------
if [ -d "$archives" ]; then
    echo "Répertoire d'archives déjà prêt"
else
    mkdir -p "$archives"
    echo "Répertoire d'archives initialisé"
fi

# ---------------------------------------------------------------------------
# 3. Measure home directory size using command substitution
#    du -sh  : total size (-s) in human-readable units (-h)
#    cut -f1 : keep the size column only (discard the path)
#    2>/dev/null : suppress permission-denied warnings from du
# ---------------------------------------------------------------------------
taille=$(du -sh "$HOME" 2>/dev/null | cut -f1)

# ---------------------------------------------------------------------------
# 4. Append audit entry to the log file
#    >> : append (never overwrites previous entries)
#    $SECONDS : whole seconds elapsed since SECONDS=0 above
# ---------------------------------------------------------------------------
echo "$(date '+%F %T') | session $session | taille : $taille | durée : ${SECONDS}s" \
    >> "$archives/audit_poste.log"

echo "------------------------------------------"
echo "Entrée ajoutée dans : $archives/audit_poste.log"
echo "Durée d'exécution   : ${SECONDS}s"
echo "=========================================="
