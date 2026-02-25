//
//  CountryViewModel.swift
//  country-flag task
//
//  Created by Himel on 25/2/26.
//

import Foundation
import SwiftUI

// MARK: - Sort Option

enum SortOption: String, CaseIterable {
    case nameAscending = "A → Z"
    case nameDescending = "Z → A"
}

// MARK: - ViewModel

@MainActor
class CountryViewModel: ObservableObject {
    @Published var countries: [Country] = []
    @Published var searchText: String = ""
    @Published var sortOption: SortOption = .nameAscending
    @Published var favorites: Set<String> = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var showFavoritesOnly: Bool = false

    private let service = CountryService.shared
    private let favoritesKey = "favoriteCountries"

    init() {
        loadFavorites()
    }

    // MARK: - Filtered & Sorted Countries

    var filteredCountries: [Country] {
        var result = countries

        // Filter by search text
        if !searchText.isEmpty {
            result = result.filter { country in
                country.name.common.localizedCaseInsensitiveContains(searchText) ||
                country.name.official.localizedCaseInsensitiveContains(searchText)
            }
        }

        // Filter favorites only
        if showFavoritesOnly {
            result = result.filter { favorites.contains($0.name.common) }
        }

        // Sort
        switch sortOption {
        case .nameAscending:
            result.sort { $0.name.common < $1.name.common }
        case .nameDescending:
            result.sort { $0.name.common > $1.name.common }
        }

        return result
    }

    var totalCountries: Int {
        countries.count
    }

    var displayedCountries: Int {
        filteredCountries.count
    }

    var favoriteCount: Int {
        favorites.count
    }

    // MARK: - Fetch Countries

    func fetchCountries() async {
        isLoading = true
        errorMessage = nil

        do {
            let fetched = try await service.fetchCountries()
            countries = fetched
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    // MARK: - Favorites

    func isFavorite(_ country: Country) -> Bool {
        favorites.contains(country.name.common)
    }

    func toggleFavorite(_ country: Country) {
        let name = country.name.common
        if favorites.contains(name) {
            favorites.remove(name)
        } else {
            favorites.insert(name)
        }
        saveFavorites()
    }

    private func saveFavorites() {
        UserDefaults.standard.set(Array(favorites), forKey: favoritesKey)
    }

    private func loadFavorites() {
        if let saved = UserDefaults.standard.stringArray(forKey: favoritesKey) {
            favorites = Set(saved)
        }
    }

    // MARK: - Refresh

    func refresh() async {
        await fetchCountries()
    }
}
