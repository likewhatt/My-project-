
import UIKit

final class KeyboardViewController: UIInputViewController {

    private var autoAlpha = false
    private let menuButton = UIButton(type: .system)
    private let statusLabel = UILabel()
    private let keyboardStack = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupKeyboard()
    }

    private func setupKeyboard() {
        view.backgroundColor = UIColor.black

        let mainStack = UIStackView()
        mainStack.axis = .vertical
        mainStack.spacing = 9
        mainStack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(mainStack)

        NSLayoutConstraint.activate([
            mainStack.topAnchor.constraint(equalTo: view.topAnchor, constant: 8),
            mainStack.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -8),
            mainStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 5),
            mainStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -5)
        ])

        let header = UIStackView()
        header.axis = .horizontal
        header.distribution = .equalSpacing

        statusLabel.text = "My Keyboard"
        statusLabel.textColor = .white
        statusLabel.font = .boldSystemFont(ofSize: 16)

        menuButton.setTitle("•••", for: .normal)
        menuButton.setTitleColor(.systemRed, for: .normal)
        menuButton.titleLabel?.font = .boldSystemFont(ofSize: 25)
        menuButton.addTarget(self, action: #selector(showMenu), for: .touchUpInside)

        header.addArrangedSubview(statusLabel)
        header.addArrangedSubview(menuButton)
        mainStack.addArrangedSubview(header)

        addRow("QWERTYUIOP", to: mainStack)
        addRow("ASDFGHJKL", to: mainStack)
        addRow("ZXCVBNM", to: mainStack)

        let bottom = UIStackView()
        bottom.axis = .horizontal
        bottom.spacing = 5
        bottom.distribution = .fillEqually

        addButton("123", to: bottom, action: #selector(numbers))
        addButton("⌫", to: bottom, action: #selector(backspace))
        addButton("SPACE", to: bottom, action: #selector(space))
        addButton("↵", to: bottom, action: #selector(returnKey))

        mainStack.addArrangedSubview(bottom)
    }

    private func addRow(_ letters: String, to stack: UIStackView) {
        let row = UIStackView()
        row.axis = .horizontal
        row.spacing = 4
        row.distribution = .fillEqually

        for letter in letters {
            addButton(String(letter), to: row, action: #selector(letterPressed(_:)))
        }

        stack.addArrangedSubview(row)
    }

    private func addButton(
        _ title: String,
        to stack: UIStackView,
        action: Selector
    ) {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 17)
        button.backgroundColor = UIColor(
            red: 0.22,
            green: 0.13,
            blue: 0.16,
            alpha: 1
        )
        button.layer.cornerRadius = 7
        button.addTarget(self, action: action, for: .touchUpInside)
        stack.addArrangedSubview(button)
    }

    @objc private func letterPressed(_ sender: UIButton) {
        guard let letter = sender.title(for: .normal) else { return }

        let output = autoAlpha ? letter.lowercased() : letter.lowercased()

        // Insert immediately into the active text field.
        textDocumentProxy.insertText(output)
    }

    @objc private func showMenu() {
        let alert = UIAlertController(
            title: "Keyboard Settings",
            message: "Auto Alpha",
            preferredStyle: .actionSheet
        )

        let toggleTitle = autoAlpha ? "Auto Alpha: ON ✓" : "Auto Alpha: OFF"

        alert.addAction(UIAlertAction(title: toggleTitle, style: .default) {
            [weak self] _ in
            guard let self = self else { return }
            self.autoAlpha.toggle()
            self.statusLabel.text = self.autoAlpha
                ? "Auto Alpha: ON"
                : "My Keyboard"
        })

        alert.addAction(UIAlertAction(title: "Close", style: .cancel))

        if let popover = alert.popoverPresentationController {
            popover.sourceView = menuButton
            popover.sourceRect = menuButton.bounds
        }

        present(alert, animated: true)
    }

    @objc private func backspace() {
        textDocumentProxy.deleteBackward()
    }

    @objc private func space() {
        textDocumentProxy.insertText(" ")
    }

    @objc private func returnKey() {
        textDocumentProxy.insertText("\n")
    }

    @objc private func numbers() {
        // Number layout can be added in the next version.
    }
}
