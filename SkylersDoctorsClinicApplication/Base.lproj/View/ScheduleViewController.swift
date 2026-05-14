import UIKit

class ScheduleViewController: UIViewController {

    private let accentColor = UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)
    private var currentMonth = Date()
    private var selectedDate: Date?
    private var calendarDays: [Date?] = []
    private var upcomingAppointments: [BookedAppointment] = []
    private var upcomingTableHeight: NSLayoutConstraint!

    private let availableDoctors: [Doctor] = [
        Doctor(initials: "JD", fullName: "Dr. J. Dela Cueva",  specialty: "Cardiology",     rating: 5.0, color: .systemTeal),
        Doctor(initials: "AR", fullName: "Dr. Andrea Reyes",   specialty: "Cardiology",     rating: 4.9, color: .systemPink),
        Doctor(initials: "JC", fullName: "Dr. J. Carl Montes", specialty: "Radiology",      rating: 4.8, color: .systemGreen),
        Doctor(initials: "LS", fullName: "Dr. L. Santos",      specialty: "Operating Room", rating: 4.7, color: .systemPurple),
        Doctor(initials: "MR", fullName: "Dr. M. Rodriguez",   specialty: "General",        rating: 4.6, color: .systemBlue),
        Doctor(initials: "BG", fullName: "Dr. B. Garcia",      specialty: "General",        rating: 4.5, color: .systemOrange),
        Doctor(initials: "KA", fullName: "Dr. K. Aquino",      specialty: "Radiology",      rating: 4.4, color: .systemIndigo),
        Doctor(initials: "MT", fullName: "Dr. M. Tan",         specialty: "General",        rating: 4.3, color: .systemRed),
    ]

    // MARK: - UI Components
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
        l.text = "Schedule"
        l.font = .boldSystemFont(ofSize: 28)
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let subtitleLabel: UILabel = {
        let l = UILabel()
        l.text = "Pick a date to book an appointment"
        l.font = .systemFont(ofSize: 14)
        l.textColor = .secondaryLabel
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let calendarCard: UIView = {
        let v = UIView()
        v.backgroundColor = .systemBackground
        v.layer.cornerRadius = 20
        v.layer.shadowColor  = UIColor.black.cgColor
        v.layer.shadowOpacity = 0.07
        v.layer.shadowOffset  = CGSize(width: 0, height: 2)
        v.layer.shadowRadius  = 10
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let monthLabel: UILabel = {
        let l = UILabel()
        l.font = .boldSystemFont(ofSize: 17)
        l.textAlignment = .center
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let prevBtn: UIButton = {
        let b = UIButton(type: .system)
        b.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        b.translatesAutoresizingMaskIntoConstraints = false
        return b
    }()

    private let nextBtn: UIButton = {
        let b = UIButton(type: .system)
        b.setImage(UIImage(systemName: "chevron.right"), for: .normal)
        b.translatesAutoresizingMaskIntoConstraints = false
        return b
    }()

    private let weekdayStack: UIStackView = {
        let s = UIStackView()
        s.axis = .horizontal
        s.distribution = .fillEqually
        s.translatesAutoresizingMaskIntoConstraints = false
        return s
    }()

    private let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.minimumInteritemSpacing = 0
        layout.minimumLineSpacing = 4
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .clear
        cv.isScrollEnabled = false
        cv.translatesAutoresizingMaskIntoConstraints = false
        return cv
    }()

    private let infoLabel: UILabel = {
        let l = UILabel()
        l.text = "Tap a date to see available doctors"
        l.font = .systemFont(ofSize: 14)
        l.textColor = .secondaryLabel
        l.textAlignment = .center
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let upcomingLabel: UILabel = {
        let l = UILabel()
        l.text = "My Upcoming Appointments"
        l.font = .boldSystemFont(ofSize: 18)
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let upcomingTable: UITableView = {
        let tv = UITableView()
        tv.separatorStyle = .none
        tv.backgroundColor = .clear
        tv.isScrollEnabled = false
        tv.translatesAutoresizingMaskIntoConstraints = false
        return tv
    }()

    private let noAppointmentsLabel: UILabel = {
        let l = UILabel()
        l.text = "No upcoming appointments"
        l.font = .systemFont(ofSize: 14)
        l.textColor = .tertiaryLabel
        l.textAlignment = .center
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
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
        buildCalendar() 

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(reloadUpcoming),
            name: .appointmentsUpdated,
            object: nil
        )
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.navigationBar.isHidden = false
        reloadUpcoming()
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    @objc private func goBack() {
        navigationController?.popViewController(animated: true)
    }

    // MARK: - Setup UI
    private func setupUI() {
        ["S","M","T","W","T","F","S"].forEach {
            let l = UILabel()
            l.text = $0
            l.font = .systemFont(ofSize: 12, weight: .semibold)
            l.textColor = .secondaryLabel
            l.textAlignment = .center
            weekdayStack.addArrangedSubview(l)
        }

        prevBtn.tintColor = accentColor
        nextBtn.tintColor = accentColor
        prevBtn.addTarget(self, action: #selector(prevMonth), for: .touchUpInside)
        nextBtn.addTarget(self, action: #selector(nextMonth), for: .touchUpInside)

        collectionView.dataSource = self
        collectionView.delegate   = self
        collectionView.register(ScheduleCalendarCell.self, forCellWithReuseIdentifier: "ScheduleCalCell")

        upcomingTable.dataSource = self
        upcomingTable.delegate   = self
        upcomingTable.register(UpcomingAppointmentCell.self, forCellReuseIdentifier: "UpcomingCell")

        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        [headerLabel, subtitleLabel, calendarCard,
         infoLabel, upcomingLabel, upcomingTable,
         noAppointmentsLabel].forEach { contentView.addSubview($0) }
        [prevBtn, monthLabel, nextBtn,
         weekdayStack, collectionView].forEach { calendarCard.addSubview($0) }

        upcomingTableHeight = upcomingTable.heightAnchor.constraint(equalToConstant: 0)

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

            subtitleLabel.topAnchor.constraint(equalTo: headerLabel.bottomAnchor, constant: 4),
            subtitleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),

            calendarCard.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 16),
            calendarCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            calendarCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),

            prevBtn.topAnchor.constraint(equalTo: calendarCard.topAnchor, constant: 16),
            prevBtn.leadingAnchor.constraint(equalTo: calendarCard.leadingAnchor, constant: 12),
            prevBtn.widthAnchor.constraint(equalToConstant: 30),
            prevBtn.heightAnchor.constraint(equalToConstant: 30),

            monthLabel.centerXAnchor.constraint(equalTo: calendarCard.centerXAnchor),
            monthLabel.centerYAnchor.constraint(equalTo: prevBtn.centerYAnchor),

            nextBtn.trailingAnchor.constraint(equalTo: calendarCard.trailingAnchor, constant: -12),
            nextBtn.centerYAnchor.constraint(equalTo: prevBtn.centerYAnchor),
            nextBtn.widthAnchor.constraint(equalToConstant: 30),
            nextBtn.heightAnchor.constraint(equalToConstant: 30),

            weekdayStack.topAnchor.constraint(equalTo: prevBtn.bottomAnchor, constant: 12),
            weekdayStack.leadingAnchor.constraint(equalTo: calendarCard.leadingAnchor, constant: 8),
            weekdayStack.trailingAnchor.constraint(equalTo: calendarCard.trailingAnchor, constant: -8),
            weekdayStack.heightAnchor.constraint(equalToConstant: 24),

            collectionView.topAnchor.constraint(equalTo: weekdayStack.bottomAnchor, constant: 6),
            collectionView.leadingAnchor.constraint(equalTo: calendarCard.leadingAnchor, constant: 8),
            collectionView.trailingAnchor.constraint(equalTo: calendarCard.trailingAnchor, constant: -8),
            collectionView.heightAnchor.constraint(equalToConstant: 240),
            collectionView.bottomAnchor.constraint(equalTo: calendarCard.bottomAnchor, constant: -12),

            infoLabel.topAnchor.constraint(equalTo: calendarCard.bottomAnchor, constant: 16),
            infoLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            infoLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),

            upcomingLabel.topAnchor.constraint(equalTo: infoLabel.bottomAnchor, constant: 24),
            upcomingLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),

            noAppointmentsLabel.topAnchor.constraint(equalTo: upcomingLabel.bottomAnchor, constant: 16),
            noAppointmentsLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),

            upcomingTable.topAnchor.constraint(equalTo: upcomingLabel.bottomAnchor, constant: 10),
            upcomingTable.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            upcomingTable.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            upcomingTableHeight,

            contentView.bottomAnchor.constraint(equalTo: upcomingTable.bottomAnchor, constant: 30),
        ])
    }

    private func buildCalendar() {
        let fmt = DateFormatter()
        fmt.dateFormat = "MMMM yyyy"
        monthLabel.text = fmt.string(from: currentMonth)

        let cal = Calendar.current
        var comps = cal.dateComponents([.year, .month], from: currentMonth)
        comps.day = 1
        let firstDay = cal.date(from: comps)!
        let weekday  = cal.component(.weekday, from: firstDay) - 1
        let daysInMonth = cal.range(of: .day, in: .month, for: currentMonth)!.count

        calendarDays = Array(repeating: nil, count: weekday)
        for d in 1...daysInMonth {
            comps.day = d
            calendarDays.append(cal.date(from: comps))
        }
        collectionView.reloadData()
    }

    @objc private func reloadUpcoming() {
        upcomingAppointments = AppointmentManager.shared.upcoming()
        upcomingTable.reloadData()
        let count = upcomingAppointments.count
        upcomingTableHeight.constant = CGFloat(count) * 100
        noAppointmentsLabel.isHidden = count > 0
        upcomingTable.isHidden = count == 0
        UIView.animate(withDuration: 0.2) { self.view.layoutIfNeeded() }
    }

    @objc private func prevMonth() {
        currentMonth = Calendar.current.date(byAdding: .month, value: -1, to: currentMonth)!
        buildCalendar()
    }

    @objc private func nextMonth() {
        currentMonth = Calendar.current.date(byAdding: .month, value: 1, to: currentMonth)!
        buildCalendar()
    }

    // MARK: - Randomized Doctors Per Date
    static func doctorsForDate(_ date: Date, from doctors: [Doctor]) -> [Doctor] {
        let calendar = Calendar.current
        let day   = calendar.component(.day,   from: date)
        let month = calendar.component(.month, from: date)
        let year  = calendar.component(.year,  from: date)
        let seed  = day + (month * 31) + (year * 365)
        var rng   = SeededGenerator(seed: UInt64(seed))
        let count = Int.random(in: 3...5, using: &rng)
        return Array(doctors.shuffled(using: &rng).prefix(count))
    }
}

