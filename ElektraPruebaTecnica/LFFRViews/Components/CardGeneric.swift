//
//  CardGeneric.swift
//  ElektraPruebaTecnica
//
//  Created by Fernando Flores on 25/09/25.
//

import SwiftUI


struct CardGeneric: View {
    let imageUrls: [String]
    let title: String
    let subtitle: String
    let detail: String
    
    var body: some View {
        VStack {
            Group {
                if imageUrls.count > 1 {
                    
                    TabView {
                        ForEach(imageUrls, id: \.self) { url in
                            AsyncImageView(url: url)
                        }
                    }
                    .tabViewStyle(PageTabViewStyle())
                    .frame(height: 150)
                } else if let firstUrl = imageUrls.first {
                    
                    AsyncImageView(url: firstUrl)
                        .frame(width: 100, height: 100)
                } else {
                    
                    Color.gray
                        .frame(width: 100, height: 100)
                }
            }
            .cornerRadius(8)
            
            VStack(alignment: .leading, spacing: 6) {
                Text(title).font(.headline)
                Text(subtitle).foregroundColor(.green)
                Text(detail).font(.subheadline).foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.white)
                .shadow(radius: 10)
        )
        .padding(.horizontal, 10)
    }
}

