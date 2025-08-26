//
//  Error.swift
//  Quotely
//
//  Created by Romina Reiber on 26.08.25.
//

import Foundation

enum HTTPError: Error {
    case invalidURL
    case invalidResponse
    case decodingError
}