// MARK: - CollectionView
extension ScheduleViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {

    func collectionView(_ cv: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        calendarDays.count
    }

    func collectionView(_ cv: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = cv.dequeueReusableCell(withReuseIdentifier: "ScheduleCalCell", for: indexPath) as! ScheduleCalendarCell
        let date       = calendarDays[indexPath.item]
        let cal        = Calendar.current
        let isSelected = date.map { cal.isDate($0, inSameDayAs: selectedDate ?? .distantPast) } ?? false
        let isToday    = date.map { cal.isDateInToday($0) } ?? false
        let isPast     = date.map { cal.compare($0, to: Date(), toGranularity: .day) == .orderedAscending } ?? false
        cell.configure(date: date, isSelected: isSelected, isToday: isToday, isPast: isPast, accent: accentColor)
        return cell
    }

    func collectionView(_ cv: UICollectionView, layout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        CGSize(width: cv.bounds.width / 7, height: 34)
    }

    func collectionView(_ cv: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let date = calendarDays[indexPath.item] else { return }
        let cal = Calendar.current
        guard cal.compare(date, to: Date(), toGranularity: .day) != .orderedAscending else { return }

        selectedDate = date
        collectionView.reloadData()

        let fmt = DateFormatter()
        fmt.dateFormat = "MMM d, yyyy"
        let dateStr = fmt.string(from: date)
        infoLabel.text = "Available doctors for \(dateStr)"

        let vc = DoctorSelectionViewController()
        vc.selectedDate = dateStr
        vc.doctors = ScheduleViewController.doctorsForDate(date, from: availableDoctors)
        vc.onBooked = { [weak self] in
            self?.reloadUpcoming()
            self?.infoLabel.text = "Tap a date to see available doctors"
            self?.selectedDate = nil
            self?.collectionView.reloadData()
        }
        navigationController?.pushViewController(vc, animated: true)
    }
}

