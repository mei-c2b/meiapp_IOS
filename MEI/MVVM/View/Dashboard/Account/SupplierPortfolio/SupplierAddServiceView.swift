//
//  SupplierAddServiceView.swift
//  MEI
//
//  Created by Visions  IOS on 22/07/24.
//

import SwiftUI

struct SupplierAddServiceView: View {
    
    @Environment(\.dismiss) var dismiss
    @StateObject var viewModel = SupplierAddServiceViewModel()
    @State var showingAlert:Bool = false
    @FocusState var isServiceFocused:Bool
    @FocusState var isCategoryFocused:Bool
    @FocusState var isSubCategoryFocused:Bool
    @FocusState var isUnityMeasureFocused:Bool
    @FocusState var isQuantityFocused:Bool
    @FocusState var isPriceFocused:Bool
    @State var itemWith: CGFloat = 50
//    @State var data: [String] = ["Afds","Art","Art","Afds","Art","Art", "d","njdksncjdks","cdscdsjk"]
    @State var categoryHeight: CGFloat = 60
    @State var updateItemId: Int?
    
    @State private var itemAddOrUpdate = false
    
    @State private var scrollViewProxy: ScrollViewProxy?
    
  
    
    private let menuItems = ContextMenu {
        Button {
            // Add this item to a list of favorites.
        } label: {
            Label("Add to Favorites", systemImage: "heart")
        }
        Button {
            // Open Maps and center it on this item.
        } label: {
            Label("Show in Maps", systemImage: "mappin")
        }
    }
    @State private var shouldShowMenu = true
    
