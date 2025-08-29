//
//  Unsplash.swift
//  Quotely
//
//  Created by Romina Reiber on 29.08.25.
//

import Foundation

struct UnsplashRespons: Codable {
    var results: [UnsplashPhoto]
}

struct UnsplashPhoto: Codable, Identifiable {
    var id: String
    var urls: UrlsUnsplash
    var user: User
}

struct UrlsUnsplash: Codable {
    var small: String
}

struct User: Codable {
    var username: String
    var links: LinkUnsplash
}

struct LinkUnsplash: Codable {
    var html: String
}
