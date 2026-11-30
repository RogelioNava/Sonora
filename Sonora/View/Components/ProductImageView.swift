//
//  ProductImageView.swift
//  Parcial2
//
//  Created by iOS Lab UPMX on 10/15/26.
//

import SwiftUI

struct ProductImageView: View {
    let imageURL: String
    let size: CGFloat
    var body: some View{
        AsyncImage(url: URL(string: imageURL)){phase in
            switch phase {
            case .empty:
                ProgressView()
                    .frame(width: size, height: size)
            case .success(let image):
                image
                    .resizable()
                    .scaledToFit()
                    .frame(width: size, height: size)
            default:
                Image(systemName: "photo")
                    .font(.system(size: size * 0.32))
                    .foregroundStyle(.secondary)
                    .frame(width: size, height: size)
                
            }
            
        }
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .accessibilityLabel("Imagen del producto")

    }
}
