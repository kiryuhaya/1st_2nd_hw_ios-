//
//  FstViewController.swift
//  firstHW
//
//  Created by kirill on 31.01.2026.
//

import UIKit

class FstViewController: UIViewController, NameDelegate {

    private let helloLabel: UILabel = {
        let label = UILabel()
        label.text = "Hello"
        label.font = .systemFont(ofSize: 24)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let openButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("ввести имя", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white

        view.addSubview(helloLabel)
        view.addSubview(openButton)

        openButton.addTarget(self, action: #selector(openSecondVC), for: .allEvents)

        NSLayoutConstraint.activate([
            helloLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            helloLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),

            openButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            openButton.topAnchor.constraint(equalTo: helloLabel.bottomAnchor, constant: 20)
        ])
    }

    @objc private func openSecondVC() {
        let vc = ScndViewController()
        vc.delegate = self
        present(vc, animated: true)
    }

    func didEnterName(_ name: String) {
        helloLabel.text = "Hello \(name)"
    }
}
