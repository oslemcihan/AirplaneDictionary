//
//  Plane.swift
//  AirplaneDictionary
//
//  Created by Özlem CİHAN on 24.08.2025.
//

import Foundation
import SwiftUI
import CoreLocation

struct Plane: Identifiable {
    var id = UUID()
    var isim : String
    var tür : String
    var gorselIsim : String
    var bilgi : String
    var koordinat : Koordinat
    
    var koordinatLokasyon : CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: koordinat.latitude, longitude: koordinat.longitude)
    }
}

struct Koordinat {
    var latitude : Double
    var longitude : Double
}


let boeing_747 = Plane(isim: "Boeing 747", tür: "Jumbo Jet", gorselIsim: "Boeing 747", bilgi: "Boeing 747, 1970 yılında hizmete giren ve uzun menzilli yolcu taşımacılığında devrim yaratan geniş gövdeli uçaktır. Çift koridor tasarımı ve üst güvertesiyle havacılık tarihinde ikonik hale gelmiştir.", koordinat: Koordinat(latitude: 47.4502, longitude: -122.3088))
let airbus_A380 = Plane(isim: "Airbus A380", tür: "Süper Jumbo", gorselIsim: "Airbus A380", bilgi: "Airbus A380 dünyanın en büyük yolcu uçağıdır. 2005’te ilk uçuşunu yapmış, 850’ye kadar yolcu taşıma kapasitesiyle öne çıkmıştır. Çift katlı tasarımıyla yolcularda geniş ve konforlu bir deneyim sunar.", koordinat: Koordinat(latitude: 43.6350, longitude: 1.3675))
let concorde = Plane(isim: "Concorde", tür: "Süpersonik Jet", gorselIsim: "Concorde", bilgi: "Concorde, 1976–2003 yılları arasında hizmet vermiş süpersonik yolcu uçağıdır. 2 Mach hızına çıkabilen bu uçak, Londra–New York arasını 3,5 saatte uçabiliyordu. Ancak yüksek maliyetler ve çevresel sorunlar nedeniyle hizmetten çekilmiştir.", koordinat: Koordinat(latitude: 51.4775, longitude: -0.4614))
let lockheed_SR_71_Blackbird = Plane(isim: "Lockheed SR-71 Blackbird", tür: "Casus Uçağı", gorselIsim: "Lockheed SR-71 Blackbird", bilgi: "SR-71, 1966–1999 yılları arasında kullanılan yüksek irtifa keşif uçağıdır. 3 Mach’a yakın hızlara ulaşabilmiş ve radar tarafından yakalanması neredeyse imkânsız olmuştur. Soğuk Savaş döneminin en gizemli uçaklarından biridir.", koordinat: Koordinat(latitude: 34.6290, longitude: -118.0835))
let cessna_172_Skyhawk = Plane(isim: "Cessna 172 Skyhawk", tür: "Eğitim Uçağı", gorselIsim: "Cessna 172 Skyhawk", bilgi: "Cessna 172, 1956’dan beri üretilen dört kişilik hafif uçaktır. Dünya çapında en çok üretilen uçak modelidir. Pilot eğitiminde yaygın olarak kullanılır ve güvenilirliğiyle ünlüdür.", koordinat: Koordinat(latitude: 37.6499, longitude: -97.4331))

let ucakDizisi = [boeing_747, airbus_A380, concorde, lockheed_SR_71_Blackbird, cessna_172_Skyhawk]
