import UIKit

class HistoryViewController: UIViewController {
    private var upcomingList: [BookedAppointment] = []
    private var pastList:     [BookedAppointment] = []

    // MARK: - UI
    private let scrollView: UIScrollView = {
        let sv = UIScrollView(); sv.showsVerticalScrollIndicator = false
        sv.translatesAutoresizingMaskIntoConstraints = false; return sv
    }()

    private let contentView: UIView = {
        let v = UIView(); v.translatesAutoresizingMaskIntoConstraints = false; return v
    }()

    private let headerLabel: UILabel = {
        let l = UILabel(); l.text = "History"
        l.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()

    private let segmentControl: UISegmentedControl = {
        let sc = UISegmentedControl(items: ["Upcoming", "Completed"])
        sc.selectedSegmentIndex = 0
        sc.selectedSegmentTintColor = UIColor(red: 0.25, green: 0.47, blue: 1.0, alpha: 1)
        sc.setTitleTextAttributes([.foregroundColor: UIColor.white], for: .selected)
        sc.setTitleTextAttributes([.foregroundColor: UIColor.gray],  for: .normal)
        sc.translatesAutoresizingMaskIntoConstraints = false; return sc
    }()

    private let appointmentsStack: UIStackView = {
        let sv = UIStackView(); sv.axis = .vertical; sv.spacing = 14
        sv.translatesAutoresizingMaskIntoConstraints = false; return sv
    }()

    private let emptyView: UIView = {
        let v = UIView(); v.isHidden = true
        v.translatesAutoresizingMaskIntoConstraints = false; return v
    }()

    private let emptyImageView: UIImageView = {
        let iv = UIImageView(image: UIImage(systemName: "calendar.badge.clock"))
        iv.tintColor = .systemGray3; iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false; return iv
    }()

    private let emptyLabel: UILabel = {
        let l = UILabel(); l.font = UIFont.systemFont(ofSize: 17, weight: .medium)
        l.textColor = .systemGray; l.textAlignment = .center
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()

    private let emptySubLabel: UILabel = {
        let l = UILabel(); l.font = UIFont.systemFont(ofSize: 14)
        l.textColor = .systemGray2; l.textAlignment = .center; l.numberOfLines = 2
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 0.96, green: 0.97, blue: 0.99, alpha: 1)
        navigationController?.navigationBar.isHidden = false
        navigationItem.hidesBackButton = false

        let backBtn = UIBarButtonItem(
            image: UIImage(systemName: "chevron.left"),
            style: .plain,
            target: self,
            action: #selector(goBack)
        )
        backBtn.tintColor = UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)
        navigationItem.leftBarButtonItem = backBtn

        setupUI()   
        loadData()
        reloadList()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.navigationBar.isHidden = false
        loadData()
        reloadList()
    }

    @objc private func goBack() {
        navigationController?.popViewController(animated: true)
    }

    // MARK: - Setup
    private func setupUI() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        [headerLabel, segmentControl, appointmentsStack, emptyView].forEach { contentView.addSubview($0) }
        [emptyImageView, emptyLabel, emptySubLabel].forEach { emptyView.addSubview($0) }
        segmentControl.addTarget(self, action: #selector(segmentChanged), for: .valueChanged)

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
            headerLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 24),
            headerLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            segmentControl.topAnchor.constraint(equalTo: headerLabel.bottomAnchor, constant: 16),
            segmentControl.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            segmentControl.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            segmentControl.heightAnchor.constraint(equalToConstant: 40),
            appointmentsStack.topAnchor.constraint(equalTo: segmentControl.bottomAnchor, constant: 20),
            appointmentsStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            appointmentsStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            appointmentsStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -32),
            emptyView.topAnchor.constraint(equalTo: segmentControl.bottomAnchor, constant: 60),
            emptyView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            emptyView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -32),
            emptyImageView.topAnchor.constraint(equalTo: emptyView.topAnchor),
            emptyImageView.centerXAnchor.constraint(equalTo: emptyView.centerXAnchor),
            emptyImageView.widthAnchor.constraint(equalToConstant: 80),
            emptyImageView.heightAnchor.constraint(equalToConstant: 80),
            emptyLabel.topAnchor.constraint(equalTo: emptyImageView.bottomAnchor, constant: 16),
            emptyLabel.centerXAnchor.constraint(equalTo: emptyView.centerXAnchor),
            emptySubLabel.topAnchor.constraint(equalTo: emptyLabel.bottomAnchor, constant: 8),
            emptySubLabel.centerXAnchor.constraint(equalTo: emptyView.centerXAnchor),
            emptySubLabel.bottomAnchor.constraint(equalTo: emptyView.bottomAnchor),
        ])
    }

    // MARK: - Data
    private func loadData() {
        let all   = AppointmentManager.shared.load()
        let today = Calendar.current.startOfDay(for: Date())
        upcomingList = all.filter { $0.isUpcoming }
        pastList     = all.filter { appt in
            guard let d = appt.dateAsDate else { return false }
            return d < today || appt.status == "Cancelled"
        }
    }

    private func reloadList() {
        appointmentsStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        let list   = segmentControl.selectedSegmentIndex == 0 ? upcomingList : pastList
        let isPast = segmentControl.selectedSegmentIndex == 1

        if list.isEmpty {
            emptyView.isHidden = false; appointmentsStack.isHidden = true
            emptyLabel.text    = isPast ? "No completed appointments" : "No upcoming appointments"
            emptySubLabel.text = isPast ? "Your past appointments\nwill appear here."
                                        : "Book an appointment from\nthe Schedule tab."
        } else {
            emptyView.isHidden = true; appointmentsStack.isHidden = false
            for appt in list {
                let card = HistoryAppointmentCard()
                card.configure(with: appt, isPast: isPast)
                appointmentsStack.addArrangedSubview(card)
            }
        }
    }

    @objc private func segmentChanged() { reloadList() }
}