    var body: some View {
        ZStack {
            VStack{
                addServiceHeaderView
                addSupplierServiceTextFields
                portfolioAddItemBottomButton
            }
            .alert(isPresented: $showingAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.alertMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())) {
                    if itemAddOrUpdate {
                        dismiss()
                    }
                })
            }
            .navigationBarHidden(true)
            .task {
                viewModel.callCategoriesApi { status in
                    showingAlert = !status
                    if let id = updateItemId {
                        viewModel.callPortfolioItemsApi(itemID: id) { status in
                            showingAlert = !status
                        }
                    }
                }
            }
            .onTapGesture {
                hideKeyboard()
            }
            if viewModel.isLoading {
                SpinnerView()
            }
        }
    }
    
    var addServiceHeaderView: some View {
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
                    .font(MeiFontMontserrat.bold(size: 15))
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
    
    var addSupplierServiceTextFields: some View {
        ZStack {
            ScrollViewReader { reader in
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 29, content: {
                        HStack(content: {
                            Image(.placeholderAddSupplierService)
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 82, height: 82)
                        })
                        
                        //service
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconEditService),
                            frameTitleIcon: CGSize(width: 18, height: 18),
                            title: LocalizedText.item.localized().uppercased(),
                            text: $viewModel.service,
                            placeholder: LocalizedText.enter_service___.localized(),focusedField: isServiceFocused
                        ).id(Field.serviceField)
                            .onTapGesture { isServiceFocused = true; scrollViewProxy?.scrollTo(Field.serviceField)}
                        
                        VStack {
                            VStack(spacing:0) {
                                if viewModel.arrSelectedCategoriesString.count != 0 {
                                    //                                    categorySubCategoryList
                                    GeometryReader { gr in
                                        FlexibleView(availableWidth: gr.size.width, data: viewModel.arrSelectedCategoriesString, spacing: 10, alignment: .leading) { element in
                                            HStack(spacing: 0) {
                                                Text(element)
                                                    .font(MeiFontMontserrat.medium(size: 12.0))
                                                    .padding(.horizontal, 12)
                                                Button {
//                                                    viewModel.data.removeLast()
                                                    viewModel.removeSelectedCategory(item: element)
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
                                    .frame(height: categoryHeight)
                                    Spacer().frame(height: 20)
                                }
                                
                                //category
                                TextFieldDropDownView(titleIcon: Image(.iconCategory),frameTitleIcon: CGSize(width: 16, height: 16),title: LocalizedText.category.localized().uppercased(),selectionOption: $viewModel.selectionCategoriesString, selectedOption: $viewModel.selectedCategory, tag: $viewModel.selectedCategoryIndex)
                                    .id(Field.categoryField)
                                    .onChange(of: viewModel.selectedCategory) { newValue in
                                        if let index = viewModel.selectedCategoryIndex {
                                            viewModel.clearSubCategories()
                                            viewModel.selectedCategoryID = viewModel.selectionCategories[index].id
                                            viewModel.selectionSubCategories.append(contentsOf: viewModel.selectionCategories[index].sub_categories ?? [])
                                            viewModel.selectionSubCategoriesString = viewModel.selectionSubCategories.map({ $0.name ?? ""})
                                        } else {
                                            viewModel.clearSubCategories()
                                        }
                                    }
                                Spacer().frame(height: 20)
                                
                                //sub category
                                TextFieldDropDownView(titleIcon: Image(.iconSubCategory),frameTitleIcon: CGSize(width: 16, height: 16),title: LocalizedText.sub_category.localized().uppercased(),selectionOption: $viewModel.selectionSubCategoriesString, selectedOption: $viewModel.selectedSubCategory, tag: $viewModel.selectedSubCategoryIndex, callbackSelectionOptionEmpty: {
                                    print("subcategory list empty")
                                    if (viewModel.selectedCategory ?? "").isEmpty {
                                        viewModel.alertMessage = LocalizedAlertText.please_select_category
                                    } else {
                                        viewModel.alertMessage = LocalizedAlertText.subCategory_have_no_items_select_other_category
                                    }
                                    showingAlert = true
                                }
                                )
                                    .id(Field.subCategoryField)
                                    .onChange(of: viewModel.selectedSubCategory) { newValue in
                                        if let index = viewModel.selectedSubCategoryIndex {
                                            viewModel.selectedSubCategoryID  = viewModel.selectionSubCategories[index].id
                                        }
                                    }
                                Spacer().frame(height: 14)
                                
                                HStack {
                                    Spacer()
                                    Button {
                                        //add supplier service category and subcategory action
                                        actionAddIconButton()
                                    } label: {
                                        Image(.iconAdd2)
                                            .frame(width: 24, height: 24)
                                            .aspectRatio(contentMode: .fit)
                                    }
                                    .frame(width: 25, height: 25)
                                    .background(MeiColor.red)
                                    .cornerRadius(5)
                                }
                            }
                            .padding(.all,20)
                        }
                        .background(MeiColor.lightPink)
                        .cornerRadius(5.0)
                        
                        //unity_measure
                        TextFieldDropDownView(titleIcon: Image(.iconMeasure),frameTitleIcon: CGSize(width: 18, height: 13),title: LocalizedText.unity_of_measure.localized().uppercased(),selectionOption: $viewModel.selectionUnityMeasure, selectedOption: $viewModel.selectedUnityMeasure, tag: $viewModel.selectedUnityMeasureIndex)
                            .id(Field.unityMeasureField)
                            .onChange(of: viewModel.selectedUnityMeasureIndex) { newValue in
                                viewModel.unityMeasureID =  viewModel.selectedUnityMeasureIndex
                            }
                        
                        //quantity Textfield
                        VStack(spacing: 6.0) {
                            HStack {
                                Image(.iconQuantity)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 16.0, height: 18.0)
                                Text(LocalizedText.quantity.localized().uppercased())
                                    .font(MeiFontMontserrat.bold(size: 14.0))
                                Spacer()
                            }
                            HStack(spacing: 14.0) {
                                TextField(LocalizedText.enter_quantity___.localized(), text: $viewModel.quantity, onEditingChanged: { (editingChanged) in
                                    
                                })
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                .keyboardType(.numberPad)
                                .focused($isQuantityFocused)
                                .toolbar {
                                    if isQuantityFocused {
                                        ToolbarItemGroup(placement: .keyboard) {
//                                            HStack{
                                                Spacer()
                                                Button("Done") {
                                                    isQuantityFocused = false
                                                }
//                                            }
//                                            .padding()
                                        }
                                    }
                                }
                            }
                            .padding(.horizontal, 14.0)
                            .frame(height: 48.0)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(MeiColor.lightGray, lineWidth: 1) // Border color and width
                                    .padding(.all, 1)
                            )
                            .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
                        }
                        .padding(0)
                        .id(Field.quantityField)
                        .onTapGesture { isQuantityFocused = true; scrollViewProxy?.scrollTo(Field.quantityField)}
                        
                        //price
                        VStack(spacing: 6.0) {
                            HStack {
                                Image(.iconPriceTag)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 17.0, height: 17.0)
                                Text(LocalizedText.price.localized().uppercased())
                                    .font(MeiFontMontserrat.bold(size: 14.0))
                                Spacer()
                            }
                            HStack(spacing: 14.0) {
                                TextField(LocalizedText.enter_price___.localized(), text: $viewModel.price, onEditingChanged: { (editingChanged) in
                                    
                                })
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                .keyboardType(.numberPad)
                                .focused($isPriceFocused)
                                .toolbar {
                                   if isPriceFocused {
                                        ToolbarItemGroup(placement: .keyboard) {
//                                            HStack{
                                                Spacer()
                                                Button("Done") {
                                                    isPriceFocused = false
                                                }
//                                            }
//                                            .padding()
                                        }
                                    }
                                }
                            }
                            .padding(.horizontal, 14.0)
                            .frame(height: 48.0)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(MeiColor.lightGray, lineWidth: 1) // Border color and width
                                    .padding(.all, 1)
                            )
                            .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
                        }
                        .padding(0)
                        .id(Field.priceField)
                        .onTapGesture { isPriceFocused = true; scrollViewProxy?.scrollTo(Field.priceField) }
                    })
                    .padding(.top, 10)
                    .padding(.horizontal,20.0)
                    .navigationBarHidden(true)
                    //                    .onAppear{
                    //                        self.keyboard.addObserver()
                    //                    }.onDisappear {
                    //                        self.keyboard.removeObserver()
                    //                    }
                    //                    .padding(.bottom, keyboard.height > 0 ? (keyboard.height - 90) : keyboard.height)
                }
                .onAppear {
                    scrollViewProxy = reader
                }
            }
        }
        
    }
  
    

    
    
