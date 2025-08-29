//
//  CategoryDetailView.swift.swift
//  Quotely
//
//  Created by Romina Reiber on 26.08.25.
//

import SwiftUI
import SwiftData

struct CategoryDetailView: View {
    
    @Environment(\.modelContext) private var context
    
    @State private var quotesForCategory: [Quote] = []
    
    var cat: String
    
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
                    if !quotesForCategory.isEmpty {
                        ScrollView {
                            LazyVStack(alignment: .leading) {
                                ForEach(quotesForCategory, id: \.self) { category in
                                    Text(category.text).padding()
                                    if category != quotesForCategory.last {
                                        Divider().padding(.horizontal)
                                    }
                                }
                            }
                            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        }
                    } else {
                        Text("Dieser Kategorie ernthält keine Zitate.").bold()
                    }
                }
                .padding()
            }
        }
        .navigationTitle(cat.capitalized)
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await fetchQuotes()
        }
    }
    
    
    func getQuotesFromAPI() async throws -> [Quote] {
        let urlString = "https://si-classroom-batch-027.github.io/quotes/quotes/\(cat).json"
        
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
            quotesForCategory = tempCategories
        } catch {
            print("Fehler beim Laden: \(error)")
        }
    }
}

//#Preview {
//    CategoryDetailView()
//}

