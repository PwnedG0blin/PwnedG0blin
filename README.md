<p align="center">
  <img src="assets/profile-header.svg" alt="PwnedG0blin — independent macOS, iOS, iPadOS and Android software development" width="100%">
</p>

# PwnedG0blin — Apps für Mac, iPhone, iPad und Android

**Unabhängige Softwareentwicklung: Android-Emulation, Windows- und Linux-Virtualisierung, Videobearbeitung und spielerische Umweltbildung.**

**Independent software development:** Android emulation, Windows ARM64 and Ubuntu ARM virtual machines for Mac, video editing for iPhone and iPad, and nature learning games for children.

[**Website**](https://pwnedg0blin.pages.dev/) · [**Projektübersicht / Project overview**](https://pwnedg0blin.pages.dev/projekte) · [**Support**](https://pwnedg0blin.pages.dev/support)

[Projekte / Projects](#projekte--projects) · [Testversionen / Downloads](#testversionen--downloads) · [Kontakt und Unterstützung](#kontakt-und-unterstützung)

## Projekte / Projects

### [Stratovo — Android, Windows & Ubuntu for Mac](https://github.com/PwnedG0blin/Stratovo)

Kostenlose Open-Source-App für Android-Emulation sowie Windows-ARM64- und Ubuntu-ARM-VMs auf Macs mit Apple Silicon. APK-Installation, eigene Playerfenster und dauerhaft gespeicherte Gastsysteme. **macOS 14+ · Öffentliche Beta 7.7.**

Neu: aufgeräumte Systemübersicht, beschriftete Einstellungsbuttons und Installationen mit ihren lokalen Daten über den macOS-Papierkorb entfernen. [Beta 7.7 herunterladen und Änderungen ansehen](https://github.com/PwnedG0blin/Stratovo/releases/tag/v1.0.0-beta.7.7).

Free, open-source macOS app for Android emulation, Windows ARM64 and Ubuntu ARM virtual machines on Apple silicon, with APK installation and persistent guest storage. One guest runs at a time. **Public Beta 7.7.** Includes a compact system library, labeled settings buttons and guest installation removal through the macOS Trash. [Release notes and downloads](https://github.com/PwnedG0blin/Stratovo/releases/tag/v1.0.0-beta.7.7). [English documentation](https://github.com/PwnedG0blin/Stratovo#readme).

### [Scenalto — Video Editor for iPhone & iPad](projects/Scenalto)

Videoeditor für iPhone und iPad mit Touch-Bedienung und präzisem Videoschnitt. **iOS / iPadOS · In Entwicklung.**

Video editor for iPhone and iPad, designed for touch controls and precise video editing. **In development.**

### [Mirravel — iPhone Mirroring Diagnostics for Mac](projects/Mirravel)

Mirravel richtet sich an Nutzerinnen und Nutzer in der Europäischen Union und verfolgt das Ziel, Apples regionale Einschränkung für iPhone Mirroring experimentell zu umgehen. Dafür bietet es Diagnose und Änderungen auf der Mac-Seite mit Sicherung und Rücknahme eigener Änderungen. Am 23. Oktober 2026 habe ich iPhone Mirroring aus der EU mit iOS 27.2 RC und macOS 27.2 RC erfolgreich getestet. Prüfungen auf dem iPhone und spätere Systemupdates können die Verbindung weiterhin beeinflussen.

Mirravel is intended for users in the European Union and aims to experimentally bypass Apple’s regional restriction on iPhone Mirroring. It provides diagnostics and Mac-side configuration changes with backup and restore of its own changes. On 23 October 2026, I successfully tested iPhone Mirroring from within the EU with iOS 27.2 RC and macOS 27.2 RC. iPhone-side eligibility checks and future system updates may still affect connectivity.

Kostenloser Open-Source-Helfer für iPhone-Mirroring-Diagnose und experimentelle Mac-Konfiguration mit Sicherung und Rücknahme eigener Änderungen. **macOS 15+ · Apple Silicon oder Intel mit T2 · 1.0.0 Release.**

Free, open-source macOS helper for iPhone Mirroring diagnostics and experimental configuration, including backup and restore of its own changes. **Experimental regional configuration; a successful mirroring connection is not guaranteed.**

### [Wimmelwelt: Naturdetektive — Nature Learning & Hidden Object Game for Kids](projects/Naturdetektive)

Kostenloses Wimmel- und Lernspiel für Kinder über Tiere, Lebensräume und Umweltschutz. Für iPhone, iPad und Android geplant, ohne Werbung und Tracking, mit lokalem Spielfortschritt. **In Entwicklung.**

Free nature learning and hidden object game for kids about wildlife, habitats and environmental protection. Planned for iPhone, iPad and Android, with no ads or tracking and locally saved progress. **In development.**

**Bisherige Namen / Previous names:** Pixelkoje → Stratovo · FrameForge → Scenalto. **Wimmelwelt: Naturdetektive** behält seinen Namen; unter dem App-Symbol heißt sie **Naturdetektive**.

### [ClipShift — Automatic MOV to MP4 for macOS](projects/ScreenRecordingMP4)

**Developed by PwnedG0blin.** Kostenloses macOS-Zusatztool: Neue MOV-Bildschirmaufnahmen auf dem Schreibtisch automatisch in MP4 umwandeln – über native Ordneraktionen, ohne dauerhafte Intervallprüfung. Zweisprachige Installation (**Deutsch / English**) und optionale Löschung des MOV-Originals nach erfolgreicher Konvertierung. [Deutsch](projects/ScreenRecordingMP4/README.de.md) · [English](projects/ScreenRecordingMP4/README.en.md) · [DMG-Beta](https://github.com/PwnedG0blin/PwnedG0blin/releases/tag/clipshift-v0.2.0-beta.2) · [Quellcode-Installer](projects/ScreenRecordingMP4/INSTALL.command).

Free macOS utility that converts new MOV screen recordings on the Desktop to MP4 using native Folder Actions instead of polling. Bilingual installer, English/German guides and optional source deletion after successful conversion. FFmpeg required; Liquid Glass DMG public beta; ad-hoc signed, not notarized, and not yet verified on a clean Mac.

### [SnapShift — Keep HDR. Share with ease.](https://github.com/PwnedG0blin/SnapShift)

**Developed by PwnedG0blin.** Kostenlose, lokale macOS-App für automatische PNG-/JPG-Teilen-Kopien neuer HEIC-/HEIF-Aufnahmen auf dem Schreibtisch. HDR-Originale bleiben unverändert; die Kopien sind SDR/sRGB. Keine Cloud, Telemetrie, regelmäßige Hintergrundabfrage oder FFmpeg-Abhängigkeit. **macOS 14+ · Universal (Apple Silicon & Intel) · 1.0.0 Beta 3 · Public Beta – Released.** Neu: gemeinsame Desktop-Ordneraktion ohne doppelte Registrierung; Deutsch/Englisch direkt in der App auswählbar. Apple Silicon unter macOS 27.3 getestet; Intel/ältere Systeme noch nicht separat praktisch getestet. [Deutsch](https://github.com/PwnedG0blin/SnapShift/blob/main/README.de.md) · [English](https://github.com/PwnedG0blin/SnapShift/blob/main/README.en.md) · [Release Notes](https://github.com/PwnedG0blin/SnapShift/blob/main/RELEASE-NOTES.md).

Free local macOS utility that automatically creates PNG/JPG sharing copies of new HEIC/HEIF Desktop images while preserving the original HDR files. Native Folder Actions, conservative format selection, optional JPG, no polling or telemetry. MIT; ad-hoc signed, not notarized. Beta 3 reuses existing Desktop Folder Actions without duplicate registrations and preserves ClipShift. German/English language selection is available in the app. Public Beta 3 released. [Download and standalone repository](https://github.com/PwnedG0blin/SnapShift#download).

## Testversionen / Downloads

- **[Stratovo: Einrichtung und Mac-Test-Builds](https://github.com/PwnedG0blin/Stratovo#install-or-build)** — Android-Emulator, Windows-ARM64- und Ubuntu-ARM-VMs; Voraussetzungen und Grenzen stehen direkt beim Projekt.
- **[Mirravel 1.0.0 Release](https://github.com/PwnedG0blin/PwnedG0blin/releases/tag/mirravel-v1.0.0)** — Mac-App, Quellen und Prüfsummen. Wiederanwendung nach macOS-Updates; erfolgreiche Verbindung mit iOS und macOS 27.2 RC bestätigt.
- **[ClipShift: Liquid Glass DMG (Beta)](https://github.com/PwnedG0blin/PwnedG0blin/releases/tag/clipshift-v0.2.0-beta.2)** — MOV → MP4, zweisprachiges Installationsprogramm, Anleitung und Prüfsumme; nicht notarisiert.
- **[SnapShift 1.0.0 Beta 3 – Download](https://github.com/PwnedG0blin/SnapShift#download)** — HEIC/HEIF → PNG/JPG, HDR-Original bleibt erhalten; öffentliche Universal-Beta. / Public universal beta.
- Scenalto und Naturdetektive befinden sich in Entwicklung; auf diesen Projektseiten wird kein bereits veröffentlichter App-Store-Download behauptet.

Funktionsumfang und Verfügbarkeit richten sich nach dem jeweiligen Entwicklungsstand. Tests, Lizenzhinweise und bekannte Einschränkungen stehen direkt beim Projekt.

## Austausch und Beiträge

Fehlerberichte, konkrete Verbesserungsvorschläge und Beiträge zu öffentlichen Quellcodes sind willkommen. Für Stratovo: [Beitragshinweise](https://github.com/PwnedG0blin/Stratovo/blob/main/CONTRIBUTING.md) und [Fehlerberichte](https://github.com/PwnedG0blin/Stratovo/issues). Für Mirravel: [Fehlerdiagnose](projects/Mirravel#fehlerdiagnose). Vor dem Teilen von Protokollen private Angaben entfernen.

## Kontakt und Unterstützung

[**X · @PwnedG0blin**](https://x.com/PwnedG0blin) · [**GitHub Sponsors · Entwicklungsarbeit unterstützen**](https://github.com/sponsors/PwnedG0blin) · [**Patreon · Entwicklungsarbeit unterstützen**](https://www.patreon.com/cw/PwnedG0blinApp) · [**GoFundMe · Naturdetektive**](https://www.gofundme.com/u/360e08e6-c72f-4696-b609-a74f4ef3295d)

Auf X teile ich Neuigkeiten und Einblicke. GitHub Sponsors und Patreon unterstützen meine gesamte Entwicklungsarbeit an Stratovo, Scenalto, Mirravel, ClipShift, SnapShift und Wimmelwelt: Naturdetektive. GitHub Sponsors bietet monatliche Unterstützung ab $2 und eine einmalige Unterstützung für $10. Die GoFundMe-Kampagne gilt der kostenlosen Umwelt-Lern-App für Kinder.

GitHub Sponsors and Patreon support development across Stratovo, Scenalto, Mirravel, ClipShift, SnapShift and Wimmelwelt: Naturdetektive. The GoFundMe campaign is dedicated to the free nature learning game for children.

---

**Projektentwicklung / Developed by: PwnedG0blin** · Urheber- und Lizenzhinweise gelten gemäß der Dokumentation des jeweiligen Projekts.

