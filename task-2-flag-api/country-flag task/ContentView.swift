//
//  ContentView.swift
//  country-flag task
//
//  Created by Himel on 25/2/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = CountryViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.countries.isEmpty {
                    // Loading state
                    VStack(spacing: 16) {
                        ProgressView()
                            .scaleEffect(1.5)
                        Text("Loading countries...")
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if let error = viewModel.errorMessage, viewModel.countries.isEmpty {
                    // Error state
                    VStack(spacing: 16) {
                        Image(systemName: "wifi.exclamationmark")
                            .font(.system(size: 50))
                            .foregroundColor(.red)
                        Text("Something went wrong")
                            .font(.title2)
                            .fontWeight(.semibold)
                        Text(error)
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)
                        Button("Try Again") {
                            Task { await viewModel.fetchCountries() }
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if viewModel.filteredCountries.isEmpty {
                    // Empty search state
                    VStack(spacing: 12) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 40))
                            .foregroundColor(.secondary)
                        Text("No countries found")
                            .font(.title3)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    // Country list
                    List {
                        // Stats header
                        Section {
                            HStack {
                                StatBadge(
                                    icon: "globe.americas.fill",
                                    label: "Total",
                                    value: "\(viewModel.totalCountries)",
                                    color: .blue
                                )
                                Spacer()
                                StatBadge(
                                    icon: "line.3.horizontal.decrease.circle.fill",
                                    label: "Showing",
                                    value: "\(viewModel.displayedCountries)",
                                    color: .orange
                                )
                                Spacer()
                                StatBadge(
                                    icon: "heart.fill",
                                    label: "Favorites",
                                    value: "\(viewModel.favoriteCount)",
                                    color: .red
                                )
                            }
                            .padding(.vertical, 4)
                        }

                        // Country rows
                        Section {
                            ForEach(viewModel.filteredCountries) { country in
                                NavigationLink(destination:
                                    CountryDetailView(
                                        country: country,
                                        isFavorite: viewModel.isFavorite(country),
                                        onToggleFavorite: { viewModel.toggleFavorite(country) }
                                    )
                                ) {
                                    CountryRowView(
                                        country: country,
                                        isFavorite: viewModel.isFavorite(country),
                                        onToggleFavorite: { viewModel.toggleFavorite(country) }
                                    )
                                }
                            }
                        } header: {
                            Text("Countries")
                        }
                    }
                    .listStyle(.insetGrouped)
                    .refreshable {
                        await viewModel.refresh()
                    }
                }
            }
            .navigationTitle("🌍 Countries")
            .searchable(text: $viewModel.searchText, prompt: "Search countries...")
            .toolbar {
                // Sort menu
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Picker("Sort", selection: $viewModel.sortOption) {
                            ForEach(SortOption.allCases, id: \.self) { option in
                                Text(option.rawValue).tag(option)
                            }
                        }
                    } label: {
                        Image(systemName: "arrow.up.arrow.down.circle")
                    }
                }

                // Favorites filter
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        withAnimation {
                            viewModel.showFavoritesOnly.toggle()
                        }
                    } label: {
                        Image(systemName: viewModel.showFavoritesOnly
                              ? "heart.circle.fill" : "heart.circle")
                        .foregroundColor(viewModel.showFavoritesOnly ? .red : .primary)
                    }
                }
            }
            .task {
                if viewModel.countries.isEmpty {
                    await viewModel.fetchCountries()
                }
            }
        }
    }
}

// MARK: - Stat Badge

struct StatBadge: View {
    let icon: String
    let label: String
    let value: String
    let color: Color

    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .foregroundColor(color)
                .font(.title3)
            Text(value)
                .font(.headline)
                .fontWeight(.bold)
            Text(label)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
    }
}

#Preview {
    ContentView()
}
