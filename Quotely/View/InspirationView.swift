//
//  InspirationView.swift
//  Quotely
//
//  Created by Romina Reiber on 26.08.25.
//

import SwiftUI

struct InspirationView: View {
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
                Text("Inspiration")
            }
        }
        
    }
}

#Preview {
    InspirationView()
}
