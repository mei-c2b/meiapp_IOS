//
//  MyPortfolioView.swift
//  MEI
//
//  Created by Visions  IOS on 18/07/24.
//

import SwiftUI

struct MyPortfolioView: View {
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = MyPortfolioViewModel()
    @State private var showingCategorySubcategoryDetail: Bool = false
    @State private var moreDataStringArray: [String] = []
    @State var placeholderCurrencySymbol: String = ""
    @Binding var supplierID: Int
    @State var isComingFrom: ViewIdentifier?
    
    
    
    //MARK: View
    var body: some View {
        ZStack {
            VStack(spacing:0) {
                portfolioHeaderView
                portfolioList
            }
            .navigationBarHidden(true)
            .overlay {
                if showingCategorySubcategoryDetail == true {
                    CategorySubCategoryPopView(data: moreDataStringArray) {
                        self.showingCategorySubcategoryDetail = false
                    }
                }
            }
            .alert(isPresented: $viewModel.showAlert) {
                Alert(
                    title: Text(LocalizedText.alert.localized().capitalized),
                    message: Text(viewModel.errorMessage ?? ""),
                    dismissButton: .default(
                        Text(LocalizedText.ok.localized().uppercased())
                    )
                )
            }
            .onAppear() {
                enableLightStatusBar(viewName: .None)
            }
            if viewModel.isLoading {
                SpinnerView()
            }
        }
    }
    
    var portfolioHeaderView: some View {
        VStack(spacing: 0) {
            HStack(spacing: 0) {
                Button { actionBackButton() } label: {
                    Image(.iconBack)
                        .renderingMode(.template)
                        .tint(MeiColor.black)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 8, height: 13)
                }
                .frame(width: 20)
                Text(LocalizedText.my_portfolio.localized())
                    .font(MeiFontMontserrat.bold(size: 16))
                    .foregroundColor(MeiColor.black)
                    .lineLimit(1)
                    .frame(maxWidth: .infinity)
                Spacer().frame(width: 20)
            }
            .padding(.horizontal,20)
        }
        .frame(height: 60)
    }
    
    var portfolioList: some View {
            VStack(spacing:0) {
                ScrollView(showsIndicators: false) {
                    LazyVGrid(columns: [GridItem(.flexible())], spacing: 20) {
                        ForEach(Array(viewModel.portfolio.enumerated()), id: \.offset) { index, portfolio in
                            self.portfolio(index, portfolio)
                                .onAppear{
                                    if viewModel.portfolio.count-1 == index {
                                        if isComingFrom == .AccountView {
                                            viewModel.loadMorePortfolioItemsApi() { status in }
                                        } else {
                                            viewModel.loadMorePortfolioItemsApi(supplierID: supplierID) { status in }
                                        }
                                    }
                                }
                        }
                    }
                    .padding(EdgeInsets(top: 10, leading: 20, bottom: 20, trailing: 20))
                }
                .refreshable {
                    if isComingFrom == .AccountView {
                        viewModel.callPortfolioItemsApi { status in
                            viewModel.showAlert = !status
                        }
                    } else {
                        viewModel.callPortfolioItemsApi(supplierID: supplierID) { status in
                            viewModel.showAlert = !status
                        }
                    }
                }
                .onAppear() {
                    if isComingFrom == .AccountView {
                        viewModel.callPortfolioItemsApi { status in
                            viewModel.showAlert = !status
                        }
                    } else {
                        viewModel.callPortfolioItemsApi(supplierID: supplierID) { status in
                            viewModel.showAlert = !status
                        }
                    }
                }
            }.overlay {
                if viewModel.portfolio.count == 0 {
                        NoDataFoundView()
//                    Text(LocalizedText.please_add_the_services_or_products_you_want_to_sell.localized())
//                        .font(MeiFontMontserrat.medium(size: 14))
//                        .foregroundColor(MeiColor.black)
//                        .multilineTextAlignment(.center)
//                        .padding(.horizontal,20)
                }
            }
    }
    
    func portfolio(_ index: Int,_ portfolio: PortfolioItem) -> some View {
        return VStack {
            VStack(spacing: 8.0, content: {
                HStack(spacing: 14.0, content: {
//                    VStack {
//                        ZStack {
//                            Image(.iconAirplane)
//                                .resizable()
//                                .aspectRatio(contentMode: .fit)
//                                .frame(width: 46,height: 33)
////                                .clipShape(Circle())
//                        }
////                        .frame(width: 46,height: 33)
//                    }
                    ZStack {
//                        AsyncImage(url: URL(string: ServerURL.imageUrl+(portfolio.categories?.first?.category_icon ?? ""))) { phase in // before use
                        AsyncImage(url: URL(string: ServerURL.imageUrl+(portfolio.item_image ?? ""))) { phase in
                            switch phase {
                            case .failure:
                                Image("placeholder_portfolio")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                            case .success(let image):
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .aspectRatio(contentMode: .fill)
                            default:
                                ProgressView()
                            }
                        }
                    }
                    .frame(width: 77, height: 77)
                    .clipShape(Circle())
                    .overlay {
                        Circle()
                            .stroke(MeiColor.red, lineWidth: 1.3)
                    }
                    VStack(alignment: .leading,spacing: nil, content: {
                        Text(portfolio.item_name ?? "")
                               .font(MeiFontMontserrat.semiBold(size: 15.0))
                               .foregroundColor(MeiColor.black)
                               .lineLimit(2)
                               .frame(maxWidth: .infinity, alignment: .leading)
                        Spacer().frame(height: 1.0)
                        let tempPrice = String(format: "%.2f", (Double(portfolio.item_price ?? 0.0)))
                        Text((portfolio.currency_symbol ?? placeholderCurrencySymbol)+tempPrice+" / "+((portfolio.item_unit ?? "") == UnityMeasure.hourly.text ? LocalizedText.hourly.localized() : LocalizedText.qty_colon.localized() + " \(portfolio.item_quantity ?? 0) \(portfolio.measurement_title ?? "")"))
                               .font(MeiFontMontserrat.semiBold(size: 13.0))
                               .foregroundColor(MeiColor.red)
                               .lineLimit(1)
                        Spacer().frame(height: 7.0)
                        if let firstItem: PortfolioItemCategories = portfolio.categories?.first {
                            HStack {
                                Text("\(firstItem.category_name ?? "") | \(firstItem.sub_category_name ?? "")")
                                    .font(MeiFontMontserrat.medium(size: 12.0))
                                    .foregroundColor(MeiColor.gray)
                                    .lineLimit(1)
                                Spacer()
                                if (portfolio.categories?.count ?? 0) > 1 {
                                    Text(LocalizedText.more___.localized())
                                        .font(MeiFontMontserrat.medium(size: 13.0))
                                        .foregroundColor(MeiColor.red)
                                        .onTapGesture {
                                            self.actionMoreButton(index, portfolio)
                                        }
                                }
                            }
                        }
                    })
                })
                
            })
            .padding(EdgeInsets(top: 15, leading: 20, bottom: 20, trailing: 20))
            .clipShape(RoundedRectangle(cornerRadius: 15))
//            .frame(height: 108)
            .frame(minHeight: 108)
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
    
    func actionMoreButton(_ index: Int,_ supplierService: PortfolioItem) {
        let data: [String] = (supplierService.categories ?? []).map({ "\($0.category_name ?? "") | \($0.sub_category_name ?? "")" })
        if data.count > 1 {
            self.moreDataStringArray = data
            self.showingCategorySubcategoryDetail = true
        }
    }
}

#Preview {
    MyPortfolioView(supplierID: .constant(-1))
}

