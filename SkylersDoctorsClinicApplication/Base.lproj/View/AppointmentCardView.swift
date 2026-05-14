import UIKit

class AppointmentCardView: UIView {


    private let containerView: UIView = {
        let v = UIView()
        v.backgroundColor = .white
        v.layer.cornerRadius = 16
        v.layer.shadowColor = UIColor.black.cgColor
        v.layer.shadowOpacity = 0.08
        v.layer.shadowOffset = CGSize(width: 0, height: 4)
        v.layer.shadowRadius = 10
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

        func configure (with appt: BookedAppointment, isPast: Bool) {

            doctorNameLabel.text = appt.doctorName
            specialtyLabel.text = appt.specialty

            let initials = appt.doctorName
                .split(separator: " ")
                .prefix(2)
                .compactMap { $0.first.map { String($0) } }
                .joined()
            avatarLabel.text = initials

            avatarView.backgroundColor = [
                UIColor.systemBlue,
                UIColor.systemGreen,
                UIColor.systemPink,
                UIColor.systemPurple
            ][abs(appt.doctorName.hashValue) % 4]

            func configure(with appt: BookedAppointment, isPast: Bool) {

                doctorNameLabel.text = appt.doctorName
                specialtyLabel.text = appt.specialty

                // Avatar initials
                let initials = appt.doctorName
                    .split(separator: " ")
                    .prefix(2)
                    .compactMap { $0.first.map { String($0) } }
                    .joined()
                avatarLabel.text = initials

                avatarView.backgroundColor = [
                    UIColor.systemBlue,
                    UIColor.systemGreen,
                    UIColor.systemPink,
                    UIColor.systemPurple
                ][abs(appt.doctorName.hashValue) % 4]

                // Status
                let isConfirmed = appt.status == "Confirmed"

                if isPast {
                    statusBadge.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.15)
                    statusLabel.text = "✓ Done"
                    statusLabel.textColor = .systemGreen
                } else {
                    if isConfirmed {
                        statusBadge.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.15)
                        statusLabel.text = "✓ Confirmed"
                        statusLabel.textColor = .systemBlue
                    } else {
                        statusBadge.backgroundColor = UIColor.systemOrange.withAlphaComponent(0.15)
                        statusLabel.text = "⏳ Pending"
                        statusLabel.textColor = .systemOrange
                    }
                }

                // Bottom info
                timeLabel.text = appt.time
                locationLabel.text = appt.location
                dateLabel.text = appt.date
            }
            // Status
            let isConfirmed = appt.status == "Confirmed"

