import Foundation

// Explicit user choice is independent of the system language and takes effect
// immediately. Until a choice is saved, use German or English from the system.
enum AppLanguage {
    static var initial: String { Locale.preferredLanguages.first?.hasPrefix("de") == true ? "de" : "en" }
    static let english: [String: String] = [
    "SnapShift darf System Events noch nicht steuern. Erlaube dies unter Datenschutz & Sicherheit › Automation.": "SnapShift is not yet allowed to control System Events. Allow this in Privacy & Security › Automation.",
    "Die Ordneraktion konnte nicht eingerichtet werden. Vorhandene Aktionen wurden nicht entfernt.": "The Folder Action could not be configured. Existing actions were not removed.",
    "Nur fertige Bilddateien. Keine Bildschirmüberwachung.": "Finished image files only. No screen monitoring.",
    "HDR behalten. Einfach teilen.": "Keep HDR. Share easily.",
    "Desktop → neue HEIC-/HEIF-Datei": "Desktop → new HEIC/HEIF image",
    "Text & Oberflächen → PNG": "Text & interfaces → PNG",
    "Eindeutig fotografisch → JPG, wenn deutlich kleiner": "Clearly photographic → JPG if significantly smaller",
    "HDR-Original bleibt unverändert": "HDR original stays unchanged",
    "JPG für eindeutig fotografische Bilder erlauben": "Allow JPG for clearly photographic images",
    "Die Kopie nutzt SDR und sRGB. PNG ist die sichere Wahl bei unklarem Inhalt. Die Erkennung ist eine lokale Heuristik und kann sich irren.": "The copy uses SDR and sRGB. PNG is the safe choice for uncertain content. Detection is a local heuristic and can be wrong.",
    "Für Desktop aktivieren": "Enable for Desktop",
    "Deaktivieren": "Disable",
    "Ordner öffnen": "Open folder",
    "Kein Upload und keine Bildschirmaufnahme. ClipShift bleibt unverändert. Nach der Einrichtung kann die App geschlossen werden.": "No uploads or screen capture. ClipShift stays unchanged. You can close the app after setup.",
    "Aktiviert. Neue HEIC-/HEIF-Dateien auf dem Desktop werden verarbeitet. Vorhandene Bilder bleiben unangetastet.": "Enabled. New HEIC/HEIF files on the Desktop will be processed. Existing images stay untouched.",
    "Bild-Ordneraktion deaktiviert. ClipShift bleibt unverändert.": "Image Folder Action disabled. ClipShift stays unchanged.",
    "Über SnapShift": "About SnapShift",
    "Ein Fehler ist aufgetreten.": "An error occurred.",
    "Technische Details": "Technical details",
    "Sprache": "Language",
    "Übernehmen erfolgt sofort. Die Sprache wird für den nächsten Start gespeichert.": "Changes take effect immediately. Your language is saved for the next launch.",
    "Die eigene Ordneraktion konnte nicht vorbereitet werden.": "The Folder Action could not be prepared.",
    "Ordneraktion konnte nicht eingerichtet werden. Erlaube SnapShift bei Bedarf den Zugriff auf System Events unter Datenschutz & Sicherheit › Automation.": "The Folder Action could not be configured. If needed, allow SnapShift to control System Events in Privacy & Security › Automation."
]
    static func text(_ key: String, language: String) -> String {
        language == "en" ? english[key] ?? key : key
    }
}
