# Rusty-Commander — schneller Dateimanager mit zwei Dateifenstern für Windows 11

[Русский](README.md) | [English](README.en.md) | [Español](README.es.md) | **Deutsch** | [Français](README.fr.md) | [简体中文](README.zh-CN.md) | [日本語](README.ja.md)

Rust + egui. Eine portable `.exe`, keine Installation. Helles/dunkles Design, Symbole, Bedienung mit Tastatur und Maus.

## Funktionen

Die Befehlsnamen sind hier zur Orientierung übersetzt; dies bedeutet keine Übersetzung der Programmoberfläche.

| Funktion | Bedienung |
|---|---|
| Zwei Fenster, Registerkarten | `Tab` oder Klick; `Ctrl+T` neue Registerkarte, `Ctrl+W` schließen, `Ctrl+Tab` nächste; mittlere Maustaste auf Ordner öffnet eine Registerkarte |
| Sicherungen | `Ctrl+P` → geplante Sicherung |
| Kopierfehler wiederholen | Im abgeschlossenen lokalen Auftrag Fehler erneut versuchen wählen. Nur fehlgeschlagene Dateien mit bekanntem Ziel werden wiederholt |
| Tastenkürzel und Darstellung | `Ctrl+P` → Tasten, Spalten und Farben: Typ/Größe/Datum ausblenden, Namen nach Erweiterung färben, Kürzel neu zuweisen |
| Vorgabe „Balance“ | Beim ersten Start: helles Design, großzügige Zeilen, Erweiterungen im Namen. Darstellung erst mit Speichern übernehmen. Neuer Ordner/Kopieren betreffen das aktive Fenster. Nach einem Update: `Ctrl+Shift+,` → Balance anwenden → Speichern; Skalierung und Schriftgröße bleiben erhalten |
| Kompaktmodus | `Ctrl+Shift+,` → Kompaktmodus für kleine Bildschirme. Bei schmalen Fenstern erscheinen nur Befehlssymbole; Verbreitern stellt den gewählten Modus wieder her. Laufwerke/Favoriten bleiben über die Palette erreichbar |
| Arbeitsbereiche | `Ctrl+P` → Arbeitsbereiche: Registerkarten benennen und speichern. Öffnen ersetzt die Registerkarten beider Fenster. Für Archive/Server wird der lokale Ordnerpfad gespeichert |
| Navigation | Pfeiltasten, `PgUp/PgDn`, `Home/End`, `Enter`, `Backspace`, `Alt+←/→`, seitliche Maustasten |
| Namenssprung | Einfach tippen |
| Dateien markieren | `Space` / `Insert`, `Shift+Pfeiltasten`, `Ctrl/Shift+Klick`, `Ctrl+A` |
| Ordnergröße | `Space` berechnet im Hintergrund wie Total Commander; `Alt+Shift+Enter` für alle Ordner. Nach Größe sortieren, um große Ordner zu erkennen |
| Drag-and-drop mit Explorer | Aus Explorer auf ein lokales Fenster/einen Ordner ziehen, Ziel prüfen, Kopieren/Verschieben wählen. Zu Explorer wird standardmäßig kopiert; zum Verschieben `Shift` bis nach Verlassen des Fensters und Loslassen der Maustaste halten. Explorer führt die Aktion aus |
| Terminal-Zwischenablage | Rechtsklick kopiert die Auswahl; ohne Auswahl wird direkt aus der Windows-Zwischenablage eingefügt |
| Version | Kopfzeile neben GitHub und © Mikhail Bandurkin; kompakt in der Befehlsleiste |
| Kopieren / verschieben | `F5` / `F6` oder auf Ordner/anderes Fenster ziehen (`Shift` verschiebt). Hintergrundauftrag mit Prozent, Geschwindigkeit, Restzeit und Abbruch |
| Schnellansicht | `Ctrl+Q` / `F3`: UTF-8/UTF-16/Windows-1251-Text, Bilder, Ordnerübersicht, Anfang einer Binärdatei |
| Duplikate | Im lokalen Ordner `Ctrl+P` → doppelte Dateien finden. Auch kleine Dateien, byteweiser Vergleich, Bericht kopierbar; kein Löschen |
| Ordner synchronisieren | `Ctrl+F10` vergleicht. Ordnerpaar/Einstellungen benennen und für spätere Vergleiche speichern. Plan kopieren legt die Aktionen in die Zwischenablage |
| Dateisuche | `Alt+F7`: Teilname oder Maske (`*.jpg`, `foto_20??`) in allen Unterordnern |
| Robocopy | `Shift+F5`: alle 96 Schalter gruppiert als Felder/Kästchen, Suche, Vorgaben (Kopie, Aktualisieren, Spiegeln, Verschieben, Prüfen), Befehlsvorschau, Protokoll, Abbruch. Schalter werden gespeichert |
| FTP, FTPS, SFTP | `Ctrl+N`: Verbindungen, Serverliste, Verbindungstest, SFTP-Schlüsselfingerabdruck. Server wie Ordner durchsuchen; `F5`/`F6` übertragen in beide Richtungen. Wiederverbinden/Fortsetzen nach Abbruch. Kennwörter in der Windows-Anmeldeinformationsverwaltung, nicht in Programmdateien |
| Editor | `F4` ersetzt die Dateifenster: bis 20 Registerkarten, Syntaxfarben, Suchen/Ersetzen mit Regex (`Ctrl+F` / `Ctrl+H`), Zeilensprung (`Ctrl+G`), Kodierung, Zeilenenden, sicheres Speichern (`Ctrl+S`) |
| Werkzeuge | `F10` oder untere Leiste. **Kopieren:** Robocopy, Schattenkopie. **Verknüpfungen/Dateien:** symbolische Links, Junctions, feste Dateigröße, Sparse-Dateien, Hardlinks, Groß-/Kleinschreibung. **Prüfen:** Hashes, Datei-/Ordnervergleich, bedingte Auswahl, NTFS-Datenströme, Internetmarkierung. **Attribute/Rechte:** Attribute, Besitzer, Rechte zurücksetzen, Komprimierung, Verschlüsselung. **Hartnäckiges Löschen:** gesperrte Dateien (Prozess ermitteln, schließen/löschen, beim Neustart löschen), schnell/nach Filter löschen, Überschreiben. **Laufwerke:** Schattenkopien, Defragmentierung, chkdsk, Dateisysteminfos, 8.3-Namen |
| Speicherbelegung | `Alt+F10`: mehrfädiger Scan, Rechteck- oder Ringkarte (`Ctrl+M`), Ordnerbaum mit Balken, 1.000 größte Dateien, Bereinigungskandidaten (Temporäres, Browser-/GPU-Caches, Dumps, Papierkorb, Windows Update, Build-Ordner, alte Downloads, Duplikate). Karte: Klick wählt, Doppelklick öffnet, Rechtsklick / `Alt+↑` nach oben. `Space` markiert, `Del` Papierkorb, `Shift+Del` endgültig, `Ctrl+Enter` im Dateifenster zeigen. Windows, pagefile und hiberfil sind geschützt |
| Umbenennen / neuer Ordner / neue Datei | `F2` / `F7` / `Shift+F4` |
| Löschen | `F8` / `Del` Papierkorb; `Shift+Del` endgültig, im Hintergrund nach Laufwerk/Energiesparmodus oder mit 1/3 Überschreibdurchgängen |
| Warteschlange | Kopieraufträge nacheinander; andere warten. Pause ⏸, als Nächstes ⤒ oder sofort außerhalb der Warteschlange im Kopierdialog. Bis 4 gleichzeitig, einstellbar |
| Geschwindigkeitslimit | ⌚ beim Auftrag: 10–500 MB/s oder unbegrenzt, währenddessen änderbar |
| Konflikte | Nachfragen zeigt beide Größen/Datumswerte: Ersetzen, nur wenn neuer, beide behalten, überspringen, für alle anwenden |
| Mehrfachumbenennung | `Ctrl+M`: Maske (`[N]`, `[E]`, Zähler `[C]`, Ordner `[P]`, `[DATE]`, Aufnahmedatum `[EXIF]`…), Regex-Ersetzen, Groß-/Kleinschreibung, Vorschau prüft doppelte/belegte Namen |
| Rückgängig | `Ctrl+Z`: auch mehrfaches Umbenennen, Verschieben, Kopieren (Kopien in Papierkorb), Papierkorblöschung wiederherstellen, neue Ordner/Dateien |
| Protokoll | `Ctrl+J`: letzte 1.000 Zeilen, Textsuche, Fehlerfilter, gefilterten Bericht kopieren. Vollständig: `%APPDATA%\Rusty-Commander\journal.log` |
| Vorgangseinstellungen | `Ctrl+,`: Konflikte, Geschwindigkeit, Laufwerk/Threads, Cache-Umgehungsschwelle, xxHash-Prüfung, Priorität, Überschreiben, Benachrichtigungen |
| Befehlspalette | `Ctrl+P`: Befehle, Laufwerke, Ordner, Pfadeingabe |
| Filter / Pfad | `Ctrl+F` / `Ctrl+L` |
| Explorer-Menü | Rechtsklick auf Datei/leere Fläche: Windows-Kontextmenü (Öffnen mit, Senden an, 7-Zip…). `Shift` erweitert; eigene Befehle stehen oben |
| Favoriten | `Ctrl+B` oder ☆ im Pfad; Lesezeichenleiste unter dem Kopf; `Ctrl+1…9` springt; Mittelklick im anderen Fenster |
| Design | `F9`: dunkel → hell → Windows |
| Skalierung | `Ctrl+Mausrad`, `Ctrl+=` / `Ctrl+−`, `Ctrl+0` für 100%; gespeichert |
| Fensterbreite | Trennlinie ziehen; Doppelklick verteilt gleichmäßig |
| Sonstiges | `Ctrl+H` Versteckte, `Ctrl+U` Fenster tauschen, `Ctrl+E` gleicher Ordner, ``Ctrl+` `` Terminal, `Ctrl+Shift+E` Explorer, `F1` alle Kürzel |

Namenskonflikte: beide behalten, ersetzen, ältere ersetzen, überspringen oder nachfragen. Registerkarten, Pfade und Einstellungen bleiben zwischen Sitzungen erhalten.

## Archive

Mit `Enter` öffnen, mit `Backspace` zurück. `F3` zeigt Dateien; `F5` oder Ziehen in ein lokales Fenster entpackt die Auswahl, ohne das Archiv zu verändern. Archiv auf dem Laufwerk markieren und `Alt+F9` für vollständiges Entpacken/Lesetest drücken. Zum Erstellen Quelldateien auswählen und `Alt+F5` drücken. Beide öffnen denselben Vorgangsdialog.

| Formate | Unterstützung |
|---|---|
| ZIP, 7z | Öffnen, entpacken, erstellen. JAR/APK/EPUB als ZIP lesen; Office-Dokumente in ihren Anwendungen |
| RAR, RAR5 | Integriertes Lesen mit Kennwort/Teilen. Alle Teile im selben Ordner lassen, ersten öffnen. Erstellen/Erweitern benötigt lizenziertes WinRAR mit `Rar.exe`. Zum Aktualisieren vorhandenen Archivnamen angeben und gleichnamige Dateien ersetzen aktivieren |
| TAR, TAR.GZ (TGZ), TAR.BZ2, TAR.XZ, TAR.ZST | Dateien/Ordner lesen und erstellen. Verzeichnisanzeige komprimierter TAR liest den ganzen Datenstrom |
| GZ, BZ2, XZ, ZST, LZ4 | Einzeldatei lesen/komprimieren |
| ISO, CAB, WIM, ESD, ARJ, LZH | Lesen über 7-Zip im Standard-Installationsverzeichnis |
| ACE | Experimentell über System-Python 3.10–3.14 und `acefile` in Program Files |

ZIP-/7z-/RAR-Kennwörter im Programm eingeben. Sind Namen unverschlüsselt sichtbar, zeigt sich ein falsches Kennwort eventuell erst beim Lesen. Externe Decoder unterstützen keine verschlüsselten Einträge. Prüfungen lesen zugängliche Einträge und prüfen Größen/Prüfsummen, soweit Format/Decoder dies erlauben.

Einige Formate werden anhand der Signatur erkannt. Zusammengesetzte TAR-Erweiterungen beibehalten. Verschachtelte Archive bis vier Ebenen; Vorschau/Öffnen entpackt die gewählte Datei (bis 1 GiB) temporär. Extern geöffnete Dateien können dort verbleiben. Solide Archive benötigen gegebenenfalls das Lesen vorheriger Einträge; RAR-Prüfungen zusätzlichen temporären Platz.

Lesegrenzen: 200.000 Einträge und 64 GiB entpackte Daten. Bei TAR zählen Metadatenblöcke zum Datenstrom. Unsichere Zielpfade sowie Schreiben durch Links/Reparse Points im Zielpfad sind ausgeschlossen.

## Tägliche Ordnersicherung

1. Quelle im aktiven Fenster, vorhandenen Sicherungsordner im anderen öffnen, möglichst auf anderem physischen Laufwerk.
2. `Ctrl+P` → geplante Sicherung: Pfade prüfen, Zeitplan einschalten, Ortszeit einstellen, Speichern.
3. Programm geöffnet lassen. Ist die Zeit vorbei, startet ein Start vor Mitternacht die heutige Sicherung. Verpasste Tage werden nicht nachgeholt. Ein Zeitplan pro Benutzer.
4. Ergebnis in `Ctrl+J`. Über den Zeitplandialog derselben Instanz stoppen. Temporäre Fehler: bis fünf Wiederholungen mit 30 Sekunden bis 8 Minuten Abstand. Manuelles Stoppen beendet heutige Wiederholungen; erneutes Speichern kann neu starten.

`Rusty-Commander-JJJJ-MM-TT` erscheint erst nach Prüfung von Ordnerbaum/Inhalten per SHA-256. Wiederherstellen mit `F5` aus dem Tagesordner. Ein belegter Name bleibt unverändert. Jede Sicherung ist vollständig; freien Platz überwachen und alte Kopien selbst entfernen.

`.rusty-commander-manifest.json` enthält Dateien, Größen und Prüfsummen. Beim Wiederherstellen auslassen; der Name ist im Quellwurzelordner reserviert. Existiert der heutige Ordner, werden Manifest und Quellpfad geprüft. Alte Ordner ohne Manifest bleiben erhalten, gelten aber nicht als geprüft. Vor Bereinigung verwaister temporärer Ordner sicherstellen, dass kein anderes Fenster kopiert.

Gesichert werden normale Dateiinhalte/Änderungszeiten, keine Rechte, zusätzlichen NTFS-Datenströme oder sonstigen Attribute. Ineinander liegende Quell-/Zielwurzeln, Links, Reparse Points und EFS-Dateien werden nicht unterstützt. Programme schließen, die Quelldaten ändern, um inkonsistente Kopien zu vermeiden.

## Serververbindungen nach Updates

Kennwörter sind an Protokoll, Adresse, Port und Benutzer gebunden; alte Profile benötigen erneute Eingabe. Beim ersten SFTP-Zugriff Fingerabdruck mit der Angabe des Serveradministrators vergleichen. Bestätigung erfolgt vor Kennwortübertragung.

Verschieben liest Serverdaten zur Prüfung erneut und erhöht den Datenverkehr. Bei unbestätigter Integrität beide Orte vor einem Wiederholungsversuch prüfen. Fehlgeschlagenes Ersetzen kann die alte Version unter einem im Protokoll genannten temporären Namen belassen. FTP/SFTP garantieren nicht auf jedem Server atomaren Austausch.

## Betriebsarten und Datensicherheit

- Energiesparmodus in `Ctrl+,` aktivieren und speichern: ein Warteschlangenauftrag, je ein Thread für lokale Kopien/Hintergrundlöschen. Abschalten stellt manuelle Einstellungen wieder her; Sofortaufträge bleiben möglich.
- Sortieren ab 10.000 Zeilen läuft im Hintergrund; erneute Klicks übernehmen die zuletzt gewählte Reihenfolge.
- Energiesparvorschau: maximal 1.024 Pixel pro Seite und 32 MiB Decoderbudget; normal 1.600 Pixel / 128 MiB. Sehr große Bilder erscheinen eventuell nicht.
- Zuverlässiges Kopieren aktiviert xxHash, Konfliktnachfragen und aufeinanderfolgende Aufträge; mit Speichern übernehmen.
- Filtern entfernt Markierungen verschwundener Zeilen. Alle Pfade anzeigen erweitert vor dem Löschen die Objektliste. Serverlöschung ist unwiderruflich.
- Synchronisation stoppt bei Verzeichnis-Lesefehlern; verschachtelte Wurzeln sind unzulässig. Bei Masken werden ganze Ordnerzeilen standardmäßig übersprungen; manuelle Ordneraktionen gelten für alle Inhalte.

## Warum Kopieren schnell ist

- Automatische Laufwerkserkennung: HDD eine Datei, SSD 4 Threads, NVMe/Netzwerk 8. Große Dateien ab 16 MB immer einzeln; manuell einstellbar.
- Unter Windows `CopyFileExW` wie Explorer: große Blöcke, Datum, Attribute und NTFS-Datenströme. Ab 1 GB (einstellbar) ohne Windows-Cache, damit der Speicher frei bleibt.
- Verschieben innerhalb eines Volumes per sofortiger Umbenennung, auch beim Zusammenführen vorhandener Ordner.
- Niedrige E/A-Priorität immer oder nur bei beschäftigtem PC, wie Windows Update.

## Prüfung von Dateioperationen

- Kopien entstehen in benachbarten temporären Dateien; endgültiger Name erst nach vollständigem Schreiben (und optionaler xxHash-Prüfung). Abbruch/Absturz/Stromausfall hinterlassen keine halbe Datei unter echtem Namen.
- Eine fertige Kopie ersetzt per einzelner Umbenennung; zwischenzeitlich erschienene fremde Dateien werden nicht überschrieben.
- Verschiebequelle erst nach erfolgreicher Kopie löschen; Ordner nur leer. Dateien und Ordner ersetzen einander niemals.
- Löschen folgt keinen Links/Junctions.
- Unfertige Kopier-/Verschiebe-/Hintergrundlöschaufträge: `%APPDATA%\Rusty-Commander\pending.json`. Nach Absturz/Neustart setzt Fortsetzen ohne erneute Kopien oder „(2)“-Duplikate fort. Ablehnen stellt versteckte Löschordner wieder her, wenn deren Zugehörigkeit zum Auftrag bestätigt werden kann.
- Überschreiben und gewöhnliches endgültiges Löschen nach Absturz neu starten; vorher Pfade prüfen.
- `Ctrl+Z` für Kopieren prüft erzeugte Dateiversionen und entfernt nur leere Ordner. Bei Änderungen Protokollmeldung lesen.

## Aufbau

- `core/`: ohne GUI, Verzeichnislesen/-sortieren, Hintergrundkopieren/-verschieben/-löschen mit Fortschritt/Abbruch/Konflikten, Größen, Suche, Laufwerke.
- `core/src/remote/`: FTP/FTPS (suppaftp), SFTP (russh), Wiederverbindung/Fortsetzen.
- `core/src/tools/`: F10-Werkzeuge; `core/src/textfile.rs`: Editor-Dateiverarbeitung.
- `core/src/diskmap.rs`, `core/src/mft.rs`, `core/src/treemap.rs`, `core/src/sunburst.rs`, `core/src/cleanup.rs`, `app/src/disk_ui.rs`: Speicheranalyse (`Alt+F10`).
- `app/`: egui/eframe-Oberfläche (wgpu → DirectX 12) → `Rusty-Commander.exe`.

## Bauen und testen

```sh
git clone https://github.com/bandurkin-ai/Rusty-Commander.git
cd Rusty-Commander
cargo test --workspace
cargo build --release -p rusty-commander
```

100.000-Dateien-Messung: `cargo test --locked --release --workspace -- --ignored --nocapture --test-threads=1 bench_listing huge_folder`. Temporäre Dateien, Bildzeit mit/ohne vollständige Markierung.

Windows CI verwendet für normale Tests und Messungen `--locked --profile ci-test --workspace`. Das optimierte Profil (`opt-level = 3`) behält `debug_assert!` und Überlaufprüfungen bei, verzichtet aber auf LTO und Debugsymbole. Leistungs- und MFT-Prüfungen nutzen die fertigen Testprogramme; Zeitgrenzen bleiben unverändert. Lokal verwendet `cargo test --workspace` weiterhin das normale Entwicklungsprofil.

Die ausführbare Datei entsteht separat im bisherigen `release` mit LTO und `panic = "abort"`; Tests benötigen `unwind`, daher lassen sich beide Builds nicht vollständig zusammenführen. Cargo speichert Abhängigkeitsquellen und `target`, getrennt nach Betriebssystem, Architektur und Compiler-Commit. Nach Manifeständerungen wird der nächstpassende Cache dieses Compilers geladen und Cargo baut geänderte Abhängigkeiten neu. Der erste Lauf nach Wechsel von Cache-Schema oder Compiler ist ohne passenden Cache.

Start mit Ordnerpfad und `--backup`, `--customize`, `--compact`, `--duplicates`, `--workspaces` oder `--journal`. Vergleich: zwei Pfade und `--sync`.

Oberflächentests führen egui fensterlos aus und prüfen Klicks, Ziehen und Größenberechnungen. GitHub Actions ([Workflow](.github/workflows/build.yml)) erstellt die `.exe` und veröffentlicht [Releases](https://github.com/bandurkin-ai/Rusty-Commander/releases). Assets: `.exe` und GitHubs ZIP-/TAR.GZ-Quellarchive; Screenshots im Actions-Artefakt.

## Versionen

Format `MAJOR.MINOR.BUILD`, etwa `1.0.57`.

| Teil | Herkunft |
|---|---|
| `MAJOR.MINOR` | `version` im Haupt-`Cargo.toml`, bei wesentlichen Änderungen manuell erhöht |
| `BUILD` | GitHub-Actions-Laufnummer, wächst mit jedem Push |

Jeder Push nach `main` erstellt ein neues Release mit Tag (`v1.0.57`), als Latest markiert; alte bleiben erhalten. Andere Zweige überschreiben `preview`. Version in Kopfzeile, Dateieigenschaften und Absturzbericht. [Neueste Version](https://github.com/bandurkin-ai/Rusty-Commander/releases/latest).

Argumente: `Rusty-Commander.exe [linker Ordner] [rechter Ordner]`.

## Wechsel zu Rusty-Commander

Eigenes Profil: Darstellung/Registerkarten unter `Rusty-Commander`; Protokoll/offene Aufträge in `%APPDATA%\Rusty-Commander` (Linux `~/.config/rusty-commander`). Keine automatische Übernahme alter Profile. Vorgänge beenden, alle Fenster schließen. Protokoll und Sicherungszeitplan können vor Erststart in den neuen Datenordner übertragen werden. Darstellung, Registerkarten und Verbindungen neu einrichten; FTP-/SFTP-Kennwörter erneut eingeben.

Neue Sicherungen: `Rusty-Commander-JJJJ-MM-TT` mit `.rusty-commander-manifest.json`. Alte Sicherungen bleiben auf dem Laufwerk und lassen sich manuell wiederherstellen.
