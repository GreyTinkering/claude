import Foundation

// MARK: - Auto-Categorization Engine
class NoteCategorizer {

    // Keywords for each category
    private let categoryKeywords: [String: [String]] = [
        "Work": [
            "meeting", "project", "deadline", "client", "presentation", "report", "email",
            "conference", "manager", "team", "office", "colleague", "task", "assignment",
            "business", "job", "career", "professional", "work", "employee", "boss"
        ],
        "Personal": [
            "family", "friend", "relationship", "birthday", "anniversary", "home", "personal",
            "private", "diary", "journal", "memory", "feeling", "emotion", "life", "self"
        ],
        "Ideas": [
            "idea", "thought", "concept", "innovation", "creative", "brainstorm", "inspiration",
            "imagine", "vision", "dream", "possibility", "potential", "invent", "design",
            "create", "maybe", "what if", "could be"
        ],
        "Tasks": [
            "todo", "to-do", "to do", "reminder", "must", "need to", "should", "have to",
            "don't forget", "remember to", "action", "complete", "finish", "do", "call",
            "buy", "send", "check", "fix", "update", "schedule", "plan"
        ],
        "Learning": [
            "learn", "study", "course", "tutorial", "book", "read", "research", "education",
            "class", "lesson", "training", "skill", "knowledge", "understand", "practice",
            "improve", "develop", "master", "teach", "lecture", "notes", "exam", "test"
        ],
        "Finance": [
            "money", "budget", "expense", "income", "payment", "bill", "invoice", "tax",
            "salary", "cost", "price", "dollar", "bank", "account", "investment", "savings",
            "debt", "loan", "credit", "financial", "purchase", "buy", "sell", "profit"
        ],
        "Health": [
            "health", "doctor", "appointment", "medical", "medicine", "hospital", "clinic",
            "exercise", "workout", "gym", "fitness", "diet", "nutrition", "wellness", "symptom",
            "pain", "sick", "illness", "therapy", "mental health", "weight", "sleep"
        ],
        "Travel": [
            "travel", "trip", "vacation", "holiday", "flight", "hotel", "destination",
            "airport", "booking", "itinerary", "passport", "visa", "luggage", "tourist",
            "visit", "explore", "journey", "adventure", "abroad", "tour"
        ],
        "Shopping": [
            "shopping", "buy", "purchase", "store", "shop", "mall", "online shopping",
            "amazon", "order", "delivery", "groceries", "clothes", "product", "item",
            "cart", "checkout", "price", "sale", "discount", "deal"
        ]
    ]

    func categorize(_ content: String) -> String {
        let lowercaseContent = content.lowercased()

        // Count matches for each category
        var scores: [String: Int] = [:]

        for (category, keywords) in categoryKeywords {
            var score = 0
            for keyword in keywords {
                // Check for whole word matches to avoid partial matches
                if lowercaseContent.contains(" \(keyword) ") ||
                   lowercaseContent.hasPrefix("\(keyword) ") ||
                   lowercaseContent.hasSuffix(" \(keyword)") ||
                   lowercaseContent == keyword {
                    score += 2 // Higher weight for exact matches
                } else if lowercaseContent.contains(keyword) {
                    score += 1 // Lower weight for partial matches
                }
            }
            scores[category] = score
        }

        // Find category with highest score
        if let bestMatch = scores.max(by: { $0.value < $1.value }), bestMatch.value > 0 {
            return bestMatch.key
        }

        return "Uncategorized"
    }

    func recategorizeNote(_ note: Note) -> Note {
        var updatedNote = note
        updatedNote.category = categorize(note.content)
        updatedNote.updatedAt = Date()
        return updatedNote
    }
}
