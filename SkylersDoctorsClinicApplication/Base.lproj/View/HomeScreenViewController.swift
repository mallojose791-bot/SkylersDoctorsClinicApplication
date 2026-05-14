import UIKit

// MARK: - DoctorsData

struct DoctorsData {
    static let all: [Doctor] = [
        Doctor(initials: "JD", fullName: "Dr. J. Dela Cueva",   specialty: "General", rating: 5.0, color: .systemTeal),
        Doctor(initials: "JC", fullName: "Dr. J. Carl Montes",  specialty: "General", rating: 4.8, color: .systemGreen),
        Doctor(initials: "MR", fullName: "Dr. Maria Rodriguez", specialty: "General", rating: 4.7, color: .systemBlue),
        Doctor(initials: "LS", fullName: "Dr. L. Santos",       specialty: "General", rating: 4.5, color: .systemPurple),
        Doctor(initials: "BG", fullName: "Dr. B. Garcia",       specialty: "General", rating: 4.4, color: .systemRed),
        Doctor(initials: "CT", fullName: "Dr. C. Tan",          specialty: "General", rating: 4.3, color: .systemIndigo),
        Doctor(initials: "PL", fullName: "Dr. P. Lim",          specialty: "General", rating: 4.2, color: .systemTeal),
        Doctor(initials: "RM", fullName: "Dr. R. Morales",      specialty: "General", rating: 4.1, color: .systemGreen),
        Doctor(initials: "SC", fullName: "Dr. S. Cruz",         specialty: "General", rating: 4.0, color: .systemBlue),
        Doctor(initials: "DF", fullName: "Dr. D. Flores",       specialty: "General", rating: 3.9, color: .systemOrange),
        Doctor(initials: "NV", fullName: "Dr. N. Villanueva",   specialty: "General", rating: 3.8, color: .systemPurple),

        Doctor(initials: "AR", fullName: "Dr. Andrea Reyes",    specialty: "Cardiology", rating: 4.9, color: .systemOrange),
        Doctor(initials: "JH", fullName: "Dr. J. Hernandez",    specialty: "Cardiology", rating: 5.0, color: .systemPink),
        Doctor(initials: "AC", fullName: "Dr. A. Castro",       specialty: "Cardiology", rating: 4.9, color: .systemRed),
        Doctor(initials: "MB", fullName: "Dr. M. Bautista",     specialty: "Cardiology", rating: 4.7, color: .systemPink),
        Doctor(initials: "ER", fullName: "Dr. E. Ramos",        specialty: "Cardiology", rating: 4.6, color: .systemRed),
        Doctor(initials: "FD", fullName: "Dr. F. Dela Cruz",    specialty: "Cardiology", rating: 4.4, color: .systemPink),
        Doctor(initials: "GS", fullName: "Dr. G. Santos",       specialty: "Cardiology", rating: 4.2, color: .systemRed),
        Doctor(initials: "HM", fullName: "Dr. H. Mendoza",      specialty: "Cardiology", rating: 4.1, color: .systemPink),
        Doctor(initials: "IT", fullName: "Dr. I. Torres",       specialty: "Cardiology", rating: 4.0, color: .systemRed),

        Doctor(initials: "AP", fullName: "Dr. A. Pascual",      specialty: "Radiology", rating: 4.9, color: .systemTeal),
        Doctor(initials: "BM", fullName: "Dr. B. Mendez",       specialty: "Radiology", rating: 4.7, color: .systemGreen),
        Doctor(initials: "CR", fullName: "Dr. C. Reyes",        specialty: "Radiology", rating: 4.6, color: .systemTeal),
        Doctor(initials: "DV", fullName: "Dr. D. Vergara",      specialty: "Radiology", rating: 4.4, color: .systemGreen),
        Doctor(initials: "EL", fullName: "Dr. E. Lopez",        specialty: "Radiology", rating: 4.3, color: .systemTeal),
        Doctor(initials: "FM", fullName: "Dr. F. Macaraeg",     specialty: "Radiology", rating: 4.2, color: .systemGreen),
        Doctor(initials: "GC", fullName: "Dr. G. Castillo",     specialty: "Radiology", rating: 4.0, color: .systemTeal),

        Doctor(initials: "HC", fullName: "Dr. H. Corpuz",       specialty: "Operating Room", rating: 5.0, color: .systemIndigo),
        Doctor(initials: "IR", fullName: "Dr. I. Reyes",        specialty: "Operating Room", rating: 4.8, color: .systemPurple),
        Doctor(initials: "JB", fullName: "Dr. J. Buenaventura", specialty: "Operating Room", rating: 4.7, color: .systemIndigo),
        Doctor(initials: "KS", fullName: "Dr. K. Soriano",      specialty: "Operating Room", rating: 4.6, color: .systemPurple),
        Doctor(initials: "LT", fullName: "Dr. L. Tolentino",    specialty: "Operating Room", rating: 4.4, color: .systemIndigo),
        Doctor(initials: "MO", fullName: "Dr. M. Ocampo",       specialty: "Operating Room", rating: 4.3, color: .systemPurple),
        Doctor(initials: "NF", fullName: "Dr. N. Flores",       specialty: "Operating Room", rating: 4.1, color: .systemIndigo),
    ]
    static func doctors(for specialty: String) -> [Doctor] {
        all.filter { $0.specialty == specialty }
    }
}

// MARK: - HomeScreenViewController

class HomeScreenViewController: UIViewController {

    // MARK: - IBOutlets (storyboard)
    @IBOutlet weak var appointmentcardview:       UIView!
    @IBOutlet weak var ConfirmedBadgeLabel:       UILabel!
    @IBOutlet weak var appointmentdoctorLabel:    UILabel!
    @IBOutlet weak var appointmentspecialtyLabel: UILabel!
    @IBOutlet weak var appointmenttimeLabel:      UILabel!
    @IBOutlet weak var appointmentlocationLabel:  UILabel!
    @IBOutlet weak var appointmentdateLabel:      UILabel!

    @IBOutlet weak var generalcountLabel:         UILabel!
    @IBOutlet weak var cardiologycountLabel:      UILabel!
    @IBOutlet weak var RadiologycountLabel:       UILabel!
    @IBOutlet weak var OperatingRoomcountLabel:   UILabel!

    @IBOutlet weak var doctor1initialsLabel:      UILabel!
    @IBOutlet weak var doctor1nameLabel:          UILabel!
    @IBOutlet weak var doctor1ratingLabel:        UILabel!
    @IBOutlet weak var doctor2initialsLabel:      UILabel!
    @IBOutlet weak var doctor2nameLabel:          UILabel!
    @IBOutlet weak var doctor2ratingLabel:        UILabel!

    @IBOutlet weak var searchBar:                 UISearchBar?
    @IBOutlet weak var categoryCard1:             UIView?
    @IBOutlet weak var categoryCard2:             UIView?
    @IBOutlet weak var categoryCard3:             UIView?
    @IBOutlet weak var categoryCard4:             UIView?

