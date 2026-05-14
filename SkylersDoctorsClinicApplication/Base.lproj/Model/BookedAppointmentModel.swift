
import Foundation

struct BookedAppointment: Codable, Identifiable {
    let id: String
    let doctorName: String
    let doctorInitials: String
    let specialty: String
    let date: String        // "MMM d, yyyy"
    let time: String        // "09:00 AM"
    let location: String
    var status: String      // "Pending" | "Confirmed" | "Cancelled"
    let bookedOn: String


    static func create(
        doctorName: String,
        doctorInitials: String,
        specialty: String,
        date: String,
        time: String,
        location: String
    ) -> BookedAppointment {
        let fmt = DateFormatter()
        fmt.dateFormat = "MMM d, yyyy"
        return BookedAppointment(
            id: UUID().uuidString,
            doctorName: doctorName,
            doctorInitials: doctorInitials,
            specialty: specialty,
            date: date,
            time: time,
            location: location,
            status: "Pending",
            bookedOn: fmt.string(from: Date())
        )
    }

    // MARK: - Computed Properties
    var dateAsDate: Date? {
        let fmt = DateFormatter()
        fmt.dateFormat = "MMM d, yyyy"
        return fmt.date(from: date)
    }

    var isUpcoming: Bool {
        guard let d = dateAsDate else { return false }
        return d >= Calendar.current.startOfDay(for: Date()) && status != "Cancelled"
    }
}