// MARK: - TableView
extension ScheduleViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tv: UITableView, numberOfRowsInSection section: Int) -> Int {
        upcomingAppointments.count
    }

    func tableView(_ tv: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tv.dequeueReusableCell(withIdentifier: "UpcomingCell", for: indexPath) as! UpcomingAppointmentCell
        cell.configure(with: upcomingAppointments[indexPath.row], accent: UIColor.systemBlue)
        return cell
    }

    func tableView(_ tv: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat { 100 }

    func tableView(_ tv: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let appt = upcomingAppointments[indexPath.row]

        let cancelAction = UIContextualAction(style: .destructive, title: "Cancel") { [weak self] _, _, done in
            AppointmentManager.shared.updateStatus(id: appt.id, status: "Cancelled")
            self?.reloadUpcoming()
            done(true)
        }
        cancelAction.backgroundColor = UIColor(red: 0.95, green: 0.3, blue: 0.3, alpha: 1)

        let confirmAction = UIContextualAction(style: .normal, title: "Confirm") { [weak self] _, _, done in
            AppointmentManager.shared.simulateConfirm(id: appt.id)
            self?.reloadUpcoming()
            done(true)
        }
        confirmAction.backgroundColor = UIColor(red: 0.1, green: 0.7, blue: 0.4, alpha: 1)

        return UISwipeActionsConfiguration(actions: [cancelAction, confirmAction])
    }
}

