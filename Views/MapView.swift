import SwiftUI
import MapKit

struct MapView: View {

    @StateObject var mapViewModel = MapViewModel()

    var body: some View {

        NavigationView {

            Map(
                coordinateRegion: $mapViewModel.region
            )
            .navigationTitle("Argentina")
        }
    }
}


