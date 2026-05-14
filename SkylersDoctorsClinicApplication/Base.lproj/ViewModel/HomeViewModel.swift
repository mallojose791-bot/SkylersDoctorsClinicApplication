import UIKit

class HomeViewModel {

    // MARK: - Callbacks
    var onGreetingUpdated:  ((String, String) -> Void)?
    var onUpcomingLoaded:   ((Appointment?) -> Void)?
    var onCategoriesLoaded: (([DoctorCategory]) -> Void)?
    var onTopDoctorsLoaded: (([TopDoctors]) -> Void)?

    // MARK: - Local Data
    private let userName = "Jose Mallo"

    private let categories: [DoctorCategory] = [
        DoctorCategory(icon: "plus",         name: "General",        doctorCount: 10, colorHex: "#3A7EFF"),
        DoctorCategory(icon: "mappin",       name: "Radiology",      doctorCount: 3,  colorHex: "#FF3B5C"),
        DoctorCategory(icon: "person",       name: "Cardiology",     doctorCount: 4,  colorHex: "#38BFA8"),
        DoctorCategory(icon: "cross.circle", name: "Operating Room", doctorCount: 3,  colorHex: "#FFA633"),
    ]

    private let topDoctors: [TopDoctors] = [
        TopDoctors(initials: "AR", fullName: "Dr. A. Reyes", specialty: "Cardiology",  rating: 4.9, colorHex: "#3A7EFF"),
        TopDoctors(initials: "JM", fullName: "Dr. J. Mora",  specialty: "Radiology",  rating: 4.6, colorHex: "#38BFA8"),
        TopDoctors(initials: "L",  fullName: "Dr. L. Cruz",  specialty: "Operating Room", rating: 4.8, colorHex: "#FFA633"),
    ]

    private func loadUpcomingAppointment() {
        let upcoming = AppointmentManager.shared.upcoming()
        
        if let appt = upcoming.first {
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            let date = formatter.date(from: appt.date) ?? Date()
            
            let appointment = Appointment(
                doctorName: appt.doctorName,
                specialty:  appt.specialty,
                time:       appt.time,
                location:   appt.location,
                date:       date,
                status:     appt.status
            )
            onUpcomingLoaded?(appointment)
        } else {
            onUpcomingLoaded?(nil)        
        }
    }

    // MARK: - Lifecycle
    func viewDidLoad() {
        loadGreeting()
        loadUpcomingAppointment()
        onCategoriesLoaded?(categories)
        onTopDoctorsLoaded?(topDoctors)
    }

    // MARK: - Greeting
    private func loadGreeting() {
        let hour = Calendar.current.component(.hour, from: Date())
        let greeting: String
        if hour < 12      { greeting = "Good morning," }
        else if hour < 17 { greeting = "Good afternoon," }
        else              { greeting = "Good evening," }
        onGreetingUpdated?(greeting, userName)
    }

    // MARK: - Accessors
    func numberOfCategories() -> Int { categories.count }
    func numberOfTopDoctors() -> Int { topDoctors.count }

    func category(at index: Int) -> DoctorCategory? {
        guard index < categories.count else { return nil }
        return categories[index]
    }

    func topDoctor(at index: Int) -> TopDoctors? {
        guard index < topDoctors.count else { return nil }
        return topDoctors[index]
    }

    func formattedRating(_ doctor: TopDoctors) -> String {
        String(format: "%.1f", doctor.rating)
    }

    func formattedDoctorCount(_ category: DoctorCategory) -> String {
        "\(category.doctorCount) doctors"
    }

    // MARK: - API: Fetch by specialty
    func fetchAPIDoctors(specialty: String) {
        DoctorService.shared.fetchDoctors(specialty: specialty) { [weak self] result in
            switch result {
            case .success(let apiDoctors):
                let doctors = apiDoctors.map { $0.toTopDoctor() }
                self?.onTopDoctorsLoaded?(doctors)
            case .failure(let error):
                print("DoctorService error: \(error.localizedDescription)")
            }
        }
    }

    // MARK: - API: Search by name/specialty
    func searchAPIDoctors(query: String, completion: @escaping ([TopDoctors]) -> Void) {
        DoctorService.shared.searchDoctors(query: query) { result in
            switch result {
            case .success(let apiDoctors):
                let doctors = apiDoctors.map { $0.toTopDoctor() }
                completion(doctors)
            case .failure(let error):
                print("Search error: \(error.localizedDescription)")
                completion([])
            }
        }
    }
}

// MARK: - DoctorAPIModel → TopDoctors
extension DoctorAPIModel {
    func toTopDoctor() -> TopDoctors {
        TopDoctors(
            initials:  initials,
            fullName:  name,
            specialty: primarySpecialty,
            rating:    0.0,
            colorHex:  "#3A7EFF"
        )
    }
}