    // MARK: - Private constants
    private let viewModel   = HomeViewModel()
    private let accentColor = UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)

    private let categoryNames:  [String]  = ["General", "Cardiology", "Radiology", "Operating Room"]
    private let categoryIcons:  [String]  = ["cross.fill", "heart.fill", "figure.child", "bandage.fill"]
    private let categoryColors: [UIColor] = [
        UIColor(red: 0.22, green: 0.49, blue: 1.0,  alpha: 1),
        UIColor(red: 1.0,  green: 0.23, blue: 0.36, alpha: 1),
        UIColor(red: 0.22, green: 0.72, blue: 0.50, alpha: 1),
        UIColor(red: 1.0,  green: 0.65, blue: 0.20, alpha: 1),
    ]

    private let topDoctorsBySpecialty: [(initials: String, name: String, specialty: String, rating: Double, color: UIColor)] = [
        ("AR", "Dr. A. Reyes",      "Cardiology",  4.9, UIColor(red: 0.22, green: 0.49, blue: 1.0,  alpha: 1)),
        ("JM", "Dr. J. Mora",       "Cardiology",  4.6, UIColor(red: 0.20, green: 0.70, blue: 0.55, alpha: 1)),
        ("LC", "Dr. L. Cruz",       "Dermatology", 4.8, UIColor(red: 1.0,  green: 0.60, blue: 0.15, alpha: 1)),
        ("JH", "Dr. J. Hernandez",  "Cardiology",  5.0, UIColor(red: 1.0,  green: 0.23, blue: 0.36, alpha: 1)),
        ("JD", "Dr. J. Dela Cueva", "General",     5.0, UIColor(red: 0.20, green: 0.70, blue: 0.55, alpha: 1)),
        ("QR", "Dr. Q. Reyes",      "Dermatology", 4.8, UIColor(red: 1.0,  green: 0.65, blue: 0.20, alpha: 1)),
    ]

    // MARK: - Code-created search bar
    private let codeSearchBar: UISearchBar = {
        let sb = UISearchBar()
        sb.placeholder     = "Search doctors, specialties..."
        sb.searchBarStyle  = .minimal
        sb.backgroundImage = UIImage()
        sb.backgroundColor = .clear
        sb.translatesAutoresizingMaskIntoConstraints = false
        return sb
    }()

    private var doctorScrollView: UIScrollView?
    private var layoutDone = false

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.hidesBackButton = true

        searchBar?.isHidden = true

        setupCodeSearchBar()
        bindViewModel()
        viewModel.viewDidLoad()

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleDateSelected(_:)),
            name: Notification.Name("ScheduleDateSelected"),
            object: nil
        )
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        styleAppointmentCard()
        addAppointmentCardTap()
        wireUpcomingSeeAll()

        guard !layoutDone else { return }
        layoutDone = true
        fixCategoryCards()
        fixTopDoctorCards()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        setActiveTab(0)
        viewModel.viewDidLoad()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
    }

    deinit { NotificationCenter.default.removeObserver(self) }

    @objc private func handleDateSelected(_ notification: Notification) {
        guard let date = notification.userInfo?["date"] as? Date else { return }
        showAppointment(for: date)
    }

    override var preferredStatusBarStyle: UIStatusBarStyle { .darkContent }

    // MARK: - FIX 1: Wire Upcoming "See All" button in code

    private func wireUpcomingSeeAll() {
        for sub in view.subviews {
            if let btn = sub as? UIButton,
               btn.title(for: .normal)?.lowercased().contains("see all") == true,
               btn.tag == 0 {
                btn.tag = 999
                btn.addTarget(self, action: #selector(upcomingSeeAllTapped), for: .touchUpInside)
            }
        }
    }

    @objc private func upcomingSeeAllTapped() {
        navigationController?.pushViewController(AllUpcomingViewController(), animated: true)
    }

    // MARK: - Search Bar Setup
    private func setupCodeSearchBar() {
        codeSearchBar.delegate = self

        if let tf = codeSearchBar.searchTextField as? UISearchTextField {
            tf.backgroundColor     = UIColor(red: 0.94, green: 0.95, blue: 0.97, alpha: 1)
            tf.layer.cornerRadius  = 12
            tf.clipsToBounds       = true
            tf.font                = .systemFont(ofSize: 15)
            tf.textColor           = .label
            tf.leftView?.tintColor = UIColor(red: 0.55, green: 0.57, blue: 0.62, alpha: 1)
            tf.attributedPlaceholder = NSAttributedString(
                string: "Search doctors, specialties...",
                attributes: [
                    .foregroundColor: UIColor(red: 0.65, green: 0.67, blue: 0.72, alpha: 1),
                    .font: UIFont.systemFont(ofSize: 15)
                ]
            )
        }

        view.addSubview(codeSearchBar)

        if let nameLbl = view.viewWithTag(102) {
            NSLayoutConstraint.activate([
                codeSearchBar.topAnchor.constraint(equalTo: nameLbl.bottomAnchor, constant: 12),
                codeSearchBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 8),
                codeSearchBar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -8),
                codeSearchBar.heightAnchor.constraint(equalToConstant: 44),
            ])
        } else {
            NSLayoutConstraint.activate([
                codeSearchBar.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 80),
                codeSearchBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 8),
                codeSearchBar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -8),
                codeSearchBar.heightAnchor.constraint(equalToConstant: 44),
            ])
        }
    }

    // MARK: - Appointment Card Tap
    private func addAppointmentCardTap() {
        guard let card = appointmentcardview else { return }
        if card.gestureRecognizers?.isEmpty ?? true {
            let tap = UITapGestureRecognizer(target: self, action: #selector(appointmentCardTapped))
            card.addGestureRecognizer(tap)
            card.isUserInteractionEnabled = true
        }
    }

    @objc private func appointmentCardTapped() {
        let appointments = AppointmentManager.shared.upcoming()
        guard let appt = appointments.first else { return }
        let vc = AppointmentDetailViewController()
        vc.appointment = appt
        navigationController?.pushViewController(vc, animated: true)
    }

    // MARK: - ViewModel Binding
    private func bindViewModel() {
        viewModel.onGreetingUpdated = { [weak self] greeting, name in
            self?.view.viewWithTag(101).flatMap { $0 as? UILabel }?.text = greeting
            self?.view.viewWithTag(102).flatMap { $0 as? UILabel }?.text = name
        }

        viewModel.onUpcomingLoaded = { [weak self] appointment in
            guard let appt = appointment else {
                self?.ConfirmedBadgeLabel?.text            = "No upcoming"
                self?.appointmentdoctorLabel?.text         = "No appointments"
                self?.appointmentspecialtyLabel?.text      = ""
                self?.appointmenttimeLabel?.text           = ""
                self?.appointmentlocationLabel?.text       = ""
                self?.appointmentdateLabel?.text           = ""
                self?.appointmentcardview?.backgroundColor = UIColor(red: 0.55, green: 0.55, blue: 0.60, alpha: 1)
                return
            }
            let badge: String
            switch appt.status {
            case "Confirmed": badge = "Confirmed ✓"
            case "Cancelled": badge = "Cancelled ✗"
            default:          badge = "Pending"
            }
            self?.ConfirmedBadgeLabel?.text        = badge
            self?.appointmentdoctorLabel?.text     = appt.doctorName
            self?.appointmentspecialtyLabel?.text  = appt.specialty
            self?.appointmenttimeLabel?.text       = appt.time
            self?.appointmentlocationLabel?.text   = appt.location
            self?.appointmentdateLabel?.text       = DateHelper.formattedDate(appt.date, format: "MMM d")
            self?.appointmentcardview?.backgroundColor = UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)
        }

        viewModel.onCategoriesLoaded = { [weak self] _ in
            self?.generalcountLabel?.isHidden       = true
            self?.cardiologycountLabel?.isHidden    = true
            self?.RadiologycountLabel?.isHidden     = true
            self?.OperatingRoomcountLabel?.isHidden = true
        }

        viewModel.onTopDoctorsLoaded = { [weak self] _ in
            self?.doctor1initialsLabel?.isHidden = true
            self?.doctor1nameLabel?.isHidden     = true
            self?.doctor1ratingLabel?.isHidden   = true
            self?.doctor2initialsLabel?.isHidden = true
            self?.doctor2nameLabel?.isHidden     = true
            self?.doctor2ratingLabel?.isHidden   = true
        }
    }

    // MARK: - Style Appointment Card
    private func styleAppointmentCard() {
        guard let card = appointmentcardview else { return }
        card.backgroundColor    = accentColor
        card.layer.cornerRadius = 20
        card.clipsToBounds      = true
        appointmentspecialtyLabel?.adjustsFontSizeToFitWidth = true
        appointmentspecialtyLabel?.minimumScaleFactor        = 0.7
        appointmentspecialtyLabel?.numberOfLines             = 1
        ConfirmedBadgeLabel?.backgroundColor    = UIColor.white.withAlphaComponent(0.25)
        ConfirmedBadgeLabel?.layer.cornerRadius = 10
        ConfirmedBadgeLabel?.clipsToBounds      = true
        ConfirmedBadgeLabel?.textColor          = .white
        ConfirmedBadgeLabel?.font               = .systemFont(ofSize: 11, weight: .semibold)
    }

    // MARK: - Category Cards
    private func fixCategoryCards() {
        let cards: [UIView?] = [
            categoryCard1 ?? view.viewWithTag(201),
            categoryCard2 ?? view.viewWithTag(202),
            categoryCard3 ?? view.viewWithTag(203),
            categoryCard4 ?? view.viewWithTag(204),
        ]
        for (i, cardOpt) in cards.enumerated() {
            guard let card = cardOpt else { continue }
            card.backgroundColor     = .white
            card.layer.cornerRadius  = 16
            card.layer.shadowColor   = UIColor.black.cgColor
            card.layer.shadowOpacity = 0.07
            card.layer.shadowOffset  = CGSize(width: 0, height: 2)
            card.layer.shadowRadius  = 8
            card.clipsToBounds       = false

            let iconBgTag = 900 + i
            guard card.viewWithTag(iconBgTag) == nil else {
                card.tag = 300 + i
                card.isUserInteractionEnabled = true
                if card.gestureRecognizers?.isEmpty ?? true {
                    let tap = UITapGestureRecognizer(target: self, action: #selector(categoryCardTapped(_:)))
                    card.addGestureRecognizer(tap)
                }
                continue
            }

            for sub in card.subviews { sub.isHidden = true }

            let iconBg = UIView()
            iconBg.backgroundColor    = categoryColors[i].withAlphaComponent(0.15)
            iconBg.layer.cornerRadius = 20
            iconBg.clipsToBounds      = true
            iconBg.tag                = iconBgTag
            iconBg.translatesAutoresizingMaskIntoConstraints = false
            card.addSubview(iconBg)

            let iv = UIImageView(image: UIImage(systemName: categoryIcons[i]))
            iv.tintColor   = categoryColors[i]
            iv.contentMode = .scaleAspectFit
            iv.translatesAutoresizingMaskIntoConstraints = false
            iconBg.addSubview(iv)

            let nameLbl = UILabel()
            nameLbl.text                      = categoryNames[i]
            nameLbl.font                      = .systemFont(ofSize: 13, weight: .semibold)
            nameLbl.textColor                 = .label
            nameLbl.adjustsFontSizeToFitWidth = true
            nameLbl.minimumScaleFactor        = 0.7
            nameLbl.numberOfLines             = 1
            nameLbl.translatesAutoresizingMaskIntoConstraints = false
            card.addSubview(nameLbl)

            let count = DoctorsData.doctors(for: categoryNames[i]).count
            let countLbl = UILabel()
            countLbl.text      = "\(count) doctors"
            countLbl.font      = .systemFont(ofSize: 11)
            countLbl.textColor = .secondaryLabel
            countLbl.translatesAutoresizingMaskIntoConstraints = false
            card.addSubview(countLbl)

            NSLayoutConstraint.activate([
                iconBg.topAnchor.constraint(equalTo: card.topAnchor, constant: 14),
                iconBg.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 12),
                iconBg.widthAnchor.constraint(equalToConstant: 40),
                iconBg.heightAnchor.constraint(equalToConstant: 40),
                iv.centerXAnchor.constraint(equalTo: iconBg.centerXAnchor),
                iv.centerYAnchor.constraint(equalTo: iconBg.centerYAnchor),
                iv.widthAnchor.constraint(equalToConstant: 22),
                iv.heightAnchor.constraint(equalToConstant: 22),
                nameLbl.topAnchor.constraint(equalTo: iconBg.bottomAnchor, constant: 8),
                nameLbl.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 12),
                nameLbl.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -8),
                countLbl.topAnchor.constraint(equalTo: nameLbl.bottomAnchor, constant: 2),
                countLbl.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 12),
                countLbl.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -8),
                countLbl.bottomAnchor.constraint(lessThanOrEqualTo: card.bottomAnchor, constant: -10),
            ])

            card.tag = 300 + i
            card.isUserInteractionEnabled = true
            if card.gestureRecognizers?.isEmpty ?? true {
                let tap = UITapGestureRecognizer(target: self, action: #selector(categoryCardTapped(_:)))
                card.addGestureRecognizer(tap)
            }
        }
    }

    // MARK: - Top Doctor Cards
    private func fixTopDoctorCards() {
        guard view.viewWithTag(600) == nil else { return }
        [401, 402].forEach { view.viewWithTag($0)?.isHidden = true }

        let cardWidth:  CGFloat = 130
        let cardHeight: CGFloat = 158
        let spacing:    CGFloat = 14
        let leftPad:    CGFloat = 16

        // --- "Top Doctors" header label ---
        let headerLabel = UILabel()
        headerLabel.tag       = 600
        headerLabel.text      = "Top Doctors"
        headerLabel.font      = .boldSystemFont(ofSize: 18)
        headerLabel.textColor = .label
        headerLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(headerLabel)

        let seeAllBtn = UIButton(type: .system)
        seeAllBtn.setTitle("See all", for: .normal)
        seeAllBtn.titleLabel?.font = .systemFont(ofSize: 14, weight: .semibold)
        seeAllBtn.tintColor = accentColor
        seeAllBtn.translatesAutoresizingMaskIntoConstraints = false
        seeAllBtn.addTarget(self, action: #selector(topDoctorsSeeAllTapped), for: .touchUpInside)
        view.addSubview(seeAllBtn)

        // --- Horizontal scroll view ---
        let scroll = UIScrollView()
        scroll.showsHorizontalScrollIndicator = false
        scroll.clipsToBounds                  = true
        scroll.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scroll)
        doctorScrollView = scroll

        let stack = UIStackView()
        stack.axis      = .horizontal
        stack.spacing   = spacing
        stack.alignment = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false
        scroll.addSubview(stack)

   
        var categoryBottomY: CGFloat = view.bounds.height * 0.55
        if let c = categoryCard4 ?? view.viewWithTag(204), c.frame.maxY > 0 {
            categoryBottomY = c.frame.maxY
        } else if let c = categoryCard3 ?? view.viewWithTag(203), c.frame.maxY > 0 {
            categoryBottomY = c.frame.maxY
        } else if let c = categoryCard2 ?? view.viewWithTag(202), c.frame.maxY > 0 {
            categoryBottomY = c.frame.maxY
        } else if let c = categoryCard1 ?? view.viewWithTag(201), c.frame.maxY > 0 {
            categoryBottomY = c.frame.maxY
        }

        let topConstraint = headerLabel.topAnchor.constraint(
            equalTo: view.topAnchor,
            constant: categoryBottomY + 20
        )

        NSLayoutConstraint.activate([
            topConstraint,
            headerLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: leftPad),

            seeAllBtn.centerYAnchor.constraint(equalTo: headerLabel.centerYAnchor),
            seeAllBtn.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -leftPad),

            scroll.topAnchor.constraint(equalTo: headerLabel.bottomAnchor, constant: 10),
            scroll.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: leftPad),
            scroll.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -leftPad),
            scroll.heightAnchor.constraint(equalToConstant: cardHeight),

            stack.topAnchor.constraint(equalTo: scroll.contentLayoutGuide.topAnchor),
            stack.leadingAnchor.constraint(equalTo: scroll.contentLayoutGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: scroll.contentLayoutGuide.trailingAnchor),
            stack.bottomAnchor.constraint(equalTo: scroll.contentLayoutGuide.bottomAnchor),
            stack.heightAnchor.constraint(equalTo: scroll.frameLayoutGuide.heightAnchor),
        ])

        for (i, doc) in topDoctorsBySpecialty.enumerated() {
            let card = makeDoctorCard(
                initials:  doc.initials,
                name:      doc.name,
                specialty: doc.specialty,
                rating:    doc.rating,
                color:     doc.color,
                cardTag:   500 + i
            )
            card.widthAnchor.constraint(equalToConstant: cardWidth).isActive = true
            card.isUserInteractionEnabled = true
            let tap = UITapGestureRecognizer(target: self, action: #selector(doctorCardTapped(_:)))
            card.addGestureRecognizer(tap)
            stack.addArrangedSubview(card)
        }
    }

    private func makeDoctorCard(initials: String, name: String,
                                specialty: String, rating: Double,
                                color: UIColor, cardTag: Int) -> UIView {
        let card = UIView()
        card.backgroundColor     = .systemBackground
        card.layer.cornerRadius  = 16
        card.layer.shadowColor   = UIColor.black.cgColor
        card.layer.shadowOpacity = 0.08
        card.layer.shadowOffset  = CGSize(width: 0, height: 3)
        card.layer.shadowRadius  = 8
        card.tag                 = cardTag
        card.translatesAutoresizingMaskIntoConstraints = false
        card.clipsToBounds = false

        let avatarBg = UIView()
        avatarBg.backgroundColor    = color.withAlphaComponent(0.15)
        avatarBg.layer.cornerRadius = 24
        avatarBg.clipsToBounds      = true
        avatarBg.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(avatarBg)

        let initialsLbl = UILabel()
        initialsLbl.text          = initials
        initialsLbl.font          = .boldSystemFont(ofSize: 16)
        initialsLbl.textColor     = color
        initialsLbl.textAlignment = .center
        initialsLbl.translatesAutoresizingMaskIntoConstraints = false
        avatarBg.addSubview(initialsLbl)

        let nameLbl = UILabel()
        nameLbl.text                      = name
        nameLbl.font                      = .systemFont(ofSize: 12, weight: .semibold)
        nameLbl.textColor                 = .label
        nameLbl.numberOfLines             = 2
        nameLbl.textAlignment             = .center
        nameLbl.adjustsFontSizeToFitWidth = true
        nameLbl.minimumScaleFactor        = 0.8
        nameLbl.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(nameLbl)

        let specLbl = UILabel()
        specLbl.text                      = specialty
        specLbl.font                      = .systemFont(ofSize: 10)
        specLbl.textColor                 = .secondaryLabel
        specLbl.textAlignment             = .center
        specLbl.adjustsFontSizeToFitWidth = true
        specLbl.minimumScaleFactor        = 0.7
        specLbl.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(specLbl)

        let starIv = UIImageView(image: UIImage(systemName: "star.fill"))
        starIv.tintColor   = UIColor(red: 1.0, green: 0.75, blue: 0.0, alpha: 1)
        starIv.contentMode = .scaleAspectFit
        starIv.translatesAutoresizingMaskIntoConstraints = false

        let ratingLbl = UILabel()
        ratingLbl.text      = String(format: "%.1f", rating)
        ratingLbl.font      = .systemFont(ofSize: 11, weight: .semibold)
        ratingLbl.textColor = UIColor(red: 0.3, green: 0.3, blue: 0.3, alpha: 1)
        ratingLbl.translatesAutoresizingMaskIntoConstraints = false

        let ratingStack = UIStackView(arrangedSubviews: [starIv, ratingLbl])
        ratingStack.axis      = .horizontal
        ratingStack.spacing   = 3
        ratingStack.alignment = .center
        ratingStack.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(ratingStack)

        NSLayoutConstraint.activate([
            avatarBg.topAnchor.constraint(equalTo: card.topAnchor, constant: 14),
            avatarBg.centerXAnchor.constraint(equalTo: card.centerXAnchor),
            avatarBg.widthAnchor.constraint(equalToConstant: 48),
            avatarBg.heightAnchor.constraint(equalToConstant: 48),

            initialsLbl.centerXAnchor.constraint(equalTo: avatarBg.centerXAnchor),
            initialsLbl.centerYAnchor.constraint(equalTo: avatarBg.centerYAnchor),

            nameLbl.topAnchor.constraint(equalTo: avatarBg.bottomAnchor, constant: 8),
            nameLbl.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 6),
            nameLbl.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -6),

            specLbl.topAnchor.constraint(equalTo: nameLbl.bottomAnchor, constant: 2),
            specLbl.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 6),
            specLbl.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -6),

            ratingStack.topAnchor.constraint(equalTo: specLbl.bottomAnchor, constant: 6),
            ratingStack.centerXAnchor.constraint(equalTo: card.centerXAnchor),
            ratingStack.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -12),

            starIv.widthAnchor.constraint(equalToConstant: 12),
            starIv.heightAnchor.constraint(equalToConstant: 12),
        ])
        return card
    }

    // MARK: - Doctor Card Tapped
    @objc private func doctorCardTapped(_ sender: UITapGestureRecognizer) {
        guard let tag = sender.view?.tag else { return }
        let index = tag - 500
        guard index >= 0, index < topDoctorsBySpecialty.count else { return }
        let doc = topDoctorsBySpecialty[index]
        let doctor = Doctor(initials: doc.initials, fullName: doc.name,
                            specialty: doc.specialty, rating: doc.rating, color: doc.color)
        let vc = DoctorProfileViewController()
        vc.doctor = doctor
        navigationController?.pushViewController(vc, animated: true)
    }

    // MARK: - Category Card Tapped
    @objc private func categoryCardTapped(_ sender: UITapGestureRecognizer) {
        guard let tag = sender.view?.tag else { return }
        let index = tag - 300
        guard index >= 0, index < categoryNames.count else { return }
        showDoctors(for: categoryNames[index])
    }

    // MARK: - Tab Helper
    private func setActiveTab(_ index: Int) {
        let tags  = [701, 702, 703, 704]
        let icons = ["house.fill", "calendar", "clock.arrow.circlepath", "person.fill"]
        for (i, tag) in tags.enumerated() {
            guard let btn = view.viewWithTag(tag) as? UIButton else { continue }
            let isActive = i == index
            btn.tintColor = isActive
                ? UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)
                : UIColor(red: 0.60, green: 0.62, blue: 0.67, alpha: 1)
            btn.setImage(UIImage(systemName: icons[i]), for: .normal)
        }
    }

    // MARK: - IBActions

    @IBAction func Seeall(_ sender: Any) {
        navigationController?.pushViewController(AllUpcomingViewController(), animated: true)
    }

    @objc private func topDoctorsSeeAllTapped() {
        guard let nav = navigationController,
              !(nav.topViewController is DoctorsListViewController) else { return }
        let vc = DoctorsListViewController()
        vc.title   = "Top Doctors"
        vc.doctors = DoctorsData.all.sorted { $0.rating > $1.rating }
        nav.pushViewController(vc, animated: true)
    }

    @IBAction func SeeAllTopDoctors(_ sender: Any) {
        topDoctorsSeeAllTapped()
    }

    @IBAction func Home(_ sender: Any)     { setActiveTab(0) }
    @IBAction func Schedule(_ sender: Any) {
        setActiveTab(1)
        navigationController?.pushViewController(ScheduleViewController(), animated: true)
    }
    @IBAction func History(_ sender: Any)  {
        setActiveTab(2)
        navigationController?.pushViewController(HistoryViewController(), animated: true)
    }
    @IBAction func Profile(_ sender: Any)  {
        setActiveTab(3)
        navigationController?.pushViewController(ProfileViewController(), animated: true)
    }

    // MARK: - Navigation Helpers
    private func showDoctors(for specialty: String) {
        let vc = DoctorsListViewController()
        vc.title   = specialty
        vc.doctors = DoctorsData.doctors(for: specialty)
        navigationController?.pushViewController(vc, animated: true)
    }

    func showAppointment(for date: Date) {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let dateStr = formatter.string(from: date)
        let all     = AppointmentManager.shared.load()
        let match   = all.first { $0.date == dateStr }

        if let appt = match {
            let statusText: String
            switch appt.status {
            case "Confirmed": statusText = "Confirmed ✓"
            case "Cancelled": statusText = "Cancelled ✗"
            default:          statusText = "Pending"
            }
            ConfirmedBadgeLabel?.text       = statusText
            appointmentdoctorLabel?.text    = appt.doctorName
            appointmentspecialtyLabel?.text = appt.specialty
            appointmenttimeLabel?.text      = appt.time
            appointmentlocationLabel?.text  = appt.location
            let outFormatter = DateFormatter()
            outFormatter.dateFormat = "yyyy-MM-dd"
            if let parsedDate = outFormatter.date(from: appt.date) {
                let displayFormatter = DateFormatter()
                displayFormatter.dateFormat = "MMM d"
                appointmentdateLabel?.text = displayFormatter.string(from: parsedDate)
            } else {
                appointmentdateLabel?.text = appt.date
            }
            appointmentcardview?.backgroundColor = accentColor
        } else {
            ConfirmedBadgeLabel?.text       = "No appointments"
            appointmentdoctorLabel?.text    = "No bookings on this date"
            appointmentspecialtyLabel?.text = ""
            appointmenttimeLabel?.text      = ""
            appointmentlocationLabel?.text  = ""
            appointmentdateLabel?.text      = dateStr
            appointmentcardview?.backgroundColor = UIColor(red: 0.55, green: 0.55, blue: 0.60, alpha: 1)
        }
    }
}

