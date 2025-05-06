//
//  ReceivedOrdersView.swift
//  MEI
//
//  Created by Visions  IOS on 15/07/24.
//

import SwiftUI

struct ReceivedOrdersView: View {
//    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var networkMonitor: NetworkMonitor
    @EnvironmentObject var appRootManager: AppRootManager
    @StateObject var viewModel = ReceivedOrdersViewModel()
//    @State var searchText: String = ""
    @State var isActiveSortbyView: Bool = false
    @State var isActiveFilterView: Bool = false
//    @State private var isActiveLoginView: Bool = false
    @State private var isActiveReceivedOrderDetailsView: Bool = false
//    @State var colorScheme: ColorScheme = .light
    @Environment(\.colorScheme) var colorScheme
    @State private var orderID: Int = -1
//    @FocusState var isSearchFocused:Bool
    @FocusState private var focusedField: Field?
    
    //MARK: View
    var body: some View {
        if networkMonitor.isConnected {
            if #available(iOS 16.0, *) {
                mainView
                    .navigationDestination(isPresented: $isActiveReceivedOrderDetailsView) {
                        ReceivedOrderDetailsView(orderID:$orderID)
                    }
            } else {
                NavigationLink(destination: ReceivedOrderDetailsView(orderID:$orderID), isActive: $isActiveReceivedOrderDetailsView){
                    EmptyView()
                }
                mainView
            }
        } else {
            NoNetworkView()
                .onAppear {
                    self.enableLightStatusBar(viewName: .None)
                }
        }
    }
    
    
    var mainView: some View {
        ZStack {
            VStack(spacing: 0) {
                if (Prefs.shared.isAccessToken.isEmpty == true) {
                    //                NavigationLink(destination: LoginView(isComingFrom: .ChatListView), isActive: $isActiveLoginView){
                    //                    EmptyView()
                    //                }
                    guestUserReceivedOrdersView
                        .onAppear {
                            self.enableLightStatusBar(viewName: .None)
                        }
                } else {
                    topHeaderView
                        .onAppear{
                            let sortby = Prefs.shared.sortbyReceivedOrders
                            viewModel.sortBy = SortBy(rawValue: sortby.sortBy ?? "")
                            viewModel.sortOrder = SortOrder(rawValue: sortby.sortOrder ?? "")
                            
                            let filter = Prefs.shared.filterReceivedOrders
                            viewModel.orderStatus = OrderStatus(rawValue: filter.orderStatus ?? "")
                            viewModel.orderNumber = filter.orderNumber
                            viewModel.orderDate = filter.orderDate
                            viewModel.bookingDate = filter.bookingDate
                        }
                    ordersList
                        .onAppear {
                            self.enableLightStatusBar(viewName: .ReceivedOrdersView)
                        }
                }
            }
            .onAppear {
               
            }
            .onTapGesture {
                if (Prefs.shared.isAccessToken.isEmpty == false) {
                    if focusedField == .searchField {
                        print("received orders: view on tapped when search keyboard is visible")
                        actionSearchButton()
                    }
                }
            }
            // .environment(\.colorScheme, .dark)
            .overlay {
                if Prefs.shared.isAccessToken.isEmpty == false {
                    receivedOrderFilterView
                }
            }
            .task {
                if (Prefs.shared.isAccessToken.isEmpty == false) {
                    viewModel.callBookingsApi { status in }
                }
            }
            .background(.white)
            //        .preferredColorScheme(colorScheme)
            //        .onAppear{
            //            colorScheme = .dark
            //        }
            //        .onDisappear{
            //            colorScheme = .light
            //        }
            .alert(isPresented: $viewModel.showAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
            }
            if viewModel.isLoading {
                SpinnerView()
            }
        }
        
    }
    
    var receivedOrderFilterView: some View {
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
                .sheet(isPresented: $isActiveFilterView) {
                    if #available(iOS 16.4, *) {
                        OrderFilterView(
                            isSelectedID: viewModel.orderStatus?.text,
                            orderNumber: viewModel.orderNumber ?? "",
                            orderDate: viewModel.orderDate,
                            bookingDate: viewModel.bookingDate,
                            callbackOrderFilter: { orderStatus, orderNumber, orderDate, bookingDate in
                            print("received orders: action apply order filter")
                                
                            Prefs.shared.filterReceivedOrders = FilterOrders(orderStatus: orderStatus?.rawValue, orderNumber: orderNumber, orderDate: orderDate, bookingDate: bookingDate)
                                
                            viewModel.orderStatus = orderStatus
                            viewModel.orderNumber = orderNumber
                            viewModel.orderDate = orderDate
                            viewModel.bookingDate = bookingDate
                            viewModel.callBookingsApi { status in }
                        })
                            .presentationDetents([.height(500)])
                            .presentationDragIndicator(.visible)
                            .presentationCornerRadius(40)
                    } else {
                        // Fallback on earlier versions
                        OrderFilterView(
                            isSelectedID: viewModel.orderStatus?.text,
                            orderNumber: viewModel.orderNumber ?? "",
                            orderDate: viewModel.orderDate,
                            bookingDate: viewModel.bookingDate,
                            callbackOrderFilter: { orderStatus, orderNumber, orderDate, bookingDate in
                            print("received orders: action apply order filter")
                                
                                Prefs.shared.filterReceivedOrders = FilterOrders(orderStatus: orderStatus?.rawValue, orderNumber: orderNumber, orderDate: orderDate, bookingDate: bookingDate)
                                
                            viewModel.orderStatus = orderStatus
                            viewModel.orderNumber = orderNumber
                            viewModel.orderDate = orderDate
                            viewModel.bookingDate = bookingDate
                            viewModel.callBookingsApi { status in }
                        })
                            .presentationDetents([.height(500)])
                            .presentationDragIndicator(.visible)
                    }
                }
            }
        }
        .padding(.all, 20)
    }
    
    var guestUserReceivedOrdersView: some View {
        GeometryReader { geometryReader in
            VStack {
                Text(LocalizedText.received_orders.localized())
                    .font(MeiFontMontserrat.bold(size: 16))
                    .foregroundColor(MeiColor.black)
                    .padding(.top,20)
                VStack {
                    Spacer()
                    Image("placeholder_received_orders")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 85)
                    Spacer()
                }
                .frame(height: geometryReader.size.height*0.44)
                ZStack {
                    
                    VStack(spacing: 20.0) {
//                        Text(LocalizedText.access_waits_before_logging_in.localized()) //before use message
                        Text(LocalizedText.login_required.localized())
                            .font(MeiFontMontserrat.medium(size: 20))
                            .foregroundColor(MeiColor.black)
                            .multilineTextAlignment(.center)
                        Button(action: {
                            actionLoginButton()
                        }, label: {
                            Text(LocalizedText.login.localized().uppercased())
                                .font(MeiFontMontserrat.extraBold(size: 16))
                                .foregroundColor(MeiColor.white)
                                .padding(.horizontal, 20)
                        })
                        .frame(height: 36)
                        .background(LinearGradient.buttonGradient)
                        .clipShape(RoundedRectangle(cornerRadius: 7.0))
                    }
                    
                    
                }
                Spacer()
            }
            .frame(width: geometryReader.size.width)
        }
    }
    
    var topHeaderView: some View {
        VStack(spacing: 0) {
            GeometryReader { geometryReader in
                VStack(spacing: 0) {
                    Spacer()
                        .frame(height: geometryReader.safeAreaInsets.top)
                    VStack(spacing: 0) {
                        Text(LocalizedText.received_orders.localized())
                            .font(MeiFontMontserrat.bold(size: 16.0))
                            .foregroundColor(MeiColor.white)
                            .frame(height: 20)
                            .padding(.vertical, 20)
                    }
                    HStack {
                        HStack{
                            TextField("", text: $viewModel.searchText, prompt: Text(LocalizedText.search_orders.localized()).foregroundColor(MeiColor.white).font(MeiFontMontserrat.medium(size: 12.0)))
                                .font(MeiFontMontserrat.medium(size: 12.0))
                                .foregroundColor(MeiColor.white)
                                .onSubmit {
                                    print("received orders: search onSubmit")
                                    actionSearchButton()
                                }
                                .accentColor(.white)
                                .focused($focusedField, equals: .searchField)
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
                        Button {
                            actionSortByButton()
                        } label: {
                            Image(.iconSortby)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 18, height: 15)
                        }
                        .frame(width: 40, height: 40)
                        .background(MeiColor.midRed)
                        .cornerRadius(20)
                        .sheet(isPresented: $isActiveSortbyView) {
                            if #available(iOS 16.4, *) {
                                ReceivedOrdersSortbyView(isSelectedSortBy: viewModel.sortBy, isSelectedItemID: viewModel.sortOrder?.text, callbackReceivedOrdersSort: { sortBy, sortOrder in
                                    print("callback received orders sortby")
                                    Prefs.shared.sortbyReceivedOrders = SortByOrders(sortBy: sortBy?.rawValue, sortOrder: sortOrder?.rawValue)
                                    viewModel.sortBy = sortBy
                                    viewModel.sortOrder = sortOrder
                                    viewModel.callBookingsApi { status in }
                                })
                                    .presentationDetents([.height(580)])
                                    .presentationDragIndicator(.visible)
                                    .presentationCornerRadius(40)
                            } else {
                                // Fallback on earlier versions
                                ReceivedOrdersSortbyView(isSelectedSortBy: viewModel.sortBy, isSelectedItemID: viewModel.sortOrder?.text, callbackReceivedOrdersSort: { sortBy, sortOrder in
                                    print("callback received orders sortby")
                                    
                                    Prefs.shared.sortbyReceivedOrders = SortByOrders(sortBy: sortBy?.rawValue, sortOrder: sortOrder?.rawValue)
                                    
                                    viewModel.sortBy = sortBy
                                    viewModel.sortOrder = sortOrder
                                    viewModel.callBookingsApi { status in }
                                })
                                    .presentationDetents([.height(580)])
                                    .presentationDragIndicator(.visible)
                            }
                        }
                    }
                    .frame(height:40.0)
                    .padding(.bottom, 23.0)
                }
                .padding(.horizontal, 20)
                .background(LinearGradient.gradient)
                .cornerRadius(30, corners: [.bottomLeft, .bottomRight])
                .ignoresSafeArea(edges: .top)
                
            }
        }.frame(height: 123)
    }
    
    var ordersList: some View {
            VStack(spacing:0) {
                ScrollView(showsIndicators: false) {
                    LazyVGrid(columns: [GridItem(.flexible())], spacing: 20) {
                        ForEach(Array(viewModel.orders.enumerated()), id: \.offset) { index, order in
                            self.order(index,order)
                                .onAppear{
                                    if index == viewModel.orders.count-1 {
                                        print("received index :",index,"order: ",index+1)
                                        viewModel.loadMoreReceivedOrders()
                                    }
                                }
                        }
                    }
                    .padding(.all, 20)
                }
                .overlay{
                    if viewModel.orders.isEmpty && !viewModel.isLoading {
                            NoDataFoundView()
                    }
                }
                .refreshable {
                    viewModel.callBookingsApi { status in }
                }
            }
    }
    
   private func order(_ index: Int, _ order: OrderModel) -> some View {
        return HStack(spacing: 0) {
            ZStack {
                HStack(spacing: 0) {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(MeiColor.lightGray, lineWidth: 1)
                        )
                }
                .padding(.all, 1)
                HStack(spacing: 14) {
                    AsyncImage(url: URL(string: ServerURL.imageUrl+order.profile_img)) { phase in
                        switch phase {
                        case .failure:
                            Image("placeholder_profile")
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
                        .frame(width: 70, height: 70)
                        .clipShape(Circle())
                        .shadow(color: MeiColor.black.opacity(0.25), radius: 4, x: 0, y: 1)
                    VStack(spacing:1) {
                        HStack {
                            Spacer()
                            if let orderStatus = OrderStatus(rawValue: order.status) {
                                Rectangle()
                                    .fill(orderStatus.color)
                                    .frame(width: 7, height: 7)
                                Text(orderStatus.text)
                                    .font(MeiFontMontserrat.medium(size: 11))
                                    .foregroundStyle(MeiColor.gray)
                            } else {
                                Text("")
                                    .font(MeiFontMontserrat.medium(size: 11))
                                    .foregroundStyle(MeiColor.gray)
                            }
                        }
                        HStack{
                            Text(order.order_number).font(MeiFontMontserrat.semiBold(size: 15))
                            Spacer()
                           
                        }
                        HStack {
                            Text(order.customer_name)
                                .font(MeiFontMontserrat.medium(size: 13))
                            Spacer()
                        }
                        HStack(spacing:2) {
                            Text(LocalizedText.order_date_colon.localized())
                                .font(MeiFontMontserrat.semiBold(size: 13))
                                .frame(alignment: .top)
                            Text(order.order_date_time.formattedOrderDate)
                                .font(MeiFontMontserrat.medium(size: 13))
                                .foregroundStyle(MeiColor.gray)
                            Spacer()
                        }

                        HStack(alignment:.top,spacing:2) {
                            Text(LocalizedText.booking_date_colon.localized())
                                    .font(MeiFontMontserrat.semiBold(size: 13))
                            Text(order.booking_date_time.formattedBookingDate)
                                    .font(MeiFontMontserrat.medium(size: 13))
                                    .foregroundStyle(MeiColor.gray)
                                Spacer()
                            }
                        HStack() {
                            Text("+\(order.currency_symbol)" + String(format: "%.2f", (order.total_price)))
                                .font(MeiFontMontserrat.semiBold(size: 13))
                                .foregroundStyle(MeiColor.red)
                            Spacer()
                        }
                        
                    }
                }
                .padding(.horizontal, 15)
                .padding(.vertical, 14)
            }
            .frame(minHeight: 125)
            .onTapGesture {
                orderID = order.id
                if orderID != -1 {
                    self.isActiveReceivedOrderDetailsView = true
                }
            }
        }
        
    }
    
    //MARK: Action
    
    func actionSortByButton() {
        isActiveSortbyView.toggle()
    }
    
    func actionSearchButton() {
        debugPrint("received orders: action search button")
        focusedField = nil
        viewModel.callBookingsApi { status in }
    }
    //this function called when login button on tapped.
    func actionLoginButton() {
        //navigate to Login screen
        debugPrint("action Login")
//        self.isActiveLoginView = true
        appRootManager.currentRoot = .authentication
//        dismiss()
    }
    
    func actionFilterButton() {
        self.isActiveFilterView = true
    }
    
}

#Preview {
    ReceivedOrdersView()
}
