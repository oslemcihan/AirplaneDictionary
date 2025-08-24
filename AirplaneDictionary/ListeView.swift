//
//  ContentView.swift
//  AirplaneDictionary
//
//  Created by Özlem CİHAN on 24.08.2025.
//

import SwiftUI

struct ListeView: View {
    var body: some View {
        NavigationView {
            List(ucakDizisi) { ucak in
                NavigationLink(destination: DetayView(secilenUcak: ucak),
                               label : {
                    ListeRowView(ucak: ucak)
                })
            }.navigationTitle("Uçak Listesi")
        }
    }
}

#Preview {
    ListeView()
}
