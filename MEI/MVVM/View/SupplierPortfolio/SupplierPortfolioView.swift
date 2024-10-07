//
//  SupplierPortfolioView.swift
//  MEI
//
//  Created by Visions  IOS on 22/07/24.
//

import SwiftUI

struct SupplierPortfolioView: View {
    
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @StateObject var viewModel = SupplierPortfolioViewModel()
    @State private var isActiveSupplierAddServiceView: Bool = false
    @State private var isActiveSupplierSlotsScheduleView: Bool = false
    @State private var showingCategorySubcategoryDetail: Bool = false
   
    
    //MARK: View
    var body: some View {
        ZStack{
            VStack(spacing: 0) {
                NavigationLink(destination: SupplierAddServiceView(), isActive: $isActiveSupplierAddServiceView) {
                    EmptyView()
                }
                NavigationLink(destination: SupplierSlotsScheduleView(), isActive: $isActiveSupplierSlotsScheduleView) {
                    EmptyView()
                }
                portfolioHeaderView
                supplierServiceList
                portfolioNextBottomButton
            }
            .task {
                viewModel.callPortfolioItemsApi { status in
                    print("SupplierPortfolioView: \(status)")
                }
            }
            .alert(isPresented: $viewModel.showAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
            }
            .navigationBarHidden(true)
            .overlay {
                if showingCategorySubcategoryDetail == true {
                    CategorySubCategoryPopView {
                        self.showingCategorySubcategoryDetail = false
                    }
                }
            }
            if viewModel.isLoading {
                SpinnerView()
            }
        }
        
    }
    
    var portfolioHeaderView: some View {
        VStack {
            HStack(spacing: 20) {
                Button {
                    actionBackButton()
                } label: {
                    Image(.iconBack)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 6, height: 11)
                }
                .frame(width: 20)
                Spacer()
                Text(LocalizedText.portfolio.localized())
                    .font(MeiFontMontserrat.bold(size: 16))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal, 20)
                    .lineLimit(1)
                Spacer()
               Spacer()
                    .frame(width: 20)
                
            }
            .frame(height: 21)
            .padding(20)
        }
    }
    
    var supplierServiceList: some View {
            VStack(spacing:0) {
                ScrollView(showsIndicators: false) {
                    LazyVGrid(columns: [GridItem(.flexible())], spacing: 20) {
                        ForEach(Array(self.viewModel.supplierServices.enumerated()), id: \.offset) { index, supplierService in
                            self.supplierService(index, supplierService)
                        }
                    }
                    .padding(EdgeInsets(top: 10, leading: 20, bottom: 20, trailing: 20))
                }
            }
            .overlay {
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button {
                            //add supplier service action
                            actionAddIconButton()
                        } label: {
                            Image(.iconAdd)
                                .frame(width: 24, height: 24)
                                .aspectRatio(contentMode: .fit)
                        }
                        .frame(width: 50, height: 50)
                        .background(MeiColor.red)
                        .cornerRadius(7)
                        .padding(.trailing, 20)
                    }
                }
            }
    }
    
    func supplierService(_ index: Int,_ supplierService: SupplierService) -> some View {
        return VStack {
            VStack(spacing: 8.0, content: {
                HStack(spacing: 14.0) {
                    VStack(alignment: .center) {
                        Image(.iconAirplane)
                            .frame(width: 82,height: 82)
                            .aspectRatio(contentMode: .fit)
                            .clipShape(Circle())
                    }
                    .frame(width: 102, height: 102)
                    .overlay {
                        Circle()
                            .stroke(MeiColor.red, lineWidth: 1.3)
                    }
                    VStack(alignment: .leading,spacing: nil, content: {
                        Text(supplierService.item_name ?? "")
                               .font(MeiFontMontserrat.semiBold(size: 15.0))
                               .foregroundColor(MeiColor.black)
                               .lineLimit(1)
                               .frame(maxWidth: .infinity, alignment: .leading)
                        Spacer().frame(height: 1.0)
                        Text("$"+"\(supplierService.item_price ?? 0)"+" / "+LocalizedText.hourly.localized())
                               .font(MeiFontMontserrat.semiBold(size: 13.0))
                               .foregroundColor(MeiColor.red)
                               .lineLimit(1)
                               .frame(maxWidth: .infinity, alignment: .leading)
                        Spacer().frame(height: 7.0)
                        if let firstItem: SupplierCategorySubCategory = supplierService.categories?.first {
                            HStack {
                                Text("\(firstItem.category_name ?? "") | \(firstItem.sub_category_name ?? "")")
                                    .font(MeiFontMontserrat.medium(size: 12.0))
                                    .foregroundColor(MeiColor.gray)
                                    .lineLimit(1)
                                Spacer()
                                if (supplierService.categories?.count ?? 0) > 1 {
                                    Text(LocalizedText.more___.localized())
                                        .font(MeiFontMontserrat.medium(size: 13.0))
                                        .foregroundColor(MeiColor.red)
                                        .onTapGesture {
                                            self.actionMoreButton(index, supplierService)
                                        }
                                }
                            }
                        }
                    })
                }
                
            })
            .padding(EdgeInsets(top: 15, leading: 20, bottom: 20, trailing: 20))
            .clipShape(RoundedRectangle(cornerRadius: 15))
            .frame(height: 133)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(MeiColor.lightGray, lineWidth: 1)
                )
            .overlay {
                VStack {
                    HStack(spacing:10) {
                        Spacer()
                        Button {
                            //add edit supplier service action
                        } label: {
                            Image(.iconEdit)
                                .frame(width: 12, height: 12)
                                .aspectRatio(contentMode: .fit)
                        }
                        .frame(width: 22, height: 22)
                        .background(MeiColor.green)
                        .cornerRadius(5)
                        Button {
                            //add delete supplier service action
                        } label: {
                            Image(.iconX)
                                .frame(width: 10.0, height: 10.0)
                                .aspectRatio(contentMode: .fit)
                        }
                        .frame(width: 22, height: 22)
                        .background(MeiColor.red)
                        .cornerRadius(5)

                    }
                    .padding(.all, 14.0)
                    Spacer()
                }
            }
        }
    }
    
    var portfolioNextBottomButton: some View {
            Button {
                actionNextButton()
            } label: {
                Text(LocalizedText.next.localized().uppercased())
                    .font(MeiFontMontserrat.extraBold(size: 16.0))
                    .foregroundColor(MeiColor.white)
                    .frame(maxWidth: .infinity)
                    .contentShape(Rectangle())
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(LinearGradient.buttonGradient)
            .clipShape(RoundedRectangle(cornerRadius: 7.0))
            .padding(20.0)
    }

    //MARK: Action
    
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("action back button")
        self.dismiss()
    }
    //this function called when next button on tapped.
    func actionNextButton() {
        debugPrint("action next button")
        self.isActiveSupplierSlotsScheduleView = true
    }
    
    func actionMoreButton(_ index: Int,_ supplierService: SupplierService) {
        self.showingCategorySubcategoryDetail = true
    }
    
    //this function called when add icon button on tapped.
    func actionAddIconButton() {
        debugPrint("action add icon button")
        self.isActiveSupplierAddServiceView = true
    }
}

#Preview {
    SupplierPortfolioView()
}