// MARK: - UISearchBarDelegate
extension HomeScreenViewController: UISearchBarDelegate {
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        guard let query = searchBar.text, !query.isEmpty else { return }
        searchBar.resignFirstResponder()
        let allDoctors = DoctorsData.all.filter {
            $0.fullName.lowercased().contains(query.lowercased()) ||
            $0.specialty.lowercased().contains(query.lowercased())
        }
        let vc = DoctorsListViewController()
        vc.title   = "Results for \"\(query)\""
        vc.doctors = allDoctors
        navigationController?.pushViewController(vc, animated: true)
    }

    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        if searchText.isEmpty { searchBar.resignFirstResponder() }
    }
}

// MARK: - AllUpcomingViewController
class AllUpcomingViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    private var appointments: [BookedAppointment] = []
    private let accentColor = UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)

    private let tableView: UITableView = {
        let tv = UITableView()
        tv.separatorStyle  = .none
        tv.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 1.0, alpha: 1)
        tv.showsVerticalScrollIndicator = false
        tv.translatesAutoresizingMaskIntoConstraints = false
        return tv
    }()

    private let emptyLabel: UILabel = {
        let l = UILabel()
        l.text          = "No upcoming appointments"
        l.font          = .systemFont(ofSize: 17, weight: .medium)
        l.textColor     = .systemGray
        l.textAlignment = .center
        l.isHidden      = true
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Upcoming Appointments"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 1.0, alpha: 1)
        navigationItem.largeTitleDisplayMode = .never
        appointments = AppointmentManager.shared.upcoming()
        view.addSubview(tableView)
        view.addSubview(emptyLabel)
        tableView.dataSource = self
        tableView.delegate   = self
        tableView.register(UpcomingAppointmentCell.self, forCellReuseIdentifier: "UpcomingCell")
        tableView.contentInset = UIEdgeInsets(top: 8, left: 0, bottom: 20, right: 0)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            emptyLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])
        emptyLabel.isHidden = !appointments.isEmpty
        tableView.isHidden  =  appointments.isEmpty
    }

    func tableView(_ tv: UITableView, numberOfRowsInSection s: Int) -> Int { appointments.count }
    func tableView(_ tv: UITableView, heightForRowAt ip: IndexPath) -> CGFloat { 110 }
    func tableView(_ tv: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tv.dequeueReusableCell(withIdentifier: "UpcomingCell", for: indexPath) as! UpcomingAppointmentCell
        cell.configure(with: appointments[indexPath.row], accent: accentColor)
        return cell
    }
    func tableView(_ tv: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = AppointmentDetailViewController()
        vc.appointment = appointments[indexPath.row]
        navigationController?.pushViewController(vc, animated: true)
    }
}

