import SwiftUI

struct ContentView: View {
    @EnvironmentObject var gameManager: GameManager
    @State private var showingNewPetSheet = false

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 30) {
                    PetView(pet: gameManager.pet)

                    StatsView(pet: gameManager.pet)
                        .padding(.horizontal)

                    if gameManager.pet.isAlive {
                        ControlsView(gameManager: gameManager)
                            .padding(.horizontal)
                    } else {
                        Button(action: {
                            showingNewPetSheet = true
                        }) {
                            Text("Get New Pet")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .cornerRadius(10)
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical)
            }
            .navigationTitle("Tamagotchi")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingNewPetSheet = true
                    }) {
                        Image(systemName: "plus.circle.fill")
                    }
                }
            }
            .sheet(isPresented: $showingNewPetSheet) {
                NewPetView(gameManager: gameManager, isPresented: $showingNewPetSheet)
            }
        }
    }
}

struct ControlsView: View {
    @ObservedObject var gameManager: GameManager
    @State private var lastActionTime: Date?
    @State private var cooldownMessage: String?

    let cooldownDuration: TimeInterval = 5.0

    var body: some View {
        VStack(spacing: 15) {
            Text("Actions")
                .font(.headline)

            if let message = cooldownMessage {
                Text(message)
                    .font(.caption)
                    .foregroundColor(.orange)
            }

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 15) {
                ActionButton(icon: "🍕", label: "Feed", color: .green) {
                    performAction {
                        gameManager.feed()
                    }
                }

                ActionButton(icon: "🎮", label: "Play", color: .orange) {
                    performAction {
                        gameManager.play()
                    }
                }

                ActionButton(icon: "🛁", label: "Clean", color: .blue) {
                    performAction {
                        gameManager.clean()
                    }
                }

                ActionButton(icon: "💊", label: "Medicine", color: .red) {
                    performAction {
                        gameManager.giveMedicine()
                    }
                }
            }
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(15)
    }

    private func performAction(_ action: () -> Void) {
        let now = Date()

        if let lastTime = lastActionTime {
            let timePassed = now.timeIntervalSince(lastTime)
            if timePassed < cooldownDuration {
                let remaining = Int(cooldownDuration - timePassed)
                cooldownMessage = "Wait \(remaining)s before next action"
                return
            }
        }

        action()
        lastActionTime = now
        cooldownMessage = nil
    }
}

struct ActionButton: View {
    let icon: String
    let label: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Text(icon)
                    .font(.system(size: 40))

                Text(label)
                    .font(.subheadline)
                    .fontWeight(.semibold)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(color.opacity(0.2))
            .cornerRadius(10)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(color, lineWidth: 2)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct NewPetView: View {
    @ObservedObject var gameManager: GameManager
    @Binding var isPresented: Bool
    @State private var petName: String = ""
    @State private var selectedType: PetType = .cat

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Pet Name")) {
                    TextField("Enter name", text: $petName)
                }

                Section(header: Text("Pet Type")) {
                    Picker("Type", selection: $selectedType) {
                        ForEach(PetType.allCases, id: \.self) { type in
                            HStack {
                                Text(type.rawValue)
                                Text(type.rawValue.capitalized)
                            }
                            .tag(type)
                        }
                    }
                    .pickerStyle(WheelPickerStyle())
                }

                Section {
                    Button(action: createPet) {
                        Text("Create Pet")
                            .frame(maxWidth: .infinity)
                            .foregroundColor(.blue)
                    }
                    .disabled(petName.isEmpty)
                }
            }
            .navigationTitle("New Pet")
            .navigationBarItems(trailing: Button("Cancel") {
                isPresented = false
            })
        }
    }

    private func createPet() {
        gameManager.resetPet(name: petName.isEmpty ? "Buddy" : petName, type: selectedType)
        isPresented = false
    }
}
