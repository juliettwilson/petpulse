import SwiftUI

struct HealthTrackerView: View {

    let pet: Pet

    var body: some View {

        ScrollView {

            VStack(spacing: 20) {

                if let health = pet.healthRecord {

                    Text("Weight: \(health.weight)")

                    VStack(alignment: .leading) {

                        Text("Vaccines")
                            .font(.headline)

                        ForEach(health.vaccines, id: \.self) { vaccine in
                            Text(vaccine)
                        }
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Health")
    }
}

