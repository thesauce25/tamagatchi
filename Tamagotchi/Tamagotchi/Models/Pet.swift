import Foundation

enum PetMood: String, Codable {
    case happy = "😊"
    case neutral = "😐"
    case sad = "😢"
    case sick = "🤢"
    case sleeping = "😴"
    case dead = "💀"
}

enum PetType: String, Codable, CaseIterable {
    case cat = "🐱"
    case dog = "🐶"
    case bird = "🐦"
    case fish = "🐠"
    case bunny = "🐰"
    case dragon = "🐉"
}

struct Pet: Codable {
    var name: String
    var type: PetType
    var age: Int // in days
    var hunger: Double // 0-100
    var happiness: Double // 0-100
    var health: Double // 0-100
    var cleanliness: Double // 0-100
    var lastUpdateTime: Date
    var birthDate: Date
    var isAlive: Bool

    var mood: PetMood {
        if !isAlive {
            return .dead
        }

        if health < 20 {
            return .sick
        }

        let currentHour = Calendar.current.component(.hour, from: Date())
        if currentHour >= 22 || currentHour < 6 {
            return .sleeping
        }

        let averageWellbeing = (hunger + happiness + health + cleanliness) / 4

        if averageWellbeing >= 70 {
            return .happy
        } else if averageWellbeing >= 40 {
            return .neutral
        } else {
            return .sad
        }
    }

    var needsAttention: Bool {
        return hunger < 30 || happiness < 30 || health < 30 || cleanliness < 30
    }

    init(name: String, type: PetType) {
        self.name = name
        self.type = type
        self.age = 0
        self.hunger = 80.0
        self.happiness = 80.0
        self.health = 100.0
        self.cleanliness = 100.0
        self.lastUpdateTime = Date()
        self.birthDate = Date()
        self.isAlive = true
    }

    mutating func feed() {
        guard isAlive else { return }
        hunger = min(100, hunger + 30)
        happiness = min(100, happiness + 5)
        cleanliness = max(0, cleanliness - 5)
    }

    mutating func play() {
        guard isAlive else { return }
        happiness = min(100, happiness + 25)
        hunger = max(0, hunger - 15)
        health = min(100, health + 5)
    }

    mutating func clean() {
        guard isAlive else { return }
        cleanliness = min(100, cleanliness + 40)
        happiness = min(100, happiness + 10)
    }

    mutating func giveMedicine() {
        guard isAlive else { return }
        health = min(100, health + 40)
        happiness = max(0, happiness - 10)
    }

    mutating func updateStats() {
        guard isAlive else { return }

        let now = Date()
        let timePassed = now.timeIntervalSince(lastUpdateTime)
        let minutesPassed = timePassed / 60.0

        // Decay stats over time
        let decayRate = minutesPassed / 30.0 // Stats decay based on time

        hunger = max(0, hunger - (decayRate * 5))
        happiness = max(0, happiness - (decayRate * 3))
        health = max(0, health - (decayRate * 1))
        cleanliness = max(0, cleanliness - (decayRate * 4))

        // Update age
        let daysPassed = Calendar.current.dateComponents([.day], from: birthDate, to: now).day ?? 0
        age = daysPassed

        // Check if pet dies
        if hunger <= 0 || health <= 0 {
            isAlive = false
        }

        lastUpdateTime = now
    }
}
