import UIKit

class ViewController: UIViewController {


    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBlue
        setupUI()
    }

    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }

    // MARK: - Setup Full UI
    private func setupUI() {
        setupHeroSection()
        setupBottomSection()
    }

    // MARK: - Hero Section
    private func setupHeroSection() {
        let heroView = UIView()
        heroView.backgroundColor = UIColor.systemBlue
        heroView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(heroView)

        let iconContainer = UIView()
        iconContainer.backgroundColor = UIColor.white.withAlphaComponent(0.18)
        iconContainer.layer.cornerRadius = 22
        iconContainer.layer.borderWidth = 0.5
        iconContainer.layer.borderColor = UIColor.white.withAlphaComponent(0.3).cgColor
        iconContainer.clipsToBounds = true
        iconContainer.translatesAutoresizingMaskIntoConstraints = false
        heroView.addSubview(iconContainer)

        let iconImage = UIImageView()
        if let logo = UIImage(named: "Applogo") {
            iconImage.image = logo
        } else {
            iconImage.image = UIImage(systemName: "cross.circle.fill")
            iconImage.tintColor = .white
        }
        iconImage.contentMode = .scaleAspectFit
        iconImage.clipsToBounds = true
        iconImage.translatesAutoresizingMaskIntoConstraints = false
        iconContainer.addSubview(iconImage)

        let appNameLabel = UILabel()
        appNameLabel.text = "SkylersDoctorClinicApp"
        appNameLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        appNameLabel.textColor = .white
        appNameLabel.textAlignment = .center
        appNameLabel.numberOfLines = 1
        appNameLabel.adjustsFontSizeToFitWidth = true
        appNameLabel.minimumScaleFactor = 0.75
        appNameLabel.translatesAutoresizingMaskIntoConstraints = false
        heroView.addSubview(appNameLabel)

        let taglineLabel = UILabel()
        taglineLabel.text = "Your personal doctor appointment companion"
        taglineLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        taglineLabel.textColor = UIColor.white.withAlphaComponent(0.80)
        taglineLabel.textAlignment = .center
        taglineLabel.numberOfLines = 2
        taglineLabel.translatesAutoresizingMaskIntoConstraints = false
        heroView.addSubview(taglineLabel)

        NSLayoutConstraint.activate([
            heroView.topAnchor.constraint(equalTo: view.topAnchor),
            heroView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            heroView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            heroView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.42),

            iconContainer.centerXAnchor.constraint(equalTo: heroView.centerXAnchor),
            iconContainer.centerYAnchor.constraint(equalTo: heroView.centerYAnchor, constant: -42),
            iconContainer.widthAnchor.constraint(equalToConstant: 76),
            iconContainer.heightAnchor.constraint(equalToConstant: 76),

            iconImage.centerXAnchor.constraint(equalTo: iconContainer.centerXAnchor),
            iconImage.centerYAnchor.constraint(equalTo: iconContainer.centerYAnchor),
            iconImage.widthAnchor.constraint(equalToConstant: 48),
            iconImage.heightAnchor.constraint(equalToConstant: 48),

            appNameLabel.topAnchor.constraint(equalTo: iconContainer.bottomAnchor, constant: 14),
            appNameLabel.centerXAnchor.constraint(equalTo: heroView.centerXAnchor),
            appNameLabel.leadingAnchor.constraint(equalTo: heroView.leadingAnchor, constant: 20),
            appNameLabel.trailingAnchor.constraint(equalTo: heroView.trailingAnchor, constant: -20),

            taglineLabel.topAnchor.constraint(equalTo: appNameLabel.bottomAnchor, constant: 8),
            taglineLabel.centerXAnchor.constraint(equalTo: heroView.centerXAnchor),
            taglineLabel.leadingAnchor.constraint(equalTo: heroView.leadingAnchor, constant: 32),
            taglineLabel.trailingAnchor.constraint(equalTo: heroView.trailingAnchor, constant: -32),
        ])
    }

    // MARK: - Bottom Section
    private func setupBottomSection() {
        let bottomView = UIView()
        bottomView.backgroundColor = UIColor.systemGroupedBackground
        bottomView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bottomView)

        let sectionTitle = UILabel()
        sectionTitle.text = "Everything you need, in one place"
        sectionTitle.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        sectionTitle.textColor = .label
        sectionTitle.textAlignment = .center
        sectionTitle.translatesAutoresizingMaskIntoConstraints = false
        bottomView.addSubview(sectionTitle)

        let features: [(icon: String, title: String, subtitle: String, color: UIColor)] = [
            ("calendar.badge.plus", "Easy booking",        "Schedule appointments in seconds",        .systemBlue),
            ("bell.circle.fill",    "Smart reminders",     "Never miss an appointment again",         .systemOrange),
            ("mappin.circle.fill",  "Find nearby doctors", "Discover top-rated specialists near you", .systemTeal),
        ]

        var featureViews: [UIView] = []
        for feature in features {
            let row = makeFeatureRow(icon: feature.icon, title: feature.title,
                                     subtitle: feature.subtitle, color: feature.color)
            bottomView.addSubview(row)
            featureViews.append(row)
        }

        let getStartedBtn = UIButton(type: .system)
        getStartedBtn.setTitle("Get started", for: .normal)
        getStartedBtn.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        getStartedBtn.backgroundColor = .systemBlue
        getStartedBtn.setTitleColor(.white, for: .normal)
        getStartedBtn.layer.cornerRadius = 14
        getStartedBtn.clipsToBounds = true
        getStartedBtn.translatesAutoresizingMaskIntoConstraints = false
        getStartedBtn.addTarget(self, action: #selector(getStartedTapped), for: .touchUpInside)
        bottomView.addSubview(getStartedBtn)

        let loginBtn = UIButton(type: .system)
        loginBtn.setTitle("I already have an account", for: .normal)
        loginBtn.titleLabel?.font = UIFont.systemFont(ofSize: 15, weight: .semibold)
        loginBtn.backgroundColor = .white
        loginBtn.setTitleColor(.systemBlue, for: .normal)
        loginBtn.layer.cornerRadius = 14
        loginBtn.layer.borderWidth = 1.5
        loginBtn.layer.borderColor = UIColor.systemBlue.cgColor
        loginBtn.clipsToBounds = true
        loginBtn.translatesAutoresizingMaskIntoConstraints = false
        loginBtn.addTarget(self, action: #selector(loginTapped), for: .touchUpInside)
        bottomView.addSubview(loginBtn)

        NSLayoutConstraint.activate([
            bottomView.topAnchor.constraint(equalTo: view.topAnchor, constant: view.bounds.height * 0.42),
            bottomView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bottomView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            bottomView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            sectionTitle.topAnchor.constraint(equalTo: bottomView.topAnchor, constant: 20),
            sectionTitle.centerXAnchor.constraint(equalTo: bottomView.centerXAnchor),
            sectionTitle.leadingAnchor.constraint(equalTo: bottomView.leadingAnchor, constant: 16),
            sectionTitle.trailingAnchor.constraint(equalTo: bottomView.trailingAnchor, constant: -16),

            featureViews[0].topAnchor.constraint(equalTo: sectionTitle.bottomAnchor, constant: 14),
            featureViews[0].leadingAnchor.constraint(equalTo: bottomView.leadingAnchor, constant: 16),
            featureViews[0].trailingAnchor.constraint(equalTo: bottomView.trailingAnchor, constant: -16),

            featureViews[1].topAnchor.constraint(equalTo: featureViews[0].bottomAnchor, constant: 10),
            featureViews[1].leadingAnchor.constraint(equalTo: bottomView.leadingAnchor, constant: 16),
            featureViews[1].trailingAnchor.constraint(equalTo: bottomView.trailingAnchor, constant: -16),

            featureViews[2].topAnchor.constraint(equalTo: featureViews[1].bottomAnchor, constant: 10),
            featureViews[2].leadingAnchor.constraint(equalTo: bottomView.leadingAnchor, constant: 16),
            featureViews[2].trailingAnchor.constraint(equalTo: bottomView.trailingAnchor, constant: -16),

            getStartedBtn.topAnchor.constraint(equalTo: featureViews[2].bottomAnchor, constant: 20),
            getStartedBtn.leadingAnchor.constraint(equalTo: bottomView.leadingAnchor, constant: 16),
            getStartedBtn.trailingAnchor.constraint(equalTo: bottomView.trailingAnchor, constant: -16),
            getStartedBtn.heightAnchor.constraint(equalToConstant: 52),

            loginBtn.topAnchor.constraint(equalTo: getStartedBtn.bottomAnchor, constant: 10),
            loginBtn.leadingAnchor.constraint(equalTo: bottomView.leadingAnchor, constant: 16),
            loginBtn.trailingAnchor.constraint(equalTo: bottomView.trailingAnchor, constant: -16),
            loginBtn.heightAnchor.constraint(equalToConstant: 50),
        ])
    }

    private func makeFeatureRow(icon: String, title: String,
                                subtitle: String, color: UIColor) -> UIView {
        let container = UIView()
        container.backgroundColor = .systemBackground
        container.layer.cornerRadius = 14
        container.layer.borderWidth = 0.5
        container.layer.borderColor = UIColor.separator.withAlphaComponent(0.4).cgColor
        container.clipsToBounds = true
        container.translatesAutoresizingMaskIntoConstraints = false
        container.heightAnchor.constraint(equalToConstant: 62).isActive = true

        let iconBg = UIView()
        iconBg.backgroundColor = color.withAlphaComponent(0.12)
        iconBg.layer.cornerRadius = 10
        iconBg.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(iconBg)

        let iconView = UIImageView(image: UIImage(systemName: icon))
        iconView.tintColor = color
        iconView.contentMode = .scaleAspectFit
        iconView.translatesAutoresizingMaskIntoConstraints = false
        iconBg.addSubview(iconView)

        let titleLbl = UILabel()
        titleLbl.text = title
        titleLbl.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
        titleLbl.textColor = .label

        let subtitleLbl = UILabel()
        subtitleLbl.text = subtitle
        subtitleLbl.font = UIFont.systemFont(ofSize: 11, weight: .regular)
        subtitleLbl.textColor = .secondaryLabel

        let textStack = UIStackView(arrangedSubviews: [titleLbl, subtitleLbl])
        textStack.axis = .vertical
        textStack.spacing = 2
        textStack.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(textStack)

        NSLayoutConstraint.activate([
            iconBg.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 13),
            iconBg.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            iconBg.widthAnchor.constraint(equalToConstant: 38),
            iconBg.heightAnchor.constraint(equalToConstant: 38),

            iconView.centerXAnchor.constraint(equalTo: iconBg.centerXAnchor),
            iconView.centerYAnchor.constraint(equalTo: iconBg.centerYAnchor),
            iconView.widthAnchor.constraint(equalToConstant: 20),
            iconView.heightAnchor.constraint(equalToConstant: 20),

            textStack.leadingAnchor.constraint(equalTo: iconBg.trailingAnchor, constant: 12),
            textStack.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            textStack.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -13),
        ])

        return container
    }

    @objc private func getStartedTapped() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let signUpVC = storyboard.instantiateViewController(withIdentifier: "SignUpViewController")
        navigationController?.pushViewController(signUpVC, animated: true)
    }

    @objc private func loginTapped() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let loginVC = storyboard.instantiateViewController(withIdentifier: "LoginViewController")
        navigationController?.pushViewController(loginVC, animated: true)
    }
}
