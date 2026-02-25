//
//  CountryRowView.swift
//  country-flag task
//
//  Created by Himel on 25/2/26.
//

import SwiftUI

struct CountryRowView: View {
    let country: Country
    let isFavorite: Bool
    let onToggleFavorite: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            // Flag image
            AsyncImage(url: URL(string: country.flags.png)) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                        .frame(width: 60, height: 40)
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 60, height: 40)
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                        .shadow(color: .black.opacity(0.15), radius: 2, x: 0, y: 1)
                case .failure:
                    Image(systemName: "flag.slash")
                        .frame(width: 60, height: 40)
                        .foregroundColor(.gray)
                @unknown default:
                    EmptyView()
                }
            }

            // Country name
            VStack(alignment: .leading, spacing: 3) {
                Text(country.name.common)
                    .font(.headline)
                    .lineLimit(1)

                Text(country.name.official)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }

            Spacer()

            // Favorite button
            Button(action: onToggleFavorite) {
                Image(systemName: isFavorite ? "heart.fill" : "heart")
                    .foregroundColor(isFavorite ? .red : .gray)
                    .font(.title3)
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 6)
    }
}
