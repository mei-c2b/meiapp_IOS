//
//  CategorySubCategoryPopView.swift
//  MEI
//
//  Created by Visions  IOS on 29/07/24.
//

import SwiftUI

struct CategorySubCategoryPopView: View {
    
    @State var data: [String] = ["Afds","Art","Art","Afds","Art","Art", "d","njdksncjdks","cdscdsjk"]
    @State var categoryHeight: CGFloat = 60
    
    var actionDone: (() -> (Void))
    
    var body: some View {
        GeometryReader { geometryReader in
            ZStack {
                VStack {
                    VStack {
                        VStack(spacing: 20) {
                            Text(LocalizedText.an_additional_delivery_fee_may_be_charged_later_by_the_supplier)
                                .font(MeiFontMontserrat.bold(size: 16))
                                .foregroundColor(MeiColor.black)
                                .multilineTextAlignment(.center)
                            Rectangle()
                                .fill(MeiColor.gray)
                                .frame(height: 1)
                           
                            GeometryReader { gr in
                                ScrollView(showsIndicators: false) {
                                    FlexibleView(availableWidth: gr.size.width, data: data, spacing: 10, alignment: .leading) { element in
                                        HStack(spacing: 0) {
                                            Text(element)
                                                .font(MeiFontMontserrat.medium(size: 14.0))
                                                .padding(.horizontal, 12)
                                            Button {
                                                
                                            } label: {
                                                Image(.iconClose)
                                                    .renderingMode(.template)
                                                    .aspectRatio(contentMode: .fit)
                                                    .frame(width: 9.12,height: 9.12)
                                                    .tint(MeiColor.white)
                                            }
                                            .frame(width: 20,height: 20)
                                            .background(MeiColor.red)
                                            .cornerRadius(5)
                                            .padding(EdgeInsets(top: 3, leading: 0, bottom: 3, trailing: 3))

                                        }
                                        .background(MeiColor.white)
                                        .cornerRadius(7.0)
                                        .shadow(color: MeiColor.shadow, radius: 4)
                                        .fixedSize()
                                            
                                    }.readSize { size in
                                        print(size.height)
                                        categoryHeight = size.height
                                    }
                                }
                            }
                            .padding(.horizontal, 20)
                               
                                Button(action: {self.actionDone()}) {
                                    Text(LocalizedText.done)
                                        .font(MeiFontMontserrat.bold(size: 16))
                                        .foregroundColor(MeiColor.white)
                                        .lineLimit(1)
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

