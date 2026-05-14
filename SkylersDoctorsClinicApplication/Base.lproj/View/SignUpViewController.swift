import UIKit

class SignUpViewController: UIViewController {

    // MARK: - Properties
    private var fullNameField: UITextField?
    private var birthdayField: UITextField?
    private var phoneField:    UITextField?
    private var emailField:    UITextField?
    private var passwordField: UITextField?

    private var scrollView: UIScrollView!  

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)
        navigationItem.hidesBackButton = true
        buildUI()

        // Keyboard avoidance
        NotificationCenter.default.addObserver(self,
            selector: #selector(keyboardWillShow(_:)),
            name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self,
            selector: #selector(keyboardWillHide(_:)),
            name: UIResponder.keyboardWillHideNotification, object: nil)
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        view.endEditing(true)
    }

    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }

    // MARK: - Keyboard Avoidance
    @objc private func keyboardWillShow(_ notification: Notification) {
        guard
            let info    = notification.userInfo,
            let kbFrame = (info[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue
        else { return }
        let inset = UIEdgeInsets(top: 0, left: 0, bottom: kbFrame.height + 24, right: 0)
        scrollView.contentInset        = inset
        scrollView.scrollIndicatorInsets = inset
    }

    @objc private func keyboardWillHide(_ notification: Notification) {
        scrollView.contentInset          = .zero
        scrollView.scrollIndicatorInsets = .zero
    }

    // MARK: - Build UI
    private func buildUI() {

        // ── Brand row (blue background area) ─────────────────────
        let iconBg = UIView()
        iconBg.backgroundColor    = UIColor.white.withAlphaComponent(0.2)
        iconBg.layer.cornerRadius = 10
        iconBg.translatesAutoresizingMaskIntoConstraints = false

        let iconImg = UIImageView(image: UIImage(systemName: "cross.circle.fill"))
        iconImg.tintColor    = .white
        iconImg.contentMode  = .scaleAspectFit
        iconImg.translatesAutoresizingMaskIntoConstraints = false
        iconBg.addSubview(iconImg)

        let appLbl = UILabel()
        appLbl.text      = "SkylersDoctorClinicApp"
        appLbl.font      = UIFont.systemFont(ofSize: 14, weight: .semibold)
        appLbl.textColor = .white

        let brandRow = UIStackView(arrangedSubviews: [iconBg, appLbl])
        brandRow.axis      = .horizontal
        brandRow.spacing   = 8
        brandRow.alignment = .center
        brandRow.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(brandRow)

        // ── White card ────────────────────────────────────────────
        let card = UIView()
        card.backgroundColor          = .systemBackground
        card.layer.cornerRadius       = 28
        card.layer.maskedCorners      = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        card.clipsToBounds            = true
        card.isUserInteractionEnabled = true   
        card.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(card)

        NSLayoutConstraint.activate([
            iconBg.widthAnchor.constraint(equalToConstant: 32),
            iconBg.heightAnchor.constraint(equalToConstant: 32),
            iconImg.centerXAnchor.constraint(equalTo: iconBg.centerXAnchor),
            iconImg.centerYAnchor.constraint(equalTo: iconBg.centerYAnchor),
            iconImg.widthAnchor.constraint(equalToConstant: 18),
            iconImg.heightAnchor.constraint(equalToConstant: 18),

            brandRow.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            brandRow.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),

            card.topAnchor.constraint(equalTo: brandRow.bottomAnchor, constant: 16),
            card.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            card.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            card.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])

        // ── Scroll view inside card ───────────────────────────────
        scrollView = UIScrollView()
        scrollView.showsVerticalScrollIndicator = false
        scrollView.backgroundColor              = .systemBackground
        scrollView.isUserInteractionEnabled     = true
        scrollView.keyboardDismissMode          = .interactive
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(scrollView)

        let contentView = UIView()
        contentView.isUserInteractionEnabled = true
        contentView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: card.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: card.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: card.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: card.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
        ])

        setupForm(in: contentView)
    }

    // MARK: - Form
    private func setupForm(in parent: UIView) {

        // Title
        let titleLbl = UILabel()
        titleLbl.text      = "Create your Account"
        titleLbl.font      = UIFont.systemFont(ofSize: 22, weight: .bold)
        titleLbl.textColor = .label
        titleLbl.translatesAutoresizingMaskIntoConstraints = false
        parent.addSubview(titleLbl)

        // Subtitle
        let subtitleLbl = UILabel()
        subtitleLbl.text      = "Fill in your details to get started"
        subtitleLbl.font      = UIFont.systemFont(ofSize: 13)
        subtitleLbl.textColor = .secondaryLabel
        subtitleLbl.translatesAutoresizingMaskIntoConstraints = false
        parent.addSubview(subtitleLbl)

        // Progress bar
        let progressStack = makeProgressBar(step: 1, total: 3)
        progressStack.translatesAutoresizingMaskIntoConstraints = false
        parent.addSubview(progressStack)

        // Personal info section
        let personalLbl = makeSectionLabel("Personal information")
        parent.addSubview(personalLbl)

        let (fullNameRow, fnField) = makeFormRow(label: "Full name:",  placeholder: "Jose Mallo",     isSecure: false, keyboardType: .default)
        let (birthdayRow, bdField) = makeFormRow(label: "Birthday:",   placeholder: "MM / DD / YYYY", isSecure: false, keyboardType: .numbersAndPunctuation)
        let (phoneRow,    phField) = makeFormRow(label: "Phone:",      placeholder: "___ ___ ____",   isSecure: false, keyboardType: .phonePad)
        fullNameField = fnField
        birthdayField = bdField
        phoneField    = phField
        parent.addSubview(fullNameRow)
        parent.addSubview(birthdayRow)
        parent.addSubview(phoneRow)

        // Credentials section
        let credLbl = makeSectionLabel("Account credentials")
        parent.addSubview(credLbl)

        let (emailRow,    emField) = makeFormRow(label: "Email:",    placeholder: "your@email.com", isSecure: false, keyboardType: .emailAddress)
        let (passwordRow, pwField) = makeFormRow(label: "Password:", placeholder: "••••••••",       isSecure: true,  keyboardType: .default)
        emailField    = emField
        passwordField = pwField
        parent.addSubview(emailRow)
        parent.addSubview(passwordRow)

        // Continue button
        let continueBtn = UIButton(type: .system)
        continueBtn.setTitle("Continue", for: .normal)
        continueBtn.titleLabel?.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
        continueBtn.backgroundColor  = UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)
        continueBtn.setTitleColor(.white, for: .normal)
        continueBtn.layer.cornerRadius = 16
        continueBtn.clipsToBounds      = true
        continueBtn.translatesAutoresizingMaskIntoConstraints = false
        continueBtn.addTarget(self, action: #selector(handleContinue), for: .touchUpInside)
        parent.addSubview(continueBtn)

        // Already have account row
        let alreadyLbl = UILabel()
        alreadyLbl.text      = "Already have an account?"
        alreadyLbl.font      = UIFont.systemFont(ofSize: 13)
        alreadyLbl.textColor = .secondaryLabel

        let signInBtn = UIButton(type: .system)
        signInBtn.setTitle("Sign in", for: .normal)
        signInBtn.titleLabel?.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
        signInBtn.setTitleColor(UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1), for: .normal)
        signInBtn.addTarget(self, action: #selector(handleSignIn), for: .touchUpInside)

        let bottomRow = UIStackView(arrangedSubviews: [alreadyLbl, signInBtn])
        bottomRow.axis      = .horizontal
        bottomRow.spacing   = 4
        bottomRow.alignment = .center
        bottomRow.translatesAutoresizingMaskIntoConstraints = false
        parent.addSubview(bottomRow)

        NSLayoutConstraint.activate([
            titleLbl.topAnchor.constraint(equalTo: parent.topAnchor, constant: 24),
            titleLbl.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: 24),

            subtitleLbl.topAnchor.constraint(equalTo: titleLbl.bottomAnchor, constant: 4),
            subtitleLbl.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: 24),

            progressStack.topAnchor.constraint(equalTo: subtitleLbl.bottomAnchor, constant: 12),
            progressStack.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: 24),
            progressStack.trailingAnchor.constraint(equalTo: parent.trailingAnchor, constant: -24),
            progressStack.heightAnchor.constraint(equalToConstant: 4),

            personalLbl.topAnchor.constraint(equalTo: progressStack.bottomAnchor, constant: 20),
            personalLbl.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: 20),

            fullNameRow.topAnchor.constraint(equalTo: personalLbl.bottomAnchor, constant: 10),
            fullNameRow.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: 16),
            fullNameRow.trailingAnchor.constraint(equalTo: parent.trailingAnchor, constant: -16),
            fullNameRow.heightAnchor.constraint(equalToConstant: 52),

            birthdayRow.topAnchor.constraint(equalTo: fullNameRow.bottomAnchor, constant: 8),
            birthdayRow.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: 16),
            birthdayRow.trailingAnchor.constraint(equalTo: parent.trailingAnchor, constant: -16),
            birthdayRow.heightAnchor.constraint(equalToConstant: 52),

            phoneRow.topAnchor.constraint(equalTo: birthdayRow.bottomAnchor, constant: 8),
            phoneRow.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: 16),
            phoneRow.trailingAnchor.constraint(equalTo: parent.trailingAnchor, constant: -16),
            phoneRow.heightAnchor.constraint(equalToConstant: 52),

            credLbl.topAnchor.constraint(equalTo: phoneRow.bottomAnchor, constant: 20),
            credLbl.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: 20),

            emailRow.topAnchor.constraint(equalTo: credLbl.bottomAnchor, constant: 10),
            emailRow.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: 16),
            emailRow.trailingAnchor.constraint(equalTo: parent.trailingAnchor, constant: -16),
            emailRow.heightAnchor.constraint(equalToConstant: 52),

            passwordRow.topAnchor.constraint(equalTo: emailRow.bottomAnchor, constant: 8),
            passwordRow.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: 16),
            passwordRow.trailingAnchor.constraint(equalTo: parent.trailingAnchor, constant: -16),
            passwordRow.heightAnchor.constraint(equalToConstant: 52),

            continueBtn.topAnchor.constraint(equalTo: passwordRow.bottomAnchor, constant: 28),
            continueBtn.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: 16),
            continueBtn.trailingAnchor.constraint(equalTo: parent.trailingAnchor, constant: -16),
            continueBtn.heightAnchor.constraint(equalToConstant: 56),

            bottomRow.topAnchor.constraint(equalTo: continueBtn.bottomAnchor, constant: 16),
            bottomRow.centerXAnchor.constraint(equalTo: parent.centerXAnchor),
            bottomRow.bottomAnchor.constraint(equalTo: parent.bottomAnchor, constant: -30),
        ])
    }

    // MARK: - Helpers
    private func makeProgressBar(step: Int, total: Int) -> UIStackView {
        let stack = UIStackView()
        stack.axis         = .horizontal
        stack.spacing      = 6
        stack.distribution = .fillEqually
        for i in 1...total {
            let bar = UIView()
            bar.backgroundColor  = i <= step
                ? UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)
                : UIColor.systemGray4
            bar.layer.cornerRadius = 2
            stack.addArrangedSubview(bar)
        }
        return stack
    }

    private func makeSectionLabel(_ text: String) -> UILabel {
        let l = UILabel()
        l.text      = text
        l.font      = UIFont.systemFont(ofSize: 12, weight: .medium)
        l.textColor = .secondaryLabel
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }

    private func makeFormRow(label: String, placeholder: String,
                             isSecure: Bool, keyboardType: UIKeyboardType) -> (UIView, UITextField) {

        let container = UIView()
        container.backgroundColor         = UIColor(red: 0.95, green: 0.96, blue: 0.98, alpha: 1)
        container.layer.cornerRadius      = 12
        container.clipsToBounds           = true
        container.isUserInteractionEnabled = true
        container.translatesAutoresizingMaskIntoConstraints = false

        let lbl = UILabel()
        lbl.text                    = label
        lbl.font                    = UIFont.systemFont(ofSize: 13)
        lbl.textColor               = .secondaryLabel
        lbl.isUserInteractionEnabled = false
        lbl.translatesAutoresizingMaskIntoConstraints = false

        let field = UITextField()
        field.placeholder             = placeholder
        field.font                    = UIFont.systemFont(ofSize: 14, weight: .medium)
        field.isSecureTextEntry       = isSecure
        field.keyboardType            = keyboardType
        field.autocapitalizationType  = keyboardType == .emailAddress ? .none : .words
        field.autocorrectionType      = .no
        field.borderStyle             = .none
        field.isUserInteractionEnabled = true
        field.translatesAutoresizingMaskIntoConstraints = false

        container.addSubview(lbl)
        container.addSubview(field)

        NSLayoutConstraint.activate([
            lbl.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            lbl.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            lbl.widthAnchor.constraint(equalToConstant: 76),

            field.leadingAnchor.constraint(equalTo: lbl.trailingAnchor, constant: 8),
            field.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            field.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            field.topAnchor.constraint(equalTo: container.topAnchor),
            field.bottomAnchor.constraint(equalTo: container.bottomAnchor),
        ])

        return (container, field)
    }

    // MARK: - Actions
    @objc private func handleContinue() {
        guard
            let fullName = fullNameField?.text, !fullName.isEmpty,
            let birthday = birthdayField?.text, !birthday.isEmpty,
            let phone    = phoneField?.text,    !phone.isEmpty,
            let email    = emailField?.text,    !email.isEmpty,
            let password = passwordField?.text, !password.isEmpty
        else {
            let alert = UIAlertController(
                title: "Missing Information",
                message: "Please fill in all fields before continuing.",
                preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            return
        }

        UserDefaults.standard.set(fullName, forKey: "user_fullname")
        UserDefaults.standard.set(birthday, forKey: "user_birthday")
        UserDefaults.standard.set(phone,    forKey: "user_phone")
        UserDefaults.standard.set(email,    forKey: "user_email")
        UserDefaults.standard.set(password, forKey: "user_password")

        navigationController?.pushViewController(AlarmSetupViewController(), animated: true)
    }

    @objc private func handleSignIn() {
        navigationController?.popViewController(animated: true)
    }
}