// MARK: - ScheduleCalendarCell
class ScheduleCalendarCell: UICollectionViewCell {

    private let circle: UIView = {
        let v = UIView()
        v.layer.cornerRadius = 15
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let dayLabel: UILabel = {
        let l = UILabel()
        l.font = .systemFont(ofSize: 14, weight: .medium)
        l.textAlignment = .center
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.addSubview(circle)
        contentView.addSubview(dayLabel)
        NSLayoutConstraint.activate([
            circle.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            circle.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            circle.widthAnchor.constraint(equalToConstant: 30),
            circle.heightAnchor.constraint(equalToConstant: 30),
            dayLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            dayLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
        ])
    }
    required init?(coder: NSCoder) { fatalError() }

    func configure(date: Date?, isSelected: Bool, isToday: Bool, isPast: Bool, accent: UIColor) {
        guard let date = date else { dayLabel.text = nil; circle.backgroundColor = .clear; return }
        dayLabel.text = "\(Calendar.current.component(.day, from: date))"
        if isSelected {
            circle.backgroundColor = accent
            dayLabel.textColor = .white
        } else if isToday {
            circle.backgroundColor = accent.withAlphaComponent(0.15)
            dayLabel.textColor = accent
        } else if isPast {
            circle.backgroundColor = .clear
            dayLabel.textColor = .tertiaryLabel
        } else {
            circle.backgroundColor = .clear
            dayLabel.textColor = .label
        }
    }
}



// MARK: - DoctorSelectionViewController
class DoctorSelectionViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    var selectedDate = ""
    var doctors: [Doctor] = []
    var onBooked: (() -> Void)?

    private let accent = UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)

    private let tableView: UITableView = {
        let tv = UITableView()
        tv.separatorStyle = .none
        tv.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 1.0, alpha: 1)
        tv.translatesAutoresizingMaskIntoConstraints = false
        return tv
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Available Doctors"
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
        tableView.register(DoctorPickCell.self, forCellReuseIdentifier: "DoctorPickCell")
        tableView.contentInset = UIEdgeInsets(top: 8, left: 0, bottom: 20, right: 0)

        let banner = UIView()
        banner.backgroundColor = accent
        let lbl = UILabel()
        lbl.text = "📅  \(selectedDate)"
        lbl.font = .boldSystemFont(ofSize: 15)
        lbl.textColor = .white
        lbl.translatesAutoresizingMaskIntoConstraints = false
        banner.addSubview(lbl)
        banner.frame = CGRect(x: 0, y: 0, width: 0, height: 50)
        NSLayoutConstraint.activate([
            lbl.centerYAnchor.constraint(equalTo: banner.centerYAnchor),
            lbl.leadingAnchor.constraint(equalTo: banner.leadingAnchor, constant: 20),
        ])
        tableView.tableHeaderView = banner
    }

    func tableView(_ tv: UITableView, numberOfRowsInSection s: Int) -> Int { doctors.count }

    func tableView(_ tv: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tv.dequeueReusableCell(withIdentifier: "DoctorPickCell", for: indexPath) as! DoctorPickCell
        cell.configure(with: doctors[indexPath.row])
        return cell
    }

    func tableView(_ tv: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat { 90 }

    func tableView(_ tv: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = TimeSelectionViewController()
        vc.selectedDate = selectedDate
        vc.doctor       = doctors[indexPath.row]
        vc.onBooked     = onBooked
        navigationController?.pushViewController(vc, animated: true)
    }
}

