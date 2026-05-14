import Foundation
import UserNotifications

// MARK: - AppointmentManager (Model layer)
class AppointmentManagerModel {
    static let shared = AppointmentManagerModel()
    private let key = "booked_appointments"

    // MARK: - Load all appointments
    func load() -> [BookedAppointment] {
        guard let data = UserDefaults.standard.data(forKey: key),
              let list = try? JSONDecoder().decode([BookedAppointment].self, from: data)
        else { return [] }
        return list
    }

    // MARK: - Save appointment
    func save(_ appointment: BookedAppointment) {
        var list = load()
        list.append(appointment)
        if let data = try? JSONEncoder().encode(list) {
            UserDefaults.standard.set(data, forKey: key)
        }
        NotificationCenter.default.post(name: .appointmentsUpdated, object: nil)
    }

    // MARK: - Update full appointment object
    func update(_ appointment: BookedAppointment) {
        var list = load()
        if let index = list.firstIndex(where: { $0.id == appointment.id }) {
            list[index] = appointment
            if let data = try? JSONEncoder().encode(list) {
                UserDefaults.standard.set(data, forKey: key)
            }
        }
        NotificationCenter.default.post(name: .appointmentsUpdated, object: nil)
    }

   //updateStatus
    func updateStatus(id: String, status: String) {
        var list = load()
        if let index = list.firstIndex(where: { $0.id == id }) {
            list[index].status = status
            if let data = try? JSONEncoder().encode(list) {
                UserDefaults.standard.set(data, forKey: key)
            }
            if status == "Confirmed" {
                scheduleNotification(for: list[index])
            }
        }
        NotificationCenter.default.post(name: .appointmentsUpdated, object: nil)
    }

    // MARK: - Upcoming appointments
    func upcoming() -> [BookedAppointment] {
        let fmt = DateFormatter()
        fmt.dateFormat = "MMM d, yyyy"
        let today = Calendar.current.startOfDay(for: Date())
        return load().filter {
            guard let d = fmt.date(from: $0.date) else { return false }
            return d >= today && $0.status != "Cancelled"
        }.sorted {
            let a = fmt.date(from: $0.date) ?? Date()
            let b = fmt.date(from: $1.date) ?? Date()
            return a < b
        }
    }

    // MARK: - History appointments
    func history() -> [BookedAppointment] {
        let fmt = DateFormatter()
        fmt.dateFormat = "MMM d, yyyy"
        let today = Calendar.current.startOfDay(for: Date())
        return load().filter {
            guard let d = fmt.date(from: $0.date) else { return false }
            return d < today || $0.status == "Cancelled"
        }.sorted {
            let a = fmt.date(from: $0.date) ?? Date()
            let b = fmt.date(from: $1.date) ?? Date()
            return a > b
        }
    }

    // MARK: - Notification Permission
    func requestPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { _, _ in }
    }

    // MARK: - Schedule Notification
    private func scheduleNotification(for appt: BookedAppointment) {
        let content = UNMutableNotificationContent()
        content.title = "Appointment Confirmed"
        content.body  = "Your appointment with \(appt.doctorName) on \(appt.date) at \(appt.time) is confirmed!"
        content.sound = .default
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
        let request = UNNotificationRequest(identifier: appt.id, content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request)
    }

    // MARK: - Simulate Confirm
    func simulateConfirm(id: String) {
        updateStatus(id: id, status: "Confirmed")
    }
}

typealias AppointmentManager = AppointmentManagerModel
