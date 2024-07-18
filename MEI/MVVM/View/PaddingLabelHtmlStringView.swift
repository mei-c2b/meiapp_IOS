//
//  PaddingLabelHtmlStringView.swift
//  MEI
//
//  Created by Visions  IOS on 18/07/24.
//

import SwiftUI

struct PaddingLabelHtmlStringView: View  {
    let htmlText = """
        08:00 <span>&#8594;</span> 10:00 <br>
        08:00 <span>&#8594;</span> 10:00 <br>
        08:00 <span>&#8594;</span> 10:00 <br>
        08:00 <span>&#8594;</span> 10:00 <br>
        08:00 <span>&#8594;</span> 10:00 <br>
        08:00 <span>&#8594;</span> 10:00 <br>
        08:00 <span>&#8594;</span> 10:00
    """
    @State var height: CGFloat = 100
    @State var index: Int?
    @State private var numberOfLines = 2
    
    var body: some View {
        VStack(spacing: 0) {
            Text("text sdfsf")
                .background(.cyan)
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(alignment: .top, spacing: 20) {
                        ForEach(0..<5, id: \.self) { index in
                            VStack(spacing: 0) {
                               
//                                Text(htmlText)
//                                    .lineLimit(self.index == index ? 8 : 2)
                                VStack(alignment: .center) {
                                    if self.index == index {
                                        AttributedText(html: htmlText, numberOfLines: 0)
                                            .background(Color.gray.opacity(0.1))
                                            .cornerRadius(8)
                                            .background(.orange)
                                            .padding(0)
                                    } else {
                                        AttributedText(html: htmlText, numberOfLines: 2)
                                            .background(Color.gray.opacity(0.1))
                                            .cornerRadius(8)
                                            .background(.orange)
                                            .padding(0)
                                    }
                                }
                                .padding(0)
                                .background(.green)
                                Button(action: {
                                    if self.index == index {
//                                        height = 100
                                        self.index = nil
                                        self.numberOfLines = 2
                                    } else {
//                                        height = 200
                                        self.index = index
                                        self.numberOfLines = 0
                                    }
                                }) {
                                    Text("toggle")
                                }
                        
        //                        Spacer()
                            }
                            .padding(0)
                            .frame(width: 148)
//                            .onTapGesture {
//                                if self.index == index {
//                                    height = 100
//                                    self.index = nil
//                                } else {
//                                    height = 200
//                                    self.index = index
//                                }
//                            }
        //                    .background(.red)
                        }
                    }
                    .background(.yellow)
                    .padding(0)
               
            }
            
            Text("text sdfsf")
                .background(.red)
            Spacer()
            
        }
    }
}

#Preview {
    PaddingLabelHtmlStringView()
}
