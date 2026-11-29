import SwiftUI
import AppKit

@MainActor final class Setup: ObservableObject {
    @Published var message = "Nur fertige Bilddateien. Keine Bildschirmüberwachung."
    @Published var errorDetail: String?
    @Published var enabled = false
    @Published var allowJPEG = true
    let support = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent("Library/Application Support/SnapShift")
    let actionName = "SnapShift – HEIC auf Desktop.scpt"
    var script: URL { FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent("Library/Scripts/Folder Action Scripts/" + actionName) }
    init() { refresh() }
    func refresh() {
        enabled = FileManager.default.fileExists(atPath: support.appendingPathComponent("enabled.flag").path)
        if let data = try? Data(contentsOf: support.appendingPathComponent("settings.json")), let values = try? JSONSerialization.jsonObject(with: data) as? [String: Bool] { allowJPEG = values["allowJPEG"] ?? true }
    }
    func save() {
        do {
            try FileManager.default.createDirectory(at: support, withIntermediateDirectories: true)
            try JSONSerialization.data(withJSONObject: ["allowJPEG": allowJPEG]).write(to: support.appendingPathComponent("settings.json"), options: .atomic)
        } catch { message = "Ein Fehler ist aufgetreten."; errorDetail = error.localizedDescription }
    }
    func appleQuote(_ text: String) -> String { "\"" + text.replacingOccurrences(of: "\\", with: "\\\\").replacingOccurrences(of: "\"", with: "\\\"") + "\"" }
    func configure(_ turnOn: Bool) {
        do {
            let fm = FileManager.default
            let desktop = fm.homeDirectoryForCurrentUser.appendingPathComponent("Desktop")
            // No inspection or modification of any other Folder Action or MOV script.
            if turnOn {
                try fm.createDirectory(at: support, withIntermediateDirectories: true)
                try fm.createDirectory(at: script.deletingLastPathComponent(), withIntermediateDirectories: true)
                guard let resource = Bundle.main.resourceURL else { throw NSError(domain: "SnapShift", code: 1) }
                let worker = support.appendingPathComponent("SnapShiftWorker")
                let incoming = support.appendingPathComponent(".worker-" + UUID().uuidString)
                try fm.copyItem(at: resource.appendingPathComponent("SnapShiftWorker"), to: incoming)
                if fm.fileExists(atPath: worker.path) { _ = try fm.replaceItemAt(worker, withItemAt: incoming) }
                else { try fm.moveItem(at: incoming, to: worker) }
                let compiled = resource.appendingPathComponent("SnapShift-Desktop.scpt")
                if fm.fileExists(atPath: script.path) { try fm.removeItem(at: script) }
                try fm.copyItem(at: compiled, to: script)
                save()
            }
            let desktopPath = appleQuote(desktop.path)
            let scriptPath = appleQuote(script.path)
            let action = appleQuote(actionName)
            // A string subscript selects a Folder Action by NAME, not PATH.
            // Reuse the actual desktop object, preserving all attached scripts.
            let source = """
            set desktopPath to \(desktopPath)
            set desktopAlias to (POSIX file desktopPath) as alias
            set desktopHFSPath to desktopAlias as text
            tell application "System Events"
                set desktopAction to missing value
                -- Read paths eagerly: do not retain lazy references to list items.
                set watchedPaths to get path of every folder action
                repeat with actionIndex from 1 to count of watchedPaths
                    set watchedPath to item actionIndex of watchedPaths as text
                    if watchedPath is desktopPath or watchedPath is (desktopPath & "/") or watchedPath is desktopHFSPath then
                        set desktopAction to folder action (actionIndex as integer)
                        exit repeat
                    end if
                end repeat
                if \(turnOn ? "true" : "false") then
                    set folder actions enabled to true
                    if desktopAction is missing value then
                        set desktopAction to make new folder action with properties {path:desktopPath}
                    end if
                    set scriptHFSPath to ((POSIX file \(scriptPath)) as alias) as text
                    tell desktopAction
                        if not (exists script \(action)) then
                            make new script with properties {path:scriptHFSPath}
                        end if
                        set enabled of script \(action) to true
                    end tell
                    if not (enabled of desktopAction) then
                        enable desktopAction process new changes no
                    end if
                else
                    if desktopAction is not missing value then
                        tell desktopAction
                            if exists script \(action) then delete script \(action)
                        end tell
                    end if
                end if
            end tell
            """
            var error: NSDictionary?
            guard let automation = NSAppleScript(source: source) else {
                throw NSError(domain: "SnapShift", code: 3, userInfo: [NSLocalizedDescriptionKey: "Die eigene Ordneraktion konnte nicht vorbereitet werden."])
            }
            _ = automation.executeAndReturnError(&error)
            if let error {
                let number = (error[NSAppleScript.errorNumber] as? NSNumber)?.intValue ?? 2
                let key = number == -1743
                    ? "SnapShift darf System Events noch nicht steuern. Erlaube dies unter Datenschutz & Sicherheit › Automation."
                    : "Die Ordneraktion konnte nicht eingerichtet werden. Vorhandene Aktionen wurden nicht entfernt."
                let language = UserDefaults.standard.string(forKey: "SnapShift.language") ?? AppLanguage.initial
                throw NSError(domain: "SnapShift", code: number, userInfo: [NSLocalizedDescriptionKey: AppLanguage.text(key, language: language) + "\n" + error.description])
            }
            if !turnOn, fm.fileExists(atPath: script.path) { try fm.removeItem(at: script) }
            let marker = support.appendingPathComponent("enabled.flag")
            if turnOn { try Data("enabled".utf8).write(to: marker, options: .atomic) }
            else if fm.fileExists(atPath: marker.path) { try fm.removeItem(at: marker) }
            errorDetail = nil
            enabled = turnOn
            message = turnOn ? "Aktiviert. Neue HEIC-/HEIF-Dateien auf dem Desktop werden verarbeitet. Vorhandene Bilder bleiben unangetastet." : "Bild-Ordneraktion deaktiviert. ClipShift bleibt unverändert."
        } catch { message = "Ein Fehler ist aufgetreten."; errorDetail = error.localizedDescription }
    }
}

