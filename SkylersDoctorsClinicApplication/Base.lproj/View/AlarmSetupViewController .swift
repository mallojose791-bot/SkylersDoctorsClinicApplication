import UIKit

class AlarmSetupViewController: UIViewController {
    
    private var alarmOptions: [AlarmOption] = [
        AlarmOption(title: "1 day before",
                    subtitle: "Plan ahead the night before",
                    iconName: "calendar.badge.clock",
                    iconColor: UIColor.systemOrange,
                    isSelected: true),
        AlarmOption(title: "2 hours before",
                    subtitle: "Enough time to prepare and travel",
                    iconName: "clock.arrow.circlepath",
                    iconColor: UIColor.systemBlue,
                    isSelected: true),
        AlarmOption(title: "30 minutes before",
                    subtitle: "Last-minute heads up",
                    iconName: "clock.badge.checkmark",
                    iconColor: UIColor.systemGreen,
                    isSelected: true),
        AlarmOption(title: "At appointment time",
                    subtitle: "Alert exactly when it starts",
                    iconName: "bell.badge",
                    iconColor: UIColor.systemRed,
                    isSelected: false)
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.systemGroupedBackground
        title = "Set Up Alarms"
        buildUI()
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .darkContent
    }
    
    // MARK: - Build UI
    private func buildUI() {
        
        let card = UIView()
        card.backgroundColor = .systemBackground
        card.layer.cornerRadius = 24
        card.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        card.clipsToBounds = true
        card.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(card)
        
        NSLayoutConstraint.activate([
            card.topAnchor.constraint(equalTo: view.topAnchor,
                                      constant: view.bounds.height * 0.22),
            card.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            card.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            card.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
        
        let scrollView = UIScrollView()
        scrollView.showsVerticalScrollIndicator = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(scrollView)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: card.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: card.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: card.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: card.bottomAnchor),
        ])
        
