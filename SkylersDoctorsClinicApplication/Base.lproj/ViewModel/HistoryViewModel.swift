import Foundation

class HistoryViewModel {


    var onHistoryLoaded: (([PastAppointment]) -> Void)?
    var onSummaryUpdated: ((Int, Int, Int) -> Void)?  // (total, completed, cancelled)

    private var allPastAppointments: [PastAppointment] = [
        PastAppointment(doctorName: "Dr. Johannes Dela Cueva", specialty: "Cardiology", date: "Apr 30, 2026", time: "09:00 AM", location: "In-person",  status: "Completed"),
        PastAppointment(doctorName: "Dr. J. Carl Morries",     specialty: "General",    date: "May 8, 2026", time: "11:30 AM", location: "Telehealth", status: "Completed"),
        PastAppointment(doctorName: "Dr. Anna Reyes",          specialty: "Radiology",  date: "May 14, 2026", time: "02:00 PM", location: "In-person",  status: "Completed"),
        PastAppointment(doctorName: "Dr. Mark Santos",         specialty: "Surgery",    date: "May 4, 2026", time: "08:00 AM", location: "In-person",  status: "Completed"),
        PastAppointment(doctorName: "Dr. Lisa Tan",            specialty: "General",    date: "Apr 29, 2026", time: "03:30 PM", location: "Telehealth", status: "Cancelled"),
        PastAppointment(doctorName: "Dr. Johannes Dela Cueva", specialty: "Cardiology", date: "May 5, 2026", time: "10:00 AM", location: "In-person",  status: "Completed"),
        PastAppointment(doctorName: "Dr. J. Carl Morries",     specialty: "General",    date: "May 6, 2026", time: "09:30 AM", location: "Telehealth", status: "Completed"),
    ]

    // MARK: - Public Read
    private(set) var displayedAppointments: [PastAppointment] = []

    // MARK: - Computed Summary
    var totalCount: Int     { allPastAppointments.count }
    var completedCount: Int { allPastAppointments.filter { $0.status == "Completed" }.count }
    var cancelledCount: Int { allPastAppointments.filter { $0.status == "Cancelled" }.count }

    // MARK: - Load
    func viewDidLoad() {
        displayedAppointments = allPastAppointments
        onHistoryLoaded?(displayedAppointments)
        onSummaryUpdated?(totalCount, completedCount, cancelledCount)
    }

    // MARK: - Filter
    func filterByStatus(_ status: String?) {
        if let status = status {
            displayedAppointments = allPastAppointments.filter { $0.status == status }
        } else {
            displayedAppointments = allPastAppointments
        }
        onHistoryLoaded?(displayedAppointments)
    }

    // MARK: - Cell Data Helper
    func appointment(at index: Int) -> PastAppointment? {
        guard index < displayedAppointments.count else { return nil }
        return displayedAppointments[index]
    }

    func numberOfRows() -> Int {
        displayedAppointments.count
    }

    func avatarInitials(for appointment: PastAppointment) -> String {
        appointment.doctorName
            .split(separator: " ")
            .compactMap { $0.first }
            .prefix(2)
            .map { String($0) }
            .joined()
    }
}
