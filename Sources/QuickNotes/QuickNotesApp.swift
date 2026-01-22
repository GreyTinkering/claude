import SwiftUI

@main
struct QuickNotesApp: App {
    @StateObject private var noteStore = NoteStore()
    @State private var showQuickNote = false

    var body: some Scene {
        // Main window - Library
        WindowGroup("QuickNotes Library") {
            LibraryView()
                .environmentObject(noteStore)
                .frame(minWidth: 800, minHeight: 600)
        }
        .commands {
            CommandGroup(replacing: .newItem) {
                Button("New Note") {
                    showQuickNote = true
                }
                .keyboardShortcut("n", modifiers: [.command])
            }

            CommandMenu("Notes") {
                Button("Quick Note") {
                    openQuickNoteWindow()
                }
                .keyboardShortcut("q", modifiers: [.command, .shift])

                Divider()

                Button("Recategorize All Notes") {
                    noteStore.recategorizeAllNotes()
                }
                .keyboardShortcut("r", modifiers: [.command, .shift])
            }
        }

        // Quick Note Window (can be opened separately)
        Window("Quick Note", id: "quick-note") {
            QuickNoteView()
                .environmentObject(noteStore)
        }
        .keyboardShortcut("q", modifiers: [.command, .shift])
        .defaultPosition(.center)
        .defaultSize(width: 500, height: 350)
        .windowResizability(.contentSize)
    }

    private func openQuickNoteWindow() {
        // Open the quick note window
        if let url = URL(string: "quicknotes://quick-note") {
            NSWorkspace.shared.open(url)
        }
    }
}
