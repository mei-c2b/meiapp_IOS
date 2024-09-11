//
//  CategorySubCategoryPopView.swift
//  MEI
//
//  Created by Visions  IOS on 29/07/24.
//

import SwiftUI

struct CategorySubCategoryPopView: View {
    
    @State var data: [String] = ["Art | Craft", "Art | painting","Art | drawing","Art | model","Art | design"]
    @State var categoryHeight: CGFloat = 60
    
    var actionDone: (() -> (Void))
    
    var body: some View {
        GeometryReader { geometryReader in
            ZStack {
                VStack {
                    VStack {
                        VStack(spacing: 20) {
                            Text(LocalizedText.categories_sub_categories_n_of_driver_vip.localized())
                                .font(MeiFontMontserrat.bold(size: 16))
                                .foregroundColor(MeiColor.black)
                                .multilineTextAlignment(.center)
                            Rectangle()
                                .fill(MeiColor.lightGray)
                                .frame(height: 1)
                           
                            GeometryReader { gr in
                                ScrollView(showsIndicators: false) {
                                    FlexibleView(availableWidth: gr.size.width, data: data, spacing: 15, alignment: .leading) { element in
                                        HStack(spacing: 0) {
                                            Text(element)
                                                .font(MeiFontMontserrat.medium(size: 14.0))
                                                .padding(.horizontal, 12)
                                                .frame(height: 25)
                                        }
                                        .background(MeiColor.lightPink)
                                        .cornerRadius(7.0)
//                                        .shadow(color: MeiColor.shadow, radius: 4)
                                        .fixedSize()
                                            
                                    }.readSize { size in
                                        print(size.height)
                                        categoryHeight = size.height
                                    }
//                                    .padding(.all,4)
                                }
                            }
                            .padding(.horizontal, 20)
                               
                                Button(action: {self.actionDone()}) {
                                    Text(LocalizedText.done.localized().uppercased())
                                        .font(MeiFontMontserrat.bold(size: 16))
                                        .foregroundColor(MeiColor.white)
                                        .lineLimit(1)
                                        .frame(maxWidth: .infinity)
                                        .contentShape(Rectangle())
                                }
                                .frame(width: (geometryReader.size.width-80), height: 50)
                                .background(LinearGradient.buttonGradient)
                                .cornerRadius(7)
                                .padding(.horizontal, 20)
                        }
                        .padding(.vertical, 20)
                    }
                    .background(MeiColor.white)
                    .cornerRadius(20)
                }
                .frame(height: 350)
                .padding(.all, 20)
            }
            .frame(width: geometryReader.size.width, height: geometryReader.size.height)
            .background(Color.black.opacity(0.5))
        }
    }
}

