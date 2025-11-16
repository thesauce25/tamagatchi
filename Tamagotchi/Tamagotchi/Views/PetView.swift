import SwiftUI

struct PetView: View {
    let pet: Pet
    @State private var animationScale: CGFloat = 1.0

    var body: some View {
        VStack(spacing: 20) {
            Text(pet.name)
                .font(.title)
                .fontWeight(.bold)

            ZStack {
                Circle()
                    .fill(backgroundColor)
                    .frame(width: 200, height: 200)
                    .shadow(radius: 10)

                VStack(spacing: 10) {
                    Text(pet.type.rawValue)
                        .font(.system(size: 80))
                        .scaleEffect(animationScale)

                    Text(pet.mood.rawValue)
                        .font(.system(size: 50))
                }
            }
            .onAppear {
                startAnimation()
            }

            HStack(spacing: 15) {
                VStack {
                    Text("Age")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(pet.age)")
                        .font(.headline)
                }

                Divider()
                    .frame(height: 30)

                VStack {
                    Text("Status")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text(pet.isAlive ? "Alive" : "Dead")
                        .font(.headline)
                        .foregroundColor(pet.isAlive ? .green : .red)
                }
            }
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(10)

            if pet.needsAttention && pet.isAlive {
                Text("⚠️ Your pet needs attention!")
                    .font(.subheadline)
                    .foregroundColor(.orange)
                    .padding(.horizontal)
            }
        }
        .padding()
    }

    private var backgroundColor: LinearGradient {
        if !pet.isAlive {
            return LinearGradient(colors: [.gray, .black], startPoint: .top, endPoint: .bottom)
        }

        switch pet.mood {
        case .happy:
            return LinearGradient(colors: [.green.opacity(0.3), .blue.opacity(0.3)], startPoint: .top, endPoint: .bottom)
        case .neutral:
            return LinearGradient(colors: [.yellow.opacity(0.3), .orange.opacity(0.3)], startPoint: .top, endPoint: .bottom)
        case .sad:
            return LinearGradient(colors: [.orange.opacity(0.3), .red.opacity(0.3)], startPoint: .top, endPoint: .bottom)
        case .sick:
            return LinearGradient(colors: [.purple.opacity(0.3), .gray.opacity(0.3)], startPoint: .top, endPoint: .bottom)
        case .sleeping:
            return LinearGradient(colors: [.indigo.opacity(0.3), .purple.opacity(0.3)], startPoint: .top, endPoint: .bottom)
        case .dead:
            return LinearGradient(colors: [.gray, .black], startPoint: .top, endPoint: .bottom)
        }
    }

    private func startAnimation() {
        withAnimation(Animation.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
            animationScale = 1.1
        }
    }
}