        let contentView = UIView()
        contentView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentView)
        
        NSLayoutConstraint.activate([
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
        ])
        
        setupHeader(in: contentView)
        setupAlarmList(in: contentView)
    }
    
    // MARK: - Header
    private func setupHeader(in parent: UIView) {
        
        let iconBg = UIView()
        iconBg.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.12)
        iconBg.layer.cornerRadius = 9
        iconBg.translatesAutoresizingMaskIntoConstraints = false
        
        let iconImg = UIImageView(image: UIImage(systemName: "clock.circle.fill"))
        iconImg.tintColor = .systemBlue
        iconImg.contentMode = .scaleAspectFit
        iconImg.translatesAutoresizingMaskIntoConstraints = false
        iconBg.addSubview(iconImg)
        
        let appLbl = UILabel()
        appLbl.text = "SkylersDoctorClinicApp"
        appLbl.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        appLbl.textColor = .systemBlue
        
        let brandRow = UIStackView(arrangedSubviews: [iconBg, appLbl])
        brandRow.axis = .horizontal
        brandRow.spacing = 7
        brandRow.alignment = .center
        brandRow.translatesAutoresizingMaskIntoConstraints = false
        parent.addSubview(brandRow)
        
        let titleLbl = UILabel()
        titleLbl.text = "Set up your alarms"
        titleLbl.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        titleLbl.textColor = .label
        titleLbl.translatesAutoresizingMaskIntoConstraints = false
        parent.addSubview(titleLbl)
        
        let subtitleLbl = UILabel()
        subtitleLbl.text = "Choose when we remind you about appointments"
        subtitleLbl.font = UIFont.systemFont(ofSize: 13, weight: .regular)
        subtitleLbl.textColor = .secondaryLabel
        subtitleLbl.numberOfLines = 0
        subtitleLbl.translatesAutoresizingMaskIntoConstraints = false
        parent.addSubview(subtitleLbl)
        
        let progressStack = makeProgressBar(step: 2, total: 3)
        progressStack.translatesAutoresizingMaskIntoConstraints = false
        parent.addSubview(progressStack)
        
        let sectionLbl = makeSectionLabel("Remind me before my appointment")
        parent.addSubview(sectionLbl)
        
        NSLayoutConstraint.activate([
            iconBg.widthAnchor.constraint(equalToConstant: 30),
            iconBg.heightAnchor.constraint(equalToConstant: 30),
            
            iconImg.centerXAnchor.constraint(equalTo: iconBg.centerXAnchor),
            iconImg.centerYAnchor.constraint(equalTo: iconBg.centerYAnchor),
            iconImg.widthAnchor.constraint(equalToConstant: 16),
            iconImg.heightAnchor.constraint(equalToConstant: 16),
            
            brandRow.topAnchor.constraint(equalTo: parent.topAnchor, constant: 24),
            brandRow.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: 20),
            
            titleLbl.topAnchor.constraint(equalTo: brandRow.bottomAnchor, constant: 12),
            titleLbl.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: 20),
            titleLbl.trailingAnchor.constraint(equalTo: parent.trailingAnchor, constant: -20),
            
            subtitleLbl.topAnchor.constraint(equalTo: titleLbl.bottomAnchor, constant: 4),
            subtitleLbl.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: 20),
            subtitleLbl.trailingAnchor.constraint(equalTo: parent.trailingAnchor, constant: -20),
            
            progressStack.topAnchor.constraint(equalTo: subtitleLbl.bottomAnchor, constant: 14),
            progressStack.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: 20),
            progressStack.trailingAnchor.constraint(equalTo: parent.trailingAnchor, constant: -20),
            progressStack.heightAnchor.constraint(equalToConstant: 4),
            
            sectionLbl.topAnchor.constraint(equalTo: progressStack.bottomAnchor, constant: 20),
            sectionLbl.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: 20),
        ])
    }
    
    // MARK: - Alarm List
    private func setupAlarmList(in parent: UIView) {
        
        let sectionLbl = parent.subviews.last!
        
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 10
        stackView.translatesAutoresizingMaskIntoConstraints = false
        parent.addSubview(stackView)
        
        for (index, option) in alarmOptions.enumerated() {
            let card = makeAlarmCard(option: option, index: index)
            stackView.addArrangedSubview(card)
        }
        
        let saveBtn = UIButton(type: .system)
        saveBtn.setTitle("Save & continue", for: .normal)
        saveBtn.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        saveBtn.backgroundColor = .systemBlue
        saveBtn.setTitleColor(.white, for: .normal)
        saveBtn.layer.cornerRadius = 14
        saveBtn.clipsToBounds = true
        saveBtn.translatesAutoresizingMaskIntoConstraints = false
        saveBtn.addTarget(self, action: #selector(handleSave), for: .touchUpInside)
        parent.addSubview(saveBtn)
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: sectionLbl.bottomAnchor, constant: 12),
            stackView.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: parent.trailingAnchor, constant: -16),
            
            saveBtn.topAnchor.constraint(equalTo: stackView.bottomAnchor, constant: 24),
            saveBtn.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: 16),
            saveBtn.trailingAnchor.constraint(equalTo: parent.trailingAnchor, constant: -16),
            saveBtn.heightAnchor.constraint(equalToConstant: 52),
            saveBtn.bottomAnchor.constraint(equalTo: parent.bottomAnchor, constant: -30),
        ])
    }
    
    // MARK: - Alarm Card
    private func makeAlarmCard(option: AlarmOption, index: Int) -> UIView {
        
        let container = UIView()
        container.backgroundColor = option.isSelected
        ? UIColor.systemBlue.withAlphaComponent(0.06)
        : UIColor.systemGroupedBackground
        container.layer.cornerRadius = 12
        container.layer.borderWidth = option.isSelected ? 1.5 : 0
        container.layer.borderColor = UIColor.systemBlue.withAlphaComponent(0.3).cgColor
        container.clipsToBounds = true
        container.translatesAutoresizingMaskIntoConstraints = false
        container.tag = index
        
        let iconBg = UIView()
        iconBg.backgroundColor = option.isSelected
        ? option.iconColor.withAlphaComponent(0.12)
        : UIColor.systemGray5
        iconBg.layer.cornerRadius = 10
        iconBg.translatesAutoresizingMaskIntoConstraints = false
        
        let iconView = UIImageView()
        iconView.image = UIImage(systemName: option.iconName)
        iconView.tintColor = option.isSelected ? option.iconColor : .secondaryLabel
        iconView.contentMode = .scaleAspectFit
        iconView.translatesAutoresizingMaskIntoConstraints = false
        iconBg.addSubview(iconView)
        
        let titleLbl = UILabel()
        titleLbl.text = option.title
        titleLbl.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        titleLbl.textColor = option.isSelected ? .label : .secondaryLabel
        titleLbl.translatesAutoresizingMaskIntoConstraints = false
        
        let subtitleLbl = UILabel()
        subtitleLbl.text = option.subtitle
        subtitleLbl.font = UIFont.systemFont(ofSize: 12, weight: .regular)
        subtitleLbl.textColor = .secondaryLabel
        subtitleLbl.translatesAutoresizingMaskIntoConstraints = false
        
        let checkView = UIImageView()
        checkView.image = UIImage(systemName: option.isSelected
                                  ? "checkmark.circle.fill" : "circle")
        checkView.tintColor = option.isSelected ? .systemBlue : .systemGray3
        checkView.contentMode = .scaleAspectFit
        checkView.translatesAutoresizingMaskIntoConstraints = false
        
        container.addSubview(iconBg)
        container.addSubview(titleLbl)
        container.addSubview(subtitleLbl)
        container.addSubview(checkView)
        
        NSLayoutConstraint.activate([
            container.heightAnchor.constraint(equalToConstant: 72),
            
            iconBg.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 14),
            iconBg.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            iconBg.widthAnchor.constraint(equalToConstant: 40),
            iconBg.heightAnchor.constraint(equalToConstant: 40),
            
            iconView.centerXAnchor.constraint(equalTo: iconBg.centerXAnchor),
            iconView.centerYAnchor.constraint(equalTo: iconBg.centerYAnchor),
            iconView.widthAnchor.constraint(equalToConstant: 20),
            iconView.heightAnchor.constraint(equalToConstant: 20),
            
            titleLbl.topAnchor.constraint(equalTo: container.topAnchor, constant: 16),
            titleLbl.leadingAnchor.constraint(equalTo: iconBg.trailingAnchor, constant: 12),
            titleLbl.trailingAnchor.constraint(equalTo: checkView.leadingAnchor, constant: -8),
            
            subtitleLbl.topAnchor.constraint(equalTo: titleLbl.bottomAnchor, constant: 3),
            subtitleLbl.leadingAnchor.constraint(equalTo: titleLbl.leadingAnchor),
            subtitleLbl.trailingAnchor.constraint(equalTo: titleLbl.trailingAnchor),
            
            checkView.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -14),
            checkView.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            checkView.widthAnchor.constraint(equalToConstant: 24),
            checkView.heightAnchor.constraint(equalToConstant: 24),
        ])
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(handleCardTap(_:)))
        container.addGestureRecognizer(tap)
        container.isUserInteractionEnabled = true
        
        return container
    }
    
    // MARK: - Helpers
    private func makeProgressBar(step: Int, total: Int) -> UIStackView {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 4
        stack.distribution = .fillEqually
        for i in 1...total {
            let bar = UIView()
            bar.backgroundColor = i <= step ? UIColor.systemBlue : UIColor.systemGray4
            bar.layer.cornerRadius = 2
            stack.addArrangedSubview(bar)
        }
        return stack
    }
    
    private func makeSectionLabel(_ text: String) -> UILabel {
        let lbl = UILabel()
        lbl.text = text
        lbl.font = UIFont.systemFont(ofSize: 11, weight: .medium)
        lbl.textColor = .secondaryLabel
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }
    
    // MARK: - Actions
    @objc private func handleCardTap(_ gesture: UITapGestureRecognizer) {
        guard let card = gesture.view else { return }
        let index = card.tag
        
        alarmOptions[index].isSelected.toggle()
        let option = alarmOptions[index]
        
        UIView.animate(withDuration: 0.12, animations: {
            card.transform = CGAffineTransform(scaleX: 0.97, y: 0.97)
        }, completion: { _ in
            UIView.animate(withDuration: 0.12) {
                card.transform = .identity
            }
        })
        
        UIView.animate(withDuration: 0.2) {
            card.backgroundColor = option.isSelected
            ? UIColor.systemBlue.withAlphaComponent(0.06)
            : UIColor.systemGroupedBackground
            card.layer.borderWidth = option.isSelected ? 1.5 : 0
        }
        
        for subview in card.subviews {
            if let iconBg = subview as? UIView, !subview.subviews.isEmpty,
               let iconView = subview.subviews.first as? UIImageView {
                iconBg.backgroundColor = option.isSelected
                ? option.iconColor.withAlphaComponent(0.12)
                : UIColor.systemGray5
                iconView.tintColor = option.isSelected ? option.iconColor : .secondaryLabel
            }
            
            if let lbl = subview as? UILabel, lbl.font.pointSize == 14 {
                lbl.textColor = option.isSelected ? .label : .secondaryLabel
            }
            if let checkView = subview as? UIImageView, subview.subviews.isEmpty {
                checkView.image = UIImage(systemName: option.isSelected
                                          ? "checkmark.circle.fill" : "circle")
                checkView.tintColor = option.isSelected ? .systemBlue : .systemGray3
            }
        }
        
        print("✅ Alarm toggled: \(option.title) → \(option.isSelected ? "ON" : "OFF")")
    }
    
    
    @objc private func handleSave() {
        let selected = alarmOptions.filter { $0.isSelected }.map { $0.title }
        UserDefaults.standard.set(selected, forKey: "user_alarms")
        

        let allSetVC = YoureAllSetViewController()
        navigationController?.pushViewController(allSetVC, animated: true)
    }
}

