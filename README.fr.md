# Rusty-Commander — gestionnaire de fichiers rapide à deux panneaux pour Windows 11

[Русский](README.md) | [English](README.en.md) | [Español](README.es.md) | [Deutsch](README.de.md) | **Français** | [简体中文](README.zh-CN.md) | [日本語](README.ja.md)

Rust + egui. Un seul `.exe` portable, sans installation. Thèmes sombre et clair, icônes, clavier et souris.

## Fonctionnalités

Les noms des commandes sont traduits ici pour faciliter la lecture ; cela ne signifie pas que l'interface du logiciel est traduite.

| Fonction | Utilisation |
|---|---|
| Deux panneaux et onglets | `Tab` ou clic ; `Ctrl+T` nouvel onglet, `Ctrl+W` fermer, `Ctrl+Tab` suivant ; clic central sur un dossier pour l'ouvrir dans un onglet |
| Sauvegardes | `Ctrl+P` → sauvegarde planifiée |
| Relancer une copie | Dans une tâche locale terminée, choisissez de réessayer les erreurs. Seuls les fichiers en échec dont la destination est connue sont repris |
| Raccourcis et présentation | `Ctrl+P` → touches, colonnes et couleurs : masquer type/taille/date, colorer les noms par extension, réaffecter les raccourcis |
| Préréglage « Balance » | Au premier lancement : thème clair, lignes aérées, extensions dans les noms. Les changements de présentation s'appliquent après Enregistrer. Nouveau dossier et Copier utilisent le panneau actif. Après mise à jour : `Ctrl+Shift+,` → appliquer Balance → Enregistrer ; échelle et taille de police restent inchangées |
| Mode compact | `Ctrl+Shift+,` → mode compact pour petits écrans. Une fenêtre étroite affiche les icônes seules ; l'agrandir rétablit le mode choisi. Disques et favoris restent dans la palette |
| Espaces de travail | `Ctrl+P` → espaces de travail : nommez et enregistrez les onglets. Ouvrir un ensemble remplace les onglets des deux panneaux. Pour archives/serveurs, le chemin du dossier local est enregistré |
| Navigation | Flèches, `PgUp/PgDn`, `Home/End`, `Enter`, `Backspace`, `Alt+←/→`, boutons latéraux de souris |
| Accès par nom | Commencez à saisir |
| Sélection | `Space` / `Insert`, `Shift+flèches`, `Ctrl/Shift+clic`, `Ctrl+A` |
| Taille des dossiers | `Space` calcule en arrière-plan, comme Total Commander ; `Alt+Shift+Enter` pour tous. Triez par taille pour repérer les dossiers volumineux |
| Glisser-déposer avec l'Explorateur | Depuis l'Explorateur vers un panneau local/dossier : vérifiez la destination et choisissez copier/déplacer. Vers l'Explorateur, copie par défaut ; pour déplacer, maintenez `Shift` jusqu'à la sortie de la fenêtre et au relâchement du bouton. L'Explorateur exécute ensuite l'opération |
| Presse-papiers du terminal | Clic droit copie la sélection ; sans sélection, colle directement depuis le presse-papiers Windows |
| Version | En-tête près de GitHub et © Mikhail Bandurkin ; barre de commandes en mode compact |
| Copier / déplacer | `F5` / `F6` ou glisser vers un dossier/l'autre panneau (`Shift` déplace). En arrière-plan, avec pourcentage, vitesse, temps restant, annulation |
| Aperçu rapide | `Ctrl+Q` / `F3` : texte UTF-8/UTF-16/Windows-1251, images, résumé du dossier, début de fichier binaire |
| Doublons | Dans un dossier local, `Ctrl+P` → rechercher des fichiers en double. Petits fichiers inclus, comparaison octet par octet, rapport copiable ; aucune suppression |
| Synchronisation | `Ctrl+F10` compare. Enregistrez sous un nom la paire de dossiers et les réglages pour recommencer. Copier le plan place les actions dans le presse-papiers |
| Recherche | `Alt+F7` : nom partiel ou masque (`*.jpg`, `photo_20??`) dans tous les sous-dossiers |
| Robocopy | `Shift+F5` : les 96 options regroupées en cases/champs, recherche, préréglages (copie, mise à jour, miroir, déplacement, vérification), aperçu de commande, journal, annulation. Options mémorisées |
| FTP, FTPS, SFTP | `Ctrl+N` : connexions, serveurs, test, empreinte de clé SFTP. Serveur parcouru comme un dossier ; `F5`/`F6` transfèrent dans les deux sens. Reconnexion/reprise après interruption. Mots de passe dans le Gestionnaire d'identification Windows, pas dans les fichiers du logiciel |
| Éditeur | `F4` remplace les panneaux : jusqu'à 20 onglets, coloration, recherche/remplacement avec regex (`Ctrl+F` / `Ctrl+H`), aller à la ligne (`Ctrl+G`), encodages, fins de ligne, sauvegarde sûre (`Ctrl+S`) |
| Outils | `F10` ou barre inférieure. **Copie :** Robocopy, cliché instantané. **Liens/fichiers :** liens symboliques, jonctions, fichiers de taille définie, fichiers creux, liens physiques, sensibilité à la casse. **Vérification :** hachages, comparaison fichiers/dossiers, sélection conditionnelle, flux NTFS, marque Internet. **Attributs/droits :** attributs, propriétaire, réinitialisation des droits, compression, chiffrement. **Suppression difficile :** fichiers verrouillés (identifier le processus, fermer/supprimer, supprimer au redémarrage), suppression rapide/filtrée, écrasement. **Disques :** clichés, défragmentation, chkdsk, informations du système de fichiers, noms 8.3 |
| Espace disque | `Alt+F10` : analyse multithread, carte rectangulaire ou anneaux (`Ctrl+M`), arborescence avec barres, 1 000 plus gros fichiers, candidats au nettoyage (temporaires, caches navigateur/GPU, vidages, Corbeille, Windows Update, compilations, anciens téléchargements, doublons). Carte : clic sélectionne, double-clic entre, clic droit / `Alt+↑` remonte. `Space` marque, `Del` Corbeille, `Shift+Del` définitif, `Ctrl+Enter` affiche dans le panneau. Windows, pagefile et hiberfil sont protégés |
| Renommer / nouveau dossier / nouveau fichier | `F2` / `F7` / `Shift+F4` |
| Supprimer | `F8` / `Del` Corbeille ; `Shift+Del` définitif, en arrière-plan selon disque/mode économique ou écrasement en 1/3 passes |
| File de tâches | Copies successives, les autres attendent. Pause ⏸, exécuter ensuite ⤒, ou immédiatement hors file dans le dialogue de copie. Jusqu'à 4 simultanées, réglable |
| Limite de vitesse | ⌚ sur la tâche : 10–500 Mo/s ou illimitée, modifiable en cours |
| Conflits | Demander affiche tailles/dates : remplacer, si plus récent, conserver les deux, ignorer, appliquer à tous |
| Renommage multiple | `Ctrl+M` : masque (`[N]`, `[E]`, compteur `[C]`, dossier `[P]`, `[DATE]`, date de prise de vue `[EXIF]`…), rechercher/remplacer avec regex, casse, aperçu vérifiant doublons/noms occupés |
| Annuler | `Ctrl+Z` : renommage y compris multiple, déplacement, copie (copies à la Corbeille), restauration depuis la Corbeille, création dossier/fichier |
| Journal | `Ctrl+J` : dernières 1 000 lignes, recherche, erreurs seules, copie du rapport filtré. Complet : `%APPDATA%\Rusty-Commander\journal.log` |
| Réglages des opérations | `Ctrl+,` : conflits, vitesse, disque/threads, seuil sans cache, vérification xxHash, priorité, écrasement, notifications |
| Palette | `Ctrl+P` : commandes, disques, dossiers, saisie de chemin |
| Filtre / chemin | `Ctrl+F` / `Ctrl+L` |
| Menu Explorateur | Clic droit sur fichier/espace vide : menu Windows (Ouvrir avec, Envoyer vers, 7-Zip…). `Shift` étend ; commandes propres en haut |
| Favoris | `Ctrl+B` ou ☆ dans le chemin ; barre sous l'en-tête ; `Ctrl+1…9` accède ; clic central ouvre dans l'autre panneau |
| Thème | `F9` : sombre → clair → Windows |
| Échelle | `Ctrl+molette`, `Ctrl+=` / `Ctrl+−`, `Ctrl+0` pour 100 % ; mémorisée |
| Largeur des panneaux | Faites glisser la séparation ; double-clic pour égaliser |
| Divers | `Ctrl+H` cachés, `Ctrl+U` échanger, `Ctrl+E` même dossier, ``Ctrl+` `` terminal, `Ctrl+Shift+E` Explorateur, `F1` tous les raccourcis |

Noms identiques : conserver les deux, remplacer, remplacer les anciens, ignorer ou demander. Onglets, chemins et réglages persistent entre sessions.

## Archives

Ouvrez avec `Enter`, revenez avec `Backspace`. `F3` affiche un fichier ; `F5` ou glisser vers un panneau local extrait la sélection sans modifier l'archive. Sélectionnez l'archive sur disque et `Alt+F9` pour tout extraire/vérifier la lecture. Pour créer, sélectionnez les sources et `Alt+F5`. Les deux commandes ouvrent le même dialogue d'opérations.

| Formats | Prise en charge |
|---|---|
| ZIP, 7z | Ouvrir, extraire, créer. JAR/APK/EPUB comme ZIP ; documents Office dans leurs applications |
| RAR, RAR5 | Lecture intégrée, mots de passe et volumes inclus. Conservez les volumes ensemble et ouvrez le premier. Créer/ajouter nécessite WinRAR sous licence avec `Rar.exe`. Pour mettre à jour, indiquez le nom existant et activez le remplacement des fichiers homonymes |
| TAR, TAR.GZ (TGZ), TAR.BZ2, TAR.XZ, TAR.ZST | Lire/créer fichiers et dossiers. Lister un TAR compressé parcourt tout le flux |
| GZ, BZ2, XZ, ZST, LZ4 | Lire/compresser un seul fichier |
| ISO, CAB, WIM, ESD, ARJ, LZH | Lecture via 7-Zip installé à son emplacement standard |
| ACE | Lecture expérimentale via Python système 3.10–3.14 et `acefile` dans Program Files |

Saisissez les mots de passe ZIP/7z/RAR dans l'application. Si les noms sont visibles sans mot de passe, une erreur peut n'apparaître qu'à la lecture. Les décodeurs externes ne prennent pas en charge les entrées chiffrées. La vérification lit les entrées accessibles et contrôle tailles/sommes lorsque le format et le décodeur le permettent.

Certains formats sont reconnus par signature. Gardez l'extension composée des TAR compressés. Archives imbriquées jusqu'à quatre niveaux ; aperçu/ouverture extrait le fichier sélectionné (1 Gio maximum) temporairement. Les fichiers ouverts dans une application externe peuvent y rester. Les archives solides peuvent exiger la lecture des entrées précédentes ; vérifier RAR peut demander davantage d'espace temporaire.

Limites : 200 000 entrées et 64 Gio décompressés. Les blocs de métadonnées TAR comptent dans le flux. Chemins dangereux rejetés ; écriture via liens/points d'analyse dans le chemin de destination interdite.

## Sauvegarde quotidienne d'un dossier

1. Source dans le panneau actif, dossier de sauvegarde existant dans l'autre, de préférence sur un autre disque physique.
2. `Ctrl+P` → sauvegarde planifiée : vérifiez les chemins, activez, réglez l'heure locale, Enregistrer.
3. Gardez le programme ouvert. Si l'heure est passée, un lancement avant minuit déclenche la copie du jour. Aucun rattrapage des jours manqués. Un planning par utilisateur.
4. Résultats dans `Ctrl+J`. Arrêt via le planning de la même instance. Erreurs temporaires : jusqu'à cinq essais, espacés de 30 secondes à 8 minutes. Arrêt manuel annule les essais du jour ; enregistrer à nouveau permet de relancer.

`Rusty-Commander-AAAA-MM-JJ` apparaît après vérification de l'arborescence/contenu par SHA-256. Restaurez par `F5` depuis le dossier du jour voulu. Un nom occupé reste inchangé. Chaque copie est complète ; surveillez l'espace et supprimez vous-même les copies inutiles.

`.rusty-commander-manifest.json` contient fichiers, tailles et sommes. Ignorez-le à la restauration ; nom réservé à la racine source. Si le dossier du jour existe, manifeste et chemin source sont vérifiés. Les anciens dossiers sans manifeste sont conservés, sans compter comme vérifiés. Avant nettoyage des temporaires abandonnés, assurez-vous qu'aucune autre fenêtre ne copie.

Contenu et dates de modification des fichiers ordinaires sont préservés, pas les droits, flux NTFS supplémentaires ni autres attributs. Racines source/destination imbriquées, liens, points d'analyse et EFS non pris en charge. Fermez les applications modifiant la source pour éviter des copies incohérentes.

## Connexions après mise à jour

Les mots de passe sont liés au protocole, adresse, port et utilisateur ; ressaisissez-les pour les anciens profils. Au premier accès SFTP, comparez l'empreinte à celle fournie par l'administrateur. Confirmation demandée avant envoi du mot de passe.

Les déplacements relisent les données serveur pour vérification, augmentant le trafic. Si l'intégrité reste incertaine, inspectez les deux emplacements avant de réessayer. Un remplacement échoué peut laisser l'ancienne version sous un nom temporaire inscrit au journal. FTP/SFTP ne garantissent pas un remplacement atomique sur tous les serveurs.

## Modes et protection des données

- Activez le mode économique dans `Ctrl+,` et enregistrez : une tâche en file, un thread pour copie locale/suppression en arrière-plan. Désactiver rétablit les réglages manuels ; exécution immédiate toujours disponible.
- Tri en arrière-plan au-delà de 10 000 lignes ; des clics répétés appliquent le dernier ordre choisi.
- Aperçu économique : 1 024 pixels par côté, budget décodeur 32 Mio ; normal : 1 600 pixels / 128 Mio. Les très grandes images peuvent ne pas s'afficher.
- Copie fiable active xxHash, demandes de conflit et tâches successives ; Enregistrer pour appliquer.
- Le filtrage retire la sélection des lignes disparues. Afficher tous les chemins développe la liste avant suppression. La suppression distante est irréversible.
- La synchronisation s'arrête sur erreur de lecture de dossier ; racines imbriquées interdites. Avec masque, les lignes de dossiers entiers sont ignorées par défaut ; une action manuelle sur un dossier concerne tout son contenu.

## Pourquoi la copie est rapide

- Disque détecté automatiquement : HDD un fichier, SSD 4 threads, NVMe/réseau 8. Fichiers dès 16 Mo toujours successifs ; réglage manuel possible.
- Windows utilise `CopyFileExW`, comme l'Explorateur : grands blocs, dates, attributs, flux NTFS. Dès 1 Go (réglable), contournement du cache Windows pour ne pas remplir la mémoire.
- Déplacement sur le même volume par renommage immédiat, même en fusionnant des dossiers existants.
- Priorité d'E/S basse toujours ou seulement quand le PC est occupé, comme Windows Update.

## Vérification des opérations

- Copie dans un temporaire voisin ; nom final seulement après écriture complète (et vérification xxHash si activée). Annulation/panne/extinction ne laissent pas de fichier partiel sous son vrai nom.
- Une copie complète remplace par un seul renommage ; aucun écrasement d'un autre fichier apparu pendant la copie.
- Source d'un déplacement supprimée seulement après copie réussie ; dossiers seulement vides. Jamais de remplacement fichier/dossier réciproque.
- La suppression ne suit pas liens/jonctions.
- Tâches inachevées de copie/déplacement/suppression en arrière-plan : `%APPDATA%\Rusty-Commander\pending.json`. Après panne/redémarrage, reprise sans recopier ni créer de doublons « (2) ». Refuser la reprise restaure les dossiers masqués pour suppression si leur appartenance à la tâche est vérifiable.
- Écrasement et suppression définitive ordinaire doivent être relancés après panne ; vérifiez d'abord les chemins.
- Annuler une copie avec `Ctrl+Z` contrôle les versions créées et ne supprime que les dossiers vides. Si des fichiers ont changé, consultez le journal.

## Architecture

- `core/` : noyau sans GUI, lecture/tri, copie/déplacement/suppression en arrière-plan avec progression/annulation/conflits, tailles, recherche, disques.
- `core/src/remote/` : FTP/FTPS (suppaftp), SFTP (russh), reconnexion/reprise.
- `core/src/tools/` : outils F10 ; `core/src/textfile.rs` : fichiers de l'éditeur.
- `core/src/diskmap.rs`, `core/src/mft.rs`, `core/src/treemap.rs`, `core/src/sunburst.rs`, `core/src/cleanup.rs`, `app/src/disk_ui.rs` : espace disque (`Alt+F10`).
- `app/` : interface egui/eframe (wgpu → DirectX 12) → `Rusty-Commander.exe`.

## Compiler et tester

```sh
git clone https://github.com/bandurkin-ai/Rusty-Commander.git
cd Rusty-Commander
cargo test --workspace
cargo build --release -p rusty-commander
```

Mesures sur 100 000 fichiers : `cargo test --locked --release --workspace -- --ignored --nocapture --test-threads=1 bench_listing huge_folder`. Fichiers temporaires ; mesures de trames avec/sans sélection complète.

Windows CI utilise `--locked --profile ci-test --workspace` pour les tests ordinaires et de performance. Ce profil optimisé (`opt-level = 3`) conserve `debug_assert!` et les contrôles de dépassement, sans LTO ni symboles de débogage. Les étapes performance et MFT réutilisent les binaires de test ; les seuils de temps ne changent pas. En local, `cargo test --workspace` garde le profil de développement standard.

L’exécutable est compilé séparément avec le `release` existant, LTO et `panic = "abort"` ; les tests nécessitent `unwind`, ce qui empêche de fusionner complètement ces compilations. Cargo met en cache les sources des dépendances et `target`, séparément par système, architecture et commit du compilateur. Si les manifestes changent, le cache le plus proche de ce compilateur est restauré et Cargo recompile les dépendances modifiées. Le premier lancement après changement de schéma de cache ou de compilateur se fait à froid.

Au lancement : chemin de dossier et `--backup`, `--customize`, `--compact`, `--duplicates`, `--workspaces` ou `--journal`. Comparaison : deux chemins et `--sync`.

Les tests d'interface exécutent egui sans fenêtre et vérifient clics, glisser-déposer et tailles. GitHub Actions ([workflow](.github/workflows/build.yml)) construit l'exécutable et publie les [Releases](https://github.com/bandurkin-ai/Rusty-Commander/releases). Assets contient le `.exe` et les sources ZIP/TAR.GZ de GitHub ; captures dans l'artefact Actions.

## Versions

Format `MAJOR.MINOR.BUILD`, par exemple `1.0.57`.

| Partie | Source |
|---|---|
| `MAJOR.MINOR` | `version` du `Cargo.toml` racine, modifiée manuellement lors des changements importants |
| `BUILD` | Numéro d'exécution GitHub Actions, augmente à chaque push |

Chaque push sur `main` crée une release étiquetée (`v1.0.57`) marquée Latest ; les anciennes restent. Les autres branches réécrivent `preview`. Version dans l'en-tête, propriétés du fichier et rapport de panne. [Dernière version](https://github.com/bandurkin-ai/Rusty-Commander/releases/latest).

Arguments : `Rusty-Commander.exe [dossier gauche] [dossier droit]`.

## Passer à Rusty-Commander

Profil séparé : présentation/onglets sous `Rusty-Commander` ; journal/tâches en attente dans `%APPDATA%\Rusty-Commander` (Linux `~/.config/rusty-commander`). Aucune migration automatique des anciens profils. Terminez les opérations et fermez les fenêtres avant mise à jour. Transférez éventuellement journal/planning vers le nouveau dossier de données avant premier lancement. Reconfigurez interface, onglets, connexions ; ressaisissez les mots de passe FTP/SFTP.

Nouvelles sauvegardes : `Rusty-Commander-AAAA-MM-JJ` avec `.rusty-commander-manifest.json`. Les anciennes restent sur disque et se restaurent manuellement.
