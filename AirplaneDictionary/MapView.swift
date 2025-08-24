//
//  MapView.swift
//  AirplaneDictionary
//
//  Created by Özlem CİHAN on 24.08.2025.
//

import SwiftUI
import MapKit

struct MapView: UIViewRepresentable {
    let coordinate : CLLocationCoordinate2D
    
    func updateUIView(_ uiView: MKMapView, context: Context) {
        let span = MKCoordinateSpan(latitudeDelta: 0.3, longitudeDelta: 0.3)
        let region = MKCoordinateRegion(center: coordinate, span: span)
        uiView.setRegion(region, animated: true)
    }
    
    func makeUIView(context: Context) -> MKMapView {
        MKMapView(frame: .zero)
    }
}

#Preview {
    MapView(coordinate: ucakDizisi[0].koordinatLokasyon)
}
