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
    @State var isActiveServiceSupplierFilterView: Bool = false
    @State var isActiveSupplierDetailsView: Bool = false
    @State var selectedRange: Double = 0.0
    @State var minRange: Double = 1.0
    @State var maxRange: Double = 10.0
    
    @State var headerSize: CGSize = CGSizeZero
    @State var safeAreaInsets: EdgeInsets = EdgeInsets()
//    @State var colorScheme: ColorScheme = .light
    @Environment(\.colorScheme) var colorScheme
    @State var categoriesIds: [String]
    @State var testcome: String?
//    @State var isComingFrom: ViewIdentifier?
    
//    init() {
//        let thumbImage = UIImage(named: "icon_slider_thumb")
//        UISlider.appearance().setThumbImage(thumbImage, for: .normal)
//    }
    
    
    //MARK: View
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                NavigationLink(destination: ServiceSupplierFilterView(), isActive: $isActiveServiceSupplierFilterView) {
                    EmptyView()
                }
                NavigationLink(destination: SupplierDetailsView(), isActive: $isActiveSupplierDetailsView) {
                    EmptyView()
                }
                serviceSupplierHeaderWithBackgroundOnTopSaveArea
                serviceSupplierList
            }
            // .environment(\.colorScheme, .dark)
            .navigationBarHidden(true)
            .sheet(isPresented: $isActiveSortbyView) {
                if #available(iOS 16.4, *) {
                    ServiceSupplierSortbyView()                         .presentationDetents([.height(400)])
                        .presentationDragIndicator(.visible)
                        .presentationCornerRadius(40)
                } else {
                    // Fallback on earlier versions
                    ServiceSupplierSortbyView()                         .presentationDetents([.height(400)])
                        .presentationDragIndicator(.visible)
                }
            }
//            .alert(isPresented: $viewModel.showAlert) {
//                Alert(title: Text(LocalizedText.alert.localized().capitalized),
//                      message: Text(viewModel.alertMessage ?? ""),
//                      dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())) {
//                    
//                })
//            }
            .task {
                viewModel.callSupplierListApi(categoriesIds: categoriesIds) { status in
                    
                }
            }
            //        .background(.white)
            //        .preferredColorScheme(colorScheme)
            //        .onAppear{
            //            colorScheme = .dark
            //        }
            //        .onDisappear{
            //            colorScheme = .light
            //        }
            if viewModel.isLoading {
                SpinnerView()
            }
        }
    }
    
    var serviceSupplierHeaderWithBackgroundOnTopSaveArea: some View {
        GeometryReader { geometry in
            VStack{
            }
            .overlay(content: {
                VStack(content: {
                    serviceSupplierHeader
                })
                .readSize(onChange: { size in
                    headerSize = size
                })
                .frame(width: geometry.size.width, height: headerSize.height)
                .padding(.top, geometry.safeAreaInsets.top)
                .background(LinearGradient.gradient)
                .cornerRadius(30, corners: [.bottomLeft, .bottomRight])
                .edgesIgnoringSafeArea(.top)
            })
//            .frame(width: geometry.size.width, height: headerSize.height-geometry.safeAreaInsets.top)
            .frame(width: geometry.size.width, height: headerSize.height)
            .onAppear {
                safeAreaInsets = geometry.safeAreaInsets
            }
        }
//        .frame(height: headerSize.height-safeAreaInsets.top)
        .frame(height: headerSize.height)
    }
    
    var serviceSupplierHeader: some View {
        VStack(spacing: 0) {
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
                .offset(x:-6)
                Text("Avenida das Flores, 730 - Bom Jardim sector 47 dk")
                    .font(MeiFontMontserrat.semiBold(size: 13.0))
                    .foregroundColor(MeiColor.white)
                    .lineLimit(1)
                    .frame(height: 20)
                    .padding(.trailing, 6)
                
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
                VStack(spacing:5) {
                    HStack {
                        Text(LocalizedText.range.localized())
                            .foregroundColor(MeiColor.white)
                            .font(MeiFontMontserrat.bold(size: 14))
                        Spacer()
//                        Text("\(preciseRound(selectedRange, precision: .ones)) " + LocalizedText.km.localized())
                        Text("\(Int(selectedRange)) " + LocalizedText.km.localized())
                            .foregroundColor(MeiColor.white)
                            .font(MeiFontMontserrat.medium(size: 12.0))
                    }
//                    Slider(value: $selectedRange, in: -minRange...maxRange)
//                        .accentColor(MeiColor.white)
                    DavSlider(
                        rangeValue: minRange...maxRange,
                        slideValue: $selectedRange,
                        trackColor: MeiColor.midRed,
                        activeTrackColor: MeiColor.white,
                        trackHeight: 8.0,
                        knobImage: Image(.iconSliderThumb)
                    )
                    HStack {
                        Text("\(minRange) " + LocalizedText.km.localized())
                            .foregroundColor(MeiColor.white)
                            .font(MeiFontMontserrat.medium(size: 12.0))
                        Spacer()
                        Text("\(Int(maxRange)) " + LocalizedText.km.localized())
                            .foregroundColor(MeiColor.white)
                            .font(MeiFontMontserrat.medium(size: 12.0))
                    }
                }
                Button {
                    actionSortByButton()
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
                   
                }
            }
            .overlay {
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        //next arrow right icon
                        Button(action: { actionFilterButton() }, label: {
                            Image(.iconFilter)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 30, height: 24)
                        })
                        .frame(width: 50, height: 50)
                        .background(MeiColor.red)
                        .cornerRadius(7.0)
                    }
                }
                .padding(.all, 20)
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
                            Text("2 " + LocalizedText.km.localized())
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
            .onTapGesture {
                //navigate to SupplierDetailsView
                self.isActiveSupplierDetailsView = true
            }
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
    
    func actionFilterButton() {
        self.isActiveServiceSupplierFilterView = true
    }
    
}

//#Preview {
//    ServiceSupplierView()
//}


