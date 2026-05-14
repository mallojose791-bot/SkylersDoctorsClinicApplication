import UIKit

class EditProfileViewController: UIViewController {

    private let accent = UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)

    private var fullNameField: UITextField!
    private var birthdayField: UITextField!
    private var phoneField:    UITextField!
    private var emailField:    UITextField!

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Edit Profile"
        view.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 1.0, alpha: 1)

        let backBtn = UIBarButtonItem(
            image: UIImage(systemName: "chevron.left"),
            style: .plain, target: self, action: #selector(goBack)
        )
        backBtn.tintColor = accent
        navigationItem.leftBarButtonItem = backBtn

        buildUI()
        loadCurrentProfile()
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        view.endEditing(true)
    }

    @objc private func goBack() {
        navigationController?.popViewController(animated: true)
    }


    private func loadCurrentProfile() {
        fullNameField.text = UserDefaults.standard.string(forKey: "user_fullname") ?? ""
        birthdayField.text = UserDefaults.standard.string(forKey: "user_birthday") ?? ""
        phoneField.text    = UserDefaults.standard.string(forKey: "user_phone")    ?? ""
        emailField.text    = UserDefaults.standard.string(forKey: "user_email")    ?? ""
    }

    // MARK: - Build UI
    private func buildUI() {
        let scroll = UIScrollView()
        scroll.showsVerticalScrollIndicator = false
        scroll.keyboardDismissMode = .interactive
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

        // ── Avatar card ──────────────────────────────────────────
        let avatarCard = UIView()
        avatarCard.backgroundColor    = accent
        avatarCard.layer.cornerRadius = 20
        avatarCard.translatesAutoresizingMaskIntoConstraints = false
        content.addSubview(avatarCard)

        let avatarBg = UIView()
        avatarBg.backgroundColor    = UIColor.white.withAlphaComponent(0.2)
        avatarBg.layer.cornerRadius = 40
        avatarBg.layer.borderWidth  = 2
        avatarBg.layer.borderColor  = UIColor.white.withAlphaComponent(0.5).cgColor
        avatarBg.translatesAutoresizingMaskIntoConstraints = false
        avatarCard.addSubview(avatarBg)

        let initialsLabel = UILabel()
        let name  = UserDefaults.standard.string(forKey: "user_fullname") ?? ""
        let parts = name.split(separator: " ")
        initialsLabel.text          = parts.prefix(2).compactMap { $0.first }.map(String.init).joined()
        initialsLabel.font          = .boldSystemFont(ofSize: 26)
        initialsLabel.textColor     = .white
        initialsLabel.textAlignment = .center
        initialsLabel.translatesAutoresizingMaskIntoConstraints = false
        avatarBg.addSubview(initialsLabel)

        let cameraBtn = UIButton(type: .system)
        cameraBtn.setImage(UIImage(systemName: "camera.circle.fill"), for: .normal)
        cameraBtn.tintColor = .white
        cameraBtn.translatesAutoresizingMaskIntoConstraints = false
        avatarCard.addSubview(cameraBtn)

        NSLayoutConstraint.activate([
            avatarCard.topAnchor.constraint(equalTo: content.topAnchor, constant: 20),
            avatarCard.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 16),
            avatarCard.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -16),
            avatarCard.heightAnchor.constraint(equalToConstant: 120),
            avatarBg.centerXAnchor.constraint(equalTo: avatarCard.centerXAnchor),
            avatarBg.centerYAnchor.constraint(equalTo: avatarCard.centerYAnchor),
            avatarBg.widthAnchor.constraint(equalToConstant: 80),
            avatarBg.heightAnchor.constraint(equalToConstant: 80),
            initialsLabel.centerXAnchor.constraint(equalTo: avatarBg.centerXAnchor),
            initialsLabel.centerYAnchor.constraint(equalTo: avatarBg.centerYAnchor),
            cameraBtn.trailingAnchor.constraint(equalTo: avatarBg.trailingAnchor, constant: 4),
            cameraBtn.bottomAnchor.constraint(equalTo: avatarBg.bottomAnchor, constant: 4),
            cameraBtn.widthAnchor.constraint(equalToConstant: 28),
            cameraBtn.heightAnchor.constraint(equalToConstant: 28),
        ])

        // ── Personal Information section ─────────────────────────
        let personalLbl = makeSectionLabel("Personal information")
        content.addSubview(personalLbl)

        let (nameRow,  nameField)  = makeFormRow(label: "Full name:", placeholder: "Jose Mallo",     isSecure: false, keyboardType: .default)
        let (bdRow,    bdField)    = makeFormRow(label: "Birthday:",  placeholder: "MM / DD / YYYY", isSecure: false, keyboardType: .numbersAndPunctuation)
        let (phoneRow, phField)    = makeFormRow(label: "Phone:",     placeholder: "09__ ___ ____",  isSecure: false, keyboardType: .phonePad)
        fullNameField = nameField
        birthdayField = bdField
        phoneField    = phField
        [nameRow, bdRow, phoneRow].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            content.addSubview($0)
        }

        // ── Account Credentials section ──────────────────────────
        let credLbl = makeSectionLabel("Account credentials")
        content.addSubview(credLbl)

        let (emailRow, emField) = makeFormRow(label: "Email:", placeholder: "your@email.com", isSecure: false, keyboardType: .emailAddress)
        emailField = emField
        emailRow.translatesAutoresizingMaskIntoConstraints = false
        content.addSubview(emailRow)

        // ── Save button ──────────────────────────────────────────
        let saveBtn = UIButton(type: .system)
        saveBtn.setTitle("Save Changes", for: .normal)
        saveBtn.titleLabel?.font = .boldSystemFont(ofSize: 16)
        saveBtn.backgroundColor  = accent
        saveBtn.setTitleColor(.white, for: .normal)
        saveBtn.layer.cornerRadius = 16
        saveBtn.clipsToBounds      = true
        saveBtn.translatesAutoresizingMaskIntoConstraints = false
        saveBtn.addTarget(self, action: #selector(saveTapped), for: .touchUpInside)
        content.addSubview(saveBtn)

        NSLayoutConstraint.activate([
            // Personal section label
            personalLbl.topAnchor.constraint(equalTo: avatarCard.bottomAnchor, constant: 24),
            personalLbl.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 20),

            // Full name
            nameRow.topAnchor.constraint(equalTo: personalLbl.bottomAnchor, constant: 10),
            nameRow.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 16),
            nameRow.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -16),
            nameRow.heightAnchor.constraint(equalToConstant: 52),

            // Birthday
            bdRow.topAnchor.constraint(equalTo: nameRow.bottomAnchor, constant: 8),
            bdRow.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 16),
            bdRow.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -16),
            bdRow.heightAnchor.constraint(equalToConstant: 52),

            // Phone
            phoneRow.topAnchor.constraint(equalTo: bdRow.bottomAnchor, constant: 8),
            phoneRow.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 16),
            phoneRow.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -16),
            phoneRow.heightAnchor.constraint(equalToConstant: 52),

            // Credentials section label
            credLbl.topAnchor.constraint(equalTo: phoneRow.bottomAnchor, constant: 24),
            credLbl.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 20),

            // Email
            emailRow.topAnchor.constraint(equalTo: credLbl.bottomAnchor, constant: 10),
            emailRow.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 16),
            emailRow.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -16),
            emailRow.heightAnchor.constraint(equalToConstant: 52),

            // Save button
            saveBtn.topAnchor.constraint(equalTo: emailRow.bottomAnchor, constant: 32),
            saveBtn.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 16),
            saveBtn.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -16),
            saveBtn.heightAnchor.constraint(equalToConstant: 56),
            saveBtn.bottomAnchor.constraint(equalTo: content.bottomAnchor, constant: -30),
        ])
    }

    // MARK: - Helpers
    private func makeSectionLabel(_ text: String) -> UILabel {
        let l = UILabel()
        l.text      = text
        l.font      = .systemFont(ofSize: 12, weight: .medium)
        l.textColor = .secondaryLabel
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }

    private func makeFormRow(label: String, placeholder: String,
                             isSecure: Bool, keyboardType: UIKeyboardType) -> (UIView, UITextField) {
        let container = UIView()
        container.backgroundColor    = UIColor(red: 0.95, green: 0.96, blue: 0.98, alpha: 1)
        container.layer.cornerRadius = 12
        container.clipsToBounds      = true
        container.isUserInteractionEnabled = true
        container.translatesAutoresizingMaskIntoConstraints = false

        let lbl = UILabel()
        lbl.text      = label
        lbl.font      = .systemFont(ofSize: 13)
        lbl.textColor = .secondaryLabel
        lbl.translatesAutoresizingMaskIntoConstraints = false

        let field = UITextField()
        field.placeholder            = placeholder
        field.font                   = .systemFont(ofSize: 14, weight: .medium)
        field.isSecureTextEntry      = isSecure
        field.keyboardType           = keyboardType
        field.autocapitalizationType = keyboardType == .emailAddress ? .none : .words
        field.autocorrectionType     = .no
        field.borderStyle            = .none
        field.translatesAutoresizingMaskIntoConstraints = false

        container.addSubview(lbl)
        container.addSubview(field)

        NSLayoutConstraint.activate([
            lbl.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            lbl.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            lbl.widthAnchor.constraint(equalToConstant: 76),
            field.leadingAnchor.constraint(equalTo: lbl.trailingAnchor, constant: 8),
            field.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            field.topAnchor.constraint(equalTo: container.topAnchor),
            field.bottomAnchor.constraint(equalTo: container.bottomAnchor),
        ])
        return (container, field)
    }

    // MARK: - Save
    @objc private func saveTapped() {
        guard
            let name  = fullNameField.text, !name.isEmpty,
            let email = emailField.text,    !email.isEmpty
        else {
            let alert = UIAlertController(
                title: "Missing Info",
                message: "Full name and email are required.",
                preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            return
        }

       
        UserDefaults.standard.set(name,                        forKey: "user_fullname")
        UserDefaults.standard.set(email,                       forKey: "user_email")
        UserDefaults.standard.set(phoneField.text    ?? "",    forKey: "user_phone")
        UserDefaults.standard.set(birthdayField.text ?? "",    forKey: "user_birthday")

        let alert = UIAlertController(
            title: "Saved!",
            message: "Your profile has been updated.",
            preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default) { [weak self] _ in
            self?.navigationController?.popViewController(animated: true)
        })
        present(alert, animated: true)
    }
}
