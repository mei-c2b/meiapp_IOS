//
//  HomeView.swift
//  MEI
//
//  Created by Visions  IOS on 11/07/24.
//

import SwiftUI

struct HomeView: View {
//    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = HomeViewModel()
    @EnvironmentObject var networkMonitor: NetworkMonitor
    @EnvironmentObject var appRootManager: AppRootManager
//    @State private var isActiveLoginView: Bool = false
    @State var isActiveServiceSupplierView: Bool = false
    @State var isActiveChoosebyCategoryView: Bool = false
    
//    @State var colorScheme: ColorScheme = .light
    @Environment(\.colorScheme) var colorScheme
    @State var categoriesIds: [String] = []
    @State var subCategoriesIds: [String] = []
    @State var selectedCategories: [Category] = []
    @State var searchKeyword: String = ""
    @State var isLoaded: Bool = false
//    @State var isActiveSettingsView: Bool = false
    @StateObject private var locationManager = LocationPermissionManager()
    @EnvironmentObject var appData: AppData
 
    //MARK: View
    var body: some View {
        VStack {
            if networkMonitor.isConnected {
                ZStack{
                    if #available(iOS 16.0, *) {
                        mainView
                            .navigationDestination(isPresented: $isActiveServiceSupplierView) {
                                ServiceSupplierView(categoriesIds: $categoriesIds, subCategoriesIds: $subCategoriesIds, searchKeyword: $searchKeyword)
                            }
                            .navigationDestination(isPresented: $isActiveChoosebyCategoryView) {
                                ChoosebyCategoryView(categories: $selectedCategories, searchKeyword: $searchKeyword)
                            }
                        //                        .navigationDestination(isPresented: $isActiveSettingsView) {
                        //                            SettingsView()
                        //                        }
                            .onAppear {
                                self.enableLightStatusBar(viewName: .HomeView)
                            }
                    } else {
                        NavigationLink(destination: ServiceSupplierView(categoriesIds: $categoriesIds, subCategoriesIds: $subCategoriesIds, searchKeyword: $searchKeyword), isActive: $isActiveServiceSupplierView) {
                            EmptyView()
                        }
                        NavigationLink(destination: ChoosebyCategoryView(categories: $selectedCategories, searchKeyword: $searchKeyword), isActive: $isActiveChoosebyCategoryView) {
                            EmptyView()
                        }
                        //                    NavigationLink(destination: SettingsView(), isActive: $isActiveSettingsView) {
                        //                        EmptyView()
                        //                    }
                        mainView
                            .onAppear {
                                self.enableLightStatusBar(viewName: .HomeView)
                            }
                    }
                    if viewModel.isLoading {
                        SpinnerView()
                    }
                }
            } else {
                NoNetworkView()
                    .onAppear {
                        self.enableLightStatusBar(viewName: .None)
                    }
            }
        }
//        .toolbarColorScheme(.light, for: .navigationBar)
        
    }
        
        var mainView: some View {
            VStack(spacing: 0.0) {
                GeometryReader{ mainGeometryReader in
                    VStack(spacing: 0.0) {
                        VStack(spacing:0.0){
                            Spacer()
                                .frame(height: mainGeometryReader.safeAreaInsets.top)
                                VStack {
                                    HStack {
                                        VStack(spacing: 7.0) {
                                            HStack {
                                                Text(Prefs.shared.isAccessToken.isEmpty
                                                     ?
                                                     LocalizedText.hey.localized()
                                                     :
                                                        LocalizedText.hey.localized() + (Prefs.shared.isFirstName.isEmpty ? "" : ", " + Prefs.shared.isFirstName)
//                                                     LocalizedText.hey.localized() + ((Prefs.shared.isFirstName + Prefs.shared.isLastName).isEmpty ? "" : ", " + Prefs.shared.isFirstName + " " + Prefs.shared.isLastName)
                                                )
                                                    .font(MeiFontMontserrat.bold(size: 22.0))
                                                    .foregroundColor(MeiColor.white)
                                                Spacer()
                                                if (Prefs.shared.isAccessToken.isEmpty == true) {
                                                    HStack(content: {
                                                        Image(.iconUser)
                                                            .resizable()
                                                            .renderingMode(.template)
                                                            .foregroundColor(MeiColor.white)
                                                            .frame(width: 16, height: 16)
                                                        Text(viewModel.loginAttributedString)
                                                            .font(MeiFontMontserrat.medium(size: 16.0))
                                                            .foregroundColor(MeiColor.white)
                                                    })
                                                    .onTapGesture {
                                                        actionLogin()
                                                    }
                                                }
                                            }
                                            HStack {
                                                Text(LocalizedText.what_are_you_looking_for_today.localized())
                                                    .font(MeiFontMontserrat.medium(size: 14.0))
                                                    .foregroundColor(MeiColor.white)
                                                Spacer()
                                            }
                                        }
                                        .frame(height: 102)
                                    }
                                    HStack{
                                        TextField("", text: $viewModel.categorySearchText, prompt: Text(LocalizedText.search_by_productservice.localized()).foregroundColor(MeiColor.white).font(MeiFontMontserrat.medium(size: 12.0)))
                                            .font(MeiFontMontserrat.medium(size: 12.0))
                                            .foregroundColor(MeiColor.white)
                                            .onSubmit {
                                                actionSearchButton()
                                            }
                                            .accentColor(.white)
                                        Button {
                                            actionSearchButton()
                                        } label: {
                                            Image(.iconSearch)
                                                .frame(width: 16.0, height: 16.0)
                                        }
                                        .padding(.vertical, 12.0)
                                    }
                                    .frame(height:40.0)
                                    .padding(.horizontal, 14.0)
                                    .background(MeiColor.midRed)
                                    .cornerRadius(4.0)
                                }
                                .padding(.horizontal, 20)
                                .padding(.bottom, 23.0)
                            
                        }
                        .background(LinearGradient.gradient)
                        .cornerRadius(30, corners: [.bottomLeft, .bottomRight])
                        .ignoresSafeArea()
                        .frame(width: mainGeometryReader.size.width, height: 170)
                        HStack {
                            Text(LocalizedText.or_choose_by_category.localized())
                                .font(MeiFontMontserrat.bold(size: 15.0))
                                .foregroundColor(MeiColor.black)
                                .padding(.horizontal,20)
                            Spacer()
                         }
                        .padding(.vertical, 20)
                        if viewModel.categories.isEmpty && !viewModel.isLoading {
                            NoDataFoundView()
                        } else {
                            categoriesView
                        }
                    }
                    .onAppear() {
                    }
                    
                }
            }
            .alert(isPresented: $viewModel.showAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
            }
            .task {
                if isLoaded == false {
                    viewModel.callCategoriesApi { status in
                        isLoaded = status
                    }
                }
            }
           // .environment(\.colorScheme, .dark)
            .background(.white)
    //        .preferredColorScheme(colorScheme)
            .onAppear{
//                colorScheme = .dark
                if searchKeyword.isEmpty == false {
                    categoriesIds.removeAll()
                    subCategoriesIds.removeAll()
                    subCategoriesIds.removeAll()
                    viewModel.selectedCategoriesIds.removeAll()
                }
            }
    //        .onDisappear{
    //            colorScheme = .light
    //        }
        }
    
    //MARK: Views
    private var categoriesView: some View {
        VStack(spacing: 0) {
                GeometryReader { scrollContainerGeometryReader in
                    ScrollView(showsIndicators: false) {
                  
                        LazyVGrid(columns: Array(repeating: GridItem(.fixed((scrollContainerGeometryReader.size.width-60)/2), spacing: 20), count: 2), spacing: 20) {
                            ForEach(Array(viewModel.categories.enumerated()), id: \.offset) { index, category in
                                
                                ZStack {
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(.white)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 15.0)
//                                                .stroke(MeiColor.lightGray, lineWidth: 1)
                                                .stroke(((viewModel.isSelected("\(index)")) ? MeiColor.red : MeiColor.lightGray), lineWidth: (viewModel.isSelected("\(index)")) ? 1 : 1)
                                        )
                                    VStack(spacing:16){
                                        let urlString: String = ServerURL.imageUrl+(category.icon_path ?? "")
                                        AsyncImage(url: URL(string: urlString)) { phase in
                                            switch phase {
                                            case .failure:
                                                Image("placeholder_category_icon")
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fit)
                                            case .success(let image):
                                                image
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fit)
                                            default:
                                                ProgressView()
                                            }
                                        }
//                                            .padding(.all)
                                            .frame(width: 64, height: 64)
                                            .clipShape(Circle())
                                            .overlay {
                                                Circle()
                                                    .stroke(MeiColor.red, lineWidth: 1.0)
                                            }
                                        Text(category.name ?? "")
                                            .foregroundColor(MeiColor.black)
                                            .font(MeiFontMontserrat.medium(size:15))
                                            .multilineTextAlignment(.center)
                                            .padding(.horizontal,5)
                                    }
                                }
                                .onTapGesture(perform: {
                                    if viewModel.isSelected("\(index)") {
                                        viewModel.removeSelection("\(index)")
                                    } else {
                                        viewModel.addSelection("\(index)")
                                    }
                                })
                                .frame(width: (scrollContainerGeometryReader.size.width-64)/2, height: 153)
                                
                            }
                        }
                        .padding(.vertical, 2.0)
                    }
                    .padding(.horizontal,20)
                    .padding(.bottom,20)
                    .frame(height: scrollContainerGeometryReader.size.height)
                    .refreshable {
                        viewModel.callCategoriesApi { status in }
                    }
                }
            
            
        }
        .overlay {
            if viewModel.selectedCategoriesIds.isEmpty == false {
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
   
    //MARK: Action
    // this function called when next search icon tapped
    func actionSearchButton() {
        //search text
//        viewModel.searchCategories() // before use used for filter
        if (viewModel.categorySearchText.isEmpty == false) {
//            let text: String = viewModel.categorySearchText.removeWhitespaces()
                DispatchQueue.main.async {
                    self.viewModel.selectedCategoriesIds.removeAll()
                self.categoriesIds.removeAll()
                self.subCategoriesIds.removeAll()
                self.selectedCategories.removeAll()
                    self.subCategoriesIds.removeAll()
                    self.searchKeyword = viewModel.categorySearchText
//                    for category in viewModel.categories {
//                        if (category.name ?? "").lowercased().contains(text.lowercased()) {
//                            if let id = category.id {
//                                self.categoriesIds.append("\(id)")
//                                self.selectedCategories.append(category)
//                            }
//                        }
//                    }
//    //            if categoriesIds.count > 0 {
//    //                self.isActiveServiceSupplierView = true
//    //            }
//                    if selectedCategories.count > 0 {
//                        self.isActiveChoosebyCategoryView = true
//                    }
                    self.isActiveServiceSupplierView = true
                }
        } else {
            
        }
    }
    // this function called when login button onTapGesture call
    func actionLogin() {
        //navigate to login screen
//        self.isActiveLoginView = true
        appRootManager.currentRoot = .authentication
//    dismiss()
    }
    // this function called when next arrow right icon tapped
    func actionNextButton() {
        if (viewModel.categorySearchText.isEmpty == false) {
            DispatchQueue.main.async {
                self.categoriesIds.removeAll()
                self.selectedCategories.removeAll()
                self.subCategoriesIds.removeAll()
                self.searchKeyword = viewModel.categorySearchText
                self.isActiveServiceSupplierView = true
            }
        } else {
            if  viewModel.selectedCategoriesIds.count > 0 {
                DispatchQueue.main.async {
                    self.categoriesIds.removeAll()
                    self.selectedCategories.removeAll()
                    self.subCategoriesIds.removeAll()
                    self.searchKeyword = ""
                    for i in viewModel.selectedCategoriesIds {
                        if let index: Int = Int(i) {
//                            if let category = viewModel.categories[index] as? Category {
//                                if category.id != nil {
//                                    self.categoriesIds.append("\(category.id!)")
//                                    self.selectedCategories.append(category)
//                                }
//                            }
                            if viewModel.categories[index].id != nil {
                                self.categoriesIds.append("\(viewModel.categories[index].id!)")
                                self.selectedCategories.append(viewModel.categories[index])
                            }
                        }
                    }
                    //            if categoriesIds.count > 0 {
                    //                self.isActiveServiceSupplierView = true
                    //            }
                    if selectedCategories.count > 0 {
                        self.isActiveChoosebyCategoryView = true
                    }
                }
            }
        }
    }
}

#Preview {
    HomeView()
}

