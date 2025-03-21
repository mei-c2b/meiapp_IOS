//
//  ChoosebyCategoryView.swift
//  MEI
//
//  Created by Visions  IOS on 22/11/24.
//

import SwiftUI

struct ChoosebyCategoryView: View {
    @Environment(\.dismiss) var dismiss
    @State var isActiveServiceSupplierView: Bool = false
    @Environment(\.colorScheme) var colorScheme
    @State var categoriesIds: [String] = []
    @State var subCategoriesIds: [String] = []
    @Binding var categories: [Category]
    @State var selectedCategories: [String: [SubCategory]] = [:]
    @State var selectedSubCategories: [String: [SubCategory]] = [:]
    @Binding var searchKeyword: String
    @State private var isLoaded: Bool = false
    
    //MARK: View
    var body: some View {
        if #available(iOS 16.0, *) {
            mainView
                .navigationDestination(isPresented: $isActiveServiceSupplierView) {
                    ServiceSupplierView(categoriesIds: $categoriesIds, subCategoriesIds: $subCategoriesIds, searchKeyword: $searchKeyword)
                }
                .onAppear {
                    self.enableLightStatusBar(viewName: .ChoosebyCategoryView)
                }
        } else {
            NavigationLink(destination: ServiceSupplierView(categoriesIds: $categoriesIds, subCategoriesIds: $subCategoriesIds, searchKeyword: $searchKeyword), isActive: $isActiveServiceSupplierView) {
                EmptyView()
            }
            mainView
                .onAppear {
                    self.enableLightStatusBar(viewName: .ChoosebyCategoryView)
                }
        }
    }
    
    var mainView: some View {
        VStack(spacing: 0.0) {
            categoryHeaderView
            categoriesView
        }
        .navigationBarHidden(true)
        .background(.white)
        .onAppear{
            if isLoaded == false {
                isLoaded = true
                for idx in 0..<categories.count {
                    if let categoryID = categories[idx].id {
                        if let subCategories = categories[idx].sub_categories {
                            selectedSubCategories["\(categoryID)"] = subCategories
                        }
                    }
                }
            }
        }
        .overlay {
            if selectedSubCategories.isEmpty == false || categories.isEmpty == false{
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        //next arrow right icon
                        Button(action: { actionNextButton() }, label: {
                            ZStack {
                                Image(.iconRightArrow)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 10, height: 17)
                                    .padding()
                            }
                            .frame(width: 50, height: 50)
                        })
                        .frame(width: 50, height: 50)
                        .background(MeiColor.red)
                        .cornerRadius(7.0)
                        
                    }
                }
                .padding(.all, 20)
            }
        }
    }
    
    //MARK: Views
    private var categoryHeaderView: some View {
        VStack(spacing: 0) {
            GeometryReader { proxy in
                VStack(spacing: 0) {
                    HStack { }.frame(height: proxy.safeAreaInsets.top)
                    HStack {
                        Button {
                            actionBackButton()
                        } label: {
                            ZStack{
                                Image(.iconBack)
                                    .renderingMode(.template)
                                    .tint(MeiColor.white)
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 8, height: 13)
                                    .padding()
                            }
                            .frame(width: 30, height: 30)
                        }
                        .frame(width: 20, height: 20)
//                        .padding(20)
                        .padding(.vertical,20)
                        .padding(.trailing,20)
                        .padding(.leading,14)
                        Spacer()
                    }
                    HStack {
                        VStack(spacing: 7.0) {
                            HStack {
                                Text(Prefs.shared.isAccessToken.isEmpty ? LocalizedText.hey.localized() : LocalizedText.hey.localized() + (Prefs.shared.isFirstName.isEmpty ? "" : ", " + Prefs.shared.isFirstName))
                                        //LocalizedText.hey.localized() + ((Prefs.shared.isFirstName + Prefs.shared.isLastName).isEmpty ? "" : ", " + Prefs.shared.isFirstName + " " + Prefs.shared.isLastName))
                                    .font(MeiFontMontserrat.bold(size: 22.0))
                                    .foregroundColor(MeiColor.white)
                                Spacer()
//                                        if (Prefs.shared.isAccessToken.isEmpty == true) {
//                                            HStack(content: {
//                                                Image(.iconUser)
//                                                    .resizable()
//                                                    .renderingMode(.template)
//                                                    .foregroundColor(MeiColor.white)
//                                                    .frame(width: 16, height: 16)
//                                                Text(viewModel.loginAttributedString)
//                                                    .font(MeiFontMontserrat.medium(size: 16.0))
//                                                    .foregroundColor(MeiColor.white)
//                                            })
//                                            .onTapGesture {
//                                                actionLogin()
//                                            }
//                                        }
                            }
                            HStack {
                                Text(LocalizedText.what_are_you_looking_for_today.localized())
                                    .font(MeiFontMontserrat.medium(size: 14.0))
                                    .foregroundColor(MeiColor.white)
                                Spacer()
                            }
                        }
                        .frame(height: 82)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20.0)
                }
                .background(LinearGradient.gradient)
                .cornerRadius(30, corners: [.bottomLeft, .bottomRight])
                .ignoresSafeArea(edges: .top)
            }
        }
        .frame(height: 170)
    }
    
    private var categoriesView: some View {
        VStack(spacing: 0) {
            HStack {
                Text(LocalizedText.or_choose_by_category.localized())
                    .font(MeiFontMontserrat.bold(size: 15.0))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal,20)
                Spacer()
            }
            .padding(.vertical, 20)
            GeometryReader { scrollContainerGeometryReader in
                ScrollView(showsIndicators: false) {
                    
//                    LazyVGrid(columns: Array(repeating: GridItem(.fixed((scrollContainerGeometryReader.size.width-40)/1), spacing: 20), count: 1), spacing: 20) {
                    VStack(spacing:20.0) {
                        ForEach(Array(categories.enumerated()), id: \.offset) { index, category in
                                VStack(spacing:0.0) {
                                    HStack(spacing:0.0) {
                                        Text(category.name ?? "")
                                            .foregroundColor(MeiColor.black)
                                            .font(MeiFontMontserrat.medium(size:15))
                                            .multilineTextAlignment(.leading)
                                            .frame(height: 50.0)
                                        Spacer()
                                        Image(((selectedCategories["\(category.id ?? -1)"] ?? []).count > 0) ? "icon_up" : "icon_down")
//                                            .renderingMode(.template)
//                                            .tint(MeiColor.lightGray)
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: 10.0, height: 10.0, alignment: .center)
                                    }
                                    .padding(.horizontal, 10.0)
                                    .onTapGesture {
                                        if (selectedCategories["\(category.id ?? -1)"] ?? []).count > 0 {
                                            selectedCategories.removeValue(forKey: "\(category.id ?? -1)")
                                        } else {
                                            selectedCategories["\(category.id ?? -1)"] = category.sub_categories
                                        }
                                    }
                                    subCategoryView(category)
                                }
                                .clipShape(RoundedCorner(radius: 15.0))
                                .overlay{
                                    RoundedRectangle(cornerRadius: 15.0)
                                       .stroke(MeiColor.lightGray, lineWidth: 1)
                                       .padding(1.0)
                                }
//                            }
//                            .onTapGesture(perform: {
//                                if viewModel.isSelected("\(index)") {
//                                    viewModel.removeSelection("\(index)")
//                                } else {
//                                    viewModel.addSelection("\(index)")
//                                }
//                            })
//                            .frame(height: 50.0)
                            
                        }
                    }
                    .padding(.vertical, 2.0)
                }
                .padding(.horizontal,20)
                .padding(.bottom,20)
                .frame(height: scrollContainerGeometryReader.size.height)
            }
        }
    }
    
    private func subCategoryView(_ category: Category) -> some View {
        VStack {
            if (selectedCategories["\(category.id ?? -1)"] ?? []).count > 0 {
                Divider().frame(height: 1.0).background(MeiColor.lightGray).padding(.horizontal,1.0)
                let columns = [GridItem(.flexible()), GridItem(.flexible())]
                //LazyVGrid
                LazyVGrid(columns: columns) {
                    ForEach(Array((selectedCategories["\(category.id ?? -1)"] ?? []).enumerated()), id: \.offset) { index, subCategory in
                        HStack(spacing:0.0) {
                            Text(subCategory.name ?? "")
                                .foregroundColor(MeiColor.black)
                                .font(MeiFontMontserrat.medium(size:12))
                                .multilineTextAlignment(.leading)
                            Spacer()
                            Button {
                                debugPrint("selected sub category: ")
                                let categoryID: String = "\(category.id ?? -1)"
                                let selectedSubCategoriesCount: Int = (selectedSubCategories[categoryID] ?? []).count
                                if  selectedSubCategoriesCount > 0 {
                                    if let idx = (selectedSubCategories[categoryID] ?? []).firstIndex(where: { $0.id == subCategory.id }) {
                                        if selectedSubCategoriesCount == 1 {
                                            selectedSubCategories.removeValue(forKey: categoryID)
                                        } else {
                                            selectedSubCategories[categoryID]?.remove(at: idx)
                                        }
                                    } else {
                                        selectedSubCategories[categoryID] = (selectedSubCategories[categoryID]! + [subCategory])
                                    }
                                } else {
                                    selectedSubCategories[categoryID] = [subCategory]
                                }
                            } label: {
                                if (selectedSubCategories["\(category.id ?? -1)"] ?? []).filter({ $0.id == subCategory.id }).count > 0 {
                                    Image("icon_selected_checkbox")
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 20.0, height: 20.0, alignment: .center)
                                } else {
                                    Image("icon_unselected_checkbox")
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 20.0, height: 20.0, alignment: .center)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 10.0)
                .padding(.vertical, 20.0)
            }
        }
    }
    
    //MARK: Action
    // this function called when back icon tapped
    func actionBackButton() {
        self.dismiss()
    }
    
    // this function called when next arrow right icon tapped
    func actionNextButton() {
        self.isActiveServiceSupplierView = true
        self.categoriesIds.removeAll()
        self.subCategoriesIds.removeAll()
        for category in categories {
            if let categoryID = category.id {
                categoriesIds.append("\(categoryID)")
                if let selectedSubCategory = selectedSubCategories["\(categoryID)"] {
                    for subCategory in selectedSubCategory {
                        if let id = subCategory.id {
                            self.subCategoriesIds.append("\(id)")
                        }
                    }
                }
            }
        }
        if categoriesIds.count > 0 || subCategoriesIds.count > 0 {
            self.isActiveServiceSupplierView = true
        }
    }
}

//#Preview {
//    ChoosebyCategoryView(searchKeyword: .constant(""))
//}
//
