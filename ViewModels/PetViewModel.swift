import SwiftUI

class PetViewModel: ObservableObject {

    @Published var pets: [Pet] = []

    func addPet(name: String, type: PetType) {

        let newPet = Pet(
            id: UUID(),
            name: name,
            type: type,
            age: 1,
            isFed: false,
            healthRecord: nil
        )

        pets.append(newPet)
    }

    func feedPet(_ pet: Pet) {

        if let index = pets.firstIndex(where: { $0.id == pet.id }) {
            pets[index].isFed = true
        }
    }
}
