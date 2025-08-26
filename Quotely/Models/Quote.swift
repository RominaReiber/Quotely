//
//  Quote.swift
//  Quotely
//
//  Created by Romina Reiber on 25.08.25.
//

import Foundation


struct Quote: Codable, Identifiable {
    var id: String
    var text: String
    var author: String
    var categories: Category
    var languages: Language
}


