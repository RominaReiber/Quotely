//
//  QuoteTabView.swift
//  Quotely
//
//  Created by Romina Reiber on 25.08.25.
//

import SwiftUI

struct QuoteTabView: View {
    var body: some View {
        TabView {
            
            Tab("Quotes", systemImage: "quote.bubble") {
                QuoteView()
            }
            Tab("Categories", systemImage: "sparkles.rectangle.stack.fill") {
                CategoryView()
            }
            Tab("Inspiration", systemImage: "atom") {
                InspirationView()
            }
            Tab("Author", systemImage: "pencil.circle.fill") {
                AuthorListView()
            }
        }
        .tint(Color("syntaxDeepPurple"))
    }
}

#Preview {
    QuoteTabView()
}
