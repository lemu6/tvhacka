//
//  ContentView.swift
//  tvhacka
//
//  Created by Turma02-22 on 01/06/26.
//

import SwiftUI

// MARK: - Models

struct Movie: Identifiable {
    let id = UUID()
    let title: String
    let posterURL: String
}

struct Serie: Identifiable {
    let id = UUID()
    let title: String
    let posterURL: String
}

// MARK: - Sample Data

let movies: [Movie] = [
    Movie(title: "Dune 2",      posterURL: "https://image.tmdb.org/t/p/w500/1pdfLvkbY9ohJlCjQH2CZjjYVvJ.jpg"),
    Movie(title: "Oppenheimer", posterURL: "https://image.tmdb.org/t/p/w500/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg"),
    Movie(title: "Poor Things", posterURL: "https://image.tmdb.org/t/p/w500/kCGlIMHnOm8JPXIf6F1lfIYBFeu.jpg"),
    Movie(title: "Past Lives",  posterURL: "https://image.tmdb.org/t/p/w500/k3waqVXSnFLKSBMCYJA6EHgMVmO.jpg"),
]

let series: [Serie] = [
    Serie(title: "Breaking Bad",    posterURL: "https://image.tmdb.org/t/p/w500/ggFHVNu6YYI5L9pCfOacjizRGt.jpg"),
    Serie(title: "The Last of Us",  posterURL: "https://image.tmdb.org/t/p/w500/uKvVjHNqB5VmOrdxqAt2F7J78ED.jpg"),
    Serie(title: "House of Dragon", posterURL: "https://image.tmdb.org/t/p/w500/z2yahl2uefxDCl0nogcRBstwruJ.jpg"),
    Serie(title: "Severance",       posterURL: "https://image.tmdb.org/t/p/w500/lgkPzcOSnTvjeMnuFzozRO5HHw1.jpg"),
]

let recommended: [Movie] = [
    Movie(title: "Dune 2",      posterURL: "https://image.tmdb.org/t/p/w500/1pdfLvkbY9ohJlCjQH2CZjjYVvJ.jpg"),
    Movie(title: "Oppenheimer", posterURL: "https://image.tmdb.org/t/p/w500/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg"),
    Movie(title: "Poor Things", posterURL: "https://image.tmdb.org/t/p/w500/kCGlIMHnOm8JPXIf6F1lfIYBFeu.jpg"),
    Movie(title: "Past Lives",  posterURL: "https://image.tmdb.org/t/p/w500/k3waqVXSnFLKSBMCYJA6EHgMVmO.jpg"),
]

// MARK: - Poster Card (ScrollView horizontal)

struct PosterCard: View {
    let title: String
    let posterURL: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            AsyncImage(url: URL(string: posterURL)) { phase in
                switch phase {
                case .empty:
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color(.systemGray5))
                        .frame(width: 120, height: 180)
                    
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: 120, height: 180)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    
                case .failure:
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color(.systemGray4))
                        .frame(width: 120, height: 180)
                        .overlay(Image(systemName: "photo").foregroundStyle(.secondary))
                    
                @unknown default:
                    EmptyView()
                }
            }
            
            Text(title)
                .font(.caption.bold())
                .lineLimit(1)
                .frame(width: 120, alignment: .leading)
        }
    }
}

// MARK: - Row Item (lista vertical)

struct RowItem: View {
    let title: String
    let posterURL: String
    
    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: URL(string: posterURL)) { phase in
                switch phase {
                case .empty:
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color(.systemGray5))
                        .frame(width: 40, height: 60)
                    
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: 40, height: 60)
                        .clipShape(RoundedRectangle(cornerRadius: 4))
                    
                case .failure:
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color(.systemGray4))
                        .frame(width: 40, height: 60)
                        .overlay(Image(systemName: "photo").foregroundStyle(.secondary))
                    
                @unknown default:
                    EmptyView()
                }
            }
            
            Text(title)
                .font(.body.bold())
                .foregroundStyle(.black)
            
            Spacer()
        }
        .padding()
        .background(Color.white, in: RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal)
    }
}

// MARK: - Content View

struct ContentView: View {
    var body: some View {
        ScrollView {
            
            Image("logohacka")
                .resizable()
                .scaledToFit()
                .frame(height: 60)
                .frame(maxWidth: .infinity)
                .padding(.bottom, 8)
            VStack(alignment: .leading, spacing: 24) {
                
                // FILMES — lista vertical
                Text("Filmes")
                    .font(.title2.bold())
                    .foregroundStyle(.yellow)
                    .padding(.horizontal)
                
                
                VStack(spacing: 12) {
                    ForEach(movies) { movie in
                        RowItem(title: movie.title, posterURL: movie.posterURL)
                    }
                }
                
                Divider()
                
                // SÉRIES — lista vertical
                Text("Séries")
                    .font(.title2.bold())
                    .foregroundStyle(.yellow)
                    .padding(.horizontal)
                
                VStack(spacing: 12) {
                    ForEach(series) { serie in
                        RowItem(title: serie.title, posterURL: serie.posterURL)
                    }
                }
                
                Divider()
                
                // RECOMENDADOS — scroll horizontal
                Text("Recomendados")
                    .font(.title2.bold())
                    .foregroundStyle(.orange)
                    .padding(.horizontal)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(recommended) { item in
                            PosterCard(title: item.title, posterURL: item.posterURL)
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .padding(.top)
        }
        .background(
            LinearGradient(
                colors: [Color(.systemGray2), Color.black],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
    }
}

#Preview {
    ContentView()
}
