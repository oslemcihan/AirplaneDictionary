//
//  DetayView.swift
//  AirplaneDictionary
//
//  Created by Özlem CİHAN on 24.08.2025.
//

import SwiftUI

struct DetayView: View {
    var secilenUcak : Plane
    var body: some View {
        
        VStack {
            MapView(coordinate: secilenUcak.koordinatLokasyon)
                .frame(height : UIScreen.main.bounds.height * 0.3)
                .edgesIgnoringSafeArea(.top)
            
            OzelGorselView(image: Image(secilenUcak.gorselIsim))
                .frame(width: UIScreen.main.bounds.width * 0.9, height: UIScreen.main.bounds.height * 0.3, alignment: .center)
                .offset(y: UIScreen.main.bounds.height * -0.20)
                .padding(.bottom, -50)
            
            VStack {
                
                
                    
                    Text(secilenUcak.isim)
                        .font(.largeTitle)
                        .foregroundStyle(.black)
                        .offset(y : UIScreen.main.bounds.height * -0.07)
                        .bold()
                    
                    Spacer()
                    
                    Text(secilenUcak.tür)
                    .font(.title3)
                        .foregroundStyle(.black)
                        .offset(y : UIScreen.main.bounds.height * -0.07)
                    
            
                
                HStack {
                    Text(secilenUcak.bilgi)
                        .bold()
                }
            }.padding()
                .offset(y : UIScreen.main.bounds.height * -0.1)
            
            Spacer()
        }
    }
}

#Preview {
    DetayView(secilenUcak: concorde)
}
