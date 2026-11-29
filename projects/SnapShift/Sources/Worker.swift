import Foundation
@main struct Worker {
    static func main() {
        let args = CommandLine.arguments
        guard args.count >= 3, args[1] == "--convert" else { exit(64) }
        let root: URL, support: URL
        if args.count == 5 && args[3] == "--test-root" {
            root = URL(fileURLWithPath: args[4]); support = root.appendingPathComponent(".SnapShift-Test")
        } else {
            root = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent("Desktop")
            support = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent("Library/Application Support/SnapShift")
        }
        do {
            if let report = try FrameEngine.convert(URL(fileURLWithPath: args[2]), root: root, support: support) {
                print(String(data: try JSONEncoder().encode(report), encoding: .utf8)!)
            }
        } catch {
            try? FileManager.default.createDirectory(at: support, withIntermediateDirectories: true)
            let problem = ["file": URL(fileURLWithPath: args[2]).lastPathComponent, "error": error.localizedDescription]
            if let data = try? JSONSerialization.data(withJSONObject: problem) { try? data.write(to: support.appendingPathComponent("last-error.json"), options: .atomic) }
            fputs("SnapShift: \(error.localizedDescription)\n", stderr); exit(1)
        }
    }
}
