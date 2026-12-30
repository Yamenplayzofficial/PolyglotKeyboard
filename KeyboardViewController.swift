import UIKit

final class KeyboardViewController: UIInputViewController {
    private let rootStack = UIStackView()
    private let suggestionLabel = UILabel()
    private var isShifted = true
    private var isSymbols = false

    private let letterRows = [
        Array("qwertyuiop").map(String.init),
        Array("asdfghjkl").map(String.init),
        Array("zxcvbnm").map(String.init)
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        setupKeyboard()
        buildKeyboard()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        view.setNeedsLayout()
    }

    private func setupKeyboard() {
        view.backgroundColor = UIColor(red: 0.91, green: 0.93, blue: 0.96, alpha: 1)

        rootStack.axis = .vertical
        rootStack.spacing = 9
        rootStack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(rootStack)

        NSLayoutConstraint.activate([
            rootStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 4),
            rootStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -4),
            rootStack.topAnchor.constraint(equalTo: view.topAnchor, constant: 8),
            rootStack.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -8)
        ])

        view.heightAnchor.constraint(equalToConstant: 265).isActive = true
    }

    private func buildKeyboard() {
        rootStack.arrangedSubviews.forEach {
            rootStack.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }

        rootStack.addArrangedSubview(makeToolbar())

        if isSymbols {
            addKeyRow(["1","2","3","4","5","6","7","8","9","0"])
            addKeyRow(["@","#","$","%","&","-","+","(",")","/"])
            addKeyRow(["=","*","\"","'",":",";","!","?"])
        } else {
            for (index, row) in letterRows.enumerated() {
                let keys = row.map { isShifted ? $0.uppercased() : $0 }
                if index == 2 {
                    let line = UIStackView()
                    line.axis = .horizontal
                    line.spacing = 5
                    line.distribution = .fillEqually
                    line.addArrangedSubview(makeKey("⇧", kind: .utility) { [weak self] in
                        self?.isShifted.toggle()
                        self?.buildKeyboard()
                    })
                    keys.forEach { key in
                        line.addArrangedSubview(makeKey(key) { [weak self] in
                            self?.insert(key)
                        })
                    }
                    line.addArrangedSubview(makeKey("⌫", kind: .utility) { [weak self] in
                        self?.deleteBackward()
                    })
                    rootStack.addArrangedSubview(line)
                } else {
                    addKeyRow(keys)
                }
            }
        }

        let bottom = UIStackView()
        bottom.axis = .horizontal
        bottom.spacing = 5
        bottom.distribution = .fillEqually
        bottom.addArrangedSubview(makeKey("123", kind: .utility) { [weak self] in
            self?.isSymbols.toggle()
            self?.buildKeyboard()
        })
        bottom.addArrangedSubview(makeKey("🌐", kind: .utility) { [weak self] in
            self?.advanceToNextInputMode()
        })
        bottom.addArrangedSubview(makeKey(",", kind: .utility) { [weak self] in
            self?.insert(",")
        })
        bottom.addArrangedSubview(makeKey("English", kind: .space) { [weak self] in
            self?.insert(" ")
        })
        bottom.addArrangedSubview(makeKey(".", kind: .utility) { [weak self] in
            self?.insert(".")
        })
        bottom.addArrangedSubview(makeKey("↵", kind: .action) { [weak self] in
            self?.insert("\n")
        })
        rootStack.addArrangedSubview(bottom)
    }

    private func makeToolbar() -> UIView {
        let bar = UIStackView()
        bar.axis = .horizontal
        bar.alignment = .center
        bar.distribution = .equalSpacing

        let brand = UILabel()
        brand.text = "Polyglot"
        brand.font = .systemFont(ofSize: 14, weight: .bold)
        brand.textColor = .systemBlue

        let languages = UIButton(type: .system)
        languages.setTitle("EN  ▾", for: .normal)
        languages.titleLabel?.font = .systemFont(ofSize: 13, weight: .semibold)
        languages.addAction(UIAction { [weak self] _ in
            self?.showLanguageNotice()
        }, for: .touchUpInside)

        let translate = UIButton(type: .system)
        translate.setTitle("Translate", for: .normal)
        translate.titleLabel?.font = .systemFont(ofSize: 13, weight: .semibold)
        translate.setImage(UIImage(systemName: "globe"), for: .normal)
        translate.tintColor = .systemBlue
        translate.addAction(UIAction { [weak self] _ in
            self?.showTranslationNotice()
        }, for: .touchUpInside)

        bar.addArrangedSubview(brand)
        bar.addArrangedSubview(languages)
        bar.addArrangedSubview(translate)
        bar.heightAnchor.constraint(equalToConstant: 30).isActive = true
        return bar
    }

    private func addKeyRow(_ titles: [String]) {
        let row = UIStackView()
        row.axis = .horizontal
        row.spacing = 5
        row.distribution = .fillEqually
        titles.forEach { title in
            row.addArrangedSubview(makeKey(title) { [weak self] in
                self?.insert(title)
            })
        }
        rootStack.addArrangedSubview(row)
    }

    private enum KeyKind { case normal, utility, action, space }

    private func makeKey(_ title: String, kind: KeyKind = .normal, action: @escaping () -> Void) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: kind == .space ? 13 : 18, weight: .medium)
        button.setTitleColor(.label, for: .normal)
        button.layer.cornerRadius = 6
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOpacity = 0.08
        button.layer.shadowRadius = 1
        button.layer.shadowOffset = CGSize(width: 0, height: 1)

        switch kind {
        case .normal:
            button.backgroundColor = .secondarySystemBackground
        case .utility:
            button.backgroundColor = UIColor(red: 0.77, green: 0.82, blue: 0.90, alpha: 1)
        case .action:
            button.backgroundColor = .systemBlue
            button.setTitleColor(.white, for: .normal)
        case .space:
            button.backgroundColor = .secondarySystemBackground
        }

        button.heightAnchor.constraint(equalToConstant: 43).isActive = true
        button.addAction(UIAction { _ in action() }, for: .touchUpInside)
        return button
    }

    private func insert(_ text: String) {
        textDocumentProxy.insertText(text)
        if text.count == 1 && text.rangeOfCharacter(from: .letters) != nil {
            isShifted = false
        }
    }

    private func deleteBackward() {
        textDocumentProxy.deleteBackward()
    }

    private func showLanguageNotice() {
        let alert = UIAlertController(
            title: "Language selector",
            message: "More language layouts will be added in the next development stage.",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    private func showTranslationNotice() {
        let alert = UIAlertController(
            title: "Translation",
            message: "The translation service will be connected in the next development stage.",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
