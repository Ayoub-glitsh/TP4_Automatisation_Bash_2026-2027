#!/bin/bash
# =============================================================================
# Script   : lot_bons_commande.sh
# Exercise : 4 — Controlled Generation and Input Validation (while loop)
# Author   : Ayoub Aguear
# Course   : Systèmes d'exploitation — Université Moulay Ismaïl, FEG Errachidia
# Year     : 2026/2027
# =============================================================================
# Description:
#   Loop 1 (validation): keeps asking the user for a number between 1 and 20.
#     Values ≤ 0 or > 20 are refused; non-integer input is treated as 0.
#   Loop 2 (generation): creates files BC_2026_1.txt … BC_2026_N.txt inside
#     Bons_Commande/, each containing one header line.
#
# Usage:
#   bash scripts/exercice-04/lot_bons_commande.sh
#
# Output:
#   Bons_Commande/BC_2026_1.txt … BC_2026_N.txt
#
# File content model:
#   Bon de commande N° <i> | Émis par : <USER> | Statut : En attente
# =============================================================================

# ---------------------------------------------------------------------------
# Loop 1: input validation
#   n=0 is an intentionally invalid seed so the loop runs at least once.
#   The condition repeats as long as n ≤ 0 OR n > 20.
# ---------------------------------------------------------------------------
n=0
while [ "$n" -le 0 ] || [ "$n" -gt 20 ]; do

    # read -p : display a prompt and store the answer in n
    # exit 1  : abort cleanly if input stream is closed (e.g. Ctrl-D)
    read -p "Nombre de bons de commande à générer (1 à 20) : " n || exit 1

    # Replace any non-integer input with 0 so the loop rejects it
    if [[ ! "$n" =~ ^-?[0-9]+$ ]]; then
        n=0
    fi

    # Inform the user when the value is out of the accepted range
    if [ "$n" -le 0 ] || [ "$n" -gt 20 ]; then
        echo "Valeur refusée ($n). Veuillez saisir un entier entre 1 et 20."
    fi

done

echo "Valeur acceptée : $n bon(s) de commande à générer."

# ---------------------------------------------------------------------------
# 2. Create the output directory
# ---------------------------------------------------------------------------
mkdir -p Bons_Commande

# ---------------------------------------------------------------------------
# Loop 2: file generation
#   i=1 : counter starts at 1
#   The loop continues while i ≤ n (the validated user input)
#   i=$((i + 1)) : arithmetic increment; without this the loop would be infinite
# ---------------------------------------------------------------------------
i=1
while [ "$i" -le "$n" ]; do

    fichier="Bons_Commande/BC_2026_${i}.txt"

    # Write the required header line into the numbered file
    echo "Bon de commande N° $i | Émis par : $USER | Statut : En attente" > "$fichier"

    i=$((i + 1))

done

echo "$n bon(s) de commande généré(s) dans Bons_Commande/"
