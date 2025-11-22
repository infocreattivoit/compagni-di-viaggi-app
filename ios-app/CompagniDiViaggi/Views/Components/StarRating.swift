//
//  StarRating.swift
//  Compagni di Viaggi
//
//  Star Rating Component
//

import SwiftUI

struct StarRating: View {
    @Binding var rating: Int
    let maxRating: Int = 5
    let interactive: Bool

    init(rating: Binding<Int>, interactive: Bool = true) {
        self._rating = rating
        self.interactive = interactive
    }

    var body: some View {
        HStack(spacing: 4) {
            ForEach(1...maxRating, id: \.self) { index in
                Image(systemName: index <= rating ? "star.fill" : "star")
                    .foregroundColor(index <= rating ? .yellow : AppColors.textSecondary)
                    .font(.system(size: 24))
                    .onTapGesture {
                        if interactive {
                            rating = index
                        }
                    }
            }
        }
    }
}

// MARK: - Display Only Version
struct StarRatingDisplay: View {
    let rating: Double
    let size: CGFloat

    var body: some View {
        HStack(spacing: 2) {
            ForEach(1...5, id: \.self) { index in
                Image(systemName: starImage(for: index))
                    .foregroundColor(.yellow)
                    .font(.system(size: size))
            }
        }
    }

    private func starImage(for index: Int) -> String {
        let difference = rating - Double(index - 1)

        if difference >= 1.0 {
            return "star.fill"
        } else if difference >= 0.5 {
            return "star.leadinghalf.filled"
        } else {
            return "star"
        }
    }
}

// MARK: - Preview
struct StarRating_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 20) {
            StarRating(rating: .constant(4))
            StarRatingDisplay(rating: 4.5, size: 20)
        }
        .padding()
    }
}
