import SwiftUI

struct ProfileView: View {

    @EnvironmentObject var themeManager: ThemeManager

    var body: some View {

        NavigationView {

            Form {

                Toggle(
                    "Dark Mode",
                    isOn: $themeManager.isDarkMode
                )

                Picker("Language", selection: .constant("en")) {
                    Text("English")
                        .tag("en")

                    Text("Español")
-                        .tag("es")

                    Text("Português")
                        .tag("pt")
                }
            }
            .navigationTitle("Profile")
        }
    }
}

