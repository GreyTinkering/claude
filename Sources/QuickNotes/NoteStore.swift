import Foundation
import SwiftUI

// MARK: - Note Storage Manager
@MainActor
class NoteStore: ObservableObject {
    @Published var notes: [Note] = []
    private let categorizer = NoteCategorizer()

    private var notesFileURL: URL {
        let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return documentsPath.appendingPathComponent("QuickNotes").appendingPathComponent("notes.json")
    }

    init() {
        loadNotes()
    }

    // MARK: - Persistence
    private func loadNotes() {
        do {
            // Create directory if it doesn't exist
            let directory = notesFileURL.deletingLastPathComponent()
            try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)

            // Load notes if file exists
            if FileManager.default.fileExists(atPath: notesFileURL.path) {
                let data = try Data(contentsOf: notesFileURL)
                notes = try JSONDecoder().decode([Note].self, from: data)
                print("Loaded \(notes.count) notes from disk")
            }
        } catch {
            print("Error loading notes: \(error.localizedDescription)")
            notes = []
        }
    }

    private func saveNotes() {
        do {
            let data = try JSONEncoder().encode(notes)
            try data.write(to: notesFileURL)
            print("Saved \(notes.count) notes to disk")
        } catch {
            print("Error saving notes: \(error.localizedDescription)")
        }
    }

    // MARK: - CRUD Operations
    func addNote(_ content: String) {
        let category = categorizer.categorize(content)
        let note = Note(content: content, category: category)
        notes.insert(note, at: 0) // Insert at beginning for most recent first
        saveNotes()
    }

    func updateNote(_ note: Note) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            var updatedNote = note
            updatedNote.updatedAt = Date()
            notes[index] = updatedNote
            saveNotes()
        }
    }

    func deleteNote(_ note: Note) {
        notes.removeAll { $0.id == note.id }
        saveNotes()
    }

    func deleteNotes(at offsets: IndexSet) {
        notes.remove(atOffsets: offsets)
        saveNotes()
    }

    // MARK: - Categorization
    func recategorizeNote(_ note: Note) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            let recategorized = categorizer.recategorizeNote(note)
            notes[index] = recategorized
            saveNotes()
        }
    }

    func recategorizeAllNotes() {
        for index in notes.indices {
            notes[index] = categorizer.recategorizeNote(notes[index])
        }
        saveNotes()
    }

    // MARK: - Filtering
    func notes(forCategory category: String) -> [Note] {
        if category == "All" {
            return notes
        }
        return notes.filter { $0.category == category }
    }

    func categoryStats() -> [CategoryInfo] {
        var stats: [String: Int] = [:]

        for note in notes {
            stats[note.category, default: 0] += 1
        }

        return CategoryInfo.allCategories.map { categoryInfo in
            CategoryInfo(
                name: categoryInfo.name,
                count: stats[categoryInfo.name] ?? 0,
                color: categoryInfo.color
            )
        }
    }

    var totalNotesCount: Int {
        notes.count
    }
}
