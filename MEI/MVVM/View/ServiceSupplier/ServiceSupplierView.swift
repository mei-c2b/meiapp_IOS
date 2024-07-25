//
//  ServiceSupplierView.swift
//  MEI
//
//  Created by Visions  IOS on 25/07/24.
//

import SwiftUI

struct ServiceSupplierView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel = ServiceSupplierViewModel()
    @State var searchText: String = ""
    @State var isActiveSortbyView: Bool = false
    @State var selectedRange: CGFloat = 0.0
    @State var minRange: CGFloat = 0.0
    @State var maxRange: CGFloat = 10.0
    
    init() {
        let thumbImage = UIImage(named: "icon_slider_thumb")
        UISlider.appearance().setThumbImage(thumbImage, for: .normal)
    }
    
    //MARK: View
    var body: some View {
        VStack(spacing: 0) {
            serviceSupplierHeader
                .background(.cyan)
                .clipShape(Rectangle())
            serviceSupplierList
//                .background(.orange)
        }
        .navigationBarHidden(true)
    }
    
    var serviceSupplierHeader: some View {
        VStack(spacing: 0) {
            ZStack {
                VStack {
                    
                }
                .frame(height: 200)
                .background(.orange)
                VStack(spacing: 0) {
                    //                    Spacer()
                    //                        .frame(height: geometryReader.safeAreaInsets.top)
                    HStack(alignment: .center, spacing: 8) {
                        Button {
                            actionBackButton()
                        } label: {
                            Image(.iconBack)
                                .renderingMode(.template)
                                .tint(MeiColor.white)
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 6, height: 11)
                        }
                        .frame(width: 20, height: 20)
                        
                        Text("Avenida das Flores, 730 - Bom Jardim sector 47 dk")
                            .font(MeiFontMontserrat.semiBold(size: 13.0))
                            .foregroundColor(MeiColor.white)
                            .lineLimit(1)
                            .frame(height: 20)
                        
                        Button {
                            
                        } label: {
                            Image(.iconClose2)
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 6, height: 11)
                        }
                        .frame(width: 20, height: 20)
                        Button {
                            
                        } label: {
                            Image(.iconLocation)
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 13, height: 16)
                        }
                        .frame(width: 40, height: 40)
                        .background(MeiColor.midRed)
                        .clipShape(Circle())
                    }
                    .frame(height: 40)
                    Spacer().frame(height: 20)
                    HStack(spacing: 20) {
                        VStack {
                            HStack {
                                Text(LocalizedText.range)
                                    .foregroundColor(MeiColor.white)
                                    .font(MeiFontMontserrat.bold(size: 14))
                                Spacer()
                                Text("\(preciseRound(selectedRange, precision: .tenths)) " + LocalizedText.km)
                                    .foregroundColor(MeiColor.white)
                                    .font(MeiFontMontserrat.medium(size: 12.0))
                            }
                            Slider(value: $selectedRange, in: -minRange...maxRange)
                                .accentColor(MeiColor.white)
                            //                                .tint(MeiColor.green)
                            HStack {
                                Text("\(minRange) " + LocalizedText.km)
                                    .foregroundColor(MeiColor.white)
                                    .font(MeiFontMontserrat.medium(size: 12.0))
                                Spacer()
                                Text("\(maxRange) " + LocalizedText.km)
                                    .foregroundColor(MeiColor.white)
                                    .font(MeiFontMontserrat.medium(size: 12.0))
                            }
                        }
                        Button {
                            
                        } label: {
                            Image(.iconSortby)
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 18, height: 15)
                        }
                        .frame(width: 40, height: 40)
                        .background(MeiColor.midRed)
                        .clipShape(Circle())
                    }
                    .padding(.bottom, 23.0)
                }
                .padding(.horizontal, 20)
                .background(LinearGradient.gradient)
                .cornerRadius(30, corners: [.bottomLeft, .bottomRight])
            }
        }
        
    }
    
    var serviceSupplierList: some View {
            VStack(spacing:0) {
                ScrollView(showsIndicators: false) {
                    LazyVGrid(columns: [GridItem(.flexible())], spacing: 20) {
                        ForEach(Array(viewModel.serviceSupplier.enumerated()), id: \.offset) { index, serviceSupplier in
                            self.serviceSupplier(index, serviceSupplier)
                        }
                    }
                    .padding(.all, 20)
                }
                .onAppear() {
                    viewModel.fetchServiceSupplier()
                }
            }
    }
    
    func serviceSupplier(_ index: Int,_ serviceSupplier: String) -> some View {
        return VStack {
            VStack(alignment: .leading, spacing: 8.0, content: {
                HStack(spacing: 14.0, content: {
                    Image(.placeholderProfile)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .background(MeiColor.white)
                        .clipShape(Circle())
                        .frame(width: 56,height: 56)
//                        .overlay {
//                            Circle()
//                                .stroke(MeiColor.white, lineWidth: 3.0)
//                        }
                        .shadow(color: MeiColor.black.opacity(0.13), radius: 4, x: 0, y: 0)
                    VStack(spacing: 3, content: {
                        HStack {
                            Text("Johny Mira")
                                   .font(MeiFontMontserrat.semiBold(size: 15.0))
                                   .foregroundColor(MeiColor.black)
                                   .lineLimit(1)
                            Spacer()
                            Text("2 " + LocalizedText.km)
                                .font(MeiFontMontserrat.semiBold(size: 12.0))
                                   .foregroundColor(MeiColor.gray)
                                   .lineLimit(1)
                        }
                        HStack {
                            HStack(spacing: 2, content: {
                                ForEach(0..<5) { item in
                                    Image(.iconFilledStar)
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 11,height: 11)
                                }
                            })
                            Text("5.0")
                                .font(MeiFontMontserrat.medium(size: 12.0))
                                   .foregroundColor(MeiColor.gray)
                                   .lineLimit(1)
                            Spacer()
                        }
                        HStack{
                            Text("$\(10.00, specifier: "%.2f") - $\(50.00, specifier: "%.2f")")
                                .font(MeiFontMontserrat.semiBold(size: 13))
                                   .foregroundColor(MeiColor.red)
                                   .lineLimit(1)
                            Spacer()
                        }
                    })
                })
                Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pellentesque et ligula.")
                    .font(MeiFontMontserrat.medium(size: 13.0))
                       .foregroundColor(MeiColor.gray)
            })
            .padding(EdgeInsets(top: 15, leading: 20, bottom: 20, trailing: 20))
            .clipShape(RoundedRectangle(cornerRadius: 15))
            .frame(height: 133)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(MeiColor.lightGray, lineWidth: 1)
                )
        }
    }
    
  
    
    //MARK: Action
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("action back button")
        self.dismiss()
    }
    
    func actionSortByButton() {
        isActiveSortbyView.toggle()
    }
    
    func actionSearchButton() {
        
    }
    
}

#Preview {
    ServiceSupplierView()
}


