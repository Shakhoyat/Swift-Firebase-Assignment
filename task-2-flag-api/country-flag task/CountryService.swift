//
//  CountryService.swift
//  country-flag task
//
//  Created by Himel on 25/2/26.
//

import Foundation

// MARK: - API Error

enum CountryAPIError: LocalizedError {
    case invalidURL
    case requestFailed(Error)
    case invalidResponse
    case decodingFailed(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .requestFailed(let error):
            return "Request failed: \(error.localizedDescription)"
        case .invalidResponse:
            return "Invalid server response"
        case .decodingFailed(let error):
            return "Failed to decode data: \(error.localizedDescription)"
        }
    }
}

// MARK: - Country Service

class CountryService {
    static let shared = CountryService()
    private let baseURL = "https://restcountries.com/v3.1/all?fields=name,flags"

    private init() {}

    func fetchCountries() async throws -> [Country] {
        guard let url = URL(string: baseURL) else {
            throw CountryAPIError.invalidURL
        }

        let (data, response): (Data, URLResponse)
        do {
            (data, response) = try await URLSession.shared.data(from: url)
        } catch {
            throw CountryAPIError.requestFailed(error)
        }

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw CountryAPIError.invalidResponse
        }

        do {
            let countries = try JSONDecoder().decode([Country].self, from: data)
            return countries
        } catch {
            throw CountryAPIError.decodingFailed(error)
        }
    }
}
