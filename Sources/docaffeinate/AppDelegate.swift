import AppKit
import Foundation

final class AppDelegate: NSObject, NSApplicationDelegate {
    private var caffeinateProcess: Process?

    func applicationDidFinishLaunching(_ notification: Notification) {
        installMainMenu()

        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/caffeinate")
        process.arguments = ["-w", String(getpid()), "-d"]

        do {
            try process.run()
            caffeinateProcess = process
        } catch {
            FileHandle.standardError.write(
                Data("docaffeinate: failed to launch caffeinate: \(error)\n".utf8)
            )
        }
    }

    private func installMainMenu() {
        let mainMenu = NSMenu()

        let appMenuItem = NSMenuItem()
        mainMenu.addItem(appMenuItem)

        let appMenu = NSMenu()
        appMenu.addItem(NSMenuItem(
            title: "Quit docaffeinate",
            action: #selector(NSApplication.terminate(_:)),
            keyEquivalent: "q"
        ))
        appMenuItem.submenu = appMenu

        NSApp.mainMenu = mainMenu
    }
}
