//
//  CategoryView.swift
//  Quotely
//
//  Created by Romina Reiber on 25.08.25.
//

import SwiftUI
import SwiftData

struct CategoryView: View {
    
    
    
    var body: some View {
        NavigationStack {
            VStack {
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2 )) {
                    ForEach(gridCategories, id: \.self) { row in
                        ForEach(row, id: \.self) { cat in
                            Text(cat.rawValue)
                        }
                        .frame(width: 170,height: 70)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.syntaxYellow)
                        )
                        .font(.title2)
                        .padding()
                    }
                }
            }
            .navigationTitle("Kategorien")
        }
    }
}

#Preview {
    CategoryView()
}
