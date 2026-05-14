import UIKit

class ProfileViewController: UIViewController {

    private let accentColor = UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)

    private let settingsItems: [(icon: String, title: String, color: UIColor)] = [
        ("person.fill",              "Edit Profile",       UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)),
        ("bell.fill",                "Notifications",      UIColor(red: 1.0,  green: 0.6,  blue: 0.2, alpha: 1)),
        ("lock.fill",                "Privacy & Security", UIColor(red: 0.3,  green: 0.75, blue: 0.4, alpha: 1)),
        ("questionmark.circle.fill", "Help & Support",     UIColor(red: 0.55, green: 0.35, blue: 0.9, alpha: 1)),
        ("info.circle.fill",         "About",              UIColor(red: 0.4,  green: 0.7,  blue: 0.9, alpha: 1)),
    ]

    private let scrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.showsVerticalScrollIndicator = false
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()

    private let contentView: UIView = {
        let v = UIView()
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let headerLabel: UILabel = {
        let l = UILabel()
        l.text = "Profile"
        l.font = .boldSystemFont(ofSize: 28)
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let profileCard: UIView = {
        let v = UIView()
        v.backgroundColor = UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)
        v.layer.cornerRadius = 20
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let avatarContainer: UIView = {
        let v = UIView()
        v.backgroundColor = UIColor.white.withAlphaComponent(0.2)
        v.layer.cornerRadius = 44
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let avatarLabel: UILabel = {
        let l = UILabel()
        l.font = .boldSystemFont(ofSize: 30)
        l.textColor = .white
        l.textAlignment = .center
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let cameraButton: UIButton = {
        let b = UIButton(type: .system)
        b.setImage(UIImage(systemName: "camera.fill"), for: .normal)
        b.tintColor = .white
        b.backgroundColor = UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)
        b.layer.cornerRadius = 12
        b.layer.borderWidth = 2
        b.layer.borderColor = UIColor.white.cgColor
        b.translatesAutoresizingMaskIntoConstraints = false
        return b
    }()

    private let nameLabel: UILabel = {
        let l = UILabel()
        l.font = .boldSystemFont(ofSize: 22)
        l.textColor = .white
        l.textAlignment = .center
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let emailLabel: UILabel = {
        let l = UILabel()
        l.font = .systemFont(ofSize: 14)
        l.textColor = UIColor.white.withAlphaComponent(0.85)
        l.textAlignment = .center
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let statsCard: UIView = {
        let v = UIView()
        v.backgroundColor = .systemBackground
        v.layer.cornerRadius = 16
        v.layer.shadowColor = UIColor.black.cgColor
        v.layer.shadowOpacity = 0.07
        v.layer.shadowOffset = CGSize(width: 0, height: 2)
        v.layer.shadowRadius = 8
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let settingsLabel: UILabel = {
        let l = UILabel()
        l.text = "Settings"
        l.font = .boldSystemFont(ofSize: 20)
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let settingsCard: UIView = {
        let v = UIView()
        v.backgroundColor = .systemBackground
        v.layer.cornerRadius = 16
        v.layer.shadowColor = UIColor.black.cgColor
        v.layer.shadowOpacity = 0.07
        v.layer.shadowOffset = CGSize(width: 0, height: 2)
        v.layer.shadowRadius = 8
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let settingsStack: UIStackView = {
        let s = UIStackView()
        s.axis = .vertical
        s.spacing = 0
        s.translatesAutoresizingMaskIntoConstraints = false
        return s
    }()

    private let logoutButton: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("Log Out", for: .normal)
        b.setTitleColor(UIColor(red: 0.95, green: 0.3, blue: 0.3, alpha: 1), for: .normal)
        b.titleLabel?.font = .boldSystemFont(ofSize: 16)
        b.backgroundColor = .systemBackground
        b.layer.cornerRadius = 16
        b.layer.shadowColor = UIColor.black.cgColor
        b.layer.shadowOpacity = 0.07
        b.layer.shadowOffset = CGSize(width: 0, height: 2)
        b.layer.shadowRadius = 8
        b.translatesAutoresizingMaskIntoConstraints = false
        return b
    }()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 1.0, alpha: 1)
        navigationController?.navigationBar.isHidden = false
        navigationItem.hidesBackButton = false

        let backBtn = UIBarButtonItem(
            image: UIImage(systemName: "chevron.left"),
            style: .plain,
            target: self,
            action: #selector(goBack)
        )
        backBtn.tintColor = accentColor
        navigationItem.leftBarButtonItem = backBtn

        setupUI()
        loadUserData()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.navigationBar.isHidden = false
        loadUserData()
    }

    @objc private func goBack() {
        navigationController?.popViewController(animated: true)
    }

    private func loadUserData() {
        let fullName = UserDefaults.standard.string(forKey: "user_fullname") ?? "User"
        let email    = UserDefaults.standard.string(forKey: "user_email")    ?? "No email"

        nameLabel.text  = fullName
        emailLabel.text = email

        let parts    = fullName.split(separator: " ")
        let initials = parts.prefix(2).compactMap { $0.first }.map { String($0) }.joined()
        avatarLabel.text = initials.isEmpty ? "?" : initials.uppercased()

        let all      = AppointmentManager.shared.load()
        let upcoming = AppointmentManager.shared.upcoming()
        let doctors  = Set(all.map { $0.doctorName }).count
        updateStats(total: all.count, doctors: doctors, upcoming: upcoming.count)
    }

    // MARK: - Setup
    private func setupUI() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        [headerLabel, profileCard, statsCard,
         settingsLabel, settingsCard, logoutButton].forEach { contentView.addSubview($0) }

        avatarContainer.addSubview(avatarLabel)
        avatarContainer.addSubview(cameraButton)
        [avatarContainer, nameLabel, emailLabel].forEach { profileCard.addSubview($0) }

        // Stats
        let statsData = [("–", "Appointments"), ("–", "Doctors"), ("–", "Upcoming")]
        let statsStack = UIStackView()
        statsStack.axis = .horizontal
        statsStack.distribution = .fillEqually
        statsStack.tag = 999
        statsStack.translatesAutoresizingMaskIntoConstraints = false

        for (i, item) in statsData.enumerated() {
            let container = UIView()
            container.tag = 100 + i

            let numLabel = UILabel()
            numLabel.text = item.0
            numLabel.font = .boldSystemFont(ofSize: 24)
            numLabel.textColor = accentColor
            numLabel.textAlignment = .center
            numLabel.tag = 200 + i
            numLabel.translatesAutoresizingMaskIntoConstraints = false

            let subLabel = UILabel()
            subLabel.text = item.1
            subLabel.font = .systemFont(ofSize: 12)
            subLabel.textColor = .secondaryLabel
            subLabel.textAlignment = .center
            subLabel.translatesAutoresizingMaskIntoConstraints = false

            container.addSubview(numLabel)
            container.addSubview(subLabel)

            NSLayoutConstraint.activate([
                numLabel.topAnchor.constraint(equalTo: container.topAnchor, constant: 14),
                numLabel.centerXAnchor.constraint(equalTo: container.centerXAnchor),
                subLabel.topAnchor.constraint(equalTo: numLabel.bottomAnchor, constant: 2),
                subLabel.centerXAnchor.constraint(equalTo: container.centerXAnchor),
                subLabel.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -14),
            ])
            statsStack.addArrangedSubview(container)

            if i < statsData.count - 1 {
                let div = UIView()
                div.backgroundColor = UIColor.separator
                div.translatesAutoresizingMaskIntoConstraints = false
                container.addSubview(div)
                NSLayoutConstraint.activate([
                    div.trailingAnchor.constraint(equalTo: container.trailingAnchor),
                    div.centerYAnchor.constraint(equalTo: container.centerYAnchor),
                    div.widthAnchor.constraint(equalToConstant: 1),
                    div.heightAnchor.constraint(equalToConstant: 30),
                ])
            }
        }
        statsCard.addSubview(statsStack)

        // Settings rows
        settingsCard.addSubview(settingsStack)
        for (i, item) in settingsItems.enumerated() {
            let row = makeSettingsRow(icon: item.icon, title: item.title, color: item.color)
            settingsStack.addArrangedSubview(row)
            if i < settingsItems.count - 1 {
                let sep = UIView()
                sep.backgroundColor = UIColor.separator.withAlphaComponent(0.5)
                sep.heightAnchor.constraint(equalToConstant: 1).isActive = true
                settingsStack.addArrangedSubview(sep)
            }
        }

        logoutButton.addTarget(self, action: #selector(handleLogout), for: .touchUpInside)
        let logoutIcon = UIImageView(image: UIImage(systemName: "arrow.right.square.fill"))
        logoutIcon.tintColor = UIColor(red: 0.95, green: 0.3, blue: 0.3, alpha: 1)
        logoutIcon.translatesAutoresizingMaskIntoConstraints = false
        logoutButton.addSubview(logoutIcon)
        NSLayoutConstraint.activate([
            logoutIcon.trailingAnchor.constraint(equalTo: logoutButton.trailingAnchor, constant: -20),
            logoutIcon.centerYAnchor.constraint(equalTo: logoutButton.centerYAnchor),
            logoutIcon.widthAnchor.constraint(equalToConstant: 22),
            logoutIcon.heightAnchor.constraint(equalToConstant: 22),
        ])

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            headerLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            headerLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            profileCard.topAnchor.constraint(equalTo: headerLabel.bottomAnchor, constant: 14),
            profileCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            profileCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            avatarContainer.topAnchor.constraint(equalTo: profileCard.topAnchor, constant: 24),
            avatarContainer.centerXAnchor.constraint(equalTo: profileCard.centerXAnchor),
            avatarContainer.widthAnchor.constraint(equalToConstant: 88),
            avatarContainer.heightAnchor.constraint(equalToConstant: 88),
            avatarLabel.centerXAnchor.constraint(equalTo: avatarContainer.centerXAnchor),
            avatarLabel.centerYAnchor.constraint(equalTo: avatarContainer.centerYAnchor),
            cameraButton.trailingAnchor.constraint(equalTo: avatarContainer.trailingAnchor, constant: 2),
            cameraButton.bottomAnchor.constraint(equalTo: avatarContainer.bottomAnchor, constant: 2),
            cameraButton.widthAnchor.constraint(equalToConstant: 26),
            cameraButton.heightAnchor.constraint(equalToConstant: 26),
            nameLabel.topAnchor.constraint(equalTo: avatarContainer.bottomAnchor, constant: 12),
            nameLabel.centerXAnchor.constraint(equalTo: profileCard.centerXAnchor),
            nameLabel.leadingAnchor.constraint(equalTo: profileCard.leadingAnchor, constant: 16),
            nameLabel.trailingAnchor.constraint(equalTo: profileCard.trailingAnchor, constant: -16),
            emailLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 4),
            emailLabel.centerXAnchor.constraint(equalTo: profileCard.centerXAnchor),
            emailLabel.bottomAnchor.constraint(equalTo: profileCard.bottomAnchor, constant: -24),
            statsCard.topAnchor.constraint(equalTo: profileCard.bottomAnchor, constant: 14),
            statsCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            statsCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            statsStack.topAnchor.constraint(equalTo: statsCard.topAnchor),
            statsStack.leadingAnchor.constraint(equalTo: statsCard.leadingAnchor),
            statsStack.trailingAnchor.constraint(equalTo: statsCard.trailingAnchor),
            statsStack.bottomAnchor.constraint(equalTo: statsCard.bottomAnchor),
            settingsLabel.topAnchor.constraint(equalTo: statsCard.bottomAnchor, constant: 20),
            settingsLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            settingsCard.topAnchor.constraint(equalTo: settingsLabel.bottomAnchor, constant: 10),
            settingsCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            settingsCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            settingsStack.topAnchor.constraint(equalTo: settingsCard.topAnchor),
            settingsStack.leadingAnchor.constraint(equalTo: settingsCard.leadingAnchor),
            settingsStack.trailingAnchor.constraint(equalTo: settingsCard.trailingAnchor),
            settingsStack.bottomAnchor.constraint(equalTo: settingsCard.bottomAnchor),
            logoutButton.topAnchor.constraint(equalTo: settingsCard.bottomAnchor, constant: 16),
            logoutButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            logoutButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            logoutButton.heightAnchor.constraint(equalToConstant: 56),
            logoutButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -24),
        ])
    }

    // MARK: - Update Stats
    private func updateStats(total: Int, doctors: Int, upcoming: Int) {
        guard let statsStack = statsCard.subviews.first(where: { $0.tag == 999 }) else { return }
        let values = ["\(total)", "\(doctors)", "\(upcoming)"]
        for (i, value) in values.enumerated() {
            if let container = statsStack.subviews.first(where: { $0.tag == 100 + i }),
               let numLabel  = container.subviews.first(where: { $0.tag == 200 + i }) as? UILabel {
                numLabel.text = value
            }
        }
    }

    // MARK: - Settings Row
    private func makeSettingsRow(icon: String, title: String, color: UIColor) -> UIView {
        let container = UIView()
        container.translatesAutoresizingMaskIntoConstraints = false

        let iconBg = UIView()
        iconBg.backgroundColor = color.withAlphaComponent(0.12)
        iconBg.layer.cornerRadius = 10
        iconBg.translatesAutoresizingMaskIntoConstraints = false

        let iconView = UIImageView(image: UIImage(systemName: icon))
        iconView.tintColor = color
        iconView.contentMode = .scaleAspectFit
        iconView.translatesAutoresizingMaskIntoConstraints = false

        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 15, weight: .medium)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        let chevron = UIImageView(image: UIImage(systemName: "chevron.right"))
        chevron.tintColor = .tertiaryLabel
        chevron.contentMode = .scaleAspectFit
        chevron.translatesAutoresizingMaskIntoConstraints = false

        iconBg.addSubview(iconView)
        [iconBg, titleLabel, chevron].forEach { container.addSubview($0) }

        NSLayoutConstraint.activate([
            container.heightAnchor.constraint(equalToConstant: 54),
            iconBg.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            iconBg.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            iconBg.widthAnchor.constraint(equalToConstant: 36),
            iconBg.heightAnchor.constraint(equalToConstant: 36),
            iconView.centerXAnchor.constraint(equalTo: iconBg.centerXAnchor),
            iconView.centerYAnchor.constraint(equalTo: iconBg.centerYAnchor),
            iconView.widthAnchor.constraint(equalToConstant: 18),
            iconView.heightAnchor.constraint(equalToConstant: 18),
            titleLabel.leadingAnchor.constraint(equalTo: iconBg.trailingAnchor, constant: 12),
            titleLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            chevron.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            chevron.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            chevron.widthAnchor.constraint(equalToConstant: 14),
            chevron.heightAnchor.constraint(equalToConstant: 14),
        ])

        let tap = UITapGestureRecognizer(target: self, action: #selector(settingsTapped(_:)))
        container.addGestureRecognizer(tap)
        container.tag = settingsItems.firstIndex(where: { $0.title == title }) ?? 0
        return container
    }

    // MARK: - Actions
    @objc private func settingsTapped(_ sender: UITapGestureRecognizer) {
        guard let view = sender.view else { return }
        let item = settingsItems[view.tag]

        switch item.title {
        case "Edit Profile":
            let vc = EditProfileViewController()
            navigationController?.pushViewController(vc, animated: true)
        default:
            let alert = UIAlertController(title: item.title, message: "This feature is coming soon.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
        }
    }

    @objc private func handleLogout() {
        let alert = UIAlertController(
            title: "Log Out",
            message: "Are you sure you want to log out?",
            preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Log Out", style: .destructive) { _ in
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let loginVC = storyboard.instantiateViewController(withIdentifier: "LoginViewController")

            let navVC = UINavigationController(rootViewController: loginVC)
            navVC.navigationBar.isHidden = true

            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let window = windowScene.windows.first {
                window.rootViewController = navVC
                UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve, animations: nil)
            }
        })
        present(alert, animated: true)
    }
}
