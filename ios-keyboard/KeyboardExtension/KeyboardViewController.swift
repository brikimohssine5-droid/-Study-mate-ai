import UIKit

final class KeyboardViewController: UIInputViewController {
    private var isArabic = true
    private let root = UIStackView()
    private let rows: [[String]] = [
        ["ض","ص","ث","ق","ف","غ","ع","ه","خ","ح","ج"],
        ["ش","س","ي","ب","ل","ا","ت","ن","م","ك","ط"],
        ["ئ","ء","ؤ","ر","لا","ى","ة","و","ز","ظ","د"]
    ]
    private let frenchRows: [[String]] = [
        ["a","z","e","r","t","y","u","i","o","p"],
        ["q","s","d","f","g","h","j","k","l","m"],
        ["w","x","c","v","b","n"]
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 0.12, green: 0.13, blue: 0.15, alpha: 1)
        root.axis = .vertical
        root.spacing = 9
        root.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(root)
        NSLayoutConstraint.activate([
            root.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 4),
            root.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -4),
            root.topAnchor.constraint(equalTo: view.topAnchor, constant: 8),
            root.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -8),
            view.heightAnchor.constraint(equalToConstant: 320)
        ])
        rebuild()
    }

    private func rebuild() {
        root.arrangedSubviews.forEach { root.removeArrangedSubview($0); $0.removeFromSuperview() }
        addRow(["1","2","3","4","5","6","7","8","9","0"], font: .systemFont(ofSize: 17))
        (isArabic ? rows : frenchRows).forEach { addRow($0, font: .systemFont(ofSize: 20)) }
        let bottom = UIStackView()
        bottom.axis = .horizontal
        bottom.spacing = 5
        bottom.distribution = .fillEqually
        bottom.addArrangedSubview(makeKey("⇧", color: .darkGray) { })
        bottom.addArrangedSubview(makeKey("⌫", color: .darkGray) { self.textDocumentProxy.deleteBackward() })
        bottom.addArrangedSubview(makeKey(isArabic ? "English" : "العربية", color: .systemBlue) {
            self.isArabic.toggle(); self.rebuild()
        })
        bottom.addArrangedSubview(makeKey("🌐", color: .darkGray) { self.advanceToNextInputMode() })
        root.addArrangedSubview(bottom)
        let controls = UIStackView()
        controls.axis = .horizontal
        controls.spacing = 5
        controls.distribution = .fillEqually
        controls.addArrangedSubview(makeKey("١٢٣", color: .darkGray) { })
        controls.addArrangedSubview(makeKey("،", color: .darkGray) { self.textDocumentProxy.insertText("،") })
        controls.addArrangedSubview(makeKey("مسافة", color: .darkGray) { self.textDocumentProxy.insertText(" ") })
        controls.addArrangedSubview(makeKey(".", color: .darkGray) { self.textDocumentProxy.insertText(".") })
        controls.addArrangedSubview(makeKey("↵", color: .systemBlue) { self.textDocumentProxy.insertText("\n") })
        root.addArrangedSubview(controls)
    }

    private func addRow(_ titles: [String], font: UIFont) {
        let row = UIStackView()
        row.axis = .horizontal
        row.spacing = 4
        row.distribution = .fillEqually
        titles.forEach { title in row.addArrangedSubview(makeKey(title, color: .secondarySystemBackground, font: font) { self.textDocumentProxy.insertText(title) }) }
        root.addArrangedSubview(row)
    }

    private func makeKey(_ title: String, color: UIColor, font: UIFont = .systemFont(ofSize: 17), action: @escaping () -> Void) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = font
        button.backgroundColor = color
        button.layer.cornerRadius = 6
        button.heightAnchor.constraint(equalToConstant: 42).isActive = true
        button.addAction(UIAction { _ in action() }, for: .touchUpInside)
        return button
    }
}
