# Command Glossary

A reference for every Bash command and operator used in the five TP4 scripts.

---

## File and Directory Management

| Command | Description | Example |
|---------|-------------|---------|
| `mkdir` | Create a directory | `mkdir -p Compta_Validee` |
| `mkdir -p` | Create directory and parents; no error if already exists | `mkdir -p ~/Archives_Compta` |
| `touch` | Create an empty file (or update timestamp) | `touch vide.csv` |
| `cp` | Copy a file | `cp source.csv dest/` |
| `mv` | Move or rename a file | `mv empty.csv Quarantaine_Vides/` |
| `rm` | Remove a file | `rm temp.txt` |
| `ls -l` | List files with permissions, owner, size, date | `ls -l Compta_Validee` |
| `cat` | Display file contents | `cat audit_poste.log` |
| `basename` | Extract the filename from a path | `basename /path/to/file.csv` → `file.csv` |
| `pwd` | Print working directory | `pwd` |
| `cd` | Change directory | `cd ~/TP4_SE` |

---

## File Tests (used inside `[ ]`)

| Flag | True when |
|------|-----------|
| `-e "$f"` | Path exists (any type) |
| `-f "$f"` | Is a regular file |
| `-d "$f"` | Is a directory |
| `-s "$f"` | File size > 0 (non-empty) |
| `-r "$f"` | File is readable by current user |
| `-z "$s"` | String is empty |
| `! expr` | Logical NOT |

---

## Permissions

| Command | Description | Example |
|---------|-------------|---------|
| `chmod` | Change file permissions | `chmod 640 file.csv` |
| `chmod +x` | Add execute permission | `chmod +x script.sh` |
| `chmod 640` | rw-r----- (owner rw, group r, others none) | `chmod 640 Compta_Validee/*.csv` |
| `chmod 400` | r-------- (owner r only) | `chmod 400 archive.tar.gz` |
| `chmod u-r` | Remove read permission from owner | `chmod u-r ventes_mars.csv` |
| `chmod u+r` | Restore read permission for owner | `chmod u+r ventes_mars.csv` |

### Reading permission strings

```
-rw-r-----
 ^^^
 |||__ others : --- (0)
 ||___ group  : r-- (4)
 |____ owner  : rw- (6)
```

---

## Text and Search

| Command | Description | Example |
|---------|-------------|---------|
| `echo` | Print a string | `echo "Hello $USER"` |
| `printf` | Formatted print | `printf "%-15s %s\n" "Name:" "$USER"` |
| `grep` | Search for a pattern | `grep "Impaye" ventes_mars.csv` |
| `wc -l` | Count lines | `grep "Impaye" file.csv \| wc -l` |
| `cut -f1` | Keep the first tab-separated field | `du -sh ~ \| cut -f1` |

---

## Disk and System

| Command | Description | Example |
|---------|-------------|---------|
| `du -sh` | Disk usage, total (-s), human-readable (-h) | `du -sh "$HOME"` |
| `date +%F` | Current date as YYYY-MM-DD | `jour=$(date +%F)` |
| `date '+%F %T'` | Date and time as YYYY-MM-DD HH:MM:SS | `$(date '+%F %T')` |

---

## Redirections

| Operator | Description |
|----------|-------------|
| `>` | Redirect stdout, **overwrite** |
| `>>` | Redirect stdout, **append** |
| `2>/dev/null` | Discard stderr (suppress error messages) |
| `\|` | Pipe: send stdout of left command to stdin of right command |

---

## Archives

| Command | Description | Example |
|---------|-------------|---------|
| `tar -czf` | Create (c) a gzip-compressed (z) archive in a file (f) | `tar -czf backup.tar.gz dir/` |
| `tar -tzf` | List (t) contents of a gzip archive without extracting | `tar -tzf backup.tar.gz` |
| `tar -xzf` | Extract (x) a gzip archive | `tar -xzf backup.tar.gz` |

---

## User Input

| Command/Variable | Description |
|-----------------|-------------|
| `read -p "msg" var` | Show prompt and store input in `var` |
| `$1`, `$2`, … | Positional arguments passed to the script |
| `$#` | Number of arguments |
| `$?` | Exit code of the last command (0 = success) |

---

## Bash Variables

| Variable | Description |
|----------|-------------|
| `$USER` | Current username |
| `$HOSTNAME` | Machine name |
| `$HOME` | Current user's home directory |
| `$RANDOM` | Random integer 0–32767 |
| `$SECONDS` | Seconds elapsed since the script started (or since reset) |

---

## Arithmetic

| Syntax | Description | Example |
|--------|-------------|---------|
| `$((expr))` | Arithmetic expansion | `i=$((i + 1))` |
| `-eq` | Equal | `[ "$n" -eq 0 ]` |
| `-ne` | Not equal | `[ "$n" -ne 0 ]` |
| `-lt` | Less than | `[ "$i" -lt 10 ]` |
| `-le` | Less than or equal | `[ "$n" -le 0 ]` |
| `-gt` | Greater than | `[ "$n" -gt 20 ]` |
| `-ge` | Greater than or equal | `[ "$i" -ge 1 ]` |

---

## Logical Operators

| Operator | Description | Example |
|----------|-------------|---------|
| `&&` | AND — both conditions must be true | `[ -f "$f" ] && [ -r "$f" ]` |
| `\|\|` | OR — at least one condition must be true | `[ -z "$1" ] \|\| [ ! -e "$1" ]` |
| `!` | NOT | `[ ! -d "$1" ]` |
