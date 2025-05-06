//
//  RatingsView.swift
//  MEI
//
//  Created by Visions  IOS on 26/07/24.
//

import SwiftUI

struct RatingsBindingView: View {
  /// A value in range of 0.0 to 5.0.
    @Binding var value: Double
    @State var horizontalAlignment: HorizontalAlignment = .center
    @State var verticalAlignment: VerticalAlignment = .center
    var spacing: CGFloat = 5
    var starSize: CGFloat = 22
    @State private var size: CGSize = CGSizeZero
    var onEditingChanged: ((Double) -> Void)?
    
  var body: some View {
      HStack(alignment: verticalAlignment, spacing: spacing) {
                  if horizontalAlignment == .trailing {
                      Spacer()
                  }
                  ForEach(0..<5) { index in
//                      Image(systemName: imageName(for: index, value: value))
                      Image(imageResource(for: index, value: value))
                          .resizable()
                          .frame(width: starSize, height: starSize)
                  }
                  if horizontalAlignment == .leading {
                      Spacer()
                  }
              }
              .foregroundColor(.yellow)
              .readSize(onChange: { size in
                  self.size = size
              })
              .gesture(
                DragGesture().onChanged({ value in
                    if value.location.x >= 0 && value.location.x <= size.width {
                        print(value.location.x)
                        
                        let maxWidth = size.width //(spacing*4) + (starSize*5)
                        let dragWidth = value.location.x
                        let dragPercentage = (dragWidth * 100)/maxWidth
                        debugPrint("dragPercentage: \(dragPercentage) dragWidth: \(dragWidth) maxWidth: \(maxWidth)")
                        
                        let ratingValue = (5 * dragPercentage)/100
                        self.value = ratingValue > 5 ? 5 : ratingValue
                        self.onEditingChanged?(calculateTheRating())
                    }
                })
              )
  }
    
    func calculateTheRating() -> Double {
        if self.value >= 0.5 && self.value < 1 {
            return 0.5
        } else if self.value >= 1 && self.value < 1.5 {
            return 1
        } else if self.value >= 1.5 && self.value < 2 {
            return 1.5
        } else if self.value >= 2.0 && self.value < 2.5 {
            return 2
        } else if self.value >= 2.5 && self.value < 3 {
            return 2.5
        } else if self.value >= 3 && self.value < 3.5 {
            return 3
        } else if self.value >= 3.5 && self.value < 4 {
            return 3.5
        } else if self.value >= 4 && self.value < 4.5 {
            return 4
        } else if self.value >= 4.5 && self.value < 5 {
            return 4.5
        } else {
            return 5
        }
    }
  
//    func imageName(for starIndex: Int, value: Double) -> String {
//      // Version A
//      if value >= Double(starIndex + 1) {
//        return "star.fill"
//      }
//      else if value >= Double(starIndex) + 0.5 {
//        return "star.leadinghalf.filled"
//      }
//      else {
//        return "star"
//      }
//            
//      // Version B
//      switch value {
//      case ..<0.5: return "star"
//      case 0.5..<1.0: return "star.leadinghalf.filled"
//      default: return "star.fill"
//      }
//    }
    
    func imageResource(for starIndex: Int, value: Double) -> ImageResource {
      // Version A
      if value >= Double(starIndex + 1) {
          return .iconFillStar
      }
      else if value >= Double(starIndex) + 0.5 {
          return .iconHalfStar
      }
      else {
          return .iconStar
      }
            
//      // Version B
//      switch value {
//      case ..<0.5: return .iconStar
//      case 0.5..<1.0: return .iconHalfStar
//      default: return .iconFillStar
//      }
    }
}

struct RatingsView: View {
  /// A value in range of 0.0 to 5.0.
    @State var value: Double
    @State var horizontalAlignment: HorizontalAlignment = .center
    @State var verticalAlignment: VerticalAlignment = .center
    var spacing: CGFloat = 5
    var starSize: CGFloat = 22
    @State private var size: CGSize = CGSizeZero
    var onEditingChanged: ((Double) -> Void)?
    
  var body: some View {
      HStack(alignment: verticalAlignment, spacing: spacing) {
                  if horizontalAlignment == .trailing {
                      Spacer()
                  }
                  ForEach(0..<5) { index in
//                      Image(systemName: imageName(for: index, value: value))
                      Image(imageResource(for: index, value: value))
                          .resizable()
                          .frame(width: starSize, height: starSize)
                  }
                  if horizontalAlignment == .leading {
                      Spacer()
                  }
              }
              .foregroundColor(.yellow)
              .readSize(onChange: { size in
                  self.size = size
              })
              .gesture(
                DragGesture().onChanged({ value in
                    if value.location.x >= 0 && value.location.x <= size.width + 1 {
                        print(value.location.x)
                        
                        let maxWidth = size.width
                        let dragWidth = value.location.x
                        let dragPercentage = (dragWidth * 100)/maxWidth
                        
                        let ratingValue = (5 * dragPercentage)/100
                        self.value = ratingValue > 5 ? 5 : ratingValue
//                        self.onEditingChanged?(calculateTheRating())
                    }
                })
              )
  }
    
    func calculateTheRating() -> Double {
        if self.value >= 0.5 && self.value < 1 {
            return 0.5
        } else if self.value >= 1 && self.value < 1.5 {
            return 1
        } else if self.value >= 1.5 && self.value < 2 {
            return 1.5
        } else if self.value >= 2.0 && self.value < 2.5 {
            return 2
        } else if self.value >= 2.5 && self.value < 3 {
            return 2.5
        } else if self.value >= 3 && self.value < 3.5 {
            return 3
        } else if self.value >= 3.5 && self.value < 4 {
            return 3.5
        } else if self.value >= 4 && self.value < 4.5 {
            return 4
        } else if self.value >= 4.5 && self.value < 5 {
            return 4.5
        } else {
            return 5
        }
    }
  
//    func imageName(for starIndex: Int, value: Double) -> String {
//      // Version A
//      if value >= Double(starIndex + 1) {
//        return "star.fill"
//      }
//      else if value >= Double(starIndex) + 0.5 {
//        return "star.leadinghalf.filled"
//      }
//      else {
//        return "star"
//      }
//            
//      // Version B
//      switch value {
//      case ..<0.5: return "star"
//      case 0.5..<1.0: return "star.leadinghalf.filled"
//      default: return "star.fill"
//      }
//    }
    
    func imageResource(for starIndex: Int, value: Double) -> ImageResource {
      // Version A
      if value >= Double(starIndex + 1) {
          return .iconFillStar
      }
      else if value >= Double(starIndex) + 0.5 {
          return .iconHalfStar
      }
      else {
          return .iconStar
      }
            
//      // Version B
//      switch value {
//      case ..<0.5: return .iconStar
//      case 0.5..<1.0: return .iconHalfStar
//      default: return .iconFillStar
//      }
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
