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
                List {
                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(quotesForCategory, id: \.self) { category in
                            Text(category.text)
                            Divider()
                        }
                        .padding()
                    }
                }
                .scrollContentBackground(.hidden)
                .background(Color.clear)
                .navigationTitle("")
                .task {
                    await fetchQuotes()
                }
            }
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

