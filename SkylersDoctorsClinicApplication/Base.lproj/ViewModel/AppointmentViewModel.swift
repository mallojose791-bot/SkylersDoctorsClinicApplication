

import Foundation

class AppointmentViewModel {
    
  
    private let manager = AppointmentManagerModel.shared
    
   
    private(set) var upcomingAppointments: [BookedAppointment] = []
    private(set) var historyAppointments: [BookedAppointment] = []
    

    var onDataUpdated: (() -> Void)?
    
    
    init() {
        refresh()
    }
    
    
    func refresh() {
        upcomingAppointments = manager.upcoming()
        historyAppointments = manager.history()
        onDataUpdated?()
    }
    
 
    func book(_ appointment: BookedAppointment) {
        manager.save(appointment)
        refresh()
    }
    
    // MARK: - Cancel Appointment
    func cancel(id: String) {
        manager.updateStatus(id: id, status: "Cancelled")
        refresh()
    }
    
    // MARK: - Confirm Appointment
    func confirm(id: String) {
        manager.simulateConfirm(id: id)
        refresh()
    }
    
    // MARK: - Helpers for ViewControllers
    func numberOfUpcoming() -> Int {
        return upcomingAppointments.count
    }
    
    func numberOfHistory() -> Int {
        return historyAppointments.count
    }
    
    func upcomingAppointment(at index: Int) -> BookedAppointment {
        return upcomingAppointments[index]
    }
    
    func historyAppointment(at index: Int) -> BookedAppointment {
        return historyAppointments[index]
    }
    
    func makeAppointment(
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
}
