//
//  QuoteView.swift
//  Quotely
//
//  Created by Romina Reiber on 25.08.25.
//

import SwiftUI

struct QuoteView: View {
    
    var quot1 = Quote(id: "3545", text: "Life is too short for someday.", author: "Mark Twain", categories: .life, languages: .en)
    
    var body: some View {
        VStack(alignment: .center, spacing: 8) {
            Text(quot1.text).font(.title)
            Text(quot1.author)
        }
        .background(
            LinearGradient(
                colors: [
                    Color("syntaxPurple"),
                    Color("syntaxYellow"),
                    Color("syntaxGrey")
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
        )
    }
}

#Preview {
    QuoteView()
}
