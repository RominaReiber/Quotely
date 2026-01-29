//
//  AuthorDetailView.swift
//  Quotely
//
//  Created by Romina Reiber on 27.08.25.
//

import SwiftUI

struct AuthorDetailView: View {
    
    var author: Author
    
    @State private var quotesForAuthor: [Quote] = []
    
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
                    ZStack {
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(Color.white)
                            .shadow(color: .black.opacity(0.2), radius: 4, x: 2, y: 2)
                            .overlay(
                                RoundedRectangle(cornerRadius: 14, style: .continuous)
                                    .stroke(Color.black.opacity(0.2), lineWidth: 1)
                            )
                        if !quotesForAuthor.isEmpty {
                            ScrollView {
                                LazyVStack(alignment: .leading) {
                                    ForEach(quotesForAuthor, id: \.self) { author in
                                        Text(author.text).padding()
                                        if author != quotesForAuthor.last {
                                            Divider().padding(.horizontal)
                                        }
                                    }
                                }
                                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                            }
                        } else {
                            Text("Dieser Autor hat keine Zitate.").bold()
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle(author.name)
            .navigationBarTitleDisplayMode(.inline)
            .task {
                await fetchQuotes()
            }
        }
        func getQuotesFromAPI() async throws -> [Quote] {
            let urlString = "https://si-classroom-batch-027.github.io/quotes/quotes/\(author.slug).json"
            
            guard let url = URL(string: urlString) else {
                throw HTTPError.invalidURL
            }
            
            let (data, _) = try await URLSession.shared.data(from: url)
            let result = try JSONDecoder().decode([Quote].self, from: data)
            return result
        }
        func fetchQuotes() async {
            do {
                let tempCategories = try await getQuotesFromAPI()
                quotesForAuthor = tempCategories
            } catch {
                print("Fehler beim Laden: \(error)")
            }
        }
    }


//#Preview {
//    AuthorDetailView()
//}
