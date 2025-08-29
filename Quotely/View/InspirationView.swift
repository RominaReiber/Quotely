//
//  InspirationView.swift
//  Quotely
//
//  Created by Romina Reiber on 26.08.25.
//

import SwiftUI

struct InspirationView: View {
    
    @State private var images: [UnsplashPhoto] = []
    @State private var errorMessage: String?
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [
                        Color("syntaxPurple"),
                        Color("syntaxGrey"),
                        Color("syntaxYellow")
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                ScrollView {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2 )) {
                        ForEach(images) { image in
                            VStack(spacing: 12) {
                                AsyncImage(url: URL(string: image.urls.small)) { asImage in
                                    asImage
                                        .resizable()
                                        .frame(width: 100, height: 100)
                                        .clipShape(
                                            RoundedRectangle(cornerRadius: 8)
                                        )
                                } placeholder: {
                                    ProgressView()
                                }
                                Text("Photo by: \(image.user.username)")
                            }
                            .padding()
                        }
                    }
                }
                .navigationTitle("Inspiration")
                .task {
                    await loadPhotos()
                }
                
            }
            
        }
    }
    func fetchUnsplashPhotos() async throws -> [UnsplashPhoto] {
        let urlString = "https://api.unsplash.com/search/photos?query=motivation&client_id=\(ApiKey.unsplash.rawValue)"
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let result = try JSONDecoder().decode(UnsplashRespons.self, from: data)
        return result.results
    }
    func loadPhotos() async {
        do {
            let tempPhoto = try await fetchUnsplashPhotos()
            images = tempPhoto
            errorMessage = nil
        } catch {
            errorMessage = "Die Fotos konnten leider nicht geladen werden. Bitte überprüfe deine Internetverbindung und versuche es später erneut."
        }
    }
}

#Preview {
    InspirationView()
}
