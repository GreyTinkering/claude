.PHONY: build run clean install

# Build the app in release mode
build:
	swift build -c release

# Build and run the app
run:
	swift run

# Clean build artifacts
clean:
	swift package clean
	rm -rf .build

# Build for release
release:
	swift build -c release --arch arm64 --arch x86_64

# Install to Applications folder (requires build first)
install: build
	@echo "To install, open the project in Xcode and archive it to create an app bundle"
	@echo "Or run: swift build -c release"
	@echo "The executable will be at: .build/release/QuickNotes"

help:
	@echo "QuickNotes Build System"
	@echo ""
	@echo "Available targets:"
	@echo "  build    - Build the app in release mode"
	@echo "  run      - Build and run the app"
	@echo "  clean    - Clean build artifacts"
	@echo "  release  - Build universal binary (arm64 + x86_64)"
	@echo "  help     - Show this help message"
