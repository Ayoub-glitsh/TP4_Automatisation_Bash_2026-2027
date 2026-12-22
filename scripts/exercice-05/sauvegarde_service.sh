#!/bin/bash
# =============================================================================
# Script   : sauvegarde_service.sh
# Exercise : 5 (optional) — Compressed and Logged Backup
# Author   : Ayoub Aguear
# Course   : Systèmes d'exploitation — Université Moulay Ismaïl, FEG Errachidia
# Year     : 2026/2027
# =============================================================================
# Description:
#   Receives one argument: the path of a directory to back up.
#   Steps:
#     1. Validate the argument (must be an existing directory).
#     2. Count regular files inside using a for loop.
#     3. Cancel if the directory is empty (exit 0 — not an error).
#     4. Create a compressed archive: archive_<name>_<YYYY-MM-DD>.tar.gz
#     5. Lock the archive to read-only (chmod 400).
#     6. Append a tracking line to historique_backups.log.
#
# Usage:
#   bash scripts/exercice-05/sauvegarde_service.sh <directory>
#
# Examples:
#   bash scripts/exercice-05/sauvegarde_service.sh Compta_Validee
#   bash scripts/exercice-05/sauvegarde_service.sh Dossier_Test
#
# Output files:
#   archive_<name>_<date>.tar.gz   (read-only, permissions 400)
#   historique_backups.log         (appended, never overwritten)
#
# Permissions:
#   400 → r-------- : owner read-only, no access for group or others
# =============================================================================

# ---------------------------------------------------------------------------
# 1. Argument validation
#    -z "$1"   : true if no argument was provided
#    ! -d "$1" : true if the path is not an existing directory
#    ||        : either condition triggers the usage message
# ---------------------------------------------------------------------------
if [ -z "$1" ] || [ ! -d "$1" ]; then
    echo "Usage : ./sauvegarde_service.sh <dossier>"
    exit 1
fi

# Strip a trailing slash to avoid double slashes in archive names
dossier="${1%/}"

# ---------------------------------------------------------------------------
# 2. Count regular files using a for loop and a counter
#    Only regular files are counted (-f); sub-directories are ignored.
# ---------------------------------------------------------------------------
nb=0
for element in "$dossier"/*; do
    if [ -f "$element" ]; then
        nb=$((nb + 1))
    fi
done

# ---------------------------------------------------------------------------
# 3. Abort gracefully if the directory contains no regular files
#    exit 0 : normal exit code — an empty directory is not a script error
# ---------------------------------------------------------------------------
if [ "$nb" -eq 0 ]; then
    echo "Sauvegarde annulée : le dossier est vide"
    exit 0
fi

# ---------------------------------------------------------------------------
# 4. Build the archive name
#    date +%F  : current date in YYYY-MM-DD format
#    basename  : extract the directory name from the path (removes leading dirs)
# ---------------------------------------------------------------------------
jour=$(date +%F)
archive="archive_$(basename "$dossier")_${jour}.tar.gz"

# ---------------------------------------------------------------------------
# 5. Create the compressed archive
#    tar -czf : create (c), compress with gzip (z), write to file (f)
#    If tar fails, display an error and exit with a non-zero code.
# ---------------------------------------------------------------------------
if ! tar -czf "$archive" "$dossier"; then
    echo "Erreur : impossible de créer $archive"
    exit 1
fi

# ---------------------------------------------------------------------------
# 6. Lock the archive — read-only for the owner, no rights for anyone else
# ---------------------------------------------------------------------------
chmod 400 "$archive"

# ---------------------------------------------------------------------------
# 7. Append a tracking line to the log
#    >> : append mode — does not overwrite previous entries
# ---------------------------------------------------------------------------
echo "$jour | dossier : $dossier | fichiers : $nb | archive : $archive" \
    >> historique_backups.log

echo "Sauvegarde réussie : $archive ($nb fichier(s))"
