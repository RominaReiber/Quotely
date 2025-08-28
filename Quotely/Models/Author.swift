//
//  Author.swift
//  Quotely
//
//  Created by Romina Reiber on 27.08.25.
//

import Foundation

struct Author: Codable, Identifiable, Hashable {
    var id: String
    var name: String
    var slug: String
}