// MARK: - DoctorPickCell
class DoctorPickCell: UITableViewCell {

    private let card: UIView = {
        let v = UIView(); v.backgroundColor = .systemBackground
        v.layer.cornerRadius = 16
        v.layer.shadowColor = UIColor.black.cgColor
        v.layer.shadowOpacity = 0.06
        v.layer.shadowOffset = CGSize(width: 0, height: 2)
        v.layer.shadowRadius = 6
        v.translatesAutoresizingMaskIntoConstraints = false; return v
    }()

    private let avatar: UIView = {
        let v = UIView(); v.layer.cornerRadius = 26
        v.translatesAutoresizingMaskIntoConstraints = false; return v
    }()

    private let initLbl: UILabel = {
        let l = UILabel(); l.font = .boldSystemFont(ofSize: 18)
        l.textAlignment = .center
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()

    private let nameLbl: UILabel = {
        let l = UILabel(); l.font = .boldSystemFont(ofSize: 15)
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()

    private let specLbl: UILabel = {
        let l = UILabel(); l.font = .systemFont(ofSize: 12); l.textColor = .secondaryLabel
        l.translatesAutoresizingMaskIntoConstraints = false; return l
    }()

    private let ratingLbl: UILabel = {
        let l = UILabel(); l.font = .systemFont(ofSize: 12, weight: .medium)
        l.translatesAutoresizingMaskIntoConstraints = false; return l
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
        avatar.addSubview(initLbl)
        [avatar, nameLbl, specLbl, ratingLbl, chevron].forEach { card.addSubview($0) }
        NSLayoutConstraint.activate([
            card.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 6),
            card.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            card.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            card.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -6),
            avatar.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 14),
            avatar.centerYAnchor.constraint(equalTo: card.centerYAnchor),
            avatar.widthAnchor.constraint(equalToConstant: 52),
            avatar.heightAnchor.constraint(equalToConstant: 52),
            initLbl.centerXAnchor.constraint(equalTo: avatar.centerXAnchor),
            initLbl.centerYAnchor.constraint(equalTo: avatar.centerYAnchor),
            nameLbl.leadingAnchor.constraint(equalTo: avatar.trailingAnchor, constant: 12),
            nameLbl.topAnchor.constraint(equalTo: card.topAnchor, constant: 18),
            nameLbl.trailingAnchor.constraint(equalTo: chevron.leadingAnchor, constant: -8),
            specLbl.leadingAnchor.constraint(equalTo: nameLbl.leadingAnchor),
            specLbl.topAnchor.constraint(equalTo: nameLbl.bottomAnchor, constant: 3),
            ratingLbl.leadingAnchor.constraint(equalTo: nameLbl.leadingAnchor),
            ratingLbl.topAnchor.constraint(equalTo: specLbl.bottomAnchor, constant: 3),
            chevron.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -14),
            chevron.centerYAnchor.constraint(equalTo: card.centerYAnchor),
            chevron.widthAnchor.constraint(equalToConstant: 14),
            chevron.heightAnchor.constraint(equalToConstant: 14),
        ])
    }
    required init?(coder: NSCoder) { fatalError() }

    func configure(with d: Doctor) {
        initLbl.text = d.initials; initLbl.textColor = d.color
        avatar.backgroundColor = d.color.withAlphaComponent(0.15)
        nameLbl.text = d.fullName; specLbl.text = d.specialty
        ratingLbl.text = "⭐️ \(String(format: "%.1f", d.rating))"
    }
}

// MARK: - TimeSelectionViewController
class TimeSelectionViewController: UIViewController {

    var selectedDate = ""
    var doctor: Doctor?
    var onBooked: (() -> Void)?

