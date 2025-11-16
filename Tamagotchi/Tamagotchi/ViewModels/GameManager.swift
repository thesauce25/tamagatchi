import Foundation
import SwiftUI

class GameManager: ObservableObject {
    @Published var pet: Pet
    private var timer: Timer?
    private let saveKey = "TamagotchiPetData"

    init() {
        // Try to load saved pet
        if let data = UserDefaults.standard.data(forKey: saveKey),
           let savedPet = try? JSONDecoder().decode(Pet.self, from: data) {
            self.pet = savedPet
        } else {
            // Create new pet with default values
            self.pet = Pet(name: "Buddy", type: .cat)
        }

        // Update stats for time passed while app was closed
        pet.updateStats()
        savePet()

        // Start update timer
        startTimer()
    }

    func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 30.0, repeats: true) { [weak self] _ in
            self?.updatePet()
        }
    }

    func updatePet() {
        pet.updateStats()
        savePet()
    }

    func feed() {
        pet.feed()
        savePet()
    }

    func play() {
        pet.play()
        savePet()
    }

    func clean() {
        pet.clean()
        savePet()
    }

    func giveMedicine() {
        pet.giveMedicine()
        savePet()
    }

    func resetPet(name: String, type: PetType) {
        pet = Pet(name: name, type: type)
        savePet()
    }

    private func savePet() {
        if let encoded = try? JSONEncoder().encode(pet) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
    }
}
