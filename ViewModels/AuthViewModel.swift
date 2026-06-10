import SwiftUI

class AuthViewModel: ObservableObject {

    @Published var isAuthenticated = false
    @Published var currentUser: User?

    func login(email: String, password: String) {
        isAuthenticated = true
    }

    func register(email: String, password: String) {
        isAuthenticated = true
    }

    func logout() {
        isAuthenticated = false
    }
}

