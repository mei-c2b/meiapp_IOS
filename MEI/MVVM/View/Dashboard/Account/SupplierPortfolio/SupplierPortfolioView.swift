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
    @State private var showDeleteItemAlert: Bool = false
    @State private var updatePortfolio: Bool = false
    @State private var updateItemId: Int?
    @State private var moreDataStringArray: [String] = []
    @State var isBusinessInfoFlow: Bool = false
    @Binding var hasDirectAccess: Bool
   
    //MARK: View
    var body: some View {
        ZStack{
            VStack(spacing: 0) {
//                NavigationLink(destination: SupplierAddServiceView(updateItemId: $updateItemId), isActive: $isActiveSupplierAddServiceView) {
//                    EmptyView()
//                }
//                NavigationLink(destination: SupplierSlotsScheduleView(isBusinessInfoFlow: isBusinessInfoFlow), isActive: $isActiveSupplierSlotsScheduleView) {
//                    EmptyView()
//                }
//                portfolioHeaderView
//                supplierServiceList
//                portfolioNextBottomButton
                if #available(iOS 16.0, *) {
                    mainView
                        .navigationDestination(isPresented: $isActiveSupplierAddServiceView) {
                            SupplierAddServiceView(updateItemId: $updateItemId)
                        }
                        .navigationDestination(isPresented: $isActiveSupplierSlotsScheduleView) {
                            SupplierSlotsScheduleView(isBusinessInfoFlow: isBusinessInfoFlow, hasDirectAccess: $hasDirectAccess)
                        }
                } else {
                    NavigationLink(destination: SupplierAddServiceView(updateItemId: $updateItemId), isActive: $isActiveSupplierAddServiceView) {
                        EmptyView()
                    }
                    NavigationLink(destination: SupplierSlotsScheduleView(isBusinessInfoFlow: isBusinessInfoFlow, hasDirectAccess: $hasDirectAccess), isActive: $isActiveSupplierSlotsScheduleView) {
                        EmptyView()
                    }
                    mainView
                }
            }
            .task {
                viewModel.callPortfolioItemsApi { status in
                    print("SupplierPortfolioView: \(status)")
                    viewModel.showAlert = !status
                }
            }
            .onAppear{
                updateItemId = nil
            }
            .alert(isPresented: $viewModel.showAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())){
                    if updatePortfolio {
                        viewModel.callPortfolioItemsApi { status in
                            print("SupplierPortfolioView: \(status)")
                            updatePortfolio = false
                        }
                    }
                })
            }
            .alert(Text(LocalizedText.delete_item.localized()),isPresented: $showDeleteItemAlert) {
                Button(role: .cancel) { } label: {
                    Text(LocalizedText.cancel.localized())
                }
                Button(role: .destructive) {
                    // Handle the deletion.
                    actionDeleteItemButton()
                } label: {
                    Text(LocalizedText.delete.localized())
                }
            } message: {
                Text(LocalizedAlertText.are_you_sure_you_want_to_delete_the_item.localized())
            }
            .navigationBarHidden(true)
            .overlay {
                if showingCategorySubcategoryDetail == true {
                    CategorySubCategoryPopView(data: moreDataStringArray) {
                        self.showingCategorySubcategoryDetail = false
                    }
                }
            }
            if viewModel.isLoading {
                SpinnerView()
            }
        }
        
    }
    
    
    private var mainView: some View {
        VStack(spacing: 0) {
            portfolioHeaderView
            supplierServiceList
            portfolioNextBottomButton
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
                        .frame(width: 8, height: 13)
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
                                .onAppear {
                                    if (viewModel.supplierServices.count-1) == index {
                                        viewModel.loadMorePortfolioItemsApi { status in }
                                    }
                                }
                        }
                    }
                    .padding(EdgeInsets(top: 10, leading: 20, bottom: 20, trailing: 20))
                }
                .refreshable {
                    viewModel.callPortfolioItemsApi { status in }
                }
            }
            .overlay {
                ZStack{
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
                    if viewModel.supplierServices.count == 0 {
//                        NoDataFoundView()
                        Text(LocalizedText.please_add_the_services_or_products_you_want_to_sell.localized())
                            .font(MeiFontMontserrat.medium(size: 14))
                            .foregroundColor(MeiColor.black)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal,20)
                    }
                }
            }
    }
    
    func supplierService(_ index: Int,_ supplierService: PortfolioItem) -> some View {
        return VStack {
            VStack(spacing: 0.0, content: {
                HStack(spacing:10) {
                    Spacer()
                    Button {
                        //add edit supplier service action
                        updateItemId = supplierService.id
                        actionEditIconButton()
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
                        viewModel.deleteItemIndex = index
                        viewModel.deleteItemID = supplierService.id
                        showDeleteItemAlert = true
                    } label: {
                        Image(.iconX)
                            .frame(width: 10.0, height: 10.0)
                            .aspectRatio(contentMode: .fit)
                    }
                    .frame(width: 22, height: 22)
                    .background(MeiColor.red)
                    .cornerRadius(5)

                }
                HStack(spacing: 14.0) {
                    ZStack {
//                        AsyncImage(url: URL(string: ServerURL.imageUrl+(supplierService.categories?.first?.category_icon ?? ""))) { phase in // before use
                        AsyncImage(url: URL(string: ServerURL.imageUrl+(supplierService.item_image ?? ""))) { phase in
                            switch phase {
                            case .failure:
                                Image(.placeholderPortfolio)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
//                                    .clipShape(Circle())
                            case .success(let image):
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .aspectRatio(contentMode: .fill)
//                                    .clipShape(Circle())
                            default:
                                ProgressView()
                            }
                        }
//                        .frame(width: 82,height: 82)
                        .frame(width: 102,height: 102)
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
                               .lineLimit(2)
                               .frame(maxWidth: .infinity, alignment: .leading)
                        Spacer().frame(height: 1.0)
                        let tempPrice = String(format: "%.2f", (Double(supplierService.item_price ?? 0.0)))
                        Text((supplierService.currency_symbol ?? "")+tempPrice+" / "+((supplierService.item_unit ?? "") == UnityMeasure.hourly.text ? LocalizedText.hourly.localized() : LocalizedText.qty_colon.localized() + " \(supplierService.item_quantity ?? 0) \(supplierService.measurement_title ?? "")"))
                               .font(MeiFontMontserrat.semiBold(size: 13.0))
                               .foregroundColor(MeiColor.red)
                               .lineLimit(1)
                               .frame(maxWidth: .infinity, alignment: .leading)
                        Spacer().frame(height: 7.0)
                        if let firstItem: PortfolioItemCategories = supplierService.categories?.first {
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
//            .frame(height: 133)
            .frame(minHeight: 133)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(MeiColor.lightGray, lineWidth: 1)
                )
//            .overlay {
//                VStack {
//                    HStack(spacing:10) {
//                        Spacer()
//                        Button {
//                            //add edit supplier service action
//                            updateItemId = supplierService.id
//                            actionEditIconButton()
//                        } label: {
//                            Image(.iconEdit)
//                                .frame(width: 12, height: 12)
//                                .aspectRatio(contentMode: .fit)
//                        }
//                        .frame(width: 22, height: 22)
//                        .background(MeiColor.green)
//                        .cornerRadius(5)
//                        Button {
//                            //add delete supplier service action
//                            viewModel.deleteItemIndex = index
//                            viewModel.deleteItemID = supplierService.id
//                            showDeleteItemAlert = true
//                        } label: {
//                            Image(.iconX)
//                                .frame(width: 10.0, height: 10.0)
//                                .aspectRatio(contentMode: .fit)
//                        }
//                        .frame(width: 22, height: 22)
//                        .background(MeiColor.red)
//                        .cornerRadius(5)
//
//                    }
//                    .padding(.all, 14.0)
//                    Spacer()
//                }
//            }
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
        debugPrint("supplier portfolio: action back button")
        self.dismiss()
    }
    //this function called when next button on tapped.
    func actionNextButton() {
        debugPrint("supplier portfolio: action next button")
        if viewModel.supplierServices.count > 0 {
            self.isActiveSupplierSlotsScheduleView = true
        } else {
            viewModel.errorMessage = LocalizedText.please_add_portfolio_items.localized()
            viewModel.showAlert = true
        }
    }
    
    func actionMoreButton(_ index: Int,_ supplierService: PortfolioItem) {
        debugPrint("supplier portfolio: action more button")
        let data: [String] = (supplierService.categories ?? []).map({ "\($0.category_name ?? "") | \($0.sub_category_name ?? "")" })
        if data.count > 1 {
            self.moreDataStringArray = data
            self.showingCategorySubcategoryDetail = true
        }
    }
    
    func actionAddIconButton() {
        debugPrint("supplier portfolio: action add icon button")
        self.isActiveSupplierAddServiceView = true
    }
    
    func actionEditIconButton() {
        debugPrint("supplier portfolio: action edit icon button")
        self.isActiveSupplierAddServiceView = true
    }
    
    func actionDeleteItemButton() {
        debugPrint("supplier portfolio: action delete button")
        viewModel.callPortfolioDeleteItemsApi { status in
            self.viewModel.showAlert = true
            self.updatePortfolio = status
        }
    }
}

//#Preview {
//    SupplierPortfolioView(hasDirectAccess: .constant(true))
//}

