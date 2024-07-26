//
//  RatingsView.swift
//  MEI
//
//  Created by Visions  IOS on 26/07/24.
//

import SwiftUI

struct RatingsView: View {
  /// A value in range of 0.0 to 5.0.
  let value: Double
    
  var body: some View {
    HStack(spacing: 0) {
      ForEach(0..<5) { index in
        Image(systemName: imageName(for: index, value: value))
      }
    }
    .foregroundColor(.yellow)
  }
  
    func imageName(for starIndex: Int, value: Double) -> String {
      // Version A
      if value >= Double(starIndex + 1) {
        return "star.fill"
      }
      else if value >= Double(starIndex) + 0.5 {
        return "star.leadinghalf.filled"
      }
      else {
        return "star"
      }
            
      // Version B
      switch value {
      case ..<0.5: return "star"
      case 0.5..<1.0: return "star.leadinghalf.filled"
      default: return "star.fill"
      }
    }
}

#Preview {
    RatingsView(value: 1.5)
}

struct RatingStar: View {
    var rating: CGFloat
    var color: Color
    var index: Int
    
    
    var maskRatio: CGFloat {
        let mask = rating - CGFloat(index)
        
        switch mask {
        case 1...: return 1
        case ..<0: return 0
        default: return mask
        }
    }


    init(rating: Decimal, color: Color, index: Int) {
        // Why decimal? Decoding floats and doubles is not accurate.
        self.rating = CGFloat(Double(rating.description) ?? 0)
        self.color = color
        self.index = index
    }


    var body: some View {
        GeometryReader { star in
            Image(systemName: "star.fill")
                .foregroundColor(self.color)
                .mask(
                    Rectangle()
                        .size(
                            width: star.size.width * self.maskRatio,
                            height: star.size.height
                        )
                    
                )
        }
    }
}

public struct FiveStarView: View {
    var rating: Decimal
    var color: Color
    var backgroundColor: Color

    public init(
        rating: Decimal,
        color: Color = .red,
        backgroundColor: Color = .gray
    ) {
        self.rating = rating
        self.color = color
        self.backgroundColor = backgroundColor
    }

    public var body: some View {
        ZStack {
            BackgroundStars(backgroundColor)
            ForegroundStars(rating: rating, color: color)
        }
    }
}


private struct StarImage: View {
    var body: some View {
        Image(systemName: "star.fill")
    }
}


private struct BackgroundStars: View {
    var color: Color

    init(_ color: Color) {
        self.color = color
    }

    var body: some View {
        HStack {
            ForEach(0..<5) { _ in
                StarImage()
            }
            Spacer()
        }.foregroundColor(color)
    }
}


private struct ForegroundStars: View {
    var rating: Decimal
    var color: Color

    init(rating: Decimal, color: Color) {
        self.rating = rating
        self.color = color
    }

    var body: some View {
        HStack {
            ForEach(0..<5) { index in
                RatingStar(
                    rating: self.rating,
                    color: self.color,
                    index: index
                )
            }
            Spacer()
        }
    }
}
