//
//  Quote.swift
//  Quotely
//
//  Created by Romina Reiber on 25.08.25.
//

import Foundation

//struct JSON: Codable {
//    var quotes: [Quote]
//}

struct Quote: Codable {
    var id: String
    var text: String
    var author: String
    var categories: Category
    var languages: Language
}


enum Language: String, Codable {
    case de = "DE"
    case en = "EN"
}
