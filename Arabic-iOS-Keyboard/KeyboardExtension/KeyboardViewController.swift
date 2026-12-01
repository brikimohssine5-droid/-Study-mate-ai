import UIKit

final class KeyboardViewController: UIInputViewController {
    private var isArabic = true
    private var isShifted = false
    private var isSymbols = false
    private let root = UIStackView()

    private let arabicRows: [[String]] = [
        ["ض","ص","ث","ق","ف","غ","ع","ه","خ","ح","ج"],
        ["ش","س","ي","ب","ل","ا","ت","ن","م","ك","ط"],
        ["ئ","ء","ؤ","ر","لا","ى","ة","و","ز","ظ","د"]
    ]

    private let frenchRows: [[String]] = [
        ["a","z","e","r","t","y","u","i","o","p"],
        ["q","s","d","f","g","h","j","k","l","m"],
        ["w","x","c","v","b","n"]
    ]

    private let symbolRows: [[String]] = [
        ["@","#","€","&","*","-","+","(",")","/"],
        ["!","؟",":","؛","٪","\"","،","'","…"],
        ["=","_","[","]","{","}"]
    ]

    private let letterKeyColor = UIColor(red: 0.23, green: 0.26, blue: 0.31, alpha: 1)
    private let utilityKeyColor = UIColor(red: 0.16, green: 0.19, blue: 0.24, alpha: 1)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 0.10, green: 0.12, blue: 0.16, alpha: 1)
        root.axis = .vertical
        root.spacing = 5
        root.distribution = .fill
        root.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(root)
        NSLayoutConstraint.activate([
            root.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 4),
            root.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -4),
            root.topAnchor.constraint(equalTo: view.topAnchor, constant: 6),
            root.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -6),
        ])
        let heightConstraint = view.heightAnchor.constraint(equalToConstant: 330)
        heightConstraint.priority = UILayoutPriority(999)
        heightConstraint.isActive = true
        rebuild()
    }

    private func rebuild() {
        root.arrangedSubviews.forEach {
            root.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }
        addRow(["1","2","3","4","5","6","7","8","9","0"], fontSize: 20, color: utilityKeyColor)

        let displayedRows: [[String]]
        if isSymbols {
            displayedRows = symbolRows
        } else if isArabic {
            displayedRows = arabicRows
        } else {
            displayedRows = frenchRows.map { row in row.map { isShifted ? $0.uppercased() : $0 } }
        }

        let letterSize: CGFloat = isSymbols ? 22 : (isArabic ? 25 : 24)
        displayedRows.forEach { addRow($0, fontSize: letterSize, color: letterKeyColor) }

        let languageRow = UIStackView()
        languageRow.axis = .horizontal
        languageRow.spacing = 5
        languageRow.distribution = .fillEqually
        languageRow.addArrangedSubview(makeKey("⇧", color: (!isArabic && isShifted) ? .systemBlue : utilityKeyColor, fontSize: 20) {
            if !self.isArabic && !self.isSymbols {
                self.isShifted.toggle()
                self.rebuild()
            }
        })
        languageRow.addArrangedSubview(makeKey("⌫", color: utilityKeyColor, fontSize: 22) {
            self.textDocumentProxy.deleteBackward()
        })
        languageRow.addArrangedSubview(makeKey(isArabic ? "English" : "العربية", color: .systemBlue, fontSize: 15) {
            self.isArabic.toggle()
            self.isShifted = false
            self.isSymbols = false
            self.rebuild()
        })
        languageRow.addArrangedSubview(makeKey("🌐", color: utilityKeyColor, fontSize: 19) {
            self.advanceToNextInputMode()
        })
        root.addArrangedSubview(languageRow)

        let controls = UIStackView()
        controls.axis = .horizontal
        controls.spacing = 5
        controls.distribution = .fillEqually
        controls.addArrangedSubview(makeKey(isSymbols ? "ABC" : "١٢٣", color: utilityKeyColor, fontSize: 17) {
            self.isSymbols.toggle()
            self.rebuild()
        })
        controls.addArrangedSubview(makeKey("،", color: utilityKeyColor, fontSize: 22) {
            self.textDocumentProxy.insertText("،")
        })
        controls.addArrangedSubview(makeKey("مسافة", color: utilityKeyColor, fontSize: 14) {
            self.textDocumentProxy.insertText(" ")
        })
        controls.addArrangedSubview(makeKey(".", color: utilityKeyColor, fontSize: 22) {
            self.textDocumentProxy.insertText(".")
        })
        controls.addArrangedSubview(makeKey("↵", color: .systemBlue, fontSize: 22) {
            self.textDocumentProxy.insertText("\n")
        })
        root.addArrangedSubview(controls)
    }

    private func addRow(_ titles: [String], fontSize: CGFloat, color: UIColor) {
        let row = UIStackView()
        row.axis = .horizontal
        row.spacing = 3
        row.distribution = .fillEqually
        titles.forEach { title in
            row.addArrangedSubview(makeKey(title, color: color, fontSize: fontSize) {
                self.textDocumentProxy.insertText(title)
                if self.isShifted && !self.isArabic {
                    self.isShifted = false
                    self.rebuild()
                }
            })
        }
        root.addArrangedSubview(row)
    }

    private func makeKey(_ title: String, color: UIColor, fontSize: CGFloat, action: @escaping () -> Void) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: fontSize, weight: .semibold)
        button.titleLabel?.adjustsFontSizeToFitWidth = true
        button.titleLabel?.minimumScaleFactor = 0.65
        button.titleLabel?.lineBreakMode = .byClipping
        button.backgroundColor = color
        button.layer.cornerRadius = 8
        button.layer.borderWidth = 0.5
        button.layer.borderColor = UIColor.white.withAlphaComponent(0.08).cgColor
        button.heightAnchor.constraint(equalToConstant: 48).isActive = true
        button.accessibilityLabel = title
        button.addAction(UIAction { _ in action() }, for: .touchUpInside)
        return button
    }
}
