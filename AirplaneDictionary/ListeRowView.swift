//
//  ListeRowView.swift
//  AirplaneDictionary
//
//  Created by Özlem CİHAN on 24.08.2025.
//

import SwiftUI

struct ListeRowView: View {
    var ucak : Plane
    var body: some View {
        HStack {
            Image(ucak.gorselIsim)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 100, height: 100, alignment: .leading)
            Spacer()
            VStack{
                Text(ucak.isim).font(.title).bold()
                Text(ucak.tür)
            }
        }.padding()
    }
}

#Preview {
    ListeRowView(ucak: concorde)
}
