import UIKit

class LoginViewController: UIViewController {

    // MARK: - Properties
    private let accentColor = UIColor(red: 0.22, green: 0.49, blue: 1.0, alpha: 1)

    private let emailTextField    = UITextField()
    private let passwordTextField = UITextField()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        navigationController?.navigationBar.isHidden = true
        buildUI()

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

    override var preferredStatusBarStyle: UIStatusBarStyle { .darkContent }

    // MARK: - Keyboard Avoidance
    @objc private func keyboardWillShow(_ notification: Notification) {
        guard
            let info    = notification.userInfo,
            let kbFrame = (info[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue
        else { return }
        guard view.frame.origin.y == 0 else { return }
        UIView.animate(withDuration: 0.25) {
            self.view.frame.origin.y = -(kbFrame.height / 3)
        }
    }

    @objc private func keyboardWillHide(_ notification: Notification) {
        UIView.animate(withDuration: 0.25) {
            self.view.frame.origin.y = 0
        }
    }

    // MARK: - Build UI
    private func buildUI() {

        let logoContainer = UIView()
        logoContainer.backgroundColor    = accentColor
        logoContainer.layer.cornerRadius = 10
        logoContainer.translatesAutoresizingMaskIntoConstraints = false

        let logoIcon = UIImageView(image: UIImage(systemName: "cross.circle.fill"))
        logoIcon.tintColor   = .white
        logoIcon.contentMode = .scaleAspectFit
        logoIcon.translatesAutoresizingMaskIntoConstraints = false
        logoContainer.addSubview(logoIcon)

        let appNameLabel = UILabel()
        appNameLabel.text      = "SkylersDoctorClinicApp"
        appNameLabel.font      = .systemFont(ofSize: 18, weight: .bold)
        appNameLabel.textColor = accentColor
        appNameLabel.translatesAutoresizingMaskIntoConstraints = false

        let logoStack = UIStackView(arrangedSubviews: [logoContainer, appNameLabel])
        logoStack.axis      = .horizontal
        logoStack.spacing   = 8
        logoStack.alignment = .center
        logoStack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(logoStack)

        let titleLabel = UILabel()
        titleLabel.text      = "Welcome back"
        titleLabel.font      = .systemFont(ofSize: 28, weight: .bold)
        titleLabel.textColor = .label
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(titleLabel)

        let subtitleLabel = UILabel()
        subtitleLabel.text      = "Sign in to continue to your account"
        subtitleLabel.font      = .systemFont(ofSize: 15)
        subtitleLabel.textColor = .secondaryLabel
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(subtitleLabel)

        // ── Email field ───────────────────────────────────────────
        let emailLabel = makeFieldLabel("Email address")
        view.addSubview(emailLabel)

        styleTextField(emailTextField,
                       placeholder: "your@email.com",
                       keyboardType: .emailAddress,
                       isSecure: false)
        emailTextField.translatesAutoresizingMaskIntoConstraints = false
        emailTextField.isUserInteractionEnabled = true
        view.addSubview(emailTextField)

        // ── Password field ────────────────────────────────────────
        let passwordLabel = makeFieldLabel("Password")
        view.addSubview(passwordLabel)

        styleTextField(passwordTextField,
                       placeholder: "••••••••",
                       keyboardType: .default,
                       isSecure: true)
        passwordTextField.translatesAutoresizingMaskIntoConstraints = false
        passwordTextField.isUserInteractionEnabled = true
        view.addSubview(passwordTextField)

        // ── Forgot password ───────────────────────────────────────
        let forgotBtn = UIButton(type: .system)
        forgotBtn.setTitle("Forgot password?", for: .normal)
        forgotBtn.titleLabel?.font           = .systemFont(ofSize: 14, weight: .semibold)
        forgotBtn.setTitleColor(accentColor, for: .normal)
        forgotBtn.contentHorizontalAlignment = .right
        forgotBtn.translatesAutoresizingMaskIntoConstraints = false
        // ✅ FIX: wire up the forgot password button
        forgotBtn.addTarget(self, action: #selector(forgotPasswordTapped), for: .touchUpInside)
        view.addSubview(forgotBtn)

        // ── Sign In button ────────────────────────────────────────
        let signInBtn = UIButton(type: .system)
        signInBtn.setTitle("Sign in", for: .normal)
        signInBtn.titleLabel?.font   = .systemFont(ofSize: 16, weight: .bold)
        signInBtn.backgroundColor    = accentColor
        signInBtn.setTitleColor(.white, for: .normal)
        signInBtn.layer.cornerRadius = 14
        signInBtn.clipsToBounds      = true
        signInBtn.translatesAutoresizingMaskIntoConstraints = false
        signInBtn.addTarget(self, action: #selector(loginTapped(_:)), for: .touchUpInside)
        view.addSubview(signInBtn)

        // ── Sign up row ───────────────────────────────────────────
        let noAccountLabel = UILabel()
        noAccountLabel.text      = "Don't have an account? "
        noAccountLabel.font      = .systemFont(ofSize: 14)
        noAccountLabel.textColor = .secondaryLabel

        let signUpBtn = UIButton(type: .system)
        signUpBtn.setTitle("Sign up", for: .normal)
        signUpBtn.titleLabel?.font = .systemFont(ofSize: 14, weight: .bold)
        signUpBtn.setTitleColor(accentColor, for: .normal)
        signUpBtn.addTarget(self, action: #selector(signUpTapped(_:)), for: .touchUpInside)

        let bottomStack = UIStackView(arrangedSubviews: [noAccountLabel, signUpBtn])
        bottomStack.axis      = .horizontal
        bottomStack.spacing   = 0
        bottomStack.alignment = .center
        bottomStack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bottomStack)

        // ── Constraints ───────────────────────────────────────────
        NSLayoutConstraint.activate([
            logoContainer.widthAnchor.constraint(equalToConstant: 36),
            logoContainer.heightAnchor.constraint(equalToConstant: 36),
            logoIcon.centerXAnchor.constraint(equalTo: logoContainer.centerXAnchor),
            logoIcon.centerYAnchor.constraint(equalTo: logoContainer.centerYAnchor),
            logoIcon.widthAnchor.constraint(equalToConstant: 20),
            logoIcon.heightAnchor.constraint(equalToConstant: 20),

            logoStack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 32),
            logoStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 28),

            titleLabel.topAnchor.constraint(equalTo: logoStack.bottomAnchor, constant: 40),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 28),

            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 6),
            subtitleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 28),

            emailLabel.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 36),
            emailLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 28),

