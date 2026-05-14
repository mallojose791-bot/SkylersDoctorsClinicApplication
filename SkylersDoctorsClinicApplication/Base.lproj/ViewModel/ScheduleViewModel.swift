import Foundation

class ScheduleViewModel {

    var onAppointmentsUpdated: (([Appointment]) -> Void)?
    var onCalendarUpdated: (([Date?], String) -> Void)?
    var onEmptyState: ((Bool) -> Void)?

    // MARK: - Private Data
    private var currentMonth: Date = Date()
    private var selectedDate: Date = Date()

    private var allAppointments: [Appointment] = [
        Appointment(doctorName: "Dr. Johannes Dela Cueva", specialty: "Cardiology",  time: "09:00 AM", location: "In-person",  date: DateHelper.makeDate(offset: 0, hour: 9,  minute: 0)),
        Appointment(doctorName: "Dr. J. Carl Morries",     specialty: "General",     time: "11:30 AM", location: "Telehealth", date: DateHelper.makeDate(offset: 0, hour: 11, minute: 30)),
        Appointment(doctorName: "Dr. Anna Reyes",          specialty: "Radiology",   time: "02:00 PM", location: "In-person",  date: DateHelper.makeDate(offset: 2, hour: 14, minute: 0)),
        Appointment(doctorName: "Dr. Mark Santos",         specialty: "Surgery",     time: "08:00 AM", location: "In-person",  date: DateHelper.makeDate(offset: 5, hour: 8,  minute: 0)),
        Appointment(doctorName: "Dr. Lisa Tan",            specialty: "General",     time: "03:30 PM", location: "Telehealth", date: DateHelper.makeDate(offset: 7, hour: 15, minute: 30)),
    ]


    private(set) var calendarDays: [Date?] = []
    private(set) var filteredAppointments: [Appointment] = []

    func viewDidLoad() {
        buildCalendar()
        selectDate(Date())
    }

    // MARK: - Calendar
    func goToPreviousMonth() {
        currentMonth = Calendar.current.date(byAdding: .month, value: -1, to: currentMonth) ?? currentMonth
        buildCalendar()
    }

    func goToNextMonth() {
        currentMonth = Calendar.current.date(byAdding: .month, value: 1, to: currentMonth) ?? currentMonth
        buildCalendar()
    }

    func selectDate(_ date: Date) {
        selectedDate = date
        filterAppointments(for: date)
    }

    func isSelected(_ date: Date) -> Bool {
        Calendar.current.isDate(date, inSameDayAs: selectedDate)
    }

    func isToday(_ date: Date) -> Bool {
        Calendar.current.isDateInToday(date)
    }

    func hasAppointment(on date: Date) -> Bool {
        allAppointments.contains { Calendar.current.isDate($0.date, inSameDayAs: date) }
    }

    // MARK: - Private Helpers
    private func buildCalendar() {
        let cal = Calendar.current
        var comps = cal.dateComponents([.year, .month], from: currentMonth)
        comps.day = 1
        guard let firstDay = cal.date(from: comps) else { return }

        let weekday       = cal.component(.weekday, from: firstDay) - 1
        let daysInMonth   = cal.range(of: .day, in: .month, for: currentMonth)?.count ?? 30

        var days: [Date?] = Array(repeating: nil, count: weekday)
        for d in 1...daysInMonth {
            comps.day = d
            days.append(cal.date(from: comps))
        }
        calendarDays = days

        let formatter    = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        let monthString  = formatter.string(from: currentMonth)

        onCalendarUpdated?(days, monthString)
    }

    private func filterAppointments(for date: Date) {
        let results = allAppointments.filter {
            Calendar.current.isDate($0.date, inSameDayAs: date)
        }
        filteredAppointments = results
        onAppointmentsUpdated?(results)
        onEmptyState?(results.isEmpty)
    }
}
