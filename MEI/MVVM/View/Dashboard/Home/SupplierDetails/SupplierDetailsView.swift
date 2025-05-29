//
//  SupplierDetailsView.swift
//  MEI
//
//  Created by Visions  IOS on 26/07/24.
//

import SwiftUI


//struct SupplierDetailsViewTest: View {
//    @Environment(\.dismiss) var dismiss
//    @Binding var supplierID: Int
//    @State var isActiveChooseServiceView: Bool = false
//    
//    var body: some View {
//        VStack {
//            Button(action: { isActiveChooseServiceView = true }) {
//                Text("choose service")
//            }
//            Button(action: { dismiss() }) {
//                Text("Back")
//            }
//        }
//        .navigationDestination(isPresented: $isActiveChooseServiceView) {
//            ChooseServiceView(supplierID: supplierID, supplierInfo: UserInfoModel())
//        }
//    }
//    
//}

struct SupplierDetailsView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = SupplierDetailsViewModel()
    @Binding var supplierID: Int
//    @State private var isCustomerAccount: Bool = false
    @State private var selectedTimeSlotIndex: Int?
    @State private var isActiveChatView: Bool = false
    @State var isActiveChooseServiceView: Bool = false
    @State private var isActiveMyPortfolioView: Bool = false
    @State private var showingCategorySubcategoryDetail: Bool = false
    @State private var moreDataStringArray: [String] = []
    @State private var isActiveSupplierReviewView: Bool = false
    @State private var isActiveSupplierAddInformationView: Bool = false
    @State private var toggleRefreshAverageRating: Bool = false
    @State private var totalAverageRating: Double = 0.0
    
    @State var participant: ChatList?
    @EnvironmentObject var appData: AppData
    @EnvironmentObject var appRootManager: AppRootManager
    private let customWidth = ((UIScreen.main.bounds.width-40)*75)/100
    
    var body: some View{
        if #available(iOS 16.0, *) {
            mainView
                .navigationDestination(isPresented: $isActiveChooseServiceView) {
                    ChooseServiceView(supplierID: supplierID, supplierInfo: viewModel.supplierInfo)
                }
                .navigationDestination(isPresented: $isActiveMyPortfolioView) {
                    MyPortfolioView(placeholderCurrencySymbol: viewModel.supplierInfo.currency_symbol ?? "", supplierID: $supplierID)
                }
                .navigationDestination(isPresented: $isActiveSupplierReviewView) {
                    ReviewsView(isCustomerReviews: false, supplierID: $supplierID)
                }
                .navigationDestination(isPresented: $isActiveSupplierAddInformationView) {
                    SupplierAddInformationView(isBuyServiceFlow: true)
                }
                .navigationDestination(isPresented: $isActiveChatView) {
                    ChatView(participant: $participant)
                }
                .onAppear {
                    self.enableLightStatusBar(viewName: .SupplierDetailsView)
                }
        } else {
            NavigationLink(destination: ChooseServiceView(supplierID: supplierID, supplierInfo: viewModel.supplierInfo), isActive: $isActiveChooseServiceView) {
                EmptyView()
            }
            NavigationLink(destination: MyPortfolioView(placeholderCurrencySymbol: viewModel.supplierInfo.currency_symbol ?? "", supplierID: $supplierID), isActive: $isActiveMyPortfolioView) {
                EmptyView()
            }
            NavigationLink(destination: ReviewsView(isCustomerReviews: false, supplierID: $supplierID), isActive: $isActiveSupplierReviewView) {
                EmptyView()
            }
            NavigationLink(destination: SupplierAddInformationView(isBuyServiceFlow: true), isActive: $isActiveSupplierAddInformationView){
                EmptyView()
            }
            NavigationLink(destination: ChatView(participant: $participant), isActive: $isActiveChatView){
                EmptyView()
            }
            mainView
                .onAppear {
                    self.enableLightStatusBar(viewName: .SupplierDetailsView)
                }
        }
    }
    
    var mainView: some View {
        ZStack{
            VStack{
                accountHeaderView
                accountProfileView
                ScrollView {
                    LazyVStack(spacing: 20) {
//                        if isCustomerAccount {
//                            aboutView
//                            myReviewList
//                        } else {
                            aboutView
                            availabilityList
                            portfolioList
                            if (viewModel.supplierInfo.total_review_as_supplier ?? 0) > 0 {
                                supplierReviewList
                            }
//                        }
                        Spacer()
                    }
                }
            }
            .onReceive(NotificationCenter.default.publisher(for: Notification.Name.taskBackToBuyProcess)) { notification in
                if let status = notification.object as? Bool, status == true {
                    print("received taskBackToBuyProcess")
                    withAnimation(.none) {
                        isActiveSupplierAddInformationView = false
                    }
                }
            }
            .alert(isPresented: $viewModel.showAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())) {
                    
                })
            }
            .navigationBarHidden(true)
            .task {
                print("supplierID is here \(supplierID)")
                viewModel.callSupplierInfoApi(supplierID: supplierID) { status in
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                        if viewModel.supplierInfo.total_average_reviews != nil {
                            totalAverageRating = viewModel.supplierInfo.total_average_reviews!
                            print("test cash", totalAverageRating)
                            toggleRefreshAverageRating.toggle()
                        }
                    }
                }
            }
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
    
    var accountHeaderView: some View {
        VStack{
            GeometryReader { proxy in
                VStack(spacing: 0) {
                    HStack { }
                        .frame(height: proxy.safeAreaInsets.top)
                    HStack {
                        Button {
                            actionBackButton()
                        } label: {
                            Image(.iconBack)
                                .renderingMode(.template)
                                .tint(MeiColor.white)
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 8, height: 13)
                                .padding(.vertical, 9.5)
                                .padding(.horizontal, 13.0)
                        }
                        .frame(width: 20, height: 20)
                        .padding(.vertical,20)
                        .padding(.trailing,20)
                        .padding(.leading,14)
                        Spacer()
                        Button {
                            //navigate to chat
                            actionChatButton()
                        } label: {
                            Image(.iconChat)
                                .renderingMode(.template)
                                .tint(MeiColor.white)
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 20, height: 20)
                        }
                        .padding(20)
                    }
                    Spacer()
                }
                .background(LinearGradient.gradient)
                .cornerRadius(30, corners: [.bottomLeft, .bottomRight])
                .ignoresSafeArea(edges: .top)
            }
        }
        .frame(height: 103)
    }
    
    
    var accountProfileView: some View {
        GeometryReader { proxy in
            VStack(spacing: 0) {
                VStack(spacing: 0){
                    AsyncImage(url: URL(string: ServerURL.imageUrl+(viewModel.supplierInfo.supplier_image ?? ""))) { phase in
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
                    .frame(width: 103, height: 103)
                    .background(MeiColor.white)
                    .clipShape(Circle())
                    .overlay {
                        ZStack(alignment: .bottomTrailing){
                            Circle()
                                .stroke(MeiColor.white, lineWidth: 3.0)
                            if viewModel.supplierInfo.supplier_user_document_status == UserStatus.approved.rawValue {
                                Circle()
                                    .fill(.clear)
                                    .background(
                                        Image("code_applied2")
                                            .frame(width: 24, height: 24)
                                            .padding(3 )
//                                            .background(.white)
                                    )
                                    .frame(width: 24, height: 24)
                                    .cornerRadius(12)
                                    .padding(.trailing,-6)
                                    .padding(.bottom,15)
                            }
                        }
                    }
                    .shadow(color: MeiColor.black.opacity(0.13), radius: 4, x: 0, y: 0)
                    
                    .position(x: proxy.size.width/2, y: -16)
                    .background(ignoresSafeAreaEdges: .top)
                }
                .frame(height: 44)
                HStack(spacing: 0) {
                    Spacer().frame(width: 45)
                    Spacer()
                    Text("\(viewModel.supplierInfo.first_name ?? "") \(viewModel.supplierInfo.last_name ?? "")")
                        .font(MeiFontMontserrat.bold(size: 20.0))
                        .foregroundColor(MeiColor.black)
                        .frame(maxWidth: .infinity)
                        .padding(.horizontal, 20)
                    //                            .frame(width: proxy.size.width-100)
                    AsyncImage(url: URL(string: ServerURL.imageUrl+(viewModel.supplierInfo.supplier_nationality_flag ?? ""))) { phase in
                        switch phase {
                        case .failure:
                            Image("placeholder_profile")
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                        case .success(let image):
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                        default:
                            ProgressView()
                        }
                    }
                    .frame(width: 25,height: 25)
                    .clipShape(Circle())
                    Spacer()
                    Spacer().frame(width: 20)
                }
                if viewModel.supplierInfo.company_name != nil {
                    Text(viewModel.supplierInfo.company_name ?? "")
                        .font(MeiFontMontserrat.bold(size: 18))
                        .foregroundColor(MeiColor.black)
                        .padding(.horizontal, 20)
                }
             
                HStack {
                    HStack(spacing: 2, content: {
                        if toggleRefreshAverageRating {
                            RatingsView(value: totalAverageRating, spacing: 2, starSize: 11) { value in
                                print("rating changed")
                            }
                            .allowsHitTesting(false)
                        } else {
                            RatingsView(value: totalAverageRating, spacing: 2, starSize: 11) { value in
                                print("rating changed")
                            }
                            .allowsHitTesting(false)
                        }
                    })
                    Text("\((viewModel.supplierInfo.total_average_reviews ?? 0.0), specifier: "%.1f")")
                        .font(MeiFontMontserrat.medium(size: 12.0))
                        .foregroundColor(MeiColor.gray)
                        .lineLimit(1)
                }
                .frame(height: 17)
                
                HStack{
                    Text("\(viewModel.supplierInfo.currency_symbol ?? "")\((viewModel.supplierInfo.min_price ?? 0.0), specifier: "%.2f") - \(viewModel.supplierInfo.currency_symbol ?? "")\((viewModel.supplierInfo.max_price ?? 0.0), specifier: "%.2f")")
                        .font(MeiFontMontserrat.semiBold(size: 13))
                        .foregroundColor(MeiColor.red)
                        .lineLimit(1)
                        .frame(height: 17)
                    
                }
                Spacer().frame(height: 6)
                Button {
                    actionBuyButton()
//                    appData.notificationType = "received_order"
//                    appData.notificationOrderID = 253
//                    appRootManager.currentRoot = .receivedOrderDetails
                    // Trigger the navigation when the view is tapped
                                      // Here's where you'd call the openNewView extension.
//                                      UIApplication.shared.windows.first?.rootViewController?.view.openNewView(destination:  ReceivedOrderDetailsView(orderID: .constant(253)))
                } label: {
                    Text(LocalizedText.buy.localized().uppercased())
                        .font(MeiFontMontserrat.bold(size: 16.0))
                        .foregroundColor(MeiColor.white)
                        .padding(.horizontal, 30)
                }
//                    .frame(maxWidth: .infinity)
                .frame(height: 36)
                .background(LinearGradient.buttonGradient)
                .clipShape(RoundedRectangle(cornerRadius: 7.0))
            }
        }
        .frame(height: 160 + (viewModel.supplierInfo.company_name != nil ? 20 : 0))
    }
    
    var aboutView: some View {
        VStack(alignment: .leading, spacing: 0) {
//            Spacer().frame(height: 20)
            HStack {
                Text(LocalizedText.about.localized())
                    .font(MeiFontMontserrat.bold(size: 15.0))
                    .foregroundColor(MeiColor.black)
                Spacer()
            }
            Spacer().frame(height: 14)
            HStack {
                Text(viewModel.supplierInfo.about ?? "")
                    .font(MeiFontMontserrat.medium(size: 13.0))
                    .foregroundColor(MeiColor.gray)
                Spacer()
            }
        }
        .padding(.horizontal, 20)
    }
    
    var availabilityList: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text(LocalizedText.availability.localized())
                    .font(MeiFontMontserrat.bold(size: 15.0))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal, 20)
                Spacer()
            }
            Spacer().frame(height: 14)
            ScrollView(.horizontal,showsIndicators: false) {
                HStack(alignment: .top, spacing: 20) {
//                    let availabilityArray = (viewModel.supplierInfo.supplier_schedules ?? []).compactMap({ $0.schedules.count > 0 ? $0 : nil })
                    ForEach(Array((viewModel.supplierInfo.supplier_schedules ?? []).enumerated()), id: \.offset) { index, availability in
                                self.availability(index, availability)
                        }
                }
                .padding(.trailing, 20)
            }
            .padding(.leading, 20)
        }
    }
    
    func availability(_ index: Int,_ availability: SchedulesDataModel) -> some View {
        return VStack(spacing: 0) {
            VStack(alignment: .center, spacing: 0) {
                HStack {
                    Text(availability.day_name ?? "")
                        .font(MeiFontMontserrat.semiBold(size: 14))
                        .foregroundColor(MeiColor.black)
                        .frame(alignment: .leading)
                        .lineLimit(1)
                    Spacer()
                }
                Spacer().frame(height: 7)
              
                if availability.day_on == false {
//                    Text(LocalizedText.day_off.localized()) // before use message
                    HStack {
                        Text(LocalizedText.unavailable.localized())
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .foregroundColor(MeiColor.gray)
                        Spacer()
                    }
                } else {
                    
                    VStack(spacing: 5) {
                        if selectedTimeSlotIndex == index {
                            ForEach(Array(availability.schedules.enumerated()), id: \.offset) { index, slot in
                                availabilityTimeSlot(slot)
                            }
                        } else {
                            if let slot = availability.schedules.first {
                                availabilityTimeSlot(slot)
                            }
                        }
                    }
                }
                
                
                Button {
                    self.selectedTimeSlotIndex = (self.selectedTimeSlotIndex == index) ? nil : index
                } label: {
                    if (selectedTimeSlotIndex == index) {
                        Image(.iconDown)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 9,height: 4)
                            .rotationEffect(.degrees(180))
                            .padding(.top,7)
                            .padding(.horizontal,10)
                            .padding(.bottom,10)
                    } else {
                        Image(.iconDown)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 9,height: 4)
                            .padding(.top,7)
                            .padding(.horizontal,10)
                            .padding(.bottom,10)
                    }
                }
            }
            .padding(.horizontal, 10)
            .padding(.top, 10)
            .clipShape(RoundedRectangle(cornerRadius: 15))
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(MeiColor.lightGray, lineWidth: 1)
            )
        }.frame(width: 130)
    }
    
    func availabilityTimeSlot(_ slot: SchedulesInnerDataModel) -> some View {
        return HStack(spacing: 10) {
            Text(formatedDateTo24String(slot.start_date))
                .font(MeiFontMontserrat.medium(size: 13.0))
                .foregroundColor(MeiColor.gray)
            Image(.iconRightArrow4)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 13,height: 9)
            Text(formatedDateTo24String(slot.end_date))
                .font(MeiFontMontserrat.medium(size: 13.0))
                .foregroundColor(MeiColor.gray)
        }
    }
    
    //Protfolio
    var portfolioList: some View {
        VStack {
            HStack {
                Text(LocalizedText.my_portfolio.localized())
                    .font(MeiFontMontserrat.bold(size: 15.0))
                    .foregroundColor(MeiColor.black)
                Spacer()
                Button(action: {
                    actionPortfolioSeeAll()
                }, label: {
                    Text("\(LocalizedText.see_all.localized()) (\(viewModel.supplierInfo.total_items ?? 0))")
                        .font(MeiFontMontserrat.medium(size: 13.0))
                        .foregroundColor(MeiColor.red)
                })
            }
            .padding(.horizontal, 20)
            Spacer().frame(height: 14)
            ScrollView(.horizontal,showsIndicators: false) {
                LazyHStack(alignment: .top, spacing: 20) {
                    ForEach(Array((viewModel.supplierInfo.portfolio_items ?? []).enumerated()), id: \.offset) { index, portfolio in
                        self.portfolio(index, portfolio)
                    }
                }
                .padding(.trailing, 20)
            }
            .padding(.leading, 20)
        }
    }

    func portfolio(_ index: Int,_ portfolio: PortfolioItem) -> some View {
        return
                HStack(spacing: 14.0, content: {
//                    AsyncImage(url: URL(string: ServerURL.imageUrl+(portfolio.categories?.first?.category_icon ?? ""))) { phase in
                    AsyncImage(url: URL(string: ServerURL.imageUrl+(portfolio.item_image ?? ""))) { phase in
                        switch phase {
                        case .failure:
//                            Image("placeholder_image")
                            Image("placeholder_portfolio")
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
                    .frame(width: 77,height: 77)
                        .background(MeiColor.white)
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
                               .padding(.bottom, 1.0)
                        let tempPrice: String = String(format: "%.2f", (Double(portfolio.item_price ?? 0.0)))
                        Text((portfolio.currency_symbol ?? "")+tempPrice+" / "+((portfolio.item_unit ?? "") == UnityMeasure.hourly.text ? LocalizedText.hourly.localized() : LocalizedText.qty_colon.localized() + " \(portfolio.item_quantity ?? 0) \(portfolio.measurement_title ?? "")"))
                               .font(MeiFontMontserrat.semiBold(size: 13.0))
                               .foregroundColor(MeiColor.red)
                               .lineLimit(1)
                               .padding(.bottom, 1.0)
//                               .padding(.bottom, 7.0)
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
            .padding(EdgeInsets(top: 15, leading: 20, bottom: 20, trailing: 20))
            .clipShape(RoundedRectangle(cornerRadius: 15))
//            .frame(width: 306, height: 108)
//            .frame(width: 306)
            .frame(width: customWidth)
            .frame(minHeight: 108)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(MeiColor.lightGray, lineWidth: 1)
                )
        
    }
    
    //review
    var customerReviewList: some View {
        reviewList(title: LocalizedText.reviews_as_customer.localized(), itemCount: viewModel.supplierInfo.total_review_as_customer ?? 0, reviews: viewModel.supplierInfo.review_as_customer ?? [], isCustomer: true)
    }
    
    var supplierReviewList: some View {
        reviewList(title: LocalizedText.reviews_as_supplier.localized(), itemCount: viewModel.supplierInfo.total_review_as_supplier ?? 0, reviews: viewModel.supplierInfo.review_as_supplier ?? [], isCustomer: false)
    }
  
    func reviewList(title:String, itemCount:Int, reviews: [Review], isCustomer: Bool) -> some View {
        return VStack(spacing:14.0) {
            HStack {
                Text(title)
                    .font(MeiFontMontserrat.bold(size: 15.0))
                    .foregroundColor(MeiColor.black)
                Spacer()
                Button(action: {
                    if isCustomer {
                        actionCustomerReviews()
                    } else {
                        actionSupplierReviews()
                    }
                }, label: {
                    Text("\(LocalizedText.see_all.localized()) (\(itemCount))")
                        .font(MeiFontMontserrat.medium(size: 13.0))
                        .foregroundColor(MeiColor.red)
                })
            }
            .padding(.horizontal, 20)
            ScrollView(.horizontal,showsIndicators: false) {
                LazyHStack(alignment: .top, spacing: 20) {
                    ForEach(Array(reviews.enumerated()), id: \.offset) { index, review in
                        self.review(index, review)
                    }
                }
                .padding(.trailing, 20)
            }
            .padding(.leading, 20)
        }
    }
   
    func review(_ index: Int,_ review: Review) -> some View {
        return VStack(alignment: .leading, spacing: 8.0, content: {
                HStack(spacing: 14.0, content: {
                    HStack {
                        if (review.profile_img ?? "").isEmpty {
                            Image(.placeholderProfile)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                        } else {
                            AsyncImage(url: URL(string: ServerURL.imageUrl + (review.profile_img ?? ""))) { phase in
                                switch phase {
                                case .failure:
                                    Image(.placeholderProfile)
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
                    }
                    .frame(width: 56,height: 56)
                        .background(MeiColor.white)
                        .clipShape(Circle())
                      
//                        .overlay {
//                            Circle()
//                                .stroke(MeiColor.white, lineWidth: 3.0)
//                        }
                        .shadow(color: MeiColor.black.opacity(0.13), radius: 4, x: 0, y: 0)
                    VStack(alignment: .leading, spacing: 3, content: {
                            Text("\(review.first_name ?? "") \(review.last_name ?? "")".isEmpty ? "Anonymous User" : "\(review.first_name ?? "") \(review.last_name ?? "")"
)
                                   .font(MeiFontMontserrat.semiBold(size: 15.0))
                                   .foregroundColor(MeiColor.black)
                                   .lineLimit(1)
                        HStack{
                            RatingsView(value: review.rating_value ?? 0.0, spacing: 2, starSize: 11) { value in
                                print("rating changed")
                            }
                            .allowsHitTesting(false)
                            Text("\((review.rating_value ?? 0.0), specifier: "%.1f")")
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                .foregroundColor(MeiColor.gray)
                                .lineLimit(1)
                            Spacer()
                        }
                    })
                    Spacer()
                })
                Text(review.review_text ?? "")
                    .font(MeiFontMontserrat.medium(size: 13.0))
                       .foregroundColor(MeiColor.gray)
            })
            .padding(EdgeInsets(top: 15, leading: 20, bottom: 20, trailing: 20))
            .clipShape(RoundedRectangle(cornerRadius: 15))
//            .frame(width: 307, height: 133)
            .frame(width: customWidth, height: 133)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(MeiColor.lightGray, lineWidth: 1)
                )
        
    }
    
    //MARK: Action
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("supplier detail: action back button")
        self.dismiss()
    }
    
    func actionChatButton() {
        debugPrint("supplier detail: action chat button")
        let value = viewModel.supplierInfo.total_average_reviews ?? 0.0
        print("vsal", value)
        print("totalAverageRating", totalAverageRating)
        //navigate to Chat
        if (Prefs.shared.isAccessToken.isEmpty == true) {
            viewModel.errorMessage = LocalizedText.login_required.localized()
            viewModel.showAlert = true
        } else {
            viewModel.callUserDocumentApprovalStatusApi { status in
                if status {
                    if let chatUserID = viewModel.supplierInfo.supplier_user_id {
                        DispatchQueue.main.async {
                            self.participant = ChatList(conversation_id: -1, created_at: "", last_message: nil, profile_img: "", status: "", user_id: chatUserID, user_name: "")
                            self.isActiveChatView = true
                        }
                    }
                } else {
                    if viewModel.userDocumentApprovalStatus?.status == UserStatus.incomplete.rawValue {
                        if viewModel.supplierInfo.is_user_profile_complete == false {
                            self.isActiveSupplierAddInformationView = true
                        } else {
                            DispatchQueue.main.async {
                                self.viewModel.errorMessage = LocalizedText.document_verification_is_required_please_go_to_settings_and_verify_your_identity.localized()
                                self.viewModel.showAlert = true
                            }
                        }
                    } else {
                        print("something went wrong!")
                    }
                }
            }
        }
    }
    
    func actionBuyButton() {
        debugPrint("supplier detail: action buy button")
        if (Prefs.shared.isAccessToken.isEmpty == true) {
            viewModel.errorMessage = LocalizedText.login_required.localized()
            viewModel.showAlert = true
        } else {
            viewModel.callUserDocumentApprovalStatusApi { status in
                if status {
                    DispatchQueue.main.async {
                        self.isActiveChooseServiceView = true
                    }
                } else {
                    if viewModel.userDocumentApprovalStatus?.status == UserStatus.incomplete.rawValue {
                        
                        if viewModel.supplierInfo.is_user_profile_complete == false {
                            self.isActiveSupplierAddInformationView = true
                        } else {
                            DispatchQueue.main.async {
                                self.viewModel.errorMessage = LocalizedText.document_verification_is_required_please_go_to_settings_and_verify_your_identity.localized()
                                self.viewModel.showAlert = true
                            }
                        }
                        
                    } else {
                        print("something went wrong!")
                    }
                }
            }
        }
    }
    
    func actionPortfolioSeeAll() {
        debugPrint("supplier detail: action see all button")
        self.isActiveMyPortfolioView = true
    }
    
    func actionMoreButton(_ index: Int,_ supplierService: PortfolioItem) {
        debugPrint("supplier detail: action more button")
        let data: [String] = (supplierService.categories ?? []).map({ "\($0.category_name ?? "") | \($0.sub_category_name ?? "")" })
        if data.count > 1 {
            self.moreDataStringArray = data
            self.showingCategorySubcategoryDetail = true
        }
    }
    
    func actionCustomerReviews() {
        debugPrint("supplier detail: action see all customer review button")
    }
    
    func actionSupplierReviews() {
        debugPrint("supplier detail: action see all supplier review button")
        self.isActiveSupplierReviewView = true
    }

}

//struct SupplierDetailsView4: View {
//    @Environment(\.dismiss) var dismiss
//    @StateObject private var viewModel = SupplierDetailsViewModel()
//    @State private var selectedTimeSlotIndex: Int?
//    @State private var isActiveChooseServiceView: Bool = false
//    @State private var isActiveMyPortfolioView: Bool = false
//    @State private var isActiveCustomerReviewView: Bool = false
//    @State private var isActiveSupplierReviewView: Bool = false
//    @State private var isActiveChatView: Bool = false
//    @State private var isCustomerAccount: Bool = false
//    @State private var showingCategorySubcategoryDetail: Bool = false
//    @State private var moreDataStringArray: [String] = []
//    @Binding var supplierID: Int
//
//    
//    
//    var body: some View {
//        if #available(iOS 16.0, *) {
//            mainView
//                .navigationDestination(isPresented: $isActiveChooseServiceView) {
//                    ChooseServiceView(supplierID: supplierID, supplierInfo: viewModel.supplierInfo)
//                }
//                .navigationDestination(isPresented: $isActiveMyPortfolioView) {
//                    MyPortfolioView(placeholderCurrencySymbol: viewModel.supplierInfo.currency_symbol ?? "", supplierID: $supplierID)
//                }
//                .navigationDestination(isPresented: $isActiveCustomerReviewView) {
//                    ReviewsView(isCustomerReviews: true, supplierID: $supplierID)
//                }
//                .navigationDestination(isPresented: $isActiveSupplierReviewView) {
//                    ReviewsView(isCustomerReviews: false, supplierID: $supplierID)
//                }
//                .navigationDestination(isPresented: $isActiveChatView) {
//                    ChatView(participant: .constant(ChatList(conversation_id: -1, created_at: "", last_message: nil, profile_img: "", status: "", user_id: supplierID, user_name: "")))
//                }
//        } else {
//            if viewModel.isSupplierInfo {
//                NavigationLink(destination: ChooseServiceView(supplierID: supplierID, supplierInfo: viewModel.supplierInfo), isActive: $isActiveChooseServiceView) {
//                    EmptyView()
//                }
//            }
//            NavigationLink(destination: MyPortfolioView(placeholderCurrencySymbol: viewModel.supplierInfo.currency_symbol ?? "", supplierID: $supplierID), isActive: $isActiveMyPortfolioView){
//                EmptyView()
//            }
//            NavigationLink(destination: ReviewsView(isCustomerReviews: true, supplierID: $supplierID), isActive: $isActiveCustomerReviewView){
//                EmptyView()
//            }
//            NavigationLink(destination: ReviewsView(isCustomerReviews: false, supplierID: $supplierID), isActive: $isActiveSupplierReviewView){
//                EmptyView()
//            }
//            NavigationLink(destination: ChatView(participant: .constant(ChatList(conversation_id: -1, created_at: "", last_message: nil, profile_img: "", status: "", user_id: supplierID, user_name: ""))), isActive: $isActiveChatView){
//                EmptyView()
//            }
//            mainView
//        }
//    }
//    
//    var mainView: some View {
//        ZStack {
//            VStack(spacing: 0) {
//                accountHeaderView
//                accountProfileView
//                ScrollView {
//                    VStack(spacing: 20) {
//                        if isCustomerAccount {
//                            aboutView
//                            myReviewList
//                        } else {
//                            aboutView
//                            availabilityList
//                            portfolioList
//                            if (viewModel.supplierInfo.total_review_as_supplier ?? 0) > 0 {
//                                supplierReviewList
//                            }
//                        }
//                        Spacer()
//                    }
//                }
//            }
//            .alert(isPresented: $viewModel.showAlert) {
//                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
//            }
//            .task {
//                print("supplierID is here \(supplierID)")
//                viewModel.callSupplierInfoApi(supplierID: supplierID) { status in }
//            }
//            .navigationBarHidden(true)
//            .overlay {
//                if showingCategorySubcategoryDetail == true {
//                    CategorySubCategoryPopView(data: moreDataStringArray) {
//                        self.showingCategorySubcategoryDetail = false
//                    }
//                }
//            }
//            if viewModel.isLoading {
//                SpinnerView()
//            }
//        }
//    }
//   
//    var accountHeaderView: some View {
//            GeometryReader { proxy in
//                VStack(spacing: 0) {
//                    HStack { }
//                        .frame(height: proxy.safeAreaInsets.top)
//                    HStack {
//                        Button {
//                            actionBackButton()
//                        } label: {
//                                Image(.iconBack)
//                                    .renderingMode(.template)
//                                    .tint(MeiColor.white)
//                                    .aspectRatio(contentMode: .fit)
//                                    .frame(width: 8, height: 13)
//                                    .padding(.vertical, 9.5)
//                                    .padding(.horizontal, 13.0)
//                        }
//                        .frame(width: 20, height: 20)
//                        .padding(.vertical,20)
//                        .padding(.trailing,20)
//                        .padding(.leading,14)
//                        Spacer()
//                        Button {
//                         //navigate to chat
//                            actionChatButton()
//                        } label: {
//                            Image(.iconChat)
//                                .renderingMode(.template)
//                                .tint(MeiColor.white)
//                                .aspectRatio(contentMode: .fit)
//                                .frame(width: 20, height: 20)
//                        }
//                        .padding(20)
//                    }
//                    Spacer()
//                }
//                .background(LinearGradient.gradient)
//                .cornerRadius(30, corners: [.bottomLeft, .bottomRight])
//                .ignoresSafeArea(edges: .top)
//            }
//        .frame(height: 103)
//    }
// 
//    var accountProfileView: some View {
//            GeometryReader { proxy in
//                VStack(spacing: 0) {
//                    VStack(spacing: 0){
//                        AsyncImage(url: URL(string: ServerURL.imageUrl+(viewModel.supplierInfo.supplier_image ?? ""))) { phase in
//                            switch phase {
//                            case .failure:
//                                Image("placeholder_profile")
//                                    .resizable()
//                                    .aspectRatio(contentMode: .fit)
//                            case .success(let image):
//                                image
//                                    .resizable()
//                                    .aspectRatio(contentMode: .fit)
//                            default:
//                                ProgressView()
//                            }
//                        }
//                        .frame(width: 103, height: 103)
//                                .background(MeiColor.white)
//                                .clipShape(Circle())
//                                .overlay {
//                                    Circle()
//                                        .stroke(MeiColor.white, lineWidth: 3.0)
//                                }
//                                .shadow(color: MeiColor.black.opacity(0.13), radius: 4, x: 0, y: 0)
//                        
//                        .position(x: proxy.size.width/2, y: -16)
//                        .background(ignoresSafeAreaEdges: .top)
//                    }
//                    .frame(height: 44)
//                    HStack(spacing: 0) {
//                        Spacer().frame(width: 45)
//                        Spacer()
//                        Text("\(viewModel.supplierInfo.first_name ?? "") \(viewModel.supplierInfo.last_name ?? "")")
//                            .font(MeiFontMontserrat.bold(size: 20.0))
//                            .foregroundColor(MeiColor.black)
//                            .frame(maxWidth: .infinity)
//                            .padding(.horizontal, 20)
////                            .frame(width: proxy.size.width-100)
//                        AsyncImage(url: URL(string: ServerURL.imageUrl+(viewModel.supplierInfo.supplier_nationality_flag ?? ""))) { phase in
//                            switch phase {
//                            case .failure:
//                                Image("placeholder_profile")
//                                    .resizable()
//                                    .aspectRatio(contentMode: .fill)
//                            case .success(let image):
//                                image
//                                    .resizable()
//                                   .aspectRatio(contentMode: .fill)
//                            default:
//                                ProgressView()
//                            }
//                        }
//                            .frame(width: 25,height: 25)
//                            .clipShape(Circle())
//                        Spacer()
//                        Spacer().frame(width: 20)
//                    }
//                    HStack {
//                        HStack(spacing: 2, content: {
//                            RatingsView(value: viewModel.supplierInfo.total_average_reviews ?? 0.0, spacing: 2, starSize: 11) { value in
//                                print("rating changed")
//                            }
//                            .allowsHitTesting(false)
//                        })
//                        Text("\((viewModel.supplierInfo.total_average_reviews ?? 0.0), specifier: "%.1f")")
//                            .font(MeiFontMontserrat.medium(size: 12.0))
//                               .foregroundColor(MeiColor.gray)
//                               .lineLimit(1)
//                    }
//                    .frame(height: 17)
//                    HStack{
//                        Text("\(viewModel.supplierInfo.currency_symbol ?? "")\((viewModel.supplierInfo.min_price ?? 0.0), specifier: "%.2f") - \(viewModel.supplierInfo.currency_symbol ?? "")\((viewModel.supplierInfo.max_price ?? 0.0), specifier: "%.2f")")
//                            .font(MeiFontMontserrat.semiBold(size: 13))
//                               .foregroundColor(MeiColor.red)
//                               .lineLimit(1)
//                               .frame(height: 17)
//                       
//                    }
//                    Spacer().frame(height: 6)
//                    Button {
//                        actionBuyButton()
//                    } label: {
//                        Text(LocalizedText.buy.localized().uppercased())
//                            .font(MeiFontMontserrat.bold(size: 16.0))
//                            .foregroundColor(MeiColor.white)
//                            .padding(.horizontal, 30)
//                    }
////                    .frame(maxWidth: .infinity)
//                    .frame(height: 36)
//                    .background(LinearGradient.buttonGradient)
//                    .clipShape(RoundedRectangle(cornerRadius: 7.0))
//                }
//                
//            
//        }
//        .frame(height: 160)
//    }
//  
//    var aboutView: some View {
//        VStack(alignment: .leading, spacing: 0) {
////            Spacer().frame(height: 20)
//            HStack {
//                Text(LocalizedText.about.localized())
//                    .font(MeiFontMontserrat.bold(size: 15.0))
//                    .foregroundColor(MeiColor.black)
//                Spacer()
//            }
//            Spacer().frame(height: 14)
//            HStack {
//                Text(viewModel.supplierInfo.about ?? "")
//                    .font(MeiFontMontserrat.medium(size: 13.0))
//                    .foregroundColor(MeiColor.gray)
//                Spacer()
//            }
//        }
//        .padding(.horizontal, 20)
//    }
//   
//    var availabilityList: some View {
//        VStack(alignment: .leading, spacing: 0) {
//            HStack {
//                Text(LocalizedText.availability.localized())
//                    .font(MeiFontMontserrat.bold(size: 15.0))
//                    .foregroundColor(MeiColor.black)
//                    .padding(.horizontal, 20)
//                Spacer()
//            }
//            Spacer().frame(height: 14)
//            ScrollView(.horizontal,showsIndicators: false) {
//                HStack(alignment: .top, spacing: 20) {
////                    let availabilityArray = (viewModel.supplierInfo.supplier_schedules ?? []).compactMap({ $0.schedules.count > 0 ? $0 : nil })
//                    ForEach(Array((viewModel.supplierInfo.supplier_schedules ?? []).enumerated()), id: \.offset) { index, availability in
//                                self.availability(index, availability)
//                        }
//                }
//                .padding(.trailing, 20)
//            }
//            .padding(.leading, 20)
//        }
//    }
//  
//    func availability(_ index: Int,_ availability: SchedulesDataModel) -> some View {
//        return VStack(spacing: 0) {
//            VStack(alignment: .center, spacing: 0) {
//                HStack {
//                    Text(availability.day_name ?? "")
//                        .font(MeiFontMontserrat.semiBold(size: 14))
//                        .foregroundColor(MeiColor.black)
//                        .frame(alignment: .leading)
//                        .lineLimit(1)
//                    Spacer()
//                }
//                Spacer().frame(height: 7)
//              
//                if availability.day_on == false {
////                    Text(LocalizedText.day_off.localized()) // before use message
//                    HStack {
//                        Text(LocalizedText.unavailable.localized())
//                            .font(MeiFontMontserrat.medium(size: 13.0))
//                            .foregroundColor(MeiColor.gray)
//                        Spacer()
//                    }
//                } else {
//                    
//                    VStack(spacing: 5) {
//                        if selectedTimeSlotIndex == index {
//                            ForEach(Array(availability.schedules.enumerated()), id: \.offset) { index, slot in
//                                availabilityTimeSlot(slot)
//                            }
//                        } else {
//                            if let slot = availability.schedules.first {
//                                availabilityTimeSlot(slot)
//                            }
//                        }
//                    }
//                }
//                
//                
//                Button {
//                    self.selectedTimeSlotIndex = (self.selectedTimeSlotIndex == index) ? nil : index
//                } label: {
//                    if (selectedTimeSlotIndex ==  index) {
//                        Image(.iconDown)
//                            .resizable()
//                            .aspectRatio(contentMode: .fit)
//                            .frame(width: 9,height: 4)
//                            .rotationEffect(.degrees(180))
//                            .padding(.top,7)
//                            .padding(.horizontal,10)
//                            .padding(.bottom,10)
//                    } else {
//                        Image(.iconDown)
//                            .resizable()
//                            .aspectRatio(contentMode: .fit)
//                            .frame(width: 9,height: 4)
//                            .padding(.top,7)
//                            .padding(.horizontal,10)
//                            .padding(.bottom,10)
//                    }
//                }
//            }
//            .padding(.horizontal, 10)
//            .padding(.top, 10)
//            .clipShape(RoundedRectangle(cornerRadius: 15))
//            .overlay(
//                RoundedRectangle(cornerRadius: 15)
//                    .stroke(MeiColor.lightGray, lineWidth: 1)
//            )
//        }.frame(width: 130)
//    }
//  
//    func availabilityTimeSlot(_ slot: SchedulesInnerDataModel) -> some View {
//        return HStack(spacing: 10) {
//            Text(formatedDateTo24String(slot.start_date))
//                .font(MeiFontMontserrat.medium(size: 13.0))
//                .foregroundColor(MeiColor.gray)
//            Image(.iconRightArrow4)
//                .resizable()
//                .aspectRatio(contentMode: .fit)
//                .frame(width: 13,height: 9)
//            Text(formatedDateTo24String(slot.end_date))
//                .font(MeiFontMontserrat.medium(size: 13.0))
//                .foregroundColor(MeiColor.gray)
//        }
//    }
//  
//    var portfolioList: some View {
//        VStack {
//            HStack {
//                Text(LocalizedText.my_portfolio.localized())
//                    .font(MeiFontMontserrat.bold(size: 15.0))
//                    .foregroundColor(MeiColor.black)
//                Spacer()
//                Button(action: {
//                    actionPortfolioSeeAll()
//                }, label: {
//                    Text("\(LocalizedText.see_all.localized()) (\(viewModel.supplierInfo.portfolio_items?.count ?? 0))")
//                        .font(MeiFontMontserrat.medium(size: 13.0))
//                        .foregroundColor(MeiColor.red)
//                })
//            }
//            .padding(.horizontal, 20)
//            Spacer().frame(height: 14)
//            ScrollView(.horizontal,showsIndicators: false) {
//                LazyHStack(alignment: .top, spacing: 20) {
//                    ForEach(Array((viewModel.supplierInfo.portfolio_items ?? []).enumerated()), id: \.offset) { index, portfolio in
//                        self.portfolio(index, portfolio)
//                    }
//                }
//                .padding(.trailing, 20)
//            }
//            .padding(.leading, 20)
//        }
//    }
////  
//    func portfolio(_ index: Int,_ portfolio: PortfolioItem) -> some View {
//        return VStack {
//            VStack(spacing: 8.0, content: {
//                HStack(spacing: 14.0, content: {
//                    AsyncImage(url: URL(string: ServerURL.imageUrl+(portfolio.categories?.first?.category_icon ?? ""))) { phase in
//                        switch phase {
//                        case .failure:
//                            Image("placeholder_image")
//                                .resizable()
//                                .aspectRatio(contentMode: .fit)
//                        case .success(let image):
//                            image
//                                .resizable()
//                                .aspectRatio(contentMode: .fit)
//                        default:
//                            ProgressView()
//                        }
//                    }
//                    .frame(width: 77,height: 77)
//                        .background(MeiColor.white)
//                        .clipShape(Circle())
//                        .overlay {
//                            Circle()
//                                .stroke(MeiColor.red, lineWidth: 1.3)
//                        }
//                    VStack(alignment: .leading,spacing: nil, content: {
//                        Text(portfolio.item_name ?? "")
//                               .font(MeiFontMontserrat.semiBold(size: 15.0))
//                               .foregroundColor(MeiColor.black)
//                               .lineLimit(1)
//                               .padding(.bottom, 1.0)
//                        Text((portfolio.currency_symbol ?? "")+"\(Double(portfolio.item_price ?? 0.0))"+" / "+((portfolio.item_unit ?? "") == UnityMeasure.hourly.text ? LocalizedText.hourly.localized() : LocalizedText.qty_colon.localized() + " \(portfolio.item_quantity ?? 0) \(portfolio.measurement_title ?? "")"))
//                               .font(MeiFontMontserrat.semiBold(size: 13.0))
//                               .foregroundColor(MeiColor.red)
//                               .lineLimit(1)
//                               .padding(.bottom, 7.0)
//                        if let firstItem: PortfolioItemCategories = portfolio.categories?.first {
//                            HStack {
//                                Text("\(firstItem.category_name ?? "") | \(firstItem.sub_category_name ?? "")")
//                                    .font(MeiFontMontserrat.medium(size: 12.0))
//                                    .foregroundColor(MeiColor.gray)
//                                    .lineLimit(1)
//                                Spacer()
//                                if (portfolio.categories?.count ?? 0) > 1 {
//                                    Text(LocalizedText.more___.localized())
//                                        .font(MeiFontMontserrat.medium(size: 13.0))
//                                        .foregroundColor(MeiColor.red)
//                                        .onTapGesture {
//                                            self.actionMoreButton(index, portfolio)
//                                        }
//                                }
//                            }
//                        }
//                    })
//                })
//                
//            })
//            .padding(EdgeInsets(top: 15, leading: 20, bottom: 20, trailing: 20))
//            .clipShape(RoundedRectangle(cornerRadius: 15))
//            .frame(width: 306, height: 108)
//            .overlay(
//                RoundedRectangle(cornerRadius: 15)
//                    .stroke(MeiColor.lightGray, lineWidth: 1)
//                )
//        }
//    }
//   
//    var myReviewList: some View {
//        reviewList(title: LocalizedText.my_reviews.localized(), itemCount: viewModel.supplierInfo.total_review_as_customer ?? 0, reviews: viewModel.supplierInfo.review_as_customer ?? [], isCustomer: true)
//    }
//   
//    var customerReviewList: some View {
//        reviewList(title: LocalizedText.reviews_as_customer.localized(), itemCount: viewModel.supplierInfo.total_review_as_customer ?? 0, reviews: viewModel.supplierInfo.review_as_customer ?? [], isCustomer: true)
//    }
//  
//    var supplierReviewList: some View {
//        reviewList(title: LocalizedText.reviews_as_supplier.localized(), itemCount: viewModel.supplierInfo.total_review_as_supplier ?? 0, reviews: viewModel.supplierInfo.review_as_supplier ?? [], isCustomer: false)
//    }
//  
//    func reviewList(title:String, itemCount:Int, reviews: [Review], isCustomer: Bool) -> some View {
//        return VStack(spacing:14.0) {
//            HStack {
//                Text(title)
//                    .font(MeiFontMontserrat.bold(size: 15.0))
//                    .foregroundColor(MeiColor.black)
//                Spacer()
//                Button(action: {
//                    if isCustomer {
//                        actionCustomerReviews()
//                    } else {
//                        actionSupplierReviews()
//                    }
//                }, label: {
//                    Text("\(LocalizedText.see_all.localized()) (\(itemCount))")
//                        .font(MeiFontMontserrat.medium(size: 13.0))
//                        .foregroundColor(MeiColor.red)
//                })
//            }
//            .padding(.horizontal, 20)
//            ScrollView(.horizontal,showsIndicators: false) {
//                LazyHStack(alignment: .top, spacing: 20) {
//                    ForEach(Array(reviews.enumerated()), id: \.offset) { index, review in
//                        self.review(index, review)
//                    }
//                }
//                .padding(.trailing, 20)
//            }
//            .padding(.leading, 20)
//        }
//    }
//   
//    func review(_ index: Int,_ review: Review) -> some View {
//        return VStack(alignment: .leading, spacing: 8.0, content: {
//                HStack(spacing: 14.0, content: {
//                    HStack {
//                        if (review.profile_img ?? "").isEmpty {
//                            Image(.placeholderProfile)
//                                .resizable()
//                                .aspectRatio(contentMode: .fit)
//                        } else {
//                            AsyncImage(url: URL(string: ServerURL.imageUrl + (review.profile_img ?? ""))) { phase in
//                                switch phase {
//                                case .failure:
//                                    Image(.placeholderProfile)
//                                        .resizable()
//                                        .aspectRatio(contentMode: .fit)
//                                case .success(let image):
//                                    image
//                                        .resizable()
//                                        .aspectRatio(contentMode: .fit)
//                                default:
//                                    ProgressView()
//                                }
//                            }
//                        }
//                    }
//                    .frame(width: 56,height: 56)
//                        .background(MeiColor.white)
//                        .clipShape(Circle())
//                      
////                        .overlay {
////                            Circle()
////                                .stroke(MeiColor.white, lineWidth: 3.0)
////                        }
//                        .shadow(color: MeiColor.black.opacity(0.13), radius: 4, x: 0, y: 0)
//                    VStack(alignment: .leading, spacing: 3, content: {
//                            Text("\(review.first_name ?? "") \(review.last_name ?? "")".isEmpty ? "Anonymous User" : "\(review.first_name ?? "") \(review.last_name ?? "")"
//)
//                                   .font(MeiFontMontserrat.semiBold(size: 15.0))
//                                   .foregroundColor(MeiColor.black)
//                                   .lineLimit(1)
//                            RatingsView(value: review.rating_value ?? 0.0, spacing: 2, starSize: 11) { value in
//                                print("rating changed")
//                            }
//                            .allowsHitTesting(false)
//                            Text("\((review.rating_value ?? 0.0), specifier: "%.1f")")
//                                .font(MeiFontMontserrat.medium(size: 13.0))
//                                   .foregroundColor(MeiColor.gray)
//                                   .lineLimit(1)
//                    })
//                    Spacer()
//                })
//                Text(review.review_text ?? "")
//                    .font(MeiFontMontserrat.medium(size: 13.0))
//                       .foregroundColor(MeiColor.gray)
//            })
//            .padding(EdgeInsets(top: 15, leading: 20, bottom: 20, trailing: 20))
//            .clipShape(RoundedRectangle(cornerRadius: 15))
//            .frame(width: 307, height: 133)
//            .overlay(
//                RoundedRectangle(cornerRadius: 15)
//                    .stroke(MeiColor.lightGray, lineWidth: 1)
//                )
//        
//    }
//    
//    //MARK: Action
//    //this function called when back button on tapped
//    func actionBackButton() {
//        //navigate to previous open screen
//        debugPrint("action back button")
//        self.dismiss()
//    }
//    
//    func actionChatButton() {
//        //navigate to Chat
//        if (Prefs.shared.isAccessToken.isEmpty == true) {
//            DispatchQueue.main.async {
//                viewModel.errorMessage = LocalizedText.login_required.localized()
//                viewModel.showAlert = true
//            }
//        } else {
//            viewModel.callUserDocumentApprovalStatusApi { status in
//                DispatchQueue.main.async {
//                    if viewModel.userDocumentApprovalStatus?.status == UserStatus.approved.rawValue {
//                        if viewModel.isSupplierInfo {
//                            self.isActiveChatView = true
//                        }
//                    } else if viewModel.userDocumentApprovalStatus?.status == UserStatus.pending.rawValue {
//                        viewModel.errorMessage = viewModel.userDocumentApprovalStatus?.status_reason ?? ""
//                        viewModel.showAlert = true
//                    } else if viewModel.userDocumentApprovalStatus?.status == UserStatus.rejected.rawValue {
//                        viewModel.errorMessage = viewModel.userDocumentApprovalStatus?.status_reason ?? ""
//                        viewModel.showAlert = true
//                    } else if viewModel.userDocumentApprovalStatus?.status == UserStatus.deleted.rawValue {
//                        viewModel.errorMessage = viewModel.userDocumentApprovalStatus?.status_reason ?? ""
//                        viewModel.showAlert = true
//                    } else if viewModel.userDocumentApprovalStatus?.status == UserStatus.incomplete.rawValue {
//                        viewModel.errorMessage = viewModel.userDocumentApprovalStatus?.status_reason ?? ""
//                        viewModel.showAlert = true
//                    }
//                }
//            }
//        }
//    }
//
//    func actionBuyButton() {
//        //buy service
//        if (Prefs.shared.isAccessToken.isEmpty == true) {
//            DispatchQueue.main.async {
//                viewModel.errorMessage = LocalizedText.login_required.localized()
//                viewModel.showAlert = true
//            }
//        } else {
//            DispatchQueue.main.async {
//                self.isActiveChooseServiceView = true
//            }
////            viewModel.callUserDocumentApprovalStatusApi { status in
////                if viewModel.userDocumentApprovalStatus?.status == UserStatus.approved.rawValue {
////                    if viewModel.isSupplierInfo {
////                        self.isActiveChooseServiceView = true
////                    }
////                } else if viewModel.userDocumentApprovalStatus?.status == UserStatus.pending.rawValue {
////                    DispatchQueue.main.async {
////                        viewModel.errorMessage = viewModel.userDocumentApprovalStatus?.status_reason ?? ""
////                        viewModel.showAlert = true
////                    }
////                } else if viewModel.userDocumentApprovalStatus?.status == UserStatus.rejected.rawValue {
////                    DispatchQueue.main.async {
////                        viewModel.errorMessage = viewModel.userDocumentApprovalStatus?.status_reason ?? ""
////                        viewModel.showAlert = true
////                    }
////                } else if viewModel.userDocumentApprovalStatus?.status == UserStatus.deleted.rawValue {
////                    DispatchQueue.main.async {
////                        viewModel.errorMessage = viewModel.userDocumentApprovalStatus?.status_reason ?? ""
////                        viewModel.showAlert = true
////                    }
////                } else if viewModel.userDocumentApprovalStatus?.status == UserStatus.incomplete.rawValue {
////                    DispatchQueue.main.async {
////                        viewModel.errorMessage = viewModel.userDocumentApprovalStatus?.status_reason ?? ""
////                        viewModel.showAlert = true
////                    }
////                }
////            }
//        }
//    }
//   
//    func actionPersonalInfoButton() {
//       
//    }
//    
//    func actionPortfolioSeeAll() {
//        self.isActiveMyPortfolioView = true
//    }
//    
//    func actionCustomerReviews() {
//        self.isActiveCustomerReviewView = true
//    }
//    func actionSupplierReviews() {
//        self.isActiveSupplierReviewView = true
//    }
//    
//    func actionMoreButton(_ index: Int,_ supplierService: PortfolioItem) {
//        let data: [String] = (supplierService.categories ?? []).map({ "\($0.category_name ?? "") | \($0.sub_category_name ?? "")" })
//        if data.count > 1 {
//            self.moreDataStringArray = data
//            self.showingCategorySubcategoryDetail = true
//        }
//    }
//    
//}

//#Preview {
//    SupplierDetailsView(supplierID: .constant(-1))
//}