            if isPast {
                statusBadge.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.15)
                statusLabel.text = "✓ Done"
                statusLabel.textColor = .systemGreen
            } else {
                if isConfirmed {
                    statusBadge.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.15)
                    statusLabel.text = "✓ Confirmed"
                    statusLabel.textColor = .systemBlue
                } else {
                    statusBadge.backgroundColor = UIColor.systemOrange.withAlphaComponent(0.15)
                    statusLabel.text = "⏳ Pending"
                    statusLabel.textColor = .systemOrange
                }
            }

            // Bottom info
            timeLabel.text = appt.time
            locationLabel.text = appt.location
            dateLabel.text = appt.date
        }

    private let avatarView: UIView = {
        let v = UIView()
        v.layer.cornerRadius = 24
        v.clipsToBounds = true
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let avatarLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        lbl.textColor = .white
        lbl.textAlignment = .center
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()

    private let doctorNameLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = UIFont.systemFont(ofSize: 15, weight: .semibold)
        lbl.textColor = .label
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()

    private let specialtyLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = UIFont.systemFont(ofSize: 13)
        lbl.textColor = .secondaryLabel
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()

    private let statusBadge: UIView = {
        let v = UIView()
        v.layer.cornerRadius = 10
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let statusLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = UIFont.systemFont(ofSize: 11, weight: .semibold)
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()

    private let divider: UIView = {
        let v = UIView()
        v.backgroundColor = UIColor.systemGray5
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    // Bottom info row
    private let timeIcon: UIImageView = makeInfoIcon("clock")
    private let timeLabel: UILabel = makeInfoLabel()
    private let locationIcon: UIImageView = makeInfoIcon("mappin")
    private let locationLabel: UILabel = makeInfoLabel()
    private let dateIcon: UIImageView = makeInfoIcon("calendar")
    private let dateLabel: UILabel = makeInfoLabel()

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }

    // MARK: - Setup

    private func setupUI() {
        addSubview(containerView)

        containerView.addSubview(avatarView)
        avatarView.addSubview(avatarLabel)
        containerView.addSubview(doctorNameLabel)
        containerView.addSubview(specialtyLabel)
        containerView.addSubview(statusBadge)
        statusBadge.addSubview(statusLabel)
        containerView.addSubview(divider)
        containerView.addSubview(timeIcon)
        containerView.addSubview(timeLabel)
        containerView.addSubview(locationIcon)
        containerView.addSubview(locationLabel)
        containerView.addSubview(dateIcon)
        containerView.addSubview(dateLabel)

        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: topAnchor),
            containerView.leadingAnchor.constraint(equalTo: leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: bottomAnchor),

            avatarView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 16),
            avatarView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            avatarView.widthAnchor.constraint(equalToConstant: 48),
            avatarView.heightAnchor.constraint(equalToConstant: 48),

            avatarLabel.centerXAnchor.constraint(equalTo: avatarView.centerXAnchor),
            avatarLabel.centerYAnchor.constraint(equalTo: avatarView.centerYAnchor),

            doctorNameLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 18),
            doctorNameLabel.leadingAnchor.constraint(equalTo: avatarView.trailingAnchor, constant: 12),
            doctorNameLabel.trailingAnchor.constraint(equalTo: statusBadge.leadingAnchor, constant: -8),

            specialtyLabel.topAnchor.constraint(equalTo: doctorNameLabel.bottomAnchor, constant: 3),
            specialtyLabel.leadingAnchor.constraint(equalTo: doctorNameLabel.leadingAnchor),

            statusBadge.centerYAnchor.constraint(equalTo: avatarView.centerYAnchor),
            statusBadge.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),

            statusLabel.topAnchor.constraint(equalTo: statusBadge.topAnchor, constant: 5),
            statusLabel.bottomAnchor.constraint(equalTo: statusBadge.bottomAnchor, constant: -5),
            statusLabel.leadingAnchor.constraint(equalTo: statusBadge.leadingAnchor, constant: 10),
            statusLabel.trailingAnchor.constraint(equalTo: statusBadge.trailingAnchor, constant: -10),

            divider.topAnchor.constraint(equalTo: avatarView.bottomAnchor, constant: 14),
            divider.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            divider.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            divider.heightAnchor.constraint(equalToConstant: 1),

            // Bottom row: time | location | date
            timeIcon.topAnchor.constraint(equalTo: divider.bottomAnchor, constant: 12),
            timeIcon.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            timeIcon.widthAnchor.constraint(equalToConstant: 14),
            timeIcon.heightAnchor.constraint(equalToConstant: 14),

            timeLabel.centerYAnchor.constraint(equalTo: timeIcon.centerYAnchor),
            timeLabel.leadingAnchor.constraint(equalTo: timeIcon.trailingAnchor, constant: 4),

            locationIcon.centerYAnchor.constraint(equalTo: timeIcon.centerYAnchor),
            locationIcon.leadingAnchor.constraint(equalTo: containerView.centerXAnchor, constant: -30),
            locationIcon.widthAnchor.constraint(equalToConstant: 14),
            locationIcon.heightAnchor.constraint(equalToConstant: 14),

            locationLabel.centerYAnchor.constraint(equalTo: locationIcon.centerYAnchor),
            locationLabel.leadingAnchor.constraint(equalTo: locationIcon.trailingAnchor, constant: 4),

            dateIcon.centerYAnchor.constraint(equalTo: timeIcon.centerYAnchor),
            dateIcon.trailingAnchor.constraint(equalTo: dateLabel.leadingAnchor, constant: -4),
            dateIcon.widthAnchor.constraint(equalToConstant: 14),
            dateIcon.heightAnchor.constraint(equalToConstant: 14),

            dateLabel.centerYAnchor.constraint(equalTo: dateIcon.centerYAnchor),
            dateLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),

            timeIcon.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -16),
        ])
    }

    


    private static func makeInfoIcon(_ name: String) -> UIImageView {
        let iv = UIImageView(image: UIImage(systemName: name))
        iv.tintColor = UIColor(red: 0.25, green: 0.47, blue: 1.0, alpha: 1)
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }

    private static func makeInfoLabel() -> UILabel {
        let lbl = UILabel()
        lbl.font = UIFont.systemFont(ofSize: 12)
        lbl.textColor = .secondaryLabel
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }
}

