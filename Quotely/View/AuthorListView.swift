//
//  AuthorListView.swift
//  Quotely
//
//  Created by Romina Reiber on 27.08.25.
//

import SwiftUI

struct AuthorListView: View {
    
    @State private var authors: [Author] = []
    @State private var errorQuote: String?
    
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
                    VStack {
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2 )) {
                            if !authors.isEmpty {
                                ForEach(authors, id: \.self) { author in
                                    NavigationLink {
                                        AuthorDetailView(author: author)
                                    } label: {
                                        Text(author.name)
                                            .frame(width: 170,height: 50)
                                            .background(
                                                RoundedRectangle(cornerRadius: 16)
                                                    .fill(Color.syntaxPurple)
                                                    .stroke(Color.secondary.opacity(0.25), lineWidth: 1)
                                            )
                                            .font(.title2)
                                            .padding()
                                    }
                                }
                            } else {
                                ProgressView()
                            }
                        }
                    }
                }
                .navigationTitle("Authors")
            }
            
        }
        .task {
            await fetchAuthors()
        }
    }
    
    
    func getAuthorsFromAPI() async throws -> [Author] {
        let urlString = "https://si-classroom-batch-027.github.io/quotes/authors.json"
        
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let result = try JSONDecoder().decode([Author].self, from: data)
        return result
    }
    func fetchAuthors() async {
        do {
            let tempAuthor = try await getAuthorsFromAPI()
            authors = tempAuthor
        } catch {
            print("Fehler beim Laden: \(error)")
        }
    }
}

#Preview {
    AuthorListView()
}

