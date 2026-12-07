<!-- hatari-readme : fichier écrit par l'étape 15, peut être modifié -->
<p align="center"><img src="docs/img/logo.png" alt="HATARI" width="128"></p>

# HATARI OS

**La sécurité simple pour les PME.** HATARI OS est un système Linux défensif, léger et
hors-ligne d'abord, entièrement en français, pensé pour les petites entreprises d'Afrique
francophone qui n'ont ni équipe informatique ni budget pour des solutions coûteuses.

Basé sur **Debian 13 (trixie)**. Version actuelle : **1.0**.

## Ce que HATARI apporte

| | |
|---|---|
| 🛡️ **Pare-feu actif** | Toutes les connexions entrantes sont bloquées dès le démarrage (ufw). |
| 🦠 **HATARI Sentinelle** | Chaque clé USB branchée est analysée par l'antivirus ClamAV, avec alerte à l'écran. |
| 💾 **Sauvegarde chiffrée** | `hatari-sauvegarde` copie les documents vers une clé USB, chiffrés (restic). |
| 🔐 **Coffre-fort** | Un dossier chiffré (gocryptfs) et le gestionnaire de mots de passe KeePassXC. |
| 📊 **État du poste** | Un tableau de bord clair à chaque connexion : pare-feu, antivirus, sauvegarde, coffre. |
| 🎓 **HATARI Academy** | 5 modules de formation à la cybersécurité en français, avec quiz, sans Internet. |
| 🧑‍💻 **Atelier** | Geany, Python 3 et Git pour apprendre à programmer. |
| 💿 **Installateur en français** | Installation graphique sans Internet, disque chiffré possible, Windows conservé. |

Bureau XFCE léger avec thème sombre, fonctionne sur des PC modestes.

## Configuration conseillée

- PC 64 bits (x86-64), BIOS ou UEFI
- 4 Go de mémoire (2 Go minimum)
- 15 Go d'espace disque pour l'installation
- Une clé USB de 4 Go pour l'essai

## Télécharger

**[Télécharger HATARI OS 1.0](https://github.com/m-hatari/hatari-os/releases/download/v1.0/hatari-os-1.0-amd64.iso)** (ISO 64 bits, 1,4 Go)

Site web et guide d'installation : https://m-hatari.github.io/hatari-os/

Empreinte SHA256 : `98d063e9bdabd2f7614551db981ad9ce7dce5c73e0bc380a923f7d313d7890af`  
Clé de signature : `54BFE72D39B5E3D26AD285FC02C92D22183342D7` ([CLE-SIGNATURE.asc](CLE-SIGNATURE.asc))

## Construire l'ISO soi-même

Testé sur Ubuntu 24.04 (WSL2) avec live-build `1:20250505` (version Debian 13).

```bash
git clone https://github.com/m-hatari/hatari-os
cd hatari-os
lb config
sudo lb build
```

Le résultat est `live-image-amd64.hybrid.iso` (environ 1,5 Go). La construction demande
une connexion Internet et 25 Go d'espace libre.

## Organisation du dépôt

- `auto/` : la recette live-build
- `config/package-lists/` : les logiciels installés
- `config/hooks/` : les réglages appliqués pendant la construction
- `config/includes.chroot/` : les fichiers HATARI (outils, Academy, thème, installateur)
- `docs/` : la vision du projet et le journal de construction

## Licence

Les scripts et fichiers propres à HATARI sont sous licence **GPL-3.0** (voir [LICENSE](LICENSE)).
Les logiciels inclus gardent leurs propres licences. HATARI OS n'est pas un produit officiel
du projet Debian.

---

## English

**HATARI OS** is a lightweight, defensive, offline-first Linux distribution based on Debian 13,
fully in French, built for small businesses in French-speaking Africa. It ships an active
firewall, USB antivirus scanning, encrypted backups, an encrypted vault with KeePassXC,
offline cybersecurity training (HATARI Academy) and a French graphical installer that works
without Internet. License: GPL-3.0.
