//
//  ScndViewController.swift
//  firstHW
//
//  Created by kirill on 31.01.2026.
//

protocol NameDelegate: AnyObject {
    func didEnterName(_ name: String)
}


import UIKit

class ScndViewController: UIViewController {

    weak var delegate: NameDelegate?

    private let textField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "введите имя"
        tf.borderStyle = .roundedRect
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()

    private let doneButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("готово", for: .normal)
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white

        view.addSubview(textField)
        view.addSubview(doneButton)

        doneButton.addTarget(self, action: #selector(doneTapped), for: .allEvents)

        NSLayoutConstraint.activate([
            textField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            textField.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            doneButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            doneButton.topAnchor.constraint(equalTo: textField.bottomAnchor, constant: 20)
        ])
    }

    @objc private func doneTapped() {
        if let name = textField.text, !name.isEmpty {
            delegate?.didEnterName(name)
        }
        dismiss(animated: true)
    }
}
