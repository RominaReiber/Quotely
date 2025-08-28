//
//  Quote.swift
//  Quotely
//
//  Created by Romina Reiber on 25.08.25.
//

import Foundation


struct Quote: Codable, Identifiable, Hashable {
    var id: String
    var text: String
    var author: String
    var category: Category
    var language: Language
}


