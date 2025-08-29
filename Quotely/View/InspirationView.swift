//
//  InspirationView.swift
//  Quotely
//
//  Created by Romina Reiber on 26.08.25.
//

import SwiftUI

struct InspirationView: View {
    
    @State private var images: [UnsplashPhoto] = []
    
    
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
    func fetchUnsplashPhotos() async throws -> [UnsplashPhoto] {
        
    }
}

#Preview {
    InspirationView()
}