// MARK: - UpcomingAppointmentCell
class UpcomingAppointmentCell: UITableViewCell {

    private let card: UIView = {
        let v = UIView()
        v.backgroundColor     = .systemBackground
        v.layer.cornerRadius  = 16
        v.layer.shadowColor   = UIColor.black.cgColor
        v.layer.shadowOpacity = 0.07
        v.layer.shadowOffset  = CGSize(width: 0, height: 2)
        v.layer.shadowRadius  = 8
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()
    private let accentBar: UIView = {
        let v = UIView(); v.layer.cornerRadius = 3
        v.translatesAutoresizingMaskIntoConstraints = false; return v
    }()
    private let nameLabel: UILabel = {
        let l = UILabel(); l.font = .boldSystemFont(ofSize: 15)
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()
    private let specialtyLabel: UILabel = {
        let l = UILabel(); l.font = .systemFont(ofSize: 13); l.textColor = .secondaryLabel
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()
    private let dateLabel: UILabel = {
        let l = UILabel(); l.font = .systemFont(ofSize: 12); l.textColor = .secondaryLabel
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()
    private let timeLabel: UILabel = {
        let l = UILabel(); l.font = .systemFont(ofSize: 12); l.textColor = .secondaryLabel
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()
    private let locationLabel: UILabel = {
        let l = UILabel(); l.font = .systemFont(ofSize: 12); l.textColor = .secondaryLabel
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()
    private let statusBadge: UIView = {
        let v = UIView(); v.layer.cornerRadius = 10
        v.translatesAutoresizingMaskIntoConstraints = false; return v
    }()
    private let statusLabel: UILabel = {
        let l = UILabel(); l.font = .systemFont(ofSize: 11, weight: .semibold)
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        backgroundColor = .clear; selectionStyle = .none
        contentView.addSubview(card)
        statusBadge.addSubview(statusLabel)
        [accentBar, nameLabel, specialtyLabel, dateLabel,
         timeLabel, locationLabel, statusBadge].forEach { card.addSubview($0) }
        NSLayoutConstraint.activate([
            card.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 6),
            card.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            card.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            card.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -6),
            accentBar.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 14),
            accentBar.topAnchor.constraint(equalTo: card.topAnchor, constant: 14),
            accentBar.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -14),
            accentBar.widthAnchor.constraint(equalToConstant: 4),
            nameLabel.topAnchor.constraint(equalTo: card.topAnchor, constant: 14),
            nameLabel.leadingAnchor.constraint(equalTo: accentBar.trailingAnchor, constant: 12),
            nameLabel.trailingAnchor.constraint(equalTo: statusBadge.leadingAnchor, constant: -8),
            specialtyLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 2),
            specialtyLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            dateLabel.topAnchor.constraint(equalTo: specialtyLabel.bottomAnchor, constant: 6),
            dateLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            timeLabel.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 2),
            timeLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            locationLabel.topAnchor.constraint(equalTo: timeLabel.bottomAnchor, constant: 2),
            locationLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            locationLabel.bottomAnchor.constraint(lessThanOrEqualTo: card.bottomAnchor, constant: -12),
            statusBadge.centerYAnchor.constraint(equalTo: card.centerYAnchor),
            statusBadge.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -14),
            statusLabel.topAnchor.constraint(equalTo: statusBadge.topAnchor, constant: 5),
            statusLabel.bottomAnchor.constraint(equalTo: statusBadge.bottomAnchor, constant: -5),
            statusLabel.leadingAnchor.constraint(equalTo: statusBadge.leadingAnchor, constant: 10),
            statusLabel.trailingAnchor.constraint(equalTo: statusBadge.trailingAnchor, constant: -10),
        ])
    }
    required init?(coder: NSCoder) { fatalError() }

    func configure(with appt: BookedAppointment, accent: UIColor) {
        nameLabel.text      = appt.doctorName
        specialtyLabel.text = appt.specialty
        dateLabel.text      = "📅  \(appt.date)"
        timeLabel.text      = "🕐  \(appt.time)"
        locationLabel.text  = "📍  \(appt.location)"
        accentBar.backgroundColor = accent
        switch appt.status {
        case "Confirmed":
            statusBadge.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.12)
            statusLabel.text = "Confirmed ✓"; statusLabel.textColor = .systemBlue
        case "Cancelled":
            statusBadge.backgroundColor = UIColor.systemRed.withAlphaComponent(0.12)
            statusLabel.text = "Cancelled ✗"; statusLabel.textColor = .systemRed
        default:
            statusBadge.backgroundColor = UIColor.systemOrange.withAlphaComponent(0.15)
            statusLabel.text = "Pending"; statusLabel.textColor = .systemOrange
        }
    }
}

