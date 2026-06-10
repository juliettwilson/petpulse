import SwiftUI

struct PetCardView: View {

    let pet: Pet

    var body: some View {

        HStack {

            Text(pet.type.icon)
                .font(.largeTitle)

            VStack(alignment: .leading) {

                Text(pet.name)
                    .font(.headline)

                Text("Age: \(pet.age)")
            }

            Spacer()

            Circle()
                .fill(pet.isFed ? .green : .red)
                .frame(width: 12, height: 12)
        }
    }
}
