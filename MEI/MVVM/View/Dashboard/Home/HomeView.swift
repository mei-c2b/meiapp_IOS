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
    
//    @State var colorScheme: ColorScheme = .light
    @Environment(\.colorScheme) var colorScheme
    @State var categoriesIds: [String] = []
    
        
    //MARK: View
    var body: some View {
        if networkMonitor.isConnected {
            if #available(iOS 16.0, *) {
                mainView
                    .navigationDestination(isPresented: $isActiveServiceSupplierView) {
                        ServiceSupplierView(categoriesIds: $categoriesIds)
                    }
            } else {
                NavigationLink(destination: ServiceSupplierView(categoriesIds:$categoriesIds), isActive: $isActiveServiceSupplierView) {
                    EmptyView()
                }
                mainView
            }
        } else {
            NoNetworkView()
        }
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
                                                        LocalizedText.hey.localized() + ", " + ((Prefs.shared.isFirstName + Prefs.shared.isLastName).isEmpty ? "John Doe" : Prefs.shared.isFirstName + " " + Prefs.shared.isLastName)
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
                                        TextField("", text: $viewModel.searchText, prompt: Text(LocalizedText.search_by_productservice.localized()).foregroundColor(MeiColor.white).font(MeiFontMontserrat.medium(size: 12.0)))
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
                viewModel.callCategoriesApi { status in }
            }
           // .environment(\.colorScheme, .dark)
            .background(.white)
    //        .preferredColorScheme(colorScheme)
    //        .onAppear{
    //            colorScheme = .dark
    //        }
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
                                                .stroke(((viewModel.isSelected("\(index)")) ? MeiColor.red : MeiColor.lightGray), lineWidth: (viewModel.isSelected("\(index)")) ? 2 : 1)
                                        )
                                    VStack(spacing:16){
                                        let urlString: String = ServerURL.imageUrl+(category.icon_path ?? "")
                                        AsyncImage(url: URL(string: urlString)) { phase in
                                            switch phase {
                                            case .failure:
                                                Image("placeholder_image")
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
        viewModel.searchCategories()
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
        if  viewModel.selectedCategoriesIds.count > 0 {
            DispatchQueue.main.async {
            self.categoriesIds.removeAll()
            for i in viewModel.selectedCategoriesIds {
                if let index: Int = Int(i) {
                    if let category = viewModel.categories[index] as? Category {
                        if let id = category.id as? Int {
                            self.categoriesIds.append("\(id)")
                        }
                    }
                }
            }
            
            if categoriesIds.count > 0 {
                self.isActiveServiceSupplierView = true
            }
            }
        }
    }
}

#Preview {
    HomeView()
}
