import SwiftUI

struct StatsView: View {
    let pet: Pet

    var body: some View {
        VStack(spacing: 15) {
            StatBar(label: "Hunger", value: pet.hunger, color: .green)
            StatBar(label: "Happiness", value: pet.happiness, color: .yellow)
            StatBar(label: "Health", value: pet.health, color: .red)
            StatBar(label: "Cleanliness", value: pet.cleanliness, color: .blue)
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(15)
    }
}

struct StatBar: View {
    let label: String
    let value: Double
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack {
                Text(label)
                    .font(.subheadline)
                    .fontWeight(.medium)
                Spacer()
                Text("\(Int(value))%")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 5)
                        .fill(Color.gray.opacity(0.3))
                        .frame(height: 10)

                    RoundedRectangle(cornerRadius: 5)
                        .fill(color)
                        .frame(width: geometry.size.width * CGFloat(value / 100), height: 10)
                }
            }
            .frame(height: 10)
        }
    }
}
