import SwiftUI

struct HomeView: View {

    @StateObject var petViewModel = PetViewModel()

    var body: some View {

        TabView {

            NavigationView {

                List {

                    ForEach(petViewModel.pets) { pet in

                        NavigationLink {
                            PetDetailView(pet: pet)
                        } label: {
                            PetCardView(pet: pet)
                        }
                    }
                }
                .navigationTitle("Pets")
            }
            .tabItem {
                Label("Pets", systemImage: "pawprint.fill")
                            }

                            MapView()
                                .tabItem {
                                    Label("Map", systemImage: "map.fill")
                                }

                            ProfileView()
                                .tabItem {
                                    Label("Profile", systemImage: "person.fill")
                                }
                        }
                    }
                }

