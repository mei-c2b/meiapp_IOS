//
//  TomRatingView.swift
//  MEI
//
//  Created by Visions  IOS on 11/12/24.
//

import SwiftUI

struct TomRatingView: View {
    @Binding var rating: Double  // Binding to allow rating changes from the parent view
    let maxRating = 5.0  // Maximum rating (5 stars)
    @State var starSize: CGFloat = 20
    @State var starSpacing: CGFloat = 5
    @State private var dragOffset: CGFloat = 0  // Track the drag gesture offset
    
    var body: some View {
//        VStack {
            // Create stars with drag gesture applied to the entire row
        HStack(spacing: starSpacing) {
                ForEach(0..<Int(maxRating), id: \.self) { index in
//                    Image(systemName: self.imageName(for: index))
                    Image(self.imageName(for: index))
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .foregroundColor(self.color(for: index))
                        .font(.title)
                        .frame(width: starSize, height: starSize)  // Make each star a consistent size
                }
            }
        .padding(.horizontal,10)
        
//            .frame(height: 40)
            .background(GeometryReader { geo in
                Color.white.opacity(0.0001)
                    .onTapGesture { location in
                        let offsetX = location.x
                        self.updateRating(from: offsetX, maxWidth: geo.size.width)
                       }
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                let offsetX = value.location.x
                                self.updateRating(from: offsetX, maxWidth: geo.size.width)
                            }
                    )
            })
//            .padding(.top)
            
//            // Display the rating value below the stars
//            Text("Your Rating: \(String(format: "%.1f", rating))")
//                .font(.title2)
//                .padding(.top)
//        }
    }
    
    private func imageName(for index: Int) -> String {
        // Determines whether to display full, half, or empty stars
        if rating >= Double(index + 1) {
//            return "star.fill"  // Full star
            return "icon_fill_star"  // Full star
        } else if rating > Double(index) {
//            return "star.leadinghalf.fill"  // Half star
            return "icon_half_star"  // Half star
        } else {
//            return "star"  // Empty star
            return "icon_star"  // Empty star
        }
    }
    
    private func color(for index: Int) -> Color {
        // Change color based on whether the star is filled
        return rating >= Double(index + 1) ? .yellow : .gray
    }
    
    private func updateRating(from offsetX: CGFloat, maxWidth: CGFloat) {
        // Calculate the rating based on the drag position
        let fraction = Double(offsetX / maxWidth) * maxRating
        // Round the fraction to the nearest 0.5 (for half-star increments)
        let rate = round(fraction * 2) / 2
        if rate <= maxRating {
            self.rating = rate
        } else {
            self.rating = 5.0
        }
       
    }
}


//struct ContentView: View {
//    @State private var rating: Double = 0  // Store the current rating value
//    
//    var body: some View {
//        VStack {
//            Text("Rate this product")
//                .font(.title)
//                .padding()
//            
//            RatingView(rating: $rating)  // Pass the rating binding to allow changes
//                .padding()
//            
//            Text("Your Rating: \(String(format: "%.1f", rating))")  // Display the current rating
//                .font(.title2)
//                .padding()
//        }
//    }
//}


//#Preview {
//    TomRatingView()
//}