struct MainView: View {
    @StateObject private var setup = Setup()
    @AppStorage("SnapShift.language") private var language = AppLanguage.initial
    private func t(_ key: String) -> String { AppLanguage.text(key, language: language) }
    var body: some View {
        VStack(alignment: .leading, spacing: 22) {
            HStack(spacing: 16) {
                Group {
                    if let icon = NSImage(named: NSImage.applicationIconName) {
                        Image(nsImage: icon).resizable().interpolation(.high).frame(width: 70, height: 70)
                    }
                }
                VStack(alignment: .leading, spacing: 5) {
                    Text("SnapShift").font(.largeTitle.bold())
                    Text(t("HDR behalten. Einfach teilen.")).foregroundStyle(.secondary)
                }
                Spacer()
                Text("1.0 Beta 3").font(.caption).padding(8).background(.quaternary, in: Capsule())
            }
            HStack {
                Picker(t("Sprache"), selection: $language) {
                    Text("Deutsch").tag("de")
                    Text("English").tag("en")
                }.pickerStyle(.segmented).frame(maxWidth: 320)
                Spacer()
            }
            VStack(alignment: .leading, spacing: 12) {
                Label(t("Desktop → neue HEIC-/HEIF-Datei"), systemImage: "desktopcomputer")
                Label(t("Text & Oberflächen → PNG"), systemImage: "text.viewfinder")
                Label(t("Eindeutig fotografisch → JPG, wenn deutlich kleiner"), systemImage: "photo")
                Label(t("HDR-Original bleibt unverändert"), systemImage: "checkmark.shield")
            }.frame(maxWidth: .infinity, alignment: .leading).padding(18).background(.quaternary.opacity(0.4), in: RoundedRectangle(cornerRadius: 16))
            Toggle(t("JPG für eindeutig fotografische Bilder erlauben"), isOn: $setup.allowJPEG).onChange(of: setup.allowJPEG) { setup.save() }
            Text(t("Die Kopie nutzt SDR und sRGB. PNG ist die sichere Wahl bei unklarem Inhalt. Die Erkennung ist eine lokale Heuristik und kann sich irren."))
                .font(.callout).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true)
            HStack {
                Button(t("Für Desktop aktivieren")) { setup.configure(true) }.buttonStyle(.borderedProminent)
                Button(t("Deaktivieren")) { setup.configure(false) }
                Spacer()
                Button(t("Ordner öffnen")) { NSWorkspace.shared.open(setup.support) }
            }
            Text(t(setup.message)).font(.callout).textSelection(.enabled).frame(minHeight: 42, alignment: .topLeading)
            if let detail = setup.errorDetail {
                DisclosureGroup(t("Technische Details")) { Text(detail).font(.caption).textSelection(.enabled) }
            }
            Divider()
            Link("Developed by PwnedG0blin", destination: URL(string: "https://github.com/PwnedG0blin")!)
                .font(.callout)
            Text("Local · Free · No periodic polling")
                .font(.caption).foregroundStyle(.secondary)
            Text(t("Kein Upload und keine Bildschirmaufnahme. ClipShift bleibt unverändert. Nach der Einrichtung kann die App geschlossen werden."))
                .font(.caption).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true)
        }.padding(28).frame(width: 620)
            .background(.background)
            .tint(.indigo)
    }
}
// A lazily created AppKit window has no SwiftUI launch/restoration scene.
// It can only be opened by the explicit About menu action.
struct AboutView: View {
    @AppStorage("SnapShift.language") private var language = AppLanguage.initial
    private func t(_ key: String) -> String { AppLanguage.text(key, language: language) }
    var body: some View {
        VStack(spacing: 12) {
            if let icon = NSImage(named: NSImage.applicationIconName) {
                Image(nsImage: icon).resizable().frame(width: 72, height: 72)
            }
            Text("SnapShift").font(.title2.bold())
            Text("Version 1.0.0 Beta 3").font(.callout).foregroundStyle(.secondary)
            Link("Developed by PwnedG0blin", destination: URL(string: "https://github.com/PwnedG0blin")!)
            Text("Local · Free · No periodic polling").font(.caption).foregroundStyle(.secondary)
            Text("© 2026 PwnedG0blin").font(.caption2).foregroundStyle(.secondary)
        }.padding(28).frame(width: 330).tint(.indigo)
         .onChange(of: language) { AboutPresenter.updateTitle(language) }
    }
}
@MainActor enum AboutPresenter {
    private static var controller: NSWindowController?
    static func updateTitle(_ language: String) {
        controller?.window?.title = AppLanguage.text("Über SnapShift", language: language)
    }
    static func show(language: String) {
        if controller == nil {
            let window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 330, height: 290),
                styleMask: [.titled, .closable], backing: .buffered, defer: false)
            window.isRestorable = false
            window.isReleasedWhenClosed = false
            window.tabbingMode = .disallowed
            window.contentView = NSHostingView(rootView: AboutView())
            window.center()
            controller = NSWindowController(window: window)
        }
        updateTitle(language)
        controller?.showWindow(nil)
        controller?.window?.makeKeyAndOrderFront(nil)
        NSApp.activate()
    }
}
@main struct SnapShiftApp: App {
    @AppStorage("SnapShift.language") private var language = AppLanguage.initial
    private func t(_ key: String) -> String { AppLanguage.text(key, language: language) }
    var body: some Scene {
        WindowGroup { MainView().environment(\.locale, Locale(identifier: language)) }
            .windowResizability(.contentSize)
            .commands {
                CommandGroup(replacing: .appInfo) {
                    Button(t("Über SnapShift")) { AboutPresenter.show(language: language) }
                }
            }
    }
}
