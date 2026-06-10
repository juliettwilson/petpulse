import SwiftUI

struct AuthView: View {

    @State private var email = ""
    @State private var password = ""

    @State private var selectedImage: UIImage?
    @State private var showPicker = false

    var body: some View {

        NavigationView {

            VStack(spacing: 20) {

                Button {
                    showPicker = true
                } label: {

                    if let selectedImage {

                        Image(uiImage: selectedImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 120, height: 120)
                            .clipShape(Circle())

                    } else {

                        Circle()
                            .fill(Color.blue.opacity(0.3))
                            .frame(width: 120, height: 120)
                            .overlay(
                                Image(systemName: "camera.fill")
                                    .font(.largeTitle)
                                    .foregroundColor(.white)
                            )
                    }
                }

                TextField("email", text: $email)
                    .textFieldStyle(.roundedBorder)

                SecureField("password", text: $password)
                    .textFieldStyle(.roundedBorder)

                Button("login") {

                }
                .buttonStyle(.borderedProminent)

            }
            .padding()
            .navigationTitle("app_name")
        }
        .sheet(isPresented: $showPicker) {
            ImagePicker(image: $selectedImage)
        }
    }
}

