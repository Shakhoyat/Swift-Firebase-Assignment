//
//  Country.swift
//  country-flag task
//
//  Created by Himel on 25/2/26.
//

import Foundation

// MARK: - Country Model

struct Country: Codable, Identifiable {
    let name: CountryName
    let flags: CountryFlags

    var id: String { name.common }
}

struct CountryName: Codable {
    let common: String
    let official: String
}

struct CountryFlags: Codable {
    let png: String
    let svg: String
    let alt: String?
}