// MARK: - DoctorsListViewController
class DoctorsListViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    var doctors: [Doctor] = []
    private let accentColor = UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)

    private let tableView: UITableView = {
        let tv = UITableView()
        tv.separatorStyle  = .none
        tv.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 1.0, alpha: 1)
        tv.showsVerticalScrollIndicator = false
        tv.translatesAutoresizingMaskIntoConstraints = false
        return tv
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 1.0, alpha: 1)
        navigationItem.largeTitleDisplayMode = .never
        view.addSubview(tableView)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
        tableView.dataSource = self
        tableView.delegate   = self
        tableView.register(DoctorListCell.self, forCellReuseIdentifier: "DoctorListCell")
        tableView.contentInset = UIEdgeInsets(top: 8, left: 0, bottom: 20, right: 0)
    }

    func tableView(_ tv: UITableView, numberOfRowsInSection s: Int) -> Int { doctors.count }
    func tableView(_ tv: UITableView, heightForRowAt ip: IndexPath) -> CGFloat { 90 }
    func tableView(_ tv: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tv.dequeueReusableCell(withIdentifier: "DoctorListCell", for: indexPath) as! DoctorListCell
        cell.configure(with: doctors[indexPath.row], accentColor: accentColor)
        return cell
    }
    func tableView(_ tv: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = DoctorProfileViewController()
        vc.doctor = doctors[indexPath.row]
        navigationController?.pushViewController(vc, animated: true)
    }
}

// MARK: - DoctorListCell
class DoctorListCell: UITableViewCell {

    private let card: UIView = {
        let v = UIView()
        v.backgroundColor     = .systemBackground
        v.layer.cornerRadius  = 16
        v.layer.shadowColor   = UIColor.black.cgColor
        v.layer.shadowOpacity = 0.06
        v.layer.shadowOffset  = CGSize(width: 0, height: 2)
        v.layer.shadowRadius  = 6
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()
    private let avatarView: UIView = {
        let v = UIView(); v.layer.cornerRadius = 26; v.clipsToBounds = true
        v.translatesAutoresizingMaskIntoConstraints = false; return v
    }()
    private let initialsLabel: UILabel = {
        let l = UILabel(); l.font = .boldSystemFont(ofSize: 18)
        l.textAlignment = .center
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()
    private let nameLabel: UILabel = {
        let l = UILabel(); l.font = .boldSystemFont(ofSize: 15)
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()
    private let specialtyLabel: UILabel = {
        let l = UILabel(); l.font = .systemFont(ofSize: 12); l.textColor = .secondaryLabel
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()
    private let ratingStack: UIStackView = {
        let s = UIStackView(); s.axis = .horizontal
        s.spacing = 3; s.alignment = .center
        s.translatesAutoresizingMaskIntoConstraints = false; return s
    }()
    private let chevron: UIImageView = {
        let iv = UIImageView(image: UIImage(systemName: "chevron.right"))
        iv.tintColor = .tertiaryLabel; iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false; return iv
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        backgroundColor = .clear; selectionStyle = .none
        contentView.addSubview(card)
        avatarView.addSubview(initialsLabel)
        [avatarView, nameLabel, specialtyLabel, ratingStack, chevron].forEach { card.addSubview($0) }
        NSLayoutConstraint.activate([
            card.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 6),
            card.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            card.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            card.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -6),
            avatarView.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 14),
            avatarView.centerYAnchor.constraint(equalTo: card.centerYAnchor),
            avatarView.widthAnchor.constraint(equalToConstant: 52),
            avatarView.heightAnchor.constraint(equalToConstant: 52),
            initialsLabel.centerXAnchor.constraint(equalTo: avatarView.centerXAnchor),
            initialsLabel.centerYAnchor.constraint(equalTo: avatarView.centerYAnchor),
            nameLabel.leadingAnchor.constraint(equalTo: avatarView.trailingAnchor, constant: 12),
            nameLabel.topAnchor.constraint(equalTo: card.topAnchor, constant: 18),
            nameLabel.trailingAnchor.constraint(equalTo: chevron.leadingAnchor, constant: -8),
            specialtyLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            specialtyLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 3),
            ratingStack.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            ratingStack.topAnchor.constraint(equalTo: specialtyLabel.bottomAnchor, constant: 3),
            chevron.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -14),
            chevron.centerYAnchor.constraint(equalTo: card.centerYAnchor),
            chevron.widthAnchor.constraint(equalToConstant: 14),
            chevron.heightAnchor.constraint(equalToConstant: 14),
        ])
    }
    required init?(coder: NSCoder) { fatalError() }

    func configure(with doctor: Doctor, accentColor: UIColor) {
        initialsLabel.text         = doctor.initials
        initialsLabel.textColor    = doctor.color
        avatarView.backgroundColor = doctor.color.withAlphaComponent(0.15)
        nameLabel.text             = doctor.fullName
        specialtyLabel.text        = doctor.specialty
        ratingStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        let star = UIImageView(image: UIImage(systemName: "star.fill"))
        star.tintColor = .systemYellow
        star.widthAnchor.constraint(equalToConstant: 12).isActive  = true
        star.heightAnchor.constraint(equalToConstant: 12).isActive = true
        let ratingLbl = UILabel()
        ratingLbl.text = String(format: "%.1f", doctor.rating)
        ratingLbl.font = .systemFont(ofSize: 12, weight: .medium)
        ratingStack.addArrangedSubview(star)
        ratingStack.addArrangedSubview(ratingLbl)
    }
}

// MARK: - DoctorProfileViewController
class DoctorProfileViewController: UIViewController {

