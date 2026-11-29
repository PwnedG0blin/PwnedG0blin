# SnapShift 1.0.0 Beta 3 — 2026-11-29

## Deutsch
**HDR behalten. Einfach teilen.**

Universal-Beta für macOS 14.0+. Automatische lokale HEIC-/HEIF-Teilen-Kopien (PNG oder optional JPG). HDR-Original bleibt unverändert. Ausgabe in SDR/sRGB (8 Bit). PNG bei Text oder Unsicherheit; JPG nur bei detailreichen Inhalten ohne erkannten Text und mindestens 20 % Größenersparnis. Keine dauerhafte Abfrage, Uploads, Telemetrie, Bildschirmüberwachung, FFmpeg- oder Homebrew-Abhängigkeit. Keine Überschreibung vorhandener Ausgaben. ClipShift und MOV-Dateien bleiben unverändert.

Apple Silicon mit macOS 27.3 getestet; Intel und ältere Systeme noch nicht separat praktisch getestet. Lokal ad-hoc signiert, nicht notarisiert. Nach Installation „Für Desktop aktivieren“ wählen. Automation für System Events und Desktop-Zugriff ggf. erforderlich; kein Festplattenvollzugriff oder Bildschirmaufnahmezugriff. MIT, kostenlos.

**Neu in Beta 3:** Vorhandene Desktop-Ordneraktionen werden anhand ihres Pfads wiederverwendet; Skripte werden mit dem von System Events erwarteten HFS-Pfad registriert. Wiederholtes Aktivieren erzeugt keine zweite Desktop-Registrierung. Deaktivieren entfernt nur SnapShifts Skript, nicht die gemeinsame Ordneraktion oder ClipShift. Berechtigungshinweise erscheinen nur bei tatsächlicher Automation-Verweigerung.

**Seit Beta 2:** Deutsch und Englisch sind direkt in der App auswählbar. Die Auswahl wirkt sofort und bleibt gespeichert; ohne gespeicherte Auswahl folgt die App Deutsch bzw. Englisch der Systemsprache. Hauptfenster, About-Menü und Statushinweise sind übersetzt. Das About-Fenster öffnet nur über das App-Menü und wird beim Start nicht wiederhergestellt.

## English
**Keep HDR. Share with ease.**

Universal beta for macOS 14.0+. Automatic local HEIC/HEIF sharing copies (PNG or optional JPG). The HDR original remains unchanged. Output is 8-bit SDR/sRGB. PNG for text or uncertain content; JPG only for clearly detailed content with no detected text and at least 20% smaller file size. No periodic polling, uploads, telemetry, screen monitoring, FFmpeg or Homebrew dependencies. Existing outputs are not overwritten. ClipShift and MOV files are unaffected.

Tested on Apple silicon with macOS 27.3; Intel and earlier macOS versions have not yet been separately tested in use. Locally ad-hoc signed, not notarized. Select “Für Desktop aktivieren” after installation. System Events automation and Desktop access may be required; no Full Disk Access or Screen Recording permission. MIT, free.

**New in Beta 3:** Existing Desktop Folder Actions are reused by path; scripts are registered using the HFS path expected by System Events. Repeated activation does not create a duplicate Desktop registration. Disabling removes only SnapShift's script, preserving the shared Folder Action and ClipShift. Permission guidance appears only when automation access is actually denied.

**Since Beta 2:** German and English can be selected directly in the app. The selection applies immediately and persists; without a saved selection, the app follows the system language for German or English. The main window, About menu and status messages are translated. The About window opens only from the app menu and is not restored at launch.

## Release assets
Planned tag: `snapshift-v1.0.0-beta.3` (pre-release).

- `SnapShift-1.0.0-beta.3-Mac.dmg`
- `SnapShift-1.0.0-beta.3-Source.zip`
- `SHA256SUMS.txt`

[Installationsanleitung / German guide](README.de.md) · [English guide](README.en.md)

Developed by [PwnedG0blin](https://github.com/PwnedG0blin)  
Local · Free · No periodic polling
