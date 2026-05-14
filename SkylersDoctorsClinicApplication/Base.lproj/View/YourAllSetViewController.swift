import UIKit

class YoureAllSetViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        navigationItem.hidesBackButton = true
        buildUI()
    }

    override var preferredStatusBarStyle: UIStatusBarStyle { .darkContent }

    private func buildUI() {
        let topView = UIView()
        topView.backgroundColor = .systemBlue
        topView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(topView)

        let checkCircle = UIView()
        checkCircle.backgroundColor = UIColor.white.withAlphaComponent(0.25)
        checkCircle.layer.cornerRadius = 44
        checkCircle.translatesAutoresizingMaskIntoConstraints = false
        topView.addSubview(checkCircle)

        let checkImg = UIImageView(image: UIImage(systemName: "checkmark"))
        checkImg.tintColor = .white
        checkImg.contentMode = .scaleAspectFit
        checkImg.translatesAutoresizingMaskIntoConstraints = false
        checkCircle.addSubview(checkImg)

        let titleLbl = UILabel()
        titleLbl.text = "You're all set!"
        titleLbl.font = UIFont.systemFont(ofSize: 26, weight: .bold)
        titleLbl.textColor = .white; titleLbl.textAlignment = .center
        titleLbl.translatesAutoresizingMaskIntoConstraints = false
        topView.addSubview(titleLbl)

        let userName  = UserDefaults.standard.string(forKey: "user_fullname") ?? "there"
        let firstName = userName.components(separatedBy: " ").first ?? userName

        let subtitleLbl = UILabel()
        subtitleLbl.text = "Your account is ready and alarms are\nconfigured. Welcome to Skyler'sDoctorClinicApp \(firstName)!"
        subtitleLbl.font = UIFont.systemFont(ofSize: 14)
        subtitleLbl.textColor = UIColor.white.withAlphaComponent(0.85)
        subtitleLbl.textAlignment = .center; subtitleLbl.numberOfLines = 0
        subtitleLbl.translatesAutoresizingMaskIntoConstraints = false
        topView.addSubview(subtitleLbl)

        let card = UIView()
        card.backgroundColor = .systemBackground
        card.layer.cornerRadius = 24
        card.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        card.clipsToBounds = true
        card.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(card)

        let sectionLbl = UILabel()
        sectionLbl.text = "Your alarms are active"
        sectionLbl.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
        sectionLbl.textColor = .secondaryLabel; sectionLbl.textAlignment = .center
        sectionLbl.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(sectionLbl)

        let savedAlarms = UserDefaults.standard.stringArray(forKey: "user_alarms") ?? []
        let allAlarms: [(String, UIColor)] = [
            ("1 day before",        .systemOrange),
            ("2 hours before",      .systemBlue),
            ("30 minutes before",   .systemGreen),
            ("At appointment time", .systemRed),
        ]

        let alarmStack = UIStackView()
        alarmStack.axis = .vertical; alarmStack.spacing = 10
        alarmStack.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(alarmStack)

        for (title, color) in allAlarms where savedAlarms.contains(title) {
            alarmStack.addArrangedSubview(makeAlarmRow(title: title, color: color))
        }

        let homeBtn = UIButton(type: .system)
        homeBtn.setTitle("Go to home", for: .normal)
        homeBtn.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        homeBtn.backgroundColor = .systemBlue
        homeBtn.setTitleColor(.white, for: .normal)
        homeBtn.layer.cornerRadius = 14; homeBtn.clipsToBounds = true
        homeBtn.translatesAutoresizingMaskIntoConstraints = false
        homeBtn.addTarget(self, action: #selector(goToHome), for: .touchUpInside)
        card.addSubview(homeBtn)

        NSLayoutConstraint.activate([
            topView.topAnchor.constraint(equalTo: view.topAnchor),
            topView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            topView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            topView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.38),
            checkCircle.centerXAnchor.constraint(equalTo: topView.centerXAnchor),
            checkCircle.centerYAnchor.constraint(equalTo: topView.centerYAnchor, constant: -30),
            checkCircle.widthAnchor.constraint(equalToConstant: 88),
            checkCircle.heightAnchor.constraint(equalToConstant: 88),
            checkImg.centerXAnchor.constraint(equalTo: checkCircle.centerXAnchor),
            checkImg.centerYAnchor.constraint(equalTo: checkCircle.centerYAnchor),
            checkImg.widthAnchor.constraint(equalToConstant: 38),
            checkImg.heightAnchor.constraint(equalToConstant: 38),
            titleLbl.topAnchor.constraint(equalTo: checkCircle.bottomAnchor, constant: 16),
            titleLbl.centerXAnchor.constraint(equalTo: topView.centerXAnchor),
            subtitleLbl.topAnchor.constraint(equalTo: titleLbl.bottomAnchor, constant: 8),
            subtitleLbl.leadingAnchor.constraint(equalTo: topView.leadingAnchor, constant: 24),
            subtitleLbl.trailingAnchor.constraint(equalTo: topView.trailingAnchor, constant: -24),
            card.topAnchor.constraint(equalTo: topView.bottomAnchor, constant: -24),
            card.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            card.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            card.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            sectionLbl.topAnchor.constraint(equalTo: card.topAnchor, constant: 28),
            sectionLbl.centerXAnchor.constraint(equalTo: card.centerXAnchor),
            alarmStack.topAnchor.constraint(equalTo: sectionLbl.bottomAnchor, constant: 14),
            alarmStack.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            alarmStack.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
            homeBtn.topAnchor.constraint(equalTo: alarmStack.bottomAnchor, constant: 24),
            homeBtn.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            homeBtn.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
            homeBtn.heightAnchor.constraint(equalToConstant: 52),
        ])
    }

    private func makeAlarmRow(title: String, color: UIColor) -> UIView {
        let c = UIView()
        c.backgroundColor = .systemGroupedBackground; c.layer.cornerRadius = 12
        c.clipsToBounds = true; c.translatesAutoresizingMaskIntoConstraints = false
        c.heightAnchor.constraint(equalToConstant: 52).isActive = true

        let dot = UIView()
        dot.backgroundColor = color; dot.layer.cornerRadius = 5
        dot.translatesAutoresizingMaskIntoConstraints = false; c.addSubview(dot)

        let lbl = UILabel()
        lbl.text = title; lbl.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        lbl.translatesAutoresizingMaskIntoConstraints = false; c.addSubview(lbl)

        let onLbl = UILabel()
        onLbl.text = "On"; onLbl.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
        onLbl.textColor = .systemGreen
        onLbl.translatesAutoresizingMaskIntoConstraints = false; c.addSubview(onLbl)

        NSLayoutConstraint.activate([
            dot.leadingAnchor.constraint(equalTo: c.leadingAnchor, constant: 16),
            dot.centerYAnchor.constraint(equalTo: c.centerYAnchor),
            dot.widthAnchor.constraint(equalToConstant: 10),
            dot.heightAnchor.constraint(equalToConstant: 10),
            lbl.leadingAnchor.constraint(equalTo: dot.trailingAnchor, constant: 10),
            lbl.centerYAnchor.constraint(equalTo: c.centerYAnchor),
            onLbl.trailingAnchor.constraint(equalTo: c.trailingAnchor, constant: -16),
            onLbl.centerYAnchor.constraint(equalTo: c.centerYAnchor),
        ])
        return c
    }

    @objc private func goToHome() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let homeVC = storyboard.instantiateViewController(withIdentifier: "HomeScreenViewController")
        navigationController?.setViewControllers([homeVC], animated: true)
    }
}

