# QuickNotes

A native macOS application for quickly capturing notes with automatic categorization based on content.

## Features

- **Quick Note Entry**: Fast, distraction-free note capture with keyboard shortcuts
- **Auto-Categorization**: Notes are automatically categorized based on their content using keyword analysis
- **Rich Library**: Browse all your notes organized by category
- **Search**: Full-text search across all notes
- **Multiple Categories**:
  - Work
  - Personal
  - Ideas
  - Tasks
  - Learning
  - Finance
  - Health
  - Travel
  - Shopping
  - Uncategorized

## Requirements

- macOS 13.0 (Ventura) or later
- Xcode 15.0 or later (for building)

## Building the App

### Using Xcode

1. Open `QuickNotes.xcodeproj` in Xcode
2. Select your development team in the project settings
3. Build and run (⌘R)

### Using Swift Package Manager

```bash
swift build -c release
```

The built executable will be in `.build/release/QuickNotes`

### Creating a Standalone App Bundle

To create a proper macOS app bundle, use Xcode:

1. Open the project in Xcode
2. Select Product > Archive
3. Once archived, click "Distribute App"
4. Choose "Copy App" to get the .app bundle

## Usage

### Keyboard Shortcuts

- **⌘N** - Create new note (from Library)
- **⌘⇧Q** - Open Quick Note window
- **⌘↵** - Save note (in Quick Note view)
- **⌘K** - Clear note text (in Quick Note view)
- **⌘⇧R** - Recategorize all notes

### Quick Note Window

1. Launch the app
2. Press **⌘⇧Q** or select File > New > Quick Note
3. Type your note
4. Press **⌘↵** to save
5. The note will be automatically categorized and saved

### Library Window

- Browse all notes by category in the sidebar
- Use the search bar to find specific notes
- Click on any note to view and edit
- Right-click on notes for additional options:
  - Edit
  - Recategorize
  - Delete

### Auto-Categorization

Notes are automatically categorized based on keywords in their content:

- **Work**: Keywords like "meeting", "project", "deadline", "client"
- **Personal**: Keywords like "family", "friend", "home"
- **Ideas**: Keywords like "idea", "innovation", "brainstorm"
- **Tasks**: Keywords like "todo", "reminder", "must", "need to"
- **Learning**: Keywords like "learn", "study", "course", "tutorial"
- **Finance**: Keywords like "money", "budget", "expense", "payment"
- **Health**: Keywords like "doctor", "exercise", "workout", "diet"
- **Travel**: Keywords like "trip", "vacation", "flight", "hotel"
- **Shopping**: Keywords like "buy", "purchase", "order", "shopping"

You can manually recategorize notes at any time using the right-click menu or by clicking the "Recategorize All" button.

## Data Storage

Notes are stored locally in JSON format at:
```
~/Documents/QuickNotes/notes.json
```

All data remains on your device - there is no cloud sync or external data transmission.

## Architecture

The app is built with:

- **SwiftUI** - Modern declarative UI framework
- **Combine** - Reactive state management
- **Foundation** - File persistence and data handling

### Key Components

- `Models.swift` - Data models for Note and CategoryInfo
- `NoteStore.swift` - Main data store with persistence
- `Categorizer.swift` - Auto-categorization engine
- `QuickNoteView.swift` - Quick note entry interface
- `LibraryView.swift` - Main library browser
- `QuickNotesApp.swift` - App entry point

## Future Enhancements

Possible improvements:

- Cloud sync via iCloud
- Tags in addition to categories
- Rich text formatting
- Attachments (images, files)
- Export to PDF/Markdown
- Custom categories
- Machine learning-based categorization
- iOS companion app
- Widgets for quick note entry

## License

MIT License - feel free to modify and distribute as needed.

## Contributing

Contributions are welcome! Feel free to submit issues and pull requests.
