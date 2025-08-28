//
//  CategoryView.swift
//  Quotely
//
//  Created by Romina Reiber on 25.08.25.
//

import SwiftUI
import SwiftData


struct CategoryView: View {
    
    @Environment(\.modelContext) private var context
    
    @State private var fetchedCategories: [String] = []
    @State private var error: String?
    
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
                VStack {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2 )) {
                        ForEach(fetchedCategories, id: \.self) { cat in
                            NavigationLink {
                                CategoryDetailView(cat: cat)
                            } label: {
                                Text(cat)
                                    .frame(width: 170,height: 70)
                                    .background(
                                        RoundedRectangle(cornerRadius: 16)
                                            .fill(Color.syntaxYellow)
                                            .stroke(Color.secondary.opacity(0.25), lineWidth: 1)
                                    )
                                    .font(.title2)
                                    .padding()
                            }
                        }
                        
                    }
                }
            }
            .navigationTitle("Categories")
            .task {
                await fetchCategories()
            }
        }
    }
    func getCategoriesFromAPI() async throws -> [String] {
        let urlString = "https://si-classroom-batch-027.github.io/quotes/categories.json"
        
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let result = try JSONDecoder().decode([String].self, from: data)
        return result
    }
    func fetchCategories() async {
        do {
            let tempCategories = try await getCategoriesFromAPI()
            fetchedCategories = tempCategories
        } catch {
            print("Fehler beim Laden: \(error)")
        }
    }
}

#Preview {
    CategoryView()
}
