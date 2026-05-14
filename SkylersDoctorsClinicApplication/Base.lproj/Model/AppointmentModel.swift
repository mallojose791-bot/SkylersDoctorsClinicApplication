import UIKit



struct Appointment {
    let doctorName: String
    let specialty: String
    let time: String
    let location: String
    let date: Date
    var status: String = "Confirmed"
}
struct AppointmentModel: Codable, Identifiable {
    let id: UUID
    let doctorName: String
    let specialty: String
    let date: String      // format: "yyyy-MM-dd"
    let time: String      // example: "10:30 AM"
    let location: String
    let isConfirmed: Bool

    init(
        id: UUID = UUID(),
        doctorName: String,
        specialty: String,
        date: String,
        time: String,
        location: String,
        isConfirmed: Bool
    ) {
        self.id = id
        self.doctorName = doctorName
        self.specialty = specialty
        self.date = date
        self.time = time
        self.location = location
        self.isConfirmed = isConfirmed
    }
}
