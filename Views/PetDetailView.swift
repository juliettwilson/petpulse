import SwiftUI

struct PetDetailView: View {

    let pet: Pet

    var body: some View {

        ScrollView {

            VStack(spacing: 20) {

                Text(pet.type.icon)
                    .font(.system(size: 100))

                Text(pet.name)
                    .font(.largeTitle)
                    .fontWeight(.bold)

                NavigationLink {
                    HealthTrackerView(pet: pet)
                } label: {
                    Label(
                        "Health Tracker",
                        systemImage: "heart.text.square.fill"
                    )
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
        }
    }
}

