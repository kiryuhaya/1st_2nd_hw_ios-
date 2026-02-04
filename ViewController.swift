import UIKit

class ViewController: UIViewController {

    let titleLabel = UILabel()

    let imageView = UIImageView()

    let images = ["image1", "image2", "image3"]
    var currentIndex = 0

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white
        setupTitleLabel()
        setupImageView()
        setupButtons()
        updateImage()
    }

    func setupTitleLabel() {
        titleLabel.text = "лучшие фото приколы"
        titleLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 0

        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(titleLabel)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 15),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabel.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.9)
        ])
    }

    func setupImageView() {
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        view.addSubview(imageView)

        NSLayoutConstraint.activate([
            imageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            imageView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 15),
            imageView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.3),
            imageView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.9)
        ])
    }

    func setupButtons() {
        let prevButton = UIButton(type: .system)
        let nextButton = UIButton(type: .system)
        let memeButton = UIButton(type: .system)


        prevButton.setTitle("<- назад", for: .normal)
        nextButton.setTitle("дальше ->", for: .normal)
        memeButton.setTitle("использовать мемапи", for: .normal)

        prevButton.addTarget(self, action: #selector(prevImage), for: .touchUpInside)
        nextButton.addTarget(self, action: #selector(nextImage), for: .touchUpInside)
        memeButton.addTarget(self, action: #selector(loadMeme), for: .touchUpInside)


        let stack = UIStackView(arrangedSubviews: [prevButton, nextButton])
        stack.axis = .horizontal
        stack.spacing = 40
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 15),
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
        let mainStack = UIStackView(arrangedSubviews: [stack, memeButton])
        mainStack.axis = .vertical
        mainStack.spacing = 15
        mainStack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(mainStack)

        NSLayoutConstraint.activate([
            mainStack.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 15),
            mainStack.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    func updateImage() {
        imageView.image = UIImage(named: images[currentIndex])
    }

    func loadImage(from url: URL) {
        let task = URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data = data,
                  let image = UIImage(data: data) else { return }

            DispatchQueue.main.async {
                self.imageView.image = image
            }
        }

        task.resume()
    }

    @objc func nextImage() {
        currentIndex = (currentIndex + 1) % images.count
        updateImage()
    }

    @objc func prevImage() {
        currentIndex = (currentIndex - 1 + images.count) % images.count
        updateImage()
    }

    @objc func loadMeme() {
        let urlString = "https://meme-api.com/gimme"
        guard let url = URL(string: urlString) else { return }

        let task = URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                print("Ошибка:", error)
                return
            }

            guard let data = data else { return }

            do {
                let json = try JSONSerialization.jsonObject(with: data) as? [String: Any]
                guard let imageUrlString = json?["url"] as? String,
                      let imageUrl = URL(string: imageUrlString) else { return }

                self.loadImage(from: imageUrl)

            } catch {
                print("ошибка джисона", error)
            }
        }

        task.resume()
    }
}

