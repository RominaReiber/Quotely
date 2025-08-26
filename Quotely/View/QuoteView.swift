//
//  QuoteView.swift
//  Quotely
//
//  Created by Romina Reiber on 25.08.25.
//

import SwiftUI

struct QuoteView: View {
    
    @State private var quots: Quote? = nil
    
    
    var body: some View {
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
                if let quote = quots {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(quote.text)
                            .font(.headline)
                        Text("- \(quote.author)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                } else {
                    Text("Noch kein Zitat geladen...")
                        .foregroundColor(.gray)
                }
            }
        }
            .onAppear {
                fetchQuote()
            }
        }
        
        func getQuoteFromAPI() async throws -> Quote? {
            let urlString = "https://si-classroom-batch-027.github.io/quotes/quotes.json"
            
            guard let url = URL(string: urlString) else {
                return nil
            }
            
            let (data, _) = try await URLSession.shared.data(from: url)
            let result = try JSONDecoder().decode([Quote].self, from: data)
            
            return result.first
        }
        func fetchQuote() {
            Task {
                do {
                    let quote = try await getQuoteFromAPI()
                    print(quote ?? "Kein Quote erhalten")
                    self.quots = quote
                } catch {
                    print("Fehler beim Laden: \(error)")
                }
            }
        }
    }

    #Preview {
        QuoteView()
    }
