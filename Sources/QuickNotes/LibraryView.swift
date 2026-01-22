import SwiftUI

// MARK: - Library View
struct LibraryView: View {
    @EnvironmentObject var noteStore: NoteStore
    @State private var selectedCategory: String = "All"
    @State private var searchText: String = ""
    @State private var selectedNote: Note?
    @State private var showQuickNote: Bool = false

    private var categoryStats: [CategoryInfo] {
        noteStore.categoryStats()
    }

    private var filteredNotes: [Note] {
        var notes = selectedCategory == "All" ? noteStore.notes : noteStore.notes(forCategory: selectedCategory)

        if !searchText.isEmpty {
            notes = notes.filter { $0.content.localizedCaseInsensitiveContains(searchText) }
        }

        return notes
    }

    var body: some View {
        NavigationSplitView {
            // Sidebar - Categories
            sidebar
        } detail: {
            // Main content - Notes list
            notesList
        }
        .navigationTitle("QuickNotes")
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button(action: { showQuickNote = true }) {
                    Label("New Note", systemImage: "square.and.pencil")
                }
                .keyboardShortcut("n", modifiers: [.command])
            }

            ToolbarItem(placement: .automatic) {
                Button(action: { noteStore.recategorizeAllNotes() }) {
                    Label("Recategorize All", systemImage: "arrow.triangle.2.circlepath")
                }
            }
        }
        .sheet(isPresented: $showQuickNote) {
            QuickNoteView()
                .environmentObject(noteStore)
        }
    }

    // MARK: - Sidebar
    private var sidebar: some View {
        List(selection: $selectedCategory) {
            // All notes
            HStack {
                Image(systemName: "tray.fill")
                    .foregroundColor(.blue)
                Text("All")
                Spacer()
                Text("\(noteStore.totalNotesCount)")
                    .foregroundColor(.secondary)
                    .font(.caption)
            }
            .tag("All")

            Divider()

            // Categories
            Section("Categories") {
                ForEach(categoryStats.filter { $0.count > 0 || $0.name == "Uncategorized" }) { category in
                    HStack {
                        Image(systemName: "folder.fill")
                            .foregroundColor(colorForCategory(category.color))
                        Text(category.name)
                        Spacer()
                        Text("\(category.count)")
                            .foregroundColor(.secondary)
                            .font(.caption)
                    }
                    .tag(category.name)
                }
            }
        }
        .navigationSplitViewColumnWidth(min: 200, ideal: 250)
    }

    // MARK: - Notes List
    private var notesList: some View {
        VStack(spacing: 0) {
            // Search bar
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.secondary)
                TextField("Search notes...", text: $searchText)
                    .textFieldStyle(.plain)
                if !searchText.isEmpty {
                    Button(action: { searchText = "" }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.secondary)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(10)
            .background(Color(NSColor.controlBackgroundColor))
            .cornerRadius(8)
            .padding()

            // Notes list
            if filteredNotes.isEmpty {
                emptyState
            } else {
                List(selection: $selectedNote) {
                    ForEach(filteredNotes) { note in
                        NoteRow(note: note)
                            .tag(note)
                            .contextMenu {
                                Button("Edit") {
                                    selectedNote = note
                                }
                                Button("Recategorize") {
                                    noteStore.recategorizeNote(note)
                                }
                                Divider()
                                Button("Delete", role: .destructive) {
                                    noteStore.deleteNote(note)
                                }
                            }
                    }
                    .onDelete { indexSet in
                        noteStore.deleteNotes(at: indexSet)
                    }
                }
                .listStyle(.inset)
            }
        }
        .sheet(item: $selectedNote) { note in
            NoteDetailView(note: note)
                .environmentObject(noteStore)
        }
    }

    // MARK: - Empty State
    private var emptyState: some View {
        VStack(spacing: 20) {
            Image(systemName: "note.text")
                .font(.system(size: 60))
                .foregroundColor(.secondary)

            Text(searchText.isEmpty ? "No notes yet" : "No notes found")
                .font(.title2)
                .foregroundColor(.secondary)

            if searchText.isEmpty {
                Button("Create Your First Note") {
                    showQuickNote = true
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - Helper
    private func colorForCategory(_ colorName: String) -> Color {
        switch colorName {
        case "blue": return .blue
        case "green": return .green
        case "purple": return .purple
        case "orange": return .orange
        case "pink": return .pink
        case "yellow": return .yellow
        case "red": return .red
        case "teal": return .teal
        case "indigo": return .indigo
        default: return .gray
        }
    }
}

// MARK: - Note Row
struct NoteRow: View {
    let note: Note

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(note.category)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(categoryColor)
                    .cornerRadius(4)

                Spacer()

                Text(note.createdAt, style: .relative)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Text(note.preview)
                .font(.body)
                .lineLimit(3)
        }
        .padding(.vertical, 4)
    }

    private var categoryColor: Color {
        switch note.category {
        case "Work": return .blue
        case "Personal": return .green
        case "Ideas": return .purple
        case "Tasks": return .orange
        case "Learning": return .pink
        case "Finance": return .yellow
        case "Health": return .red
        case "Travel": return .teal
        case "Shopping": return .indigo
        default: return .gray
        }
    }
}

// MARK: - Note Detail View
struct NoteDetailView: View {
    @EnvironmentObject var noteStore: NoteStore
    @Environment(\.dismiss) private var dismiss
    @State private var editedContent: String
    let note: Note

    init(note: Note) {
        self.note = note
        _editedContent = State(initialValue: note.content)
    }

    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                VStack(alignment: .leading) {
                    Text("Edit Note")
                        .font(.headline)
                    HStack {
                        Text("Category: \(note.category)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text("•")
                            .foregroundColor(.secondary)
                        Text("Created \(note.createdAt, style: .relative)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }

                Spacer()

                Button("Done") {
                    saveChanges()
                }
                .keyboardShortcut(.return, modifiers: [.command])
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .background(Color(NSColor.windowBackgroundColor))

            Divider()

            // Text Editor
            TextEditor(text: $editedContent)
                .font(.system(.body, design: .default))
                .padding()

            Divider()

            // Footer
            HStack {
                Button("Recategorize", systemImage: "arrow.triangle.2.circlepath") {
                    saveChanges()
                    noteStore.recategorizeNote(note)
                }

                Spacer()

                Button("Delete", systemImage: "trash", role: .destructive) {
                    noteStore.deleteNote(note)
                    dismiss()
                }
                .foregroundColor(.red)
            }
            .padding()
            .background(Color(NSColor.windowBackgroundColor))
        }
        .frame(minWidth: 500, minHeight: 400)
    }

    private func saveChanges() {
        var updatedNote = note
        updatedNote.content = editedContent
        noteStore.updateNote(updatedNote)
        dismiss()
    }
}

#Preview {
    LibraryView()
        .environmentObject(NoteStore())
}
