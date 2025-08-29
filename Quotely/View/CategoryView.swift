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
                    VStack {
                        if let errorMessage {
                            VStack(spacing: 12) {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .font(.system(size: 40))
                                    .foregroundColor(.red)
                                Text(errorMessage)
                                    .multilineTextAlignment(.center)
                                    .padding()
                                    .background(Color.black.opacity(0.1))
                                    .cornerRadius(12)
                                Button("Erneut versuchen") {
                                    Task { await fetchCategories() }
                                }
                            }
                            .padding()
                        } else {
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
                errorMessage = nil
            } catch {
                errorMessage = "Die Kategorien konnten leider nicht geladen werden. Bitte überprüfe deine Internetverbindung und versuche es später erneut."
            }
        }
    }

    #Preview {
        CategoryView()
    }
