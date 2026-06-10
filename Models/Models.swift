import Foundation

struct User: Codable {
    let username: String
    let email: String
    let avatarURL: String?
}

struct HealthRecord: Codable {
    var weight: Double
    var allergies: [String]
    var vaccines: [String]
    var medicalNotes: String
}

enum PetType: String, Codable, CaseIterable {
    case dog = "Dog"
    case cat = "Cat"
    case rabbit = "Rabbit"
    case parrot = "Parrot"

    var icon: String {
        switch self {
        case .dog:
            return "🐕"
        case .cat:
            return "🐈"
        case .rabbit:
            return "🐇"
        case .parrot:
            return "🦜"
        }
    }
}

struct Pet: Identifiable, Codable {

    let id: UUID

    var name: String
    var type: PetType
    var age: Int
    var isFed: Bool

    var healthRecord: HealthRecord?
}


