//
//  ShapeView.swift
//  MEI
//
//  Created by Visions  IOS on 02/08/24.
//

import SwiftUI

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        Path { path in
            path.move(to: CGPoint(x: rect.midX, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
            path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
            path.addLine(to: CGPoint(x: rect.midX, y: rect.minY))
        }
    }
}


struct AbsolutePositionReader: View {
  let id: String?
  init() { self.id = nil }
  init(_ id: String?) { self.id = id }
  
  var body: some View {
    GeometryReader { metrics in
      let absolutePosition = CGPoint(
        x: metrics.frame(in: .named("AbsolutePositionReaderSpace")).midX, // use min/mid/max as needed
        y: metrics.frame(in: .named("AbsolutePositionReaderSpace")).midY  // use min/mid/max as needed
      )

      Rectangle()
        .fill(Color.clear)
        .preference(
          key: AbsolutePositionKey.self,
          value: [AbsolutePositionValue(id: id, absolutePosition: absolutePosition)]
        )
    }
  }
}

struct AbsolutePositionValue: Equatable {
  let id: String?
  let absolutePosition: CGPoint
}

struct AbsolutePositionKey: PreferenceKey {
    typealias Value = [AbsolutePositionValue]
    static var defaultValue: [AbsolutePositionValue] = []
    static func reduce(value: inout [AbsolutePositionValue], nextValue: () -> [AbsolutePositionValue]) {
        value.append(contentsOf: nextValue())
    }
}
