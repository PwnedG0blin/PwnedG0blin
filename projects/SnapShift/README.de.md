# SnapShift 1.0.0 Beta 3

**Public Beta – Projektseite veröffentlicht; Download noch ausstehend**

**HDR behalten. Einfach teilen.**

[English](README.en.md) · [Versionshinweise / Release notes](RELEASE-NOTES.md) · [Alle Projekte](../../README.md)

SnapShift erstellt automatisch kompatible PNG-/JPG-Teilen-Kopien neuer HEIC-/HEIF-Dateien direkt auf dem Mac-Schreibtisch. Das HDR-Original bleibt unverändert erhalten.

## Voraussetzungen
- macOS 14.0 Sonoma oder neuer; keine festgelegte obere Versionsgrenze.
- Universal-App und Worker für Apple Silicon und Intel.
- Praktisch getestet auf Apple Silicon mit macOS 27.3. Intel und ältere unterstützte macOS-Versionen wurden noch nicht separat im Betrieb getestet.
- Keine FFmpeg-, Homebrew-, Python- oder Cloud-Abhängigkeit zur Nutzung.

**Seit Beta 2:** Deutsch und Englisch sind direkt in der App auswählbar. Die Auswahl wirkt sofort und bleibt gespeichert; ohne gespeicherte Auswahl folgt die App Deutsch bzw. Englisch der Systemsprache. Hauptfenster, About-Menü und Statushinweise sind übersetzt. Das About-Fenster öffnet nur über das App-Menü und wird beim Start nicht wiederhergestellt.

**Neu in Beta 3:** Vorhandene Desktop-Ordneraktionen werden anhand ihres Pfads wiederverwendet; Skripte werden mit dem von System Events erwarteten HFS-Pfad registriert. Wiederholtes Aktivieren erzeugt keine zweite Desktop-Registrierung. Deaktivieren entfernt nur SnapShifts Skript, nicht die gemeinsame Ordneraktion oder ClipShift. Berechtigungshinweise erscheinen nur bei tatsächlicher Automation-Verweigerung.

## Funktionen
- Native Ordneraktion reagiert auf neue einzelne HEIC-/HEIF-Dateien direkt auf dem Desktop. Keine dauerhafte Intervallprüfung oder Bildschirmüberwachung. Nur die neu eingetroffene Datei wird begrenzt auf Schreibabschluss geprüft.
- Lokale Texterkennung mit Apple Vision; Bewertung der Farbvielfalt und gleichförmiger Flächen.
- PNG bei Text, Oberflächen, flächigen oder unsicheren Inhalten. JPG (Qualität 92 %) bei eindeutig detailreichen Bildern ohne erkannten Text, sofern mindestens 20 % kleiner als die PNG-Kopie. JPG ist abschaltbar.
- Teilen-Kopie als `Dateiname – Teilen.png` oder `Dateiname – Teilen.jpg` neben dem Original. SDR/sRGB mit 8 Bit pro Kanal über Apple ImageIO; Abmessungen und Ausrichtung bleiben erhalten. Standortmetadaten werden nicht übernommen.
- HEIC-/HEIF-Original bleibt unverändert. Kein Überschreiben vorhandener Ausgaben. Wiederholte Ereignisse werden anhand lokaler Prüfsummen erkannt; mehrere Bilder werden nacheinander verarbeitet.
- Keine Änderung von MOV-Dateien oder ClipShifts eigener Funktion; vorhandene Desktop-Ordneraktionen werden gemeinsam genutzt.

Die Formatwahl ist eine konservative Heuristik und keine garantierte Inhaltserkennung. Die Teilen-Kopie ist keine HDR-Archivkopie.

## Installation
1. DMG öffnen und SnapShift.app in Programme ziehen.
2. App öffnen und „Für Desktop aktivieren“ wählen.
3. Bei Bedarf Automation für System Events und Desktop-Zugriff erlauben. Festplattenvollzugriff und Bildschirmaufnahmezugriff sind nicht erforderlich.
4. Eine neue HEIC-/HEIF-Aufnahme direkt auf dem Desktop speichern.

Vorhandene Bilder werden nicht gesammelt verarbeitet. Nach der Einrichtung kann die App geschlossen werden. „Deaktivieren“ entfernt ausschließlich SnapShifts Skript aus der gemeinsamen Desktop-Ordneraktion; andere Skripte bleiben erhalten.

Die Beta ist lokal ad-hoc signiert, nicht Developer-ID-signiert oder Apple-notarisiert. Globale Sicherheitseinstellungen müssen nicht abgeschaltet werden.

## Datenschutz und Grenzen
Keine Uploads, Telemetrie, externen KI-Dienste oder Speicherung erkannten Textes. Worker, Einstellungen, Sperrdateien und lokale Verarbeitungsbelege (Dateinamen, Prüfsummen, Formatwahl) befinden sich unter `~/Library/Application Support/SnapShift/`; Fehler ggf. in `last-error.json`. „Ordner öffnen“ führt dorthin. Die Ordneraktion liegt unter `~/Library/Scripts/Folder Action Scripts/SnapShift – HEIC auf Desktop.scpt`.

Keine Verarbeitung von Videos, Live Photos, animierten HEIF-Sequenzen, RAW oder Unterordnern. Grenzen: 256 MiB Eingabedaten, 16.000 Pixel je Seite, 40 Megapixel. Für vollständige HDR-/Aufnahmemetadaten das Original behalten.

## Build und Veröffentlichung
Das Quellpaket verwendet Xcode/Command Line Tools und macOS-SDK. `./scripts/build.sh` baut beide Architekturen für macOS 14.0. Der DMG-Bau benötigt Python mit ds-store 1.3.1 und mac-alias 2.2.2 ausschließlich als Build-Werkzeuge; siehe Quellpaket.

Datei: `SnapShift-1.0.0-beta.3-Mac.dmg` · Geplanter Tag: `snapshift-v1.0.0-beta.3`.

[Releases](https://github.com/PwnedG0blin/PwnedG0blin/releases) — die fertige Beta ist dokumentiert; DMG und Quellpaket müssen noch als Release-Assets veröffentlicht werden.

## Support und Lizenz
[Fehler melden](https://github.com/PwnedG0blin/PwnedG0blin/issues) · [Support](https://pwnedg0blin.pages.dev/support). Bitte private Dateinamen und Diagnosedaten vor dem Teilen entfernen.

MIT · Kostenlos · © 2026 PwnedG0blin.

Developed by [PwnedG0blin](https://github.com/PwnedG0blin)  
Local · Free · No periodic polling
