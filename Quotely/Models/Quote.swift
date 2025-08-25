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

enum Category: String, Codable {
    case motivation = "Motivation"
    case life = "Life"
    case love = "Love"
    case wisdom = "Wisdom"
    case success = "Success"
    case happiness = "Happiness"
    case courage = "Courage"
    case friendship = "Freindship"
    case education = "Education"
    case future = "Future"
}

enum Language: String, Codable {
    case de = "DE"
    case en = "EN"
}
