//
//  CategoryView.swift
//  Quotely
//
//  Created by Romina Reiber on 25.08.25.
//

import SwiftUI

struct CategoryView: View {
    var body: some View {
        VStack {
            Grid{
                GridRow {
                    Text("Kategorie")
                    Text("Kategorie")
                }
                .font(.title2).bold()
                .padding()
                GridRow {
                    Text("Kategorie")
                    Text("kategorie")
                }
                .font(.title2).bold()
            }
        }
    }
}

#Preview {
    CategoryView()
}
