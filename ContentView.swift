//
//  ContentView.swift
//  firstHW
//
//  Created by kirill on 31.01.2026.
//


import SwiftUI

struct ContentView: View {

    let images = ["image1", "image2", "image3"]
    @State private var currentIndex = 0
    @State private var loadedImage: UIImage? = nil

    var body: some View {
        VStack(spacing: 15) {

            Text("лучшие фото приколы")
                .font(.system(size: 20, weight: .bold))
                .multilineTextAlignment(.center)
                .padding(.top, 15)

            Group {
                if let image = loadedImage {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                } else {
                    Image(images[currentIndex])
                        .resizable()
                        .scaledToFit()
                }
            }
            .frame(maxHeight: 250)

            HStack(spacing: 40) {
                Button("<- назад") {
                    prevImage()
                }

                Button("дальше ->") {
                    nextImage()
                }
            }

            Button("использовать мемапи") {
                loadMeme()
            }
        }
        .padding()
    }

    // MARK: - Логика

    func nextImage() {
        loadedImage = nil
        currentIndex = (currentIndex + 1) % images.count
    }

    func prevImage() {
        loadedImage = nil
        currentIndex = (currentIndex - 1 + images.count) % images.count
    }

    func loadMeme() {
        guard let url = URL(string: "https://meme-api.com/gimme") else { return }

        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard
                let data = data,
                let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                let imageUrlString = json["url"] as? String,
                let imageUrl = URL(string: imageUrlString)
            else { return }

            loadImage(from: imageUrl)
        }.resume()
    }

    func loadImage(from url: URL) {
        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data = data, let image = UIImage(data: data) else { return }

            DispatchQueue.main.async {
                self.loadedImage = image
            }
        }.resume()
    }
}


