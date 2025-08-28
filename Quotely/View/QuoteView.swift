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
                if let errorMessage {
                    VStack(spacing: 8) {
                        Text("Fehler")
                            .font(.headline)
                        Text(errorMessage)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.red)
                        Button("Erneut versuchen") {
                            Task { await fetchQuote() }
                        }
                        .padding(.top, 8)
                    }
                    .padding()
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
                } else if let fetchQuote = quote {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(fetchQuote.text)
                            .font(.headline)
                        Text(fetchQuote.author)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
               
                Button {
                    Task { await fetchQuote() }
                } label: {
                    Image(systemName: "quote.bubble")
                        .resizable()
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
                errorMessage = "Leider konnte kein Zitat gefunden werden."
            }
        } catch {
            errorMessage = "Die Zitate konnten nicht geladen werden. Bitte überprüfe deine Internetverbindung oder versuche es später erneut."
            print("Fehler beim Laden: \(error)")
        }
    }

}

#Preview {
    QuoteView()
}
