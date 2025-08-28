//
//  HTTPError.swift
//  iOSW6_API_Live
//
//  Created by Justus Finke on 26.08.25.
//

import Foundation


enum HTTPError: String,Error {
    case invalidURL = "Ungültige URL."
    case fetchFailed = "Daten laden fehlgeschlagen."
    case invalidResponse = "Ungültige Serverantwort."
    case badStatus = "Server-Status."
}
