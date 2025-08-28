//
//  QuoteView.swift
//  Quotely
//
//  Created by Romina Reiber on 25.08.25.
//

import SwiftUI

struct QuoteView: View {
    
    @State private var quote: Quote? = nil
    @State private var errorMessage: String?
    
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
                if let fetchQuote = quote {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(fetchQuote.text)
                            .font(.headline)
                        Text("\(fetchQuote.author)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                } else {
                    ProgressView()
                }
                Button {
                    Task {
                        await fetchQuote()
                    }
                } label: {
                    Image(systemName: "quote.bubble").resizable()
                        .frame(width: 35, height: 35)
                        .foregroundColor(Color("syntaxDeepPurple"))
                        .padding()
                }
            }
            .task {
                await fetchQuote()
            }
        }
    }
    func getQuoteFromAPI() async throws -> Quote? {
        let urlString = "https://si-classroom-batch-027.github.io/quotes/quotes.json"
        
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let result = try JSONDecoder().decode([Quote].self, from: data)
        return result.randomElement()
    }
    func fetchQuote() async {
        do {
            if let tempQuote = try await getQuoteFromAPI() {
                quote = tempQuote
               errorMessage = nil
            } else {
                errorMessage = "No quotes found"
            }
        } catch let error as HTTPError {
            print(error.rawValue)
        } catch {
            print("Fehler beim Laden: \(error)")
        }
    }
}

#Preview {
    QuoteView()
}
