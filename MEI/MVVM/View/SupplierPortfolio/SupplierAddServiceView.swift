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
    @FocusState var isPriceFocused:Bool
    @State var itemWith: CGFloat = 50
//    @State var data: [String] = ["Afds","Art","Art","Afds","Art","Art", "d","njdksncjdks","cdscdsjk"]
    @State var categoryHeight: CGFloat = 60
    
  
    
    @State private var selectedUnityMeasure: String?
    @State private var selectedUnityMeasureIndex: Int?
    @State var selectionUnityMeasure = [
           "hours",
           "quantity",
           "kg"
       ]
    
    @State private var selectedQuantity: String?
    @State private var selectedQuantityIndex: Int?
    @State var selectionQuantity = [
           "2",
           "4",
           "6"
       ]
    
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
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.alertMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
            }
            .navigationBarHidden(true)
            .task {
                viewModel.callCategoriesApi { status in
                    showingAlert = !status
                }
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
                        
                        VStack {
                            VStack(spacing:0) {
                                if viewModel.data.count != 0 {
                                    //                                    categorySubCategoryList
                                    GeometryReader { gr in
                                        FlexibleView(availableWidth: gr.size.width, data: viewModel.data, spacing: 10, alignment: .leading) { element in
                                            HStack(spacing: 0) {
                                                Text(element)
                                                    .font(MeiFontMontserrat.medium(size: 12.0))
                                                    .padding(.horizontal, 12)
                                                Button {
                                                    viewModel.data.removeLast()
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
                                            
//                                            viewModel.clearSubCategories()
                                            viewModel.selectedCategoryID = viewModel.selectionCategories[index].id
                                            
                                            viewModel.selectionSubCategories.append(contentsOf: viewModel.selectionCategories[index].sub_categories ?? [])
                                            
//                                            viewModel.subCategory
                                            viewModel.selectionSubCategoriesString = viewModel.selectionSubCategories.map({ $0.name ?? ""})

//                                            var id : Int?
//                                            var parent_id : Int?
//                                            var name : String?
//                                            var icon_path : String?
//                                            var sub_categories : [CategorySubCategory]?
//                                            
//                                            let tempSubcat
//
//                                            viewModel.selectionSubCategories.insert(SubCategory.init()
//                                                                                    , at: 0)
//                                            selectedOption
//                                            viewModel.updateSubCategories()
                                        } else {
//                                            viewModel.clearSubCategories()
                                        }
                                    }
                                Spacer().frame(height: 20)
                                
                                
                                //sub category
                                TextFieldDropDownView(titleIcon: Image(.iconSubCategory),frameTitleIcon: CGSize(width: 16, height: 16),title: LocalizedText.sub_category.localized().uppercased(),selectionOption: $viewModel.selectionSubCategoriesString, selectedOption: $viewModel.selectedSubCategory, tag: $viewModel.selectedSubCategoryIndex
//                                                      callbackSelectionOptionEmpty: {
//                                    print("subcategory no data")
//                                }
                                )
                                    .id(Field.subCategoryField)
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
                        TextFieldDropDownView(titleIcon: Image(.iconMeasure),frameTitleIcon: CGSize(width: 18, height: 13),title: LocalizedText.unity_of_measure.localized().uppercased(),selectionOption: $selectionUnityMeasure, selectedOption: $selectedUnityMeasure, tag: $selectedUnityMeasureIndex)
                            .id(Field.unityMeasureField)
                        
                        //quantity
                        TextFieldDropDownView(titleIcon: Image(.iconQuantity),frameTitleIcon: CGSize(width: 16, height: 18),title: LocalizedText.quantity.localized().uppercased(),selectionOption: $selectionQuantity, selectedOption: $selectedQuantity, tag: $selectedQuantityIndex,placeholderText: LocalizedText.enter_quantity___.localized())
                            .id(Field.unityMeasureField)
                        
                        //price
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconPriceTag),
                            frameTitleIcon: CGSize(width: 17, height: 17),
                            title: LocalizedText.price.localized().uppercased(),
                            text: $viewModel.price,
                            placeholder: LocalizedText.enter_price___.localized(), focusedField: isPriceFocused
                        ).id(Field.priceField)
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
                Text(LocalizedText.add_item.localized().uppercased())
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
        self.dismiss()
    }
    
    //this function called when add icon button on tapped.
    func actionAddIconButton() {
        debugPrint("action add icon button")
        viewModel.appendCategory()
        
    }
    //this function called when cross icon button on tapped.
    func actionCrossIconButton() {
        debugPrint("action cross icon button")
        
    }
}

#Preview {
    SupplierAddServiceView()
}
