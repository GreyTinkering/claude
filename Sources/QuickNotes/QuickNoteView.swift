import SwiftUI

// MARK: - Quick Note Entry View
struct QuickNoteView: View {
    @EnvironmentObject var noteStore: NoteStore
    @State private var noteText: String = ""
    @State private var showConfirmation: Bool = false
    @Environment(\.dismiss) private var dismiss
    @FocusState private var isTextFieldFocused: Bool

    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Text("Quick Note")
                    .font(.headline)
                    .foregroundColor(.secondary)

                Spacer()

                Button(action: { dismiss() }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.secondary)
                        .imageScale(.large)
                }
                .buttonStyle(.plain)
            }
            .padding()
            .background(Color(NSColor.windowBackgroundColor))

            // Text Editor
            ZStack(alignment: .topLeading) {
                if noteText.isEmpty {
                    Text("Type your note here...\n\nIt will be automatically categorized based on its content.")
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 5)
                        .padding(.vertical, 8)
                }

                TextEditor(text: $noteText)
                    .font(.system(.body, design: .default))
                    .scrollContentBackground(.hidden)
                    .focused($isTextFieldFocused)
            }
            .padding()

            // Action Buttons
            HStack {
                Text("\(noteText.count) characters")
                    .font(.caption)
                    .foregroundColor(.secondary)

                Spacer()

                Button("Clear") {
                    noteText = ""
                    isTextFieldFocused = true
                }
                .disabled(noteText.isEmpty)
                .keyboardShortcut("k", modifiers: [.command])

                Button("Save") {
                    saveNote()
                }
                .keyboardShortcut(.return, modifiers: [.command])
                .disabled(noteText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .background(Color(NSColor.windowBackgroundColor))
        }
        .frame(width: 500, height: 350)
        .onAppear {
            isTextFieldFocused = true
        }
        .overlay(
            Group {
                if showConfirmation {
                    ConfirmationOverlay()
                        .transition(.opacity)
                }
            }
        )
    }

    private func saveNote() {
        let trimmedText = noteText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedText.isEmpty else { return }

        noteStore.addNote(trimmedText)
        noteText = ""

        // Show confirmation
        withAnimation {
            showConfirmation = true
        }

        // Hide confirmation after delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation {
                showConfirmation = false
            }
        }

        isTextFieldFocused = true
    }
}

// MARK: - Confirmation Overlay
struct ConfirmationOverlay: View {
    var body: some View {
        VStack {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 60))
                .foregroundColor(.green)

            Text("Note Saved!")
                .font(.title2)
                .fontWeight(.semibold)
        }
        .padding(40)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(.ultraThinMaterial)
        )
    }
}

#Preview {
    QuickNoteView()
        .environmentObject(NoteStore())
}