    private let accent = UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)
    private var selectedTime: String?
    private var timeButtons: [UIButton] = []

    private let slots = [
        "08:00 AM","09:00 AM","10:00 AM","11:00 AM",
        "01:00 PM","02:00 PM","03:00 PM","04:00 PM",
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Select Time"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 1.0, alpha: 1)
        navigationItem.largeTitleDisplayMode = .never
        buildUI()
    }

    private func buildUI() {
        let scroll = UIScrollView()
        scroll.translatesAutoresizingMaskIntoConstraints = false
        let content = UIView()
        content.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scroll)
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

        let docCard = makeDoctorSummaryCard()
        docCard.translatesAutoresizingMaskIntoConstraints = false
        content.addSubview(docCard)

        let timeTitleLbl = UILabel()
        timeTitleLbl.text = "Select Time Slot"
        timeTitleLbl.font = .boldSystemFont(ofSize: 18)
        timeTitleLbl.translatesAutoresizingMaskIntoConstraints = false
        content.addSubview(timeTitleLbl)

        let grid = UIView()
        grid.translatesAutoresizingMaskIntoConstraints = false
        content.addSubview(grid)
        timeButtons = []

        for (i, slot) in slots.enumerated() {
            let btn = UIButton(type: .system)
            btn.setTitle(slot, for: .normal)
            btn.titleLabel?.font = .systemFont(ofSize: 14, weight: .semibold)
            btn.backgroundColor = .systemBackground
            btn.setTitleColor(.label, for: .normal)
            btn.layer.cornerRadius = 14
            btn.layer.borderWidth  = 1.5
            btn.layer.borderColor  = UIColor.systemGray5.cgColor
            btn.layer.shadowColor  = UIColor.black.cgColor
            btn.layer.shadowOpacity = 0.05
            btn.layer.shadowOffset  = CGSize(width: 0, height: 1)
            btn.layer.shadowRadius  = 4
            btn.tag = i
            btn.translatesAutoresizingMaskIntoConstraints = false
            btn.addTarget(self, action: #selector(slotTapped(_:)), for: .touchUpInside)
            grid.addSubview(btn)
            timeButtons.append(btn)
        }

        for (i, btn) in timeButtons.enumerated() {
            let isLeft = i % 2 == 0
            let rowAbove: UIButton? = i >= 2 ? timeButtons[i - 2] : nil
            NSLayoutConstraint.activate([
                btn.topAnchor.constraint(
                    equalTo: rowAbove?.bottomAnchor ?? grid.topAnchor,
                    constant: rowAbove != nil ? 12 : 0),
                isLeft
                    ? btn.leadingAnchor.constraint(equalTo: grid.leadingAnchor)
                    : btn.leadingAnchor.constraint(equalTo: grid.centerXAnchor, constant: 6),
                isLeft
                    ? btn.trailingAnchor.constraint(equalTo: grid.centerXAnchor, constant: -6)
                    : btn.trailingAnchor.constraint(equalTo: grid.trailingAnchor),
                btn.heightAnchor.constraint(equalToConstant: 52),
            ])
        }
        let lastLeft = timeButtons[timeButtons.count - 2]
        grid.bottomAnchor.constraint(equalTo: lastLeft.bottomAnchor).isActive = true

        let confirmBtn = UIButton(type: .system)
        confirmBtn.setTitle("Confirm Booking", for: .normal)
        confirmBtn.titleLabel?.font = .boldSystemFont(ofSize: 17)
        confirmBtn.backgroundColor = accent
        confirmBtn.setTitleColor(.white, for: .normal)
        confirmBtn.layer.cornerRadius = 16
        confirmBtn.translatesAutoresizingMaskIntoConstraints = false
        confirmBtn.addTarget(self, action: #selector(confirmTapped), for: .touchUpInside)
        content.addSubview(confirmBtn)

        NSLayoutConstraint.activate([
            docCard.topAnchor.constraint(equalTo: content.topAnchor, constant: 20),
            docCard.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 16),
            docCard.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -16),
            timeTitleLbl.topAnchor.constraint(equalTo: docCard.bottomAnchor, constant: 28),
            timeTitleLbl.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 20),
            grid.topAnchor.constraint(equalTo: timeTitleLbl.bottomAnchor, constant: 14),
            grid.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 16),
            grid.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -16),
            confirmBtn.topAnchor.constraint(equalTo: grid.bottomAnchor, constant: 30),
            confirmBtn.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 16),
            confirmBtn.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -16),
            confirmBtn.heightAnchor.constraint(equalToConstant: 56),
            confirmBtn.bottomAnchor.constraint(equalTo: content.bottomAnchor, constant: -30),
        ])
    }

    private func makeDoctorSummaryCard() -> UIView {
        guard let doc = doctor else { return UIView() }
        let card = UIView()
        card.backgroundColor = .systemBackground
        card.layer.cornerRadius = 20
        card.layer.shadowColor   = UIColor.black.cgColor
        card.layer.shadowOpacity = 0.07
        card.layer.shadowOffset  = CGSize(width: 0, height: 2)
        card.layer.shadowRadius  = 10

        let av = UIView(); av.backgroundColor = doc.color.withAlphaComponent(0.15)
        av.layer.cornerRadius = 32; av.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(av)

        let il = UILabel(); il.text = doc.initials; il.font = .boldSystemFont(ofSize: 22)
        il.textColor = doc.color; il.textAlignment = .center
        il.translatesAutoresizingMaskIntoConstraints = false; av.addSubview(il)

        let nl = UILabel(); nl.text = doc.fullName; nl.font = .boldSystemFont(ofSize: 17)
        nl.translatesAutoresizingMaskIntoConstraints = false; card.addSubview(nl)

        let sl = UILabel(); sl.text = doc.specialty; sl.font = .systemFont(ofSize: 13)
        sl.textColor = .secondaryLabel
        sl.translatesAutoresizingMaskIntoConstraints = false; card.addSubview(sl)

        let dl = UILabel(); dl.text = "📅  \(selectedDate)"; dl.font = .systemFont(ofSize: 13, weight: .medium)
        dl.textColor = accent; dl.translatesAutoresizingMaskIntoConstraints = false; card.addSubview(dl)

        NSLayoutConstraint.activate([
            av.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            av.centerYAnchor.constraint(equalTo: card.centerYAnchor),
            av.widthAnchor.constraint(equalToConstant: 64),
            av.heightAnchor.constraint(equalToConstant: 64),
            il.centerXAnchor.constraint(equalTo: av.centerXAnchor),
            il.centerYAnchor.constraint(equalTo: av.centerYAnchor),
            nl.leadingAnchor.constraint(equalTo: av.trailingAnchor, constant: 14),
            nl.topAnchor.constraint(equalTo: card.topAnchor, constant: 20),
            sl.leadingAnchor.constraint(equalTo: nl.leadingAnchor),
            sl.topAnchor.constraint(equalTo: nl.bottomAnchor, constant: 4),
            dl.leadingAnchor.constraint(equalTo: nl.leadingAnchor),
            dl.topAnchor.constraint(equalTo: sl.bottomAnchor, constant: 4),
            dl.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -20),
        ])
        return card
    }

    @objc private func slotTapped(_ sender: UIButton) {
        selectedTime = slots[sender.tag]
        timeButtons.forEach {
            $0.backgroundColor = .systemBackground
            $0.setTitleColor(.label, for: .normal)
            $0.layer.borderColor = UIColor.systemGray5.cgColor
        }
        sender.backgroundColor = accent
        sender.setTitleColor(.white, for: .normal)
        sender.layer.borderColor = accent.cgColor
    }

    @objc private func confirmTapped() {
        guard let time = selectedTime else {
            let a = UIAlertController(title: "Select Time", message: "Please pick a time slot.", preferredStyle: .alert)
            a.addAction(UIAlertAction(title: "OK", style: .default))
            present(a, animated: true); return
        }
        guard let doc = doctor else { return }

        let appt = BookedAppointment.create(
            doctorName: doc.fullName,
            doctorInitials: doc.initials,
            specialty: doc.specialty,
            date: selectedDate,
            time: time,
            location: "In-person"
        )
        AppointmentManager.shared.save(appt)

        let a = UIAlertController(
            title: "Booking Submitted! 🎉",
            message: "Your appointment with \(doc.fullName)\non \(selectedDate) at \(time)\nis now Pending confirmation.",
            preferredStyle: .alert)
        a.addAction(UIAlertAction(title: "Done", style: .default) { [weak self] _ in
            self?.navigationController?.popToRootViewController(animated: true)
            self?.onBooked?()
        })
        present(a, animated: true)
    }
}

// MARK: - SeededGenerator
struct SeededGenerator: RandomNumberGenerator {
    private var state: UInt64
    init(seed: UInt64) {
        self.state = seed &+ 6364136223846793005
    }
    mutating func next() -> UInt64 {
        state = state &* 6364136223846793005 &+ 1442695040888963407
        return state
    }
}
