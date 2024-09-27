//
//  AsyncImageView.swift
//  MEI
//
//  Created by Visions  IOS on 25/09/24.
//

import SwiftUI
import Combine

class ImageLoader: ObservableObject {
    @Published var image: UIImage? = nil
    private var cancellable: AnyCancellable?

    func load(from url: URL) {
        cancellable = URLSession.shared.dataTaskPublisher(for: url)
            .map { $0.data } // Get the data from the response
            .compactMap { UIImage(data: $0) } // Convert data to UIImage, ignoring nil values
            .replaceError(with: nil) // Replace any errors with nil
            .receive(on: DispatchQueue.main) // Ensure updates happen on the main thread
            .assign(to: \.image, on: self) // Assign the image to the published property
    }
}

struct AsyncImageView: View {
    @StateObject var loader = ImageLoader()
    let url: URL

    var body: some View {
        Group {
            if let image = loader.image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
            } else {
                ProgressView() // Show a loading indicator while the image loads
            }
        }
        .onAppear {
            loader.load(from: url)
        }
    }
    
   
}
