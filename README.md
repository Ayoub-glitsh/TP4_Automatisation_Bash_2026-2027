
<p align="center">
  <img src="https://cdn.simpleicons.org/gnubash/4EAA25" width="70" height="70" alt="Bash"/>
  <img src="https://cdn.simpleicons.org/linux/FCC624" width="70" height="70" alt="Linux"/>
  <img src="https://cdn.simpleicons.org/ubuntu/E95420" width="70" height="70" alt="Ubuntu"/>
  <img src="https://cdn.simpleicons.org/git/F05032" width="70" height="70" alt="Git"/>
  <img src="https://cdn.simpleicons.org/cloudinary/3448C5" width="70" height="70" alt="Cloudinary"/>
  <img src="https://cdn.simpleicons.org/github/24292F" width="70" height="70" alt="GitHub"/>
  <img src="https://cdn.simpleicons.org/githubpages/24292F" width="70" height="70" alt="GitHub Pages"/>
</p>






# TP4 — Automatisation complète en Bash

![Bash](https://img.shields.io/badge/Shell-Bash-4EAA25?logo=gnubash&logoColor=white)
![Linux](https://img.shields.io/badge/OS-Linux-FCC624?logo=linux&logoColor=black)
![Ubuntu](https://img.shields.io/badge/Ubuntu-24.04_LTS-E95420?logo=ubuntu&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-blue.svg)
![Statut](https://img.shields.io/badge/Statut-Complet-brightgreen)




<p align="center">
  <img src="https://res.cloudinary.com/wemlub7x/image/upload/v1797959962/Screenshot_From_2026-12-22_17-14-25_otqomt.png" width="900" alt="Capture d'écran">
</p>





> Cinq scripts Bash pratiques couvrant l'audit système, la validation de fichiers,
> les permissions, les boucles, la validation de saisie et la sauvegarde automatisée
> sous Ubuntu Linux.

---

## Présentation du projet

Ce dépôt contient les cinq scripts Bash développés dans le cadre du **TP 4 — Automatisation
complète en Bash**, séance de travaux pratiques du module *Systèmes d'exploitation* à
l'**Université Moulay Ismaïl, Faculté d'Économie et de Gestion — Errachidia**.

Chaque exercice isole un ou plusieurs concepts fondamentaux de Bash et s'inscrit dans
un scénario réaliste d'administration Linux : audit d'un poste de travail, validation
de fichiers comptables, tri par lot, génération de bons de commande numérotés et
création de sauvegardes compressées avec journal de suivi.

---

## Objectifs pédagogiques

À l'issue de ces exercices, vous serez capable de :

- Utiliser les **variables d'environnement** (`$USER`, `$HOME`, `$HOSTNAME`, `$RANDOM`, `$SECONDS`)
- Écrire des **structures conditionnelles** avec `if / elif / else / fi`
- Appliquer des **tests sur les fichiers et répertoires** (`-d`, `-f`, `-s`, `-r`, `-e`, `-z`)
- Combiner des conditions avec **`&&` (ET)** et **`||` (OU)**
- Parcourir des fichiers avec une **boucle `for`**
- Valider une saisie utilisateur avec une **boucle `while`**
- Capturer la sortie d'une commande grâce à la **substitution `$(...)`**
- Contrôler les **permissions** avec `chmod` (640, 400, u-r, u+r)
- Rediriger la sortie avec `>` (écrasement) et `>>` (ajout)
- Créer des **archives compressées** avec `tar -czf` et les inspecter avec `tar -tzf`
- Écrire des **fichiers journaux** qui accumulent les entrées d'une exécution à l'autre
- Construire des scripts **réutilisables et paramétrables** via `$1`

---

## Structure du dépôt

```
TP4_Automatisation_Bash_2026-2027/
│
├── README.md                   ← Vous êtes ici
├── LICENSE                     ← Licence MIT
├── .gitignore                  ← Exclut les journaux, archives et dossiers générés
├── .editorconfig               ← Formatage uniforme entre éditeurs
│
├── scripts/
│   ├── exercice-01/
│   │   └── diagnostic_poste.sh      ← Audit système et contrôle d'environnement
│   ├── exercice-02/
│   │   └── controle_fichier.sh      ← Contrôle d'intégrité et de droits
│   ├── exercice-03/
│   │   └── tri_mensuel.sh           ← Tri de fichiers CSV par lot (boucle for)
│   ├── exercice-04/
│   │   └── lot_bons_commande.sh     ← Génération de bons de commande (boucle while)
│   └── exercice-05/
│       └── sauvegarde_service.sh    ← Sauvegarde compressée et journalisée (optionnel)
│
├── examples/
│   ├── ventes_mars.csv              ← Fichier CSV d'exemple pour l'exercice 2
│   └── sample-data/
│       └── README.md
│
├── docs/
│   ├── installation.md              ← Guide d'installation
│   ├── exercices.md                 ← Explication détaillée de chaque exercice
│   ├── commandes.md                 ← Glossaire de toutes les commandes Bash utilisées
│   ├── troubleshooting.md           ← Erreurs fréquentes et solutions
│   └── screenshots/
│       └── README.md
│
└── tests/
    ├── README.md                    ← Documentation de la suite de tests
    └── test_scripts.sh              ← Tests automatisés (aucun fichier utilisateur modifié)
```

---

## Prérequis

| Outil | Rôle | Vérification |
|-------|------|--------------|
| Bash ≥ 4.0 | Interpréteur de scripts | `bash --version` |
| GNU Coreutils | `cp`, `mv`, `mkdir`, `chmod`, `date`, `cut`, `wc`, `basename` | `ls --version` |
| GNU grep | Recherche de motifs | `grep --version` |
| GNU tar | Création d'archives | `tar --version` |
| Git | Cloner le dépôt | `git --version` |

Tous ces outils sont installés par défaut sur **Ubuntu 20.04 LTS et versions ultérieures**.  
ShellCheck est facultatif mais recommandé : `sudo apt install shellcheck`

---

## Installation

```bash
# 1. Cloner le dépôt
git clone https://github.com/Ayoub-glitsh/TP4_Automatisation_Bash_2026-2027.git
cd TP4_Automatisation_Bash_2026-2027

# 2. Rendre tous les scripts exécutables
find scripts/ tests/ -name "*.sh" -exec chmod +x {} \;

# 3. Vérifier la syntaxe
bash -n scripts/exercice-01/diagnostic_poste.sh
bash -n scripts/exercice-02/controle_fichier.sh
bash -n scripts/exercice-03/tri_mensuel.sh
bash -n scripts/exercice-04/lot_bons_commande.sh
bash -n scripts/exercice-05/sauvegarde_service.sh
```

Consultez [docs/installation.md](docs/installation.md) pour le guide complet.

---

## Guide d'exécution

### Exercice 1 — Audit du poste (`diagnostic_poste.sh`)

**Première exécution**
![Exercice 1 — première exécution](docs/screenshots/ex1-first-run.svg)

**Deuxième exécution**
![Exercice 1 — deuxième exécution](docs/screenshots/ex1-second-run.svg)

**Ce que fait le script :**  
Affiche un en-tête formaté avec `$USER`, `$HOSTNAME`, `$HOME` et un identifiant de session
aléatoire. Vérifie si `$HOME/Archives_Compta` existe, le crée si nécessaire, puis ajoute
une entrée horodatée (taille et durée) dans `audit_poste.log`.

**Concepts clés :** variables d'environnement, `if/else`, `[ -d ]`, `du -sh`, `$()`, `>>`, `$SECONDS`

```bash
bash scripts/exercice-01/diagnostic_poste.sh
```

**Première exécution — sortie attendue :**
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

**Deuxième exécution — sortie attendue (répertoire déjà présent) :**
```
Répertoire d'archives déjà prêt
```

**Fichier journal** (`~/Archives_Compta/audit_poste.log`) :
```
2026-12-22 14:13:49 | session 20428 | taille : 56K | durée : 0s
2026-12-22 14:13:52 | session 16213 | taille : 60K | durée : 0s
```

---

### Exercice 2 — Contrôle d'intégrité (`controle_fichier.sh`)

![Exercice 2 — tous les cas](docs/screenshots/ex2-all-cases.svg)

**Ce que fait le script :**  
Reçoit un argument et applique un arbre de décision à quatre branches pour valider
la cible avant tout traitement comptable.

**Concepts clés :** `$1`, `[ -z ]`, `[ ! -e ]`, `[ -d ]`, `[ -f ]`, `[ -s ]`, `[ -r ]`,
`if/elif/else`, `&&`, `||`, `grep`, `wc -l`, `exit 1`

```bash
bash scripts/exercice-02/controle_fichier.sh <cible>
```

| Cas de test | Commande | Sortie attendue |
|-------------|----------|----------------|
| Sans argument | `bash ... controle_fichier.sh` | `Erreur : Argument manquant ou cible introuvable` |
| Cible inexistante | `bash ... controle_fichier.sh ghost.csv` | `Erreur : Argument manquant ou cible introuvable` |
| Répertoire | `bash ... controle_fichier.sh Dossier_Test/` | `Attention : Il s'agit d'un dossier, pas d'un fichier` |
| Fichier vide | `bash ... controle_fichier.sh vide.csv` | `Fichier rejeté (vide ou illisible)` |
| CSV valide | `bash ... controle_fichier.sh examples/ventes_mars.csv` | `Fichier valide : 2 facture(s) impayée(s) détectée(s)` |
| Non lisible | après `chmod u-r fichier.csv` | `Fichier rejeté (vide ou illisible)` |

---

### Exercice 3 — Tri et sécurisation des fichiers CSV (`tri_mensuel.sh`)

![Exercice 3 — tri mensuel](docs/screenshots/ex3-tri.svg)

**Ce que fait le script :**  
Parcourt tous les fichiers `.csv` de `Boite_Reception/`. Les fichiers non vides sont
copiés dans `Compta_Validee/` avec les permissions `640` ; les fichiers vides sont
déplacés vers `Quarantaine_Vides/`. Les fichiers d'autres extensions sont ignorés.

**Concepts clés :** boucle `for`, motif `*.csv`, `[ -s ]`, `cp`, `mv`, `chmod 640`, `basename`

**Préparation :**
```bash
mkdir -p Boite_Reception
echo "Donnees valides" > Boite_Reception/bilan_T1.csv
echo "Donnees valides" > Boite_Reception/factures_avril.csv
touch Boite_Reception/releve_banque.csv
touch Boite_Reception/note_interne.txt Boite_Reception/affiche.pdf
```

**Exécution :**
```bash
bash scripts/exercice-03/tri_mensuel.sh
```

**Sortie attendue :**
```
[OK] Archivé et sécurisé : bilan_T1.csv
[OK] Archivé et sécurisé : factures_avril.csv
[ALERTE] Fichier vide déplacé en quarantaine : releve_banque.csv

Tri terminé.
  Fichiers validés   → Compta_Validee/
  Fichiers en alerte → Quarantaine_Vides/
```

**Vérification des permissions :**
```bash
ls -l Compta_Validee/
# -rw-r----- 1 ayoub ayoub 16 Dec 22 14:14 bilan_T1.csv
# -rw-r----- 1 ayoub ayoub 16 Dec 22 14:14 factures_avril.csv
```

---

### Exercice 4 — Génération de bons de commande (`lot_bons_commande.sh`)

![Exercice 4 — validation et génération](docs/screenshots/ex4-validation.svg)

**Ce que fait le script :**  
La boucle 1 (validation) redemande une saisie tant que la valeur n'est pas un entier
compris entre 1 et 20. La boucle 2 (génération) crée les fichiers `BC_2026_1.txt`
à `BC_2026_N.txt` dans `Bons_Commande/`.

**Concepts clés :** `while`, `read -p`, `-le`, `-gt`, `||`, `$((i+1))`, `$USER`, `>`

```bash
bash scripts/exercice-04/lot_bons_commande.sh
```

**Session interactive :**
```
Nombre de bons de commande à générer (1 à 20) : -3
Valeur refusée (-3). Veuillez saisir un entier entre 1 et 20.
Nombre de bons de commande à générer (1 à 20) : 50
Valeur refusée (50). Veuillez saisir un entier entre 1 et 20.
Nombre de bons de commande à générer (1 à 20) : 4
Valeur acceptée : 4 bon(s) de commande à générer.
4 bon(s) de commande généré(s) dans Bons_Commande/
```

**Contenu de `Bons_Commande/BC_2026_3.txt` :**
```
Bon de commande N° 3 | Émis par : ayoub | Statut : En attente
```

---

### Exercice 5 — Sauvegarde compressée (`sauvegarde_service.sh`) *(optionnel)*

![Exercice 5 — sauvegarde](docs/screenshots/ex5-backup.svg)

**Ce que fait le script :**  
Reçoit un chemin de dossier, compte les fichiers réguliers, crée une archive
`archive_<dossier>_<AAAA-MM-JJ>.tar.gz`, la verrouille avec `chmod 400` et ajoute
une ligne de suivi dans `historique_backups.log`.

**Concepts clés :** `$1`, `[ -d ]`, compteur `for`, `tar -czf`, `date +%F`,
`chmod 400`, `>>`, `exit 0/1`

```bash
bash scripts/exercice-05/sauvegarde_service.sh <dossier>
```

| Cas de test | Commande | Sortie attendue |
|-------------|----------|----------------|
| Sans argument | `bash ... sauvegarde_service.sh` | `Usage : ./sauvegarde_service.sh <dossier>` |
| Dossier vide | `bash ... sauvegarde_service.sh Dossier_Test` | `Sauvegarde annulée : le dossier est vide` |
| Dossier valide | `bash ... sauvegarde_service.sh Compta_Validee` | `Sauvegarde réussie : archive_Compta_Validee_2026-12-22.tar.gz (2 fichier(s))` |

**Inspecter l'archive :**
```bash
tar -tzf archive_Compta_Validee_2026-12-22.tar.gz
# Compta_Validee/
# Compta_Validee/bilan_T1.csv
# Compta_Validee/factures_avril.csv
```

**Vérifier les permissions :**
```bash
ls -l archive_Compta_Validee_*.tar.gz
# -r-------- 1 ayoub ayoub 212 Dec 22 14:15 archive_Compta_Validee_2026-12-22.tar.gz
```

---

## Sécurité et permissions

### Pourquoi les permissions sont importantes

| Permission | Octal | Chaîne | Cas d'usage |
|------------|-------|--------|-------------|
| Lecture + Écriture propriétaire, Lecture groupe | 640 | `rw-r-----` | Fichiers CSV comptables validés |
| Lecture seule propriétaire | 400 | `r--------` | Archives de sauvegarde compressées |

### 640 — Fichiers comptables validés

```
rw-r-----
^^^
|||__ autres : aucun droit     → les utilisateurs externes ne peuvent pas lire
||___ groupe : lecture seule   → les collègues du même groupe peuvent consulter
|____ owner  : lecture+écriture→ seul le propriétaire peut modifier
```

### 400 — Archives de sauvegarde

```
r--------
^^^
|||__ autres : aucun droit     → personne d'autre ne peut toucher l'archive
||___ groupe : aucun droit
|____ owner  : lecture seule   → protège contre l'écrasement accidentel
```

### Ne jamais exécuter un script inconnu avec sudo

Lancer un script en tant que root avec `sudo` lui donne un accès illimité à tout le
système. Lisez et comprenez toujours un script avant de l'exécuter avec des privilèges élevés.

---

## Exécution des tests

```bash
bash tests/test_scripts.sh
```

La suite de tests vérifie la syntaxe de tous les scripts, puis exécute des tests
fonctionnels pour les exercices 2, 3 et 5 dans un répertoire temporaire.
Aucun fichier utilisateur n'est créé ni modifié.

Consultez [tests/README.md](tests/README.md) pour la description complète des tests.

---

## Documentation

| Fichier | Contenu |
|---------|---------|
| [docs/installation.md](docs/installation.md) | Guide d'installation pas à pas |
| [docs/exercices.md](docs/exercices.md) | Explication des concepts par exercice |
| [docs/commandes.md](docs/commandes.md) | Glossaire de toutes les commandes Bash utilisées |
| [docs/troubleshooting.md](docs/troubleshooting.md) | Erreurs fréquentes et solutions |

---

## Rapport du TP4

> **GitHub bloque les `<iframe>` dans les fichiers README.**  
> Le lecteur PDF avec défilement est hébergé sur **GitHub Pages** et s'ouvre en un clic.

<div align="center">

### 📄 Consulter le rapport complet

[![Ouvrir le rapport PDF](https://img.shields.io/badge/📄_Rapport_PDF-Ouvrir_le_lecteur-238636?style=for-the-badge&logo=adobeacrobatreader&logoColor=white)](https://ayoub-glitsh.github.io/TP4_Automatisation_Bash_2026-2027/docs/viewer.html)

</div>

Le lecteur intégré propose :
- 📜 Défilement vertical page par page
- ⬇️ Bouton de téléchargement direct
- 🎨 Interface sombre cohérente avec le dépôt (thème GitHub Dark)
- 📋 Barre d'informations académiques sous le document

> **Pour ajouter votre rapport PDF :** déposez votre fichier dans `docs/` sous le nom
> `TP4-Automatisation-Bash-Ayoub.pdf` (ou adaptez le nom dans `viewer.html`),
> puis committez et poussez :
> ```bash
> git add docs/votre-rapport.pdf
> git commit -m "docs: ajouter le rapport PDF"
> git push
> ```

---

## Contexte académique

| Champ | Valeur |
|-------|--------|
| Université | Université Moulay Ismaïl |
| Faculté | Faculté d'Économie et de Gestion — Errachidia |
| Filière | Licence : Informatique Appliquée à la Gestion (S5) |
| Module | Systèmes d'exploitation |
| Année universitaire | 2026/2027 |
| Auteur | Ayoub Aguear |
| Environnement | Ubuntu 24.04 LTS — Bash — GNOME Terminal |

---

## Contribuer

Les contributions, corrections et améliorations sont les bienvenues.

1. Forkez le dépôt.
2. Créez une branche : `git checkout -b fix/exercice-2-cas-limite`
3. Committez vos modifications avec un message clair.
4. Ouvrez une pull request en décrivant ce que vous avez changé et pourquoi.

Pensez à exécuter `bash tests/test_scripts.sh` et `bash -n <script>` avant de soumettre.

---

## Licence

Ce projet est distribué sous licence **MIT** — voir [LICENSE](LICENSE) pour les détails.

---

## Cloner et publier ce dépôt

Si vous souhaitez utiliser ce projet comme base pour votre propre travail :

```bash
# 1. Cloner le dépôt
git clone https://github.com/Ayoub-glitsh/TP4_Automatisation_Bash_2026-2027.git
cd TP4_Automatisation_Bash_2026-2027

# 2. Rendre les scripts exécutables
find scripts/ tests/ -name "*.sh" -exec chmod +x {} \;
```

Si vous repartez d'une copie locale vierge et souhaitez la publier sur votre propre compte :

```bash
# Initialiser Git dans votre dossier de travail
git init
git add .
git commit -m "Initial commit: TP4 Automatisation complète en Bash"

# Remplacez VOTRE-USERNAME et VOTRE-REPO par vos propres valeurs
git remote add origin https://github.com/VOTRE-USERNAME/VOTRE-REPO.git
git branch -M main
git push -u origin main
```