    var doctor: Doctor?
    private let accent = UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 1.0, alpha: 1)
        navigationController?.navigationBar.isHidden = false
        navigationItem.hidesBackButton = false
        let backBtn = UIBarButtonItem(
            image: UIImage(systemName: "chevron.left"),
            style: .plain, target: self, action: #selector(goBack)
        )
        backBtn.tintColor = .white
        navigationItem.leftBarButtonItem = backBtn
        buildUI()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.navigationBar.setBackgroundImage(UIImage(), for: .default)
        navigationController?.navigationBar.shadowImage = UIImage()
        navigationController?.navigationBar.isTranslucent = true
        navigationController?.navigationBar.tintColor = .white
        navigationController?.navigationBar.titleTextAttributes = [.foregroundColor: UIColor.clear]
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.navigationBar.setBackgroundImage(nil, for: .default)
        navigationController?.navigationBar.shadowImage = nil
    }

    @objc private func goBack() { navigationController?.popViewController(animated: true) }

    private func buildUI() {
        guard let doc = doctor else { return }
        let scroll = UIScrollView()
        scroll.showsVerticalScrollIndicator = false
        scroll.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scroll)
        let content = UIView()
        content.translatesAutoresizingMaskIntoConstraints = false
        scroll.addSubview(content)
        NSLayoutConstraint.activate([
            scroll.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scroll.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scroll.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scroll.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            content.topAnchor.constraint(equalTo: scroll.topAnchor),
            content.leadingAnchor.constraint(equalTo: scroll.leadingAnchor),
            content.trailingAnchor.constraint(equalTo: scroll.trailingAnchor),
            content.bottomAnchor.constraint(equalTo: scroll.bottomAnchor),
            content.widthAnchor.constraint(equalTo: scroll.widthAnchor),
        ])
        let header = UIView()
        header.backgroundColor = accent
        header.translatesAutoresizingMaskIntoConstraints = false
        content.addSubview(header)
        let avatarBg = UIView()
        avatarBg.backgroundColor    = UIColor.white.withAlphaComponent(0.2)
        avatarBg.layer.cornerRadius = 36
        avatarBg.layer.borderWidth  = 2
        avatarBg.layer.borderColor  = UIColor.white.withAlphaComponent(0.5).cgColor
        avatarBg.translatesAutoresizingMaskIntoConstraints = false
        header.addSubview(avatarBg)
        let initialsLbl = UILabel()
        initialsLbl.text = doc.initials; initialsLbl.font = .boldSystemFont(ofSize: 24)
        initialsLbl.textColor = .white; initialsLbl.textAlignment = .center
        initialsLbl.translatesAutoresizingMaskIntoConstraints = false
        avatarBg.addSubview(initialsLbl)
        let nameLbl = UILabel()
        nameLbl.text = doc.fullName; nameLbl.font = .boldSystemFont(ofSize: 22)
        nameLbl.textColor = .white
        nameLbl.translatesAutoresizingMaskIntoConstraints = false
        header.addSubview(nameLbl)
        let specLbl = UILabel()
        specLbl.text = "\(doc.specialty) · 12 yrs exp."
        specLbl.font = .systemFont(ofSize: 14)
        specLbl.textColor = UIColor.white.withAlphaComponent(0.85)
        specLbl.translatesAutoresizingMaskIntoConstraints = false
        header.addSubview(specLbl)
        let starImg = UIImageView(image: UIImage(systemName: "star.fill"))
        starImg.tintColor = .systemYellow; starImg.contentMode = .scaleAspectFit
        starImg.translatesAutoresizingMaskIntoConstraints = false
        let ratingLbl = UILabel()
        ratingLbl.text = "\(String(format: "%.1f", doc.rating))  (248 reviews)"
        ratingLbl.font = .systemFont(ofSize: 13, weight: .semibold); ratingLbl.textColor = .white
        ratingLbl.translatesAutoresizingMaskIntoConstraints = false
        header.addSubview(starImg); header.addSubview(ratingLbl)
        let statsRow = makeStatsRow()
        statsRow.translatesAutoresizingMaskIntoConstraints = false
        content.addSubview(statsRow)
        let aboutCard = makeSectionCard(
            title: "About",
            body: "\(doc.fullName) is a board-certified specialist at City Medical Center with over 12 years of experience. Known for patient-centred care and evidence-based practice."
        )
        aboutCard.translatesAutoresizingMaskIntoConstraints = false
        content.addSubview(aboutCard)
        let hoursCard = makeWorkingHoursCard()
        hoursCard.translatesAutoresizingMaskIntoConstraints = false
        content.addSubview(hoursCard)
        let favBtn = UIButton(type: .system)
        favBtn.setImage(UIImage(systemName: "heart"), for: .normal)
        favBtn.tintColor = accent; favBtn.backgroundColor = .white
        favBtn.layer.cornerRadius = 14; favBtn.layer.borderWidth = 1.5
        favBtn.layer.borderColor = accent.cgColor
        favBtn.translatesAutoresizingMaskIntoConstraints = false
        let bookBtn = UIButton(type: .system)
        bookBtn.setTitle("Book appointment", for: .normal)
        bookBtn.titleLabel?.font = .boldSystemFont(ofSize: 16)
        bookBtn.backgroundColor  = UIColor(red: 0.08, green: 0.08, blue: 0.12, alpha: 1)
        bookBtn.setTitleColor(.white, for: .normal)
        bookBtn.layer.cornerRadius = 14; bookBtn.clipsToBounds = true
        bookBtn.translatesAutoresizingMaskIntoConstraints = false
        bookBtn.addTarget(self, action: #selector(bookTapped), for: .touchUpInside)
        content.addSubview(favBtn); content.addSubview(bookBtn)
        NSLayoutConstraint.activate([
            header.topAnchor.constraint(equalTo: content.topAnchor),
            header.leadingAnchor.constraint(equalTo: content.leadingAnchor),
            header.trailingAnchor.constraint(equalTo: content.trailingAnchor),
            header.heightAnchor.constraint(equalToConstant: 220),
            avatarBg.leadingAnchor.constraint(equalTo: header.leadingAnchor, constant: 20),
            avatarBg.bottomAnchor.constraint(equalTo: header.bottomAnchor, constant: -20),
            avatarBg.widthAnchor.constraint(equalToConstant: 72),
            avatarBg.heightAnchor.constraint(equalToConstant: 72),
            initialsLbl.centerXAnchor.constraint(equalTo: avatarBg.centerXAnchor),
            initialsLbl.centerYAnchor.constraint(equalTo: avatarBg.centerYAnchor),
            nameLbl.topAnchor.constraint(equalTo: avatarBg.topAnchor, constant: 4),
            nameLbl.leadingAnchor.constraint(equalTo: avatarBg.trailingAnchor, constant: 14),
            nameLbl.trailingAnchor.constraint(equalTo: header.trailingAnchor, constant: -16),
            specLbl.topAnchor.constraint(equalTo: nameLbl.bottomAnchor, constant: 4),
            specLbl.leadingAnchor.constraint(equalTo: nameLbl.leadingAnchor),
            starImg.topAnchor.constraint(equalTo: specLbl.bottomAnchor, constant: 6),
            starImg.leadingAnchor.constraint(equalTo: nameLbl.leadingAnchor),
            starImg.widthAnchor.constraint(equalToConstant: 14),
            starImg.heightAnchor.constraint(equalToConstant: 14),
            ratingLbl.centerYAnchor.constraint(equalTo: starImg.centerYAnchor),
            ratingLbl.leadingAnchor.constraint(equalTo: starImg.trailingAnchor, constant: 5),
            statsRow.topAnchor.constraint(equalTo: header.bottomAnchor, constant: -30),
            statsRow.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 16),
            statsRow.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -16),
            statsRow.heightAnchor.constraint(equalToConstant: 70),
            aboutCard.topAnchor.constraint(equalTo: statsRow.bottomAnchor, constant: 14),
            aboutCard.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 16),
            aboutCard.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -16),
            hoursCard.topAnchor.constraint(equalTo: aboutCard.bottomAnchor, constant: 14),
            hoursCard.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 16),
            hoursCard.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -16),
            favBtn.topAnchor.constraint(equalTo: hoursCard.bottomAnchor, constant: 20),
            favBtn.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 16),
            favBtn.widthAnchor.constraint(equalToConstant: 54),
            favBtn.heightAnchor.constraint(equalToConstant: 54),
            bookBtn.topAnchor.constraint(equalTo: hoursCard.bottomAnchor, constant: 20),
            bookBtn.leadingAnchor.constraint(equalTo: favBtn.trailingAnchor, constant: 12),
            bookBtn.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -16),
            bookBtn.heightAnchor.constraint(equalToConstant: 54),
            content.bottomAnchor.constraint(equalTo: bookBtn.bottomAnchor, constant: 30),
        ])
    }

    private func makeStatsRow() -> UIView {
        let container = UIView()
        container.backgroundColor = .systemBackground; container.layer.cornerRadius = 16
        container.layer.shadowColor = UIColor.black.cgColor; container.layer.shadowOpacity = 0.07
        container.layer.shadowOffset = CGSize(width: 0, height: 2); container.layer.shadowRadius = 8
        let stack = UIStackView()
        stack.axis = .horizontal; stack.distribution = .fillEqually
        stack.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(stack)
        for (value, label) in [("248", "Reviews"), ("12+", "Years"), ("1.2k", "Patients")] {
            let col = UIStackView(); col.axis = .vertical; col.alignment = .center; col.spacing = 2
            let vLbl = UILabel(); vLbl.text = value; vLbl.font = .boldSystemFont(ofSize: 18); vLbl.textColor = accent
            let kLbl = UILabel(); kLbl.text = label; kLbl.font = .systemFont(ofSize: 11); kLbl.textColor = .secondaryLabel
            col.addArrangedSubview(vLbl); col.addArrangedSubview(kLbl)
            stack.addArrangedSubview(col)
        }
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: container.topAnchor, constant: 12),
            stack.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 8),
            stack.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -8),
            stack.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -12),
        ])
        return container
    }

    private func makeSectionCard(title: String, body: String) -> UIView {
        let card = UIView()
        card.backgroundColor = .systemBackground; card.layer.cornerRadius = 16
        card.layer.shadowColor = UIColor.black.cgColor; card.layer.shadowOpacity = 0.07
        card.layer.shadowOffset = CGSize(width: 0, height: 2); card.layer.shadowRadius = 8
        let titleLbl = UILabel(); titleLbl.text = title; titleLbl.font = .boldSystemFont(ofSize: 15)
        titleLbl.translatesAutoresizingMaskIntoConstraints = false; card.addSubview(titleLbl)
        let bodyLbl = UILabel(); bodyLbl.text = body; bodyLbl.font = .systemFont(ofSize: 13)
        bodyLbl.textColor = .secondaryLabel; bodyLbl.numberOfLines = 0
        bodyLbl.translatesAutoresizingMaskIntoConstraints = false; card.addSubview(bodyLbl)
        NSLayoutConstraint.activate([
            titleLbl.topAnchor.constraint(equalTo: card.topAnchor, constant: 16),
            titleLbl.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            bodyLbl.topAnchor.constraint(equalTo: titleLbl.bottomAnchor, constant: 8),
            bodyLbl.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            bodyLbl.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
            bodyLbl.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -16),
        ])
        return card
    }

    private func makeWorkingHoursCard() -> UIView {
        let card = UIView()
        card.backgroundColor = .systemBackground; card.layer.cornerRadius = 16
        card.layer.shadowColor = UIColor.black.cgColor; card.layer.shadowOpacity = 0.07
        card.layer.shadowOffset = CGSize(width: 0, height: 2); card.layer.shadowRadius = 8
        let titleLbl = UILabel(); titleLbl.text = "Working hours"; titleLbl.font = .boldSystemFont(ofSize: 15)
        titleLbl.translatesAutoresizingMaskIntoConstraints = false; card.addSubview(titleLbl)
        let divider = UIView(); divider.backgroundColor = UIColor(red: 0.90, green: 0.90, blue: 0.92, alpha: 1)
        divider.translatesAutoresizingMaskIntoConstraints = false; card.addSubview(divider)
        let row1 = makeHoursRow(day: "Mon – Fri", hours: "9:00 AM – 5:00 PM")
        let row2 = makeHoursRow(day: "Saturday",  hours: "9:00 AM – 1:00 PM")
        row1.translatesAutoresizingMaskIntoConstraints = false; card.addSubview(row1)
        row2.translatesAutoresizingMaskIntoConstraints = false; card.addSubview(row2)
        NSLayoutConstraint.activate([
            titleLbl.topAnchor.constraint(equalTo: card.topAnchor, constant: 16),
            titleLbl.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            divider.topAnchor.constraint(equalTo: titleLbl.bottomAnchor, constant: 12),
            divider.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            divider.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
            divider.heightAnchor.constraint(equalToConstant: 1),
            row1.topAnchor.constraint(equalTo: divider.bottomAnchor, constant: 12),
            row1.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            row1.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
            row2.topAnchor.constraint(equalTo: row1.bottomAnchor, constant: 10),
            row2.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            row2.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
            row2.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -16),
        ])
        return card
    }

    private func makeHoursRow(day: String, hours: String) -> UIView {
        let v = UIView()
        let dayLbl = UILabel(); dayLbl.text = day; dayLbl.font = .systemFont(ofSize: 14)
        dayLbl.translatesAutoresizingMaskIntoConstraints = false
        let hrLbl = UILabel(); hrLbl.text = hours; hrLbl.font = .systemFont(ofSize: 14, weight: .semibold)
        hrLbl.textColor = accent; hrLbl.translatesAutoresizingMaskIntoConstraints = false
        v.addSubview(dayLbl); v.addSubview(hrLbl)
        NSLayoutConstraint.activate([
            dayLbl.leadingAnchor.constraint(equalTo: v.leadingAnchor),
            dayLbl.centerYAnchor.constraint(equalTo: v.centerYAnchor),
            dayLbl.topAnchor.constraint(equalTo: v.topAnchor),
            dayLbl.bottomAnchor.constraint(equalTo: v.bottomAnchor),
            hrLbl.trailingAnchor.constraint(equalTo: v.trailingAnchor),
            hrLbl.centerYAnchor.constraint(equalTo: v.centerYAnchor),
        ])
        return v
    }

    @objc private func bookTapped() {
        navigationController?.pushViewController(ScheduleViewController(), animated: true)
    }
}

