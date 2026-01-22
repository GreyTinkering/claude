import Foundation

// MARK: - Note Model
struct Note: Identifiable, Codable, Hashable {
    let id: UUID
    var content: String
    var category: String
    let createdAt: Date
    var updatedAt: Date

    init(id: UUID = UUID(), content: String, category: String = "Uncategorized", createdAt: Date = Date(), updatedAt: Date = Date()) {
        self.id = id
        self.content = content
        self.category = category
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }

    var preview: String {
        let maxLength = 100
        if content.count > maxLength {
            return String(content.prefix(maxLength)) + "..."
        }
        return content
    }
}

// MARK: - Category Statistics
struct CategoryInfo: Identifiable {
    let id = UUID()
    let name: String
    let count: Int
    let color: String

    static let allCategories = [
        CategoryInfo(name: "Work", count: 0, color: "blue"),
        CategoryInfo(name: "Personal", count: 0, color: "green"),
        CategoryInfo(name: "Ideas", count: 0, color: "purple"),
        CategoryInfo(name: "Tasks", count: 0, color: "orange"),
        CategoryInfo(name: "Learning", count: 0, color: "pink"),
        CategoryInfo(name: "Finance", count: 0, color: "yellow"),
        CategoryInfo(name: "Health", count: 0, color: "red"),
        CategoryInfo(name: "Travel", count: 0, color: "teal"),
        CategoryInfo(name: "Shopping", count: 0, color: "indigo"),
        CategoryInfo(name: "Uncategorized", count: 0, color: "gray")
    ]
}
