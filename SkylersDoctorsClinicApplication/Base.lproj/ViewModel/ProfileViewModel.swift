import Foundation

class ProfileViewModel {

    var onProfileLoaded: ((UserProfile) -> Void)?
    var onStatsUpdated: ((Int, Int, Int) -> Void)?
    var onSettingsLoaded: (([SettingItem]) -> Void)?
    var onLogoutSuccess: (() -> Void)?
    var onError: ((String) -> Void)?

    private var currentUser: UserProfile = {
        let name     = UserDefaults.standard.string(forKey: "user_fullname") ?? "Jose Mallo"
        let email    = UserDefaults.standard.string(forKey: "user_email")    ?? "user@email.com"
        let phone    = UserDefaults.standard.string(forKey: "user_phone")    ?? ""
        let birthday = UserDefaults.standard.string(forKey: "user_birthday") ?? ""
        return UserProfile(fullName: name, email: email, phone: phone, birthday: birthday)
    }()

    private let settings: [SettingItem] = [
        SettingItem(icon: "person.fill",              title: "Edit Profile",       colorHex: "#3A7EFF"),
        SettingItem(icon: "bell.fill",                title: "Notifications",      colorHex: "#FF9933"),
        SettingItem(icon: "lock.fill",                title: "Privacy & Security", colorHex: "#33B366"),
        SettingItem(icon: "questionmark.circle.fill", title: "Help & Support",     colorHex: "#8C5CE6"),
        SettingItem(icon: "info.circle.fill",         title: "About",              colorHex: "#5BB5E6"),
    ]

    private var appointmentCount = 14
    private var doctorCount      = 6
    private var upcomingCount    = 0

    func viewDidLoad() {
        onProfileLoaded?(currentUser)
        onStatsUpdated?(appointmentCount, doctorCount, upcomingCount)
        onSettingsLoaded?(settings)
    }

    func numberOfSettings() -> Int { settings.count }

    func settingItem(at index: Int) -> SettingItem? {
        guard index < settings.count else { return nil }
        return settings[index]
    }

    func getUserProfile() -> UserProfile { currentUser }

    // MARK: - Update Profile
    func updateProfile(name: String, email: String, phone: String, birthday: String) {
        guard !name.isEmpty, !email.isEmpty else {
            onError?("Name and email cannot be empty.")
            return
        }
        currentUser = UserProfile(fullName: name, email: email, phone: phone, birthday: birthday)

        UserDefaults.standard.set(name,     forKey: "user_fullname")
        UserDefaults.standard.set(email,    forKey: "user_email")
        UserDefaults.standard.set(phone,    forKey: "user_phone")
        UserDefaults.standard.set(birthday, forKey: "user_birthday")

        onProfileLoaded?(currentUser)
    }

    // MARK: - Logout
    func logout() {
        UserDefaults.standard.removeObject(forKey: "userToken")
        onLogoutSuccess?()
    }
}