// MARK: - AppointmentDetailViewController
class AppointmentDetailViewController: UIViewController {

    var appointment: BookedAppointment?
    private let accent = UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Appointment Details"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 1.0, alpha: 1)
        navigationItem.hidesBackButton = false
        navigationController?.navigationBar.isHidden = false
        let backBtn = UIBarButtonItem(
            image: UIImage(systemName: "chevron.left"),
            style: .plain, target: self, action: #selector(goBack)
        )
        backBtn.tintColor = accent
        navigationItem.leftBarButtonItem = backBtn
        buildUI()
    }

    @objc private func goBack() { navigationController?.popViewController(animated: true) }

    private func buildUI() {
        guard let appt = appointment else { return }
        let scroll = UIScrollView()
        scroll.showsVerticalScrollIndicator = false
        scroll.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scroll)
        let content = UIView()
        content.translatesAutoresizingMaskIntoConstraints = false
        scroll.addSubview(content)
        NSLayoutConstraint.activate([
            scroll.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scroll.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scroll.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scroll.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            content.topAnchor.constraint(equalTo: scroll.topAnchor),
            content.leadingAnchor.constraint(equalTo: scroll.leadingAnchor),
            content.trailingAnchor.constraint(equalTo: scroll.trailingAnchor),
            content.bottomAnchor.constraint(equalTo: scroll.bottomAnchor),
            content.widthAnchor.constraint(equalTo: scroll.widthAnchor),
        ])
        let headerCard = UIView()
        headerCard.backgroundColor = accent; headerCard.layer.cornerRadius = 20
        headerCard.translatesAutoresizingMaskIntoConstraints = false
        content.addSubview(headerCard)

        let badgeLbl = UILabel()
        switch appt.status {
        case "Confirmed":
            badgeLbl.text            = "Today · Confirmed ✓"
            badgeLbl.textColor       = UIColor(red: 0.1, green: 0.7, blue: 0.3, alpha: 1)
            badgeLbl.backgroundColor = UIColor.white.withAlphaComponent(0.95)
        case "Cancelled":
            badgeLbl.text            = "Today · Cancelled ✗"
            badgeLbl.textColor       = UIColor.systemRed
            badgeLbl.backgroundColor = UIColor.white.withAlphaComponent(0.95)
        default:
            badgeLbl.text            = "Today · Pending"
            badgeLbl.textColor       = UIColor.systemOrange
            badgeLbl.backgroundColor = UIColor.white.withAlphaComponent(0.95)
        }
        badgeLbl.font               = .systemFont(ofSize: 11, weight: .semibold)
        badgeLbl.layer.cornerRadius = 10
        badgeLbl.clipsToBounds      = true
        badgeLbl.textAlignment      = .center
        badgeLbl.translatesAutoresizingMaskIntoConstraints = false
        headerCard.addSubview(badgeLbl)

        let av = UIView()
        av.backgroundColor = UIColor.white.withAlphaComponent(0.2); av.layer.cornerRadius = 24
        av.layer.borderWidth = 1.5; av.layer.borderColor = UIColor.white.withAlphaComponent(0.4).cgColor
        av.translatesAutoresizingMaskIntoConstraints = false
        headerCard.addSubview(av)
        let avLbl = UILabel()
        avLbl.text = appt.doctorInitials; avLbl.font = .boldSystemFont(ofSize: 16)
        avLbl.textColor = .white; avLbl.textAlignment = .center
        avLbl.translatesAutoresizingMaskIntoConstraints = false
        av.addSubview(avLbl)
        let dNameLbl = UILabel()
        dNameLbl.text = appt.doctorName; dNameLbl.font = .boldSystemFont(ofSize: 18)
        dNameLbl.textColor = .white
        dNameLbl.translatesAutoresizingMaskIntoConstraints = false
        headerCard.addSubview(dNameLbl)
        let dSpecLbl = UILabel()
        dSpecLbl.text = "\(appt.specialty) · City Medical Center"
        dSpecLbl.font = .systemFont(ofSize: 13); dSpecLbl.textColor = UIColor.white.withAlphaComponent(0.85)
        dSpecLbl.translatesAutoresizingMaskIntoConstraints = false
        headerCard.addSubview(dSpecLbl)
        let infoRow = makeInfoRow(time: appt.time, location: appt.location, date: appt.date)
        infoRow.translatesAutoresizingMaskIntoConstraints = false
        headerCard.addSubview(infoRow)
        let detailCard = makeDetailCard(appt: appt)
        detailCard.translatesAutoresizingMaskIntoConstraints = false
        content.addSubview(detailCard)
        let remindersCard = makeRemindersCard()
        remindersCard.translatesAutoresizingMaskIntoConstraints = false
        content.addSubview(remindersCard)
        let cancelBtn = UIButton(type: .system)
        cancelBtn.setTitle("Cancel", for: .normal)
        cancelBtn.titleLabel?.font = .boldSystemFont(ofSize: 15)
        cancelBtn.backgroundColor  = UIColor(red: 0.99, green: 0.95, blue: 0.95, alpha: 1)
        cancelBtn.setTitleColor(.systemRed, for: .normal)
        cancelBtn.layer.cornerRadius = 14
        cancelBtn.layer.borderWidth  = 1
        cancelBtn.layer.borderColor  = UIColor.systemRed.withAlphaComponent(0.3).cgColor
        cancelBtn.translatesAutoresizingMaskIntoConstraints = false
        cancelBtn.addTarget(self, action: #selector(cancelTapped), for: .touchUpInside)
        let reschedBtn = UIButton(type: .system)
        reschedBtn.setTitle("Reschedule", for: .normal)
        reschedBtn.titleLabel?.font = .boldSystemFont(ofSize: 15)
        reschedBtn.backgroundColor  = accent; reschedBtn.setTitleColor(.white, for: .normal)
        reschedBtn.layer.cornerRadius = 14; reschedBtn.clipsToBounds = true
        reschedBtn.translatesAutoresizingMaskIntoConstraints = false
        reschedBtn.addTarget(self, action: #selector(rescheduleTapped), for: .touchUpInside)
        content.addSubview(cancelBtn); content.addSubview(reschedBtn)
        NSLayoutConstraint.activate([
            headerCard.topAnchor.constraint(equalTo: content.topAnchor, constant: 16),
            headerCard.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 16),
            headerCard.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -16),
            badgeLbl.topAnchor.constraint(equalTo: headerCard.topAnchor, constant: 16),
            badgeLbl.leadingAnchor.constraint(equalTo: headerCard.leadingAnchor, constant: 16),
            badgeLbl.widthAnchor.constraint(greaterThanOrEqualToConstant: 160),
            badgeLbl.heightAnchor.constraint(equalToConstant: 26),
            av.topAnchor.constraint(equalTo: badgeLbl.bottomAnchor, constant: 14),
            av.leadingAnchor.constraint(equalTo: headerCard.leadingAnchor, constant: 16),
            av.widthAnchor.constraint(equalToConstant: 48),
            av.heightAnchor.constraint(equalToConstant: 48),
            avLbl.centerXAnchor.constraint(equalTo: av.centerXAnchor),
            avLbl.centerYAnchor.constraint(equalTo: av.centerYAnchor),
            dNameLbl.topAnchor.constraint(equalTo: av.topAnchor, constant: 2),
            dNameLbl.leadingAnchor.constraint(equalTo: av.trailingAnchor, constant: 12),
            dNameLbl.trailingAnchor.constraint(equalTo: headerCard.trailingAnchor, constant: -16),
            dSpecLbl.topAnchor.constraint(equalTo: dNameLbl.bottomAnchor, constant: 4),
            dSpecLbl.leadingAnchor.constraint(equalTo: dNameLbl.leadingAnchor),
            infoRow.topAnchor.constraint(equalTo: av.bottomAnchor, constant: 14),
            infoRow.leadingAnchor.constraint(equalTo: headerCard.leadingAnchor, constant: 16),
            infoRow.trailingAnchor.constraint(equalTo: headerCard.trailingAnchor, constant: -16),
            infoRow.bottomAnchor.constraint(equalTo: headerCard.bottomAnchor, constant: -16),
            detailCard.topAnchor.constraint(equalTo: headerCard.bottomAnchor, constant: 14),
            detailCard.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 16),
            detailCard.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -16),
            remindersCard.topAnchor.constraint(equalTo: detailCard.bottomAnchor, constant: 14),
            remindersCard.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 16),
            remindersCard.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -16),
            cancelBtn.topAnchor.constraint(equalTo: remindersCard.bottomAnchor, constant: 20),
            cancelBtn.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 16),
            cancelBtn.widthAnchor.constraint(equalTo: content.widthAnchor, multiplier: 0.4, constant: -20),
            cancelBtn.heightAnchor.constraint(equalToConstant: 52),
            reschedBtn.topAnchor.constraint(equalTo: remindersCard.bottomAnchor, constant: 20),
            reschedBtn.leadingAnchor.constraint(equalTo: cancelBtn.trailingAnchor, constant: 12),
            reschedBtn.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -16),
            reschedBtn.heightAnchor.constraint(equalToConstant: 52),
            content.bottomAnchor.constraint(equalTo: cancelBtn.bottomAnchor, constant: 30),
        ])
    }

    @objc private func cancelTapped() {
        let alert = UIAlertController(
            title: "Cancel Appointment",
            message: "Are you sure you want to cancel this appointment?",
            preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "No", style: .cancel))
        alert.addAction(UIAlertAction(title: "Yes, Cancel", style: .destructive) { [weak self] _ in
            guard var appt = self?.appointment else { return }
            appt.status = "Cancelled"
            AppointmentManager.shared.update(appt)
            self?.navigationController?.popViewController(animated: true)
        })
        present(alert, animated: true)
    }

    @objc private func rescheduleTapped() {
        navigationController?.pushViewController(ScheduleViewController(), animated: true)
    }

    private func makeInfoRow(time: String, location: String, date: String) -> UIView {
        let stack = UIStackView(); stack.axis = .horizontal; stack.spacing = 18; stack.alignment = .center
        for (icon, text) in [("clock", time), ("mappin", location), ("calendar", date)] {
            let iv = UIImageView(image: UIImage(systemName: icon))
            iv.tintColor = UIColor.white.withAlphaComponent(0.85); iv.contentMode = .scaleAspectFit
            iv.widthAnchor.constraint(equalToConstant: 14).isActive  = true
            iv.heightAnchor.constraint(equalToConstant: 14).isActive = true
            let lbl = UILabel(); lbl.text = text; lbl.font = .systemFont(ofSize: 13)
            lbl.textColor = UIColor.white.withAlphaComponent(0.9)
            let pair = UIStackView(arrangedSubviews: [iv, lbl])
            pair.axis = .horizontal; pair.spacing = 5; pair.alignment = .center
            stack.addArrangedSubview(pair)
        }
        return stack
    }

    private func makeDetailCard(appt: BookedAppointment) -> UIView {
        let card = UIView(); card.backgroundColor = .systemBackground; card.layer.cornerRadius = 16
        card.layer.shadowColor = UIColor.black.cgColor; card.layer.shadowOpacity = 0.07
        card.layer.shadowOffset = CGSize(width: 0, height: 2); card.layer.shadowRadius = 8
        let titleLbl = UILabel(); titleLbl.text = "Appointment Info"; titleLbl.font = .boldSystemFont(ofSize: 15)
        titleLbl.translatesAutoresizingMaskIntoConstraints = false; card.addSubview(titleLbl)
        let rows: [(String, String)] = [
            ("Doctor", appt.doctorName), ("Specialty", appt.specialty),
            ("Date", appt.date), ("Time", appt.time),
            ("Location", appt.location), ("Status", appt.status),
        ]
        var prevAnchor = titleLbl.bottomAnchor
        var prevConstant: CGFloat = 12
        for (i, (key, value)) in rows.enumerated() {
            let row = makeDetailRow(key: key, value: value)
            row.translatesAutoresizingMaskIntoConstraints = false; card.addSubview(row)
            NSLayoutConstraint.activate([
                row.topAnchor.constraint(equalTo: prevAnchor, constant: prevConstant),
                row.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
                row.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
            ])
            if i == rows.count - 1 {
                row.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -16).isActive = true
            }
            prevAnchor = row.bottomAnchor; prevConstant = 0
            if i < rows.count - 1 {
                let div = UIView(); div.backgroundColor = UIColor(red: 0.93, green: 0.93, blue: 0.95, alpha: 1)
                div.translatesAutoresizingMaskIntoConstraints = false; card.addSubview(div)
                NSLayoutConstraint.activate([
                    div.topAnchor.constraint(equalTo: row.bottomAnchor),
                    div.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
                    div.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
                    div.heightAnchor.constraint(equalToConstant: 1),
                ])
                prevAnchor = div.bottomAnchor; prevConstant = 0
            }
        }
        NSLayoutConstraint.activate([
            titleLbl.topAnchor.constraint(equalTo: card.topAnchor, constant: 16),
            titleLbl.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
        ])
        return card
    }

    private func makeDetailRow(key: String, value: String) -> UIView {
        let v = UIView(); v.heightAnchor.constraint(equalToConstant: 40).isActive = true
        let kLbl = UILabel(); kLbl.text = key; kLbl.font = .systemFont(ofSize: 13); kLbl.textColor = .secondaryLabel
        kLbl.translatesAutoresizingMaskIntoConstraints = false
        let vLbl = UILabel(); vLbl.text = value; vLbl.font = .systemFont(ofSize: 13, weight: .semibold)
        vLbl.textColor = .label; vLbl.textAlignment = .right
        vLbl.translatesAutoresizingMaskIntoConstraints = false
        v.addSubview(kLbl); v.addSubview(vLbl)
        NSLayoutConstraint.activate([
            kLbl.leadingAnchor.constraint(equalTo: v.leadingAnchor),
            kLbl.centerYAnchor.constraint(equalTo: v.centerYAnchor),
            vLbl.trailingAnchor.constraint(equalTo: v.trailingAnchor),
            vLbl.centerYAnchor.constraint(equalTo: v.centerYAnchor),
            vLbl.leadingAnchor.constraint(equalTo: kLbl.trailingAnchor, constant: 8),
        ])
        return v
    }

    private func makeRemindersCard() -> UIView {
        let card = UIView(); card.backgroundColor = .systemBackground; card.layer.cornerRadius = 16
        card.layer.shadowColor = UIColor.black.cgColor; card.layer.shadowOpacity = 0.07
        card.layer.shadowOffset = CGSize(width: 0, height: 2); card.layer.shadowRadius = 8
        let titleLbl = UILabel(); titleLbl.text = "Reminders"; titleLbl.font = .boldSystemFont(ofSize: 15)
        titleLbl.translatesAutoresizingMaskIntoConstraints = false; card.addSubview(titleLbl)
        let reminders = [
            ("1 day before",      UIColor.systemOrange),
            ("2 hours before",    UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)),
            ("30 minutes before", UIColor.systemGreen),
        ]
        var prevAnchor = titleLbl.bottomAnchor; var prevConst: CGFloat = 12
        for (i, (label, color)) in reminders.enumerated() {
            let row = makeReminderRow(label: label, color: color)
            row.translatesAutoresizingMaskIntoConstraints = false; card.addSubview(row)
            NSLayoutConstraint.activate([
                row.topAnchor.constraint(equalTo: prevAnchor, constant: prevConst),
                row.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
                row.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
            ])
            if i == reminders.count - 1 {
                row.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -16).isActive = true
            }
            prevAnchor = row.bottomAnchor; prevConst = 8
        }
        NSLayoutConstraint.activate([
            titleLbl.topAnchor.constraint(equalTo: card.topAnchor, constant: 16),
            titleLbl.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
        ])
        return card
    }

    private func makeReminderRow(label: String, color: UIColor) -> UIView {
        let v = UIView(); v.heightAnchor.constraint(equalToConstant: 36).isActive = true
        let dot = UIView(); dot.backgroundColor = color; dot.layer.cornerRadius = 5
        dot.translatesAutoresizingMaskIntoConstraints = false
        let lbl = UILabel(); lbl.text = label; lbl.font = .systemFont(ofSize: 14)
        lbl.translatesAutoresizingMaskIntoConstraints = false
        let onLbl = UILabel(); onLbl.text = "Active"; onLbl.font = .systemFont(ofSize: 12, weight: .semibold)
        onLbl.textColor = .systemGreen; onLbl.translatesAutoresizingMaskIntoConstraints = false
        v.addSubview(dot); v.addSubview(lbl); v.addSubview(onLbl)
        NSLayoutConstraint.activate([
            dot.leadingAnchor.constraint(equalTo: v.leadingAnchor),
            dot.centerYAnchor.constraint(equalTo: v.centerYAnchor),
            dot.widthAnchor.constraint(equalToConstant: 10),
            dot.heightAnchor.constraint(equalToConstant: 10),
            lbl.leadingAnchor.constraint(equalTo: dot.trailingAnchor, constant: 10),
            lbl.centerYAnchor.constraint(equalTo: v.centerYAnchor),
            onLbl.trailingAnchor.constraint(equalTo: v.trailingAnchor),
            onLbl.centerYAnchor.constraint(equalTo: v.centerYAnchor),
        ])
        return v
    }
}
