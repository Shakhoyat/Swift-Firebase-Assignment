//
//  CountryDetailView.swift
//  country-flag task
//
//  Created by Himel on 25/2/26.
//

import SwiftUI

struct CountryDetailView: View {
    let country: Country
    let isFavorite: Bool
    let onToggleFavorite: () -> Void

    @State private var showFullImage = false

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Large flag
                AsyncImage(url: URL(string: country.flags.png)) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                            .frame(height: 200)
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(maxWidth: .infinity)
                            .frame(height: 200)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .shadow(color: .black.opacity(0.2), radius: 8, x: 0, y: 4)
                            .onTapGesture {
                                showFullImage.toggle()
                            }
                    case .failure:
                        Image(systemName: "flag.slash.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                            .frame(height: 200)
                    @unknown default:
                        EmptyView()
                    }
                }
                .padding(.horizontal)

                // Country info card
                VStack(spacing: 16) {
                    InfoRow(label: "Common Name", value: country.name.common)
                    Divider()
                    InfoRow(label: "Official Name", value: country.name.official)

                    if let alt = country.flags.alt, !alt.isEmpty {
                        Divider()
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Flag Description")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(.secondary)
                            Text(alt)
                                .font(.body)
                                .foregroundColor(.primary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(.systemBackground))
                        .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 2)
                )
                .padding(.horizontal)

                // Action buttons
                VStack(spacing: 12) {
                    Button(action: onToggleFavorite) {
                        HStack {
                            Image(systemName: isFavorite ? "heart.fill" : "heart")
                            Text(isFavorite ? "Remove from Favorites" : "Add to Favorites")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(isFavorite ? Color.red.opacity(0.1) : Color.blue.opacity(0.1))
                        .foregroundColor(isFavorite ? .red : .blue)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }

                    // Share / Copy name button
                    ShareLink(item: "\(country.name.common) — \(country.name.official)") {
                        HStack {
                            Image(systemName: "square.and.arrow.up")
                            Text("Share Country Info")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green.opacity(0.1))
                        .foregroundColor(.green)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
                .padding(.horizontal)

                Spacer(minLength: 30)
            }
            .padding(.top)
        }
        .navigationTitle(country.name.common)
        .navigationBarTitleDisplayMode(.large)
        .sheet(isPresented: $showFullImage) {
            FullScreenFlagView(country: country)
        }
    }
}

// MARK: - Info Row

struct InfoRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(.secondary)
            Spacer()
            Text(value)
                .font(.body)
                .foregroundColor(.primary)
                .multilineTextAlignment(.trailing)
        }
    }
}

// MARK: - Full Screen Flag View

struct FullScreenFlagView: View {
    let country: Country
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                AsyncImage(url: URL(string: country.flags.svg.isEmpty ? country.flags.png : country.flags.svg)) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .padding()
                    case .failure:
                        Image(systemName: "flag.slash")
                            .font(.system(size: 60))
                            .foregroundColor(.white)
                    default:
                        ProgressView()
                            .tint(.white)
                    }
                }
            }
            .navigationTitle(country.name.common)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarBackground(Color.black, for: .navigationBar)
        }
    }
}