// MARK: - HistoryAppointmentCard
class HistoryAppointmentCard: UIView {

    private let cardView: UIView = {
        let v = UIView(); v.backgroundColor = .white; v.layer.cornerRadius = 16
        v.layer.shadowColor = UIColor.black.cgColor; v.layer.shadowOpacity = 0.07
        v.layer.shadowOffset = CGSize(width: 0, height: 3); v.layer.shadowRadius = 8
        v.translatesAutoresizingMaskIntoConstraints = false; return v
    }()

    private let avatarView: UIView = {
        let v = UIView(); v.layer.cornerRadius = 24
        v.translatesAutoresizingMaskIntoConstraints = false; return v
    }()

    private let avatarLabel: UILabel = {
        let l = UILabel(); l.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        l.textColor = .white; l.textAlignment = .center
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()

    private let nameLabel: UILabel = {
        let l = UILabel(); l.font = UIFont.systemFont(ofSize: 15, weight: .semibold)
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()

    private let specialtyLabel: UILabel = {
        let l = UILabel(); l.font = UIFont.systemFont(ofSize: 13); l.textColor = .secondaryLabel
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()

    private let statusBadge: UIView = {
        let v = UIView(); v.layer.cornerRadius = 10
        v.translatesAutoresizingMaskIntoConstraints = false; return v
    }()

    private let statusLabel: UILabel = {
        let l = UILabel(); l.font = UIFont.systemFont(ofSize: 11, weight: .semibold)
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()

    private let dateLabel:     UILabel = HistoryAppointmentCard.infoLabel()
    private let timeLabel:     UILabel = HistoryAppointmentCard.infoLabel()
    private let locationLabel: UILabel = HistoryAppointmentCard.infoLabel()

    override init(frame: CGRect) { super.init(frame: frame); setup() }
    required init?(coder: NSCoder) { super.init(coder: coder); setup() }

    private func setup() {
        addSubview(cardView)
        avatarView.addSubview(avatarLabel)
        statusBadge.addSubview(statusLabel)
        [avatarView, nameLabel, specialtyLabel, statusBadge,
         dateLabel, timeLabel, locationLabel].forEach { cardView.addSubview($0) }

        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(equalTo: topAnchor),
            cardView.leadingAnchor.constraint(equalTo: leadingAnchor),
            cardView.trailingAnchor.constraint(equalTo: trailingAnchor),
            cardView.bottomAnchor.constraint(equalTo: bottomAnchor),
            avatarView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 16),
            avatarView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            avatarView.widthAnchor.constraint(equalToConstant: 48),
            avatarView.heightAnchor.constraint(equalToConstant: 48),
            avatarLabel.centerXAnchor.constraint(equalTo: avatarView.centerXAnchor),
            avatarLabel.centerYAnchor.constraint(equalTo: avatarView.centerYAnchor),
            nameLabel.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 18),
            nameLabel.leadingAnchor.constraint(equalTo: avatarView.trailingAnchor, constant: 12),
            nameLabel.trailingAnchor.constraint(equalTo: statusBadge.leadingAnchor, constant: -8),
            specialtyLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 3),
            specialtyLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            statusBadge.centerYAnchor.constraint(equalTo: avatarView.centerYAnchor),
            statusBadge.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            statusLabel.topAnchor.constraint(equalTo: statusBadge.topAnchor, constant: 5),
            statusLabel.bottomAnchor.constraint(equalTo: statusBadge.bottomAnchor, constant: -5),
            statusLabel.leadingAnchor.constraint(equalTo: statusBadge.leadingAnchor, constant: 10),
            statusLabel.trailingAnchor.constraint(equalTo: statusBadge.trailingAnchor, constant: -10),
            dateLabel.topAnchor.constraint(equalTo: avatarView.bottomAnchor, constant: 10),
            dateLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            timeLabel.centerYAnchor.constraint(equalTo: dateLabel.centerYAnchor),
            timeLabel.leadingAnchor.constraint(equalTo: dateLabel.trailingAnchor, constant: 8),
            locationLabel.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 4),
            locationLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            locationLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            locationLabel.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -14),
        ])
    }

    private static func infoLabel() -> UILabel {
        let l = UILabel(); l.font = UIFont.systemFont(ofSize: 13); l.textColor = .secondaryLabel
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }

    func configure(with appt: BookedAppointment, isPast: Bool) {
        nameLabel.text      = appt.doctorName
        specialtyLabel.text = appt.specialty
        avatarLabel.text    = appt.doctorInitials

        let colors: [UIColor] = [.systemBlue, .systemGreen, .systemPink, .systemPurple]
        avatarView.backgroundColor = colors[abs(appt.doctorName.hashValue) % colors.count].withAlphaComponent(0.8)

        switch (isPast, appt.status) {
        case (true, _):
            statusBadge.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.15)
            statusLabel.text = "✓ Done"; statusLabel.textColor = .systemGreen
        case (false, "Confirmed"):
            statusBadge.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.12)
            statusLabel.text = "✓ Confirmed"; statusLabel.textColor = .systemBlue
        case (false, "Cancelled"):
            statusBadge.backgroundColor = UIColor.systemRed.withAlphaComponent(0.12)
            statusLabel.text = "✗ Cancelled"; statusLabel.textColor = .systemRed
        default:
            statusBadge.backgroundColor = UIColor.systemOrange.withAlphaComponent(0.15)
            statusLabel.text = "⏳ Pending"; statusLabel.textColor = .systemOrange
        }

        dateLabel.text     = " \(appt.date)"
        timeLabel.text     = " \(appt.time)"
        locationLabel.text = " \(appt.location)"
    }
}