//    var categorySubCategoryList: some View {}
//    
//    func categorySubCategory() -> some View {}
    
    var portfolioAddItemBottomButton: some View {
            Button {
                actionAddItemButton()
            } label: {
                Text(updateItemId != nil ? LocalizedText.update_item.localized().uppercased() : LocalizedText.add_item.localized().uppercased())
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
    func actionAddItemButton() {
        debugPrint("action add item button")
        hideKeyboard()
        if viewModel.validate() {
            if let itemID = updateItemId {
                viewModel.callPostUpdateItemsApi(itemID: itemID) { status in
                    itemAddOrUpdate = status
                    showingAlert = true
                }
            } else {
                viewModel.callPostItemsApi { status in
                    itemAddOrUpdate = status
                    showingAlert = true
                }
            }
        } else {
            showingAlert = true
        }
    }
    
    //this function called when add icon button on tapped.
    func actionAddIconButton() {
        debugPrint("action add icon button")
        hideKeyboard()
        if viewModel.validateAddCategories() {
            viewModel.appendSelectedCategory()
        } else {
            showingAlert = true
        }
        
    }
    //this function called when cross icon button on tapped.
    func actionCrossIconButton() {
        debugPrint("action cross icon button")
    }
}

#Preview {
    SupplierAddServiceView()
}
