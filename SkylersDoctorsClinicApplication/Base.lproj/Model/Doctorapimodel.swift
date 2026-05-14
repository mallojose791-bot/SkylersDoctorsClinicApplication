import Foundation


struct DoctorsAPIResponse: Codable {
    let doctors: [DoctorAPIModel]
    let page:    Int
    let total:   Int
}

// MARK: - Doctor
struct DoctorAPIModel: Codable {
    let id:              String
    let npi:             Int?
    let name:            String
    let gender:          String?
    let phone:           String?
    let fax:             String?
    let address:         DoctorAddress?
    let credentials:     String?
    let specialties:     [String]
    let organizationIds: [String]

    // MARK: - Computed helpers used by the app UI
    var initials: String {
        name.split(separator: " ")
            .prefix(2)
            .compactMap { $0.first.map { String($0) } }
            .joined()
            .uppercased()
    }

    var primarySpecialty: String {
        specialties.first ?? "General"
    }

    var cityState: String {
        guard let a = address else { return "" }
        let parts = [a.city, a.state].compactMap { $0 }.filter { !$0.isEmpty }
        return parts.joined(separator: ", ")
    }
}


struct DoctorAddress: Codable {
    let firstLine:   String?
    let secondLine:  String?
    let city:        String?
    let state:       String?
    let countryCode: String?
    let postalCode:  String?
    let coords:      [Double]?

    var latitude:  Double? { coords?.first }
    var longitude: Double? { coords?.count ?? 0 > 1 ? coords?[1] : nil }
}