            emailTextField.topAnchor.constraint(equalTo: emailLabel.bottomAnchor, constant: 8),
            emailTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 28),
            emailTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -28),
            emailTextField.heightAnchor.constraint(equalToConstant: 52),

            passwordLabel.topAnchor.constraint(equalTo: emailTextField.bottomAnchor, constant: 18),
            passwordLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 28),

            passwordTextField.topAnchor.constraint(equalTo: passwordLabel.bottomAnchor, constant: 8),
            passwordTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 28),
            passwordTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -28),
            passwordTextField.heightAnchor.constraint(equalToConstant: 52),

            forgotBtn.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: 10),
            forgotBtn.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -28),

            signInBtn.topAnchor.constraint(equalTo: forgotBtn.bottomAnchor, constant: 32),
            signInBtn.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 28),
            signInBtn.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -28),
            signInBtn.heightAnchor.constraint(equalToConstant: 54),

            bottomStack.topAnchor.constraint(equalTo: signInBtn.bottomAnchor, constant: 22),
            bottomStack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
        ])
    }

    // MARK: - Helpers
    private func makeFieldLabel(_ text: String) -> UILabel {
        let l = UILabel()
        l.text      = text
        l.font      = .systemFont(ofSize: 12, weight: .semibold)
        l.textColor = .secondaryLabel
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }

    private func styleTextField(_ tf: UITextField,
                                 placeholder: String,
                                 keyboardType: UIKeyboardType,
                                 isSecure: Bool) {
        tf.placeholder            = placeholder
        tf.keyboardType           = keyboardType
        tf.isSecureTextEntry      = isSecure
        tf.autocapitalizationType = .none
        tf.autocorrectionType     = .no
        tf.font                   = .systemFont(ofSize: 15)
        tf.backgroundColor        = UIColor(red: 0.97, green: 0.97, blue: 0.97, alpha: 1)
        tf.layer.cornerRadius     = 13
        tf.layer.borderWidth      = 1.5
        tf.layer.borderColor      = UIColor(red: 0.90, green: 0.90, blue: 0.92, alpha: 1).cgColor
        tf.clipsToBounds          = true
        tf.isUserInteractionEnabled = true

        let paddingLeft  = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 1))
        tf.leftView      = paddingLeft
        tf.leftViewMode  = .always

        let paddingRight = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 1))
        tf.rightView     = paddingRight
        tf.rightViewMode = .always
    }

    // MARK: - Actions
    @objc private func loginTapped(_ sender: Any) {
        guard
            let email    = emailTextField.text,    !email.isEmpty,
            let password = passwordTextField.text, !password.isEmpty
        else {
            showAlert(title: "Missing Fields", message: "Please enter your email and password.")
            return
        }

        let savedEmail    = UserDefaults.standard.string(forKey: "user_email")    ?? ""
        let savedPassword = UserDefaults.standard.string(forKey: "user_password") ?? ""

        if email == savedEmail && password == savedPassword {
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let mainVC     = storyboard.instantiateViewController(withIdentifier: "HomeScreenViewController")
            navigationController?.setViewControllers([mainVC], animated: true)
        } else {
            showAlert(title: "Invalid Credentials",
                      message: "The email or password you entered is incorrect.")
        }
    }

    @objc private func signUpTapped(_ sender: Any) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let signUpVC   = storyboard.instantiateViewController(withIdentifier: "SignUpViewController")
        navigationController?.pushViewController(signUpVC, animated: true)
    }


    @objc private func forgotPasswordTapped() {
        let alert = UIAlertController(
            title: "Reset Password",
            message: "Enter your email and we'll send you a reset link.",
            preferredStyle: .alert)
        alert.addTextField { tf in
            tf.placeholder            = "your@email.com"
            tf.keyboardType           = .emailAddress
            tf.autocapitalizationType = .none
        }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Send", style: .default) { [weak alert, weak self] _ in
            guard let self = self else { return }
            let enteredEmail = alert?.textFields?.first?.text ?? ""
            let savedEmail   = UserDefaults.standard.string(forKey: "user_email") ?? ""
            let message = enteredEmail == savedEmail
                ? "If that email is registered, a reset link has been sent."
                : "No account found with that email."
            let confirm = UIAlertController(
                title: "Reset Password",
                message: message,
                preferredStyle: .alert)
            confirm.addAction(UIAlertAction(title: "OK", style: .default))
            self.present(confirm, animated: true)
        })
        present(alert, animated: true)
    }

    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
