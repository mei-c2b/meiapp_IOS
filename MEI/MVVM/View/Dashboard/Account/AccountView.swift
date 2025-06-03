//
//  AccountView.swift
//  MEI
//
//  Created by Visions  IOS on 17/07/24.
//

import SwiftUI

struct AccountView: View {
    
//    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var networkMonitor: NetworkMonitor
    @EnvironmentObject var appRootManager: AppRootManager
    @StateObject var viewModel = AccountViewModel()
//    @StateObject var paymentViewModel = PaymentViewModel()
    @State private var selectedTimeSlotIndex: Int?
    @State private var isActiveMyPortfolioView: Bool = false
    @State private var isActiveCustomerReviewView: Bool = false
    @State private var isActiveSupplierReviewView: Bool = false
    @State private var isActiveSupplierAddInformationView: Bool = false
    @State private var isActivePersonalSupplierAddInformationView: Bool = false
    @State private var isActiveSupplierAddBusinessInformationView: Bool = false
    @State private var isActiveSupplierPortfolioView: Bool = false
    @State private var isActiveBusinessInfoSupplierPortfolioView: Bool = false
    @State private var isActiveGuestSettingView: Bool = false
    @State private var isCustomerAccount: Bool = !Prefs.shared.isSupplierAccount
    @State private var isActiveSettingsView: Bool = false
//    @State private var isActiveLoginView: Bool = false
    @State private var showingCategorySubcategoryDetail: Bool = false
//    @State var colorScheme: ColorScheme = .light
    @Environment(\.colorScheme) var colorScheme
    @State private var moreDataStringArray: [String] = []
    @State private var isPersonalInfoFlow: Bool = false
    @State private var isActiveChooseServiceView: Bool = false
    @State private var isActiveSupplierDetailsView: Bool = false
    @State private var isActiveServiceSupplierView: Bool = false
    @State private var isActiveRatingView: Bool = false
    @State private var isReviewPosted: Bool = false
    @State private var isActiveReceivedOrderDetailsView: Bool = false
    @State private var isActivePaymentView: Bool = false
    
    @State private var isActivityViewPresented = false
    private let customWidth = ((UIScreen.main.bounds.width-40)*75)/100
    @State private var hasDirectAccess : Bool = false


    //MARK: View
    var body: some View {
        if networkMonitor.isConnected {
//            mainView

        if #available(iOS 16.0, *) {
            mainView
                .navigationDestination(isPresented: $isActiveSettingsView) {
                    SettingsView()
                }
                .navigationDestination(isPresented: $isActiveMyPortfolioView) {
                    MyPortfolioView(placeholderCurrencySymbol: viewModel.userInfo?.currency_symbol ?? "", supplierID: .constant(Prefs.shared.isUserID), isComingFrom: .AccountView)
                }
                .navigationDestination(isPresented: $isActiveCustomerReviewView) {
                    ReviewsView(isCustomerReviews: true, supplierID: .constant(0))
                }
                .navigationDestination(isPresented: $isActiveSupplierReviewView) {
                    ReviewsView(isCustomerReviews: false, supplierID: .constant(0))
                }
                .navigationDestination(isPresented: $isActiveSupplierAddInformationView) {
                    SupplierAddInformationView(isPersonalInfoFlow: false)
                }
                .navigationDestination(isPresented: $isActivePersonalSupplierAddInformationView) {
                    SupplierAddInformationView(isPersonalInfoFlow: true)
                }
                .navigationDestination(isPresented: $isActiveSupplierAddBusinessInformationView) {
                    SupplierAddBusinessInformationView()
                }
                .navigationDestination(isPresented: $isActiveSupplierPortfolioView) {
                    SupplierPortfolioView(isBusinessInfoFlow: false, hasDirectAccess: $hasDirectAccess)
                }
                .navigationDestination(isPresented: $isActiveBusinessInfoSupplierPortfolioView) {
                    SupplierPortfolioView(isBusinessInfoFlow: true, hasDirectAccess: $hasDirectAccess)
                } 
                .navigationDestination(isPresented: $isActiveGuestSettingView) {
                    GuestSettingView()
                }
                .onAppear {
                    self.enableLightStatusBar(viewName: .AccountView)
                }
        } else {
            NavigationLink(destination: SettingsView(), isActive: $isActiveSettingsView) {
                EmptyView()
            }
            NavigationLink(destination: MyPortfolioView(placeholderCurrencySymbol: viewModel.userInfo?.currency_symbol ?? "", supplierID: .constant(Prefs.shared.isUserID), isComingFrom: .AccountView), isActive: $isActiveMyPortfolioView){
                EmptyView()
            }
            NavigationLink(destination: ReviewsView(isCustomerReviews: true, supplierID: .constant(0)), isActive: $isActiveCustomerReviewView){
                EmptyView()
            }
            NavigationLink(destination: ReviewsView(isCustomerReviews: false, supplierID: .constant(0)), isActive: $isActiveSupplierReviewView){
                EmptyView()
            }
            NavigationLink(destination: SupplierAddInformationView(isPersonalInfoFlow: false), isActive: $isActiveSupplierAddInformationView){
                EmptyView()
            }
            NavigationLink(destination: SupplierAddInformationView(isPersonalInfoFlow: true), isActive: $isActivePersonalSupplierAddInformationView){
                EmptyView()
            }
            NavigationLink(destination: SupplierAddBusinessInformationView(), isActive: $isActiveSupplierAddBusinessInformationView){
                EmptyView()
            }
            NavigationLink(destination: SupplierPortfolioView(isBusinessInfoFlow: false, hasDirectAccess: $hasDirectAccess), isActive: $isActiveSupplierPortfolioView) {
                EmptyView()
            }
            NavigationLink(destination: SupplierPortfolioView(isBusinessInfoFlow: true, hasDirectAccess: $hasDirectAccess), isActive: $isActiveBusinessInfoSupplierPortfolioView) {
                EmptyView()
            }
            NavigationLink(destination: GuestSettingView(), isActive: $isActiveGuestSettingView) {
                EmptyView()
            }
//            if viewModel.userInfo != nil {
//                NavigationLink(destination: ChooseServiceView(supplierID: Prefs.shared.isUserID, supplierInfo: viewModel.userInfo!), isActive: $isActiveChooseServiceView) {
//                    EmptyView()
//                }
//            }
//            NavigationLink(destination: SupplierDetailsView(supplierID: .constant(Prefs.shared.isUserID)), isActive: $isActiveSupplierDetailsView) {
//                EmptyView()
//            }
            
//            NavigationLink(destination: ServiceSupplierView(categoriesIds: .constant([]), subCategoriesIds: .constant([]), searchKeyword: .constant("Art")), isActive: $isActiveServiceSupplierView) {
//                EmptyView()
//            }
            
//            NavigationLink(destination: RatingView(isSupplier: false, orderID: .constant(230), reviewAdded: $isReviewPosted), isActive: $isActiveRatingView) {
//                EmptyView()
//            }
            
//            NavigationLink(destination: ReceivedOrderDetailsView(orderID:.constant(230)), isActive: $isActiveReceivedOrderDetailsView){
//                EmptyView()
//            }
            
//            NavigationLink(destination: PaymentView(), isActive: $isActivePaymentView){
//                EmptyView()
//            }
            mainView
                .onAppear {
                    self.enableLightStatusBar(viewName: .AccountView)
                }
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
            if (Prefs.shared.isAccessToken.isEmpty == true) {
//                NavigationLink(destination: LoginView(isComingFrom: .ChatListView), isActive: $isActiveLoginView){
//                    EmptyView()
//                }
                guestUserAccountView
            } else {
                VStack(spacing: 0) {
                    accountHeaderView
                        .alert(isPresented: $viewModel.showAlert) {
                            Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
                        }
                    accountProfileView
                        .sheet(isPresented: $isActivityViewPresented) {
                            ActivityViewController(items: [URL(string: Prefs.shared.isShareLink)!])
                                    }
                    ScrollView {
                        VStack(spacing: 20) {
                            if isCustomerAccount {
                                aboutView
                                if (viewModel.userInfo?.total_review_as_customer ?? 0) > 0 {
                                    myReviewList
                                }
                            } else {
                                aboutView
                                availabilityList
                                portfolioList
                                if (viewModel.userInfo?.total_review_as_customer ?? 0) > 0 {
                                    customerReviewList
                                }
                                if (viewModel.userInfo?.total_review_as_supplier ?? 0) > 0 {
                                    supplierReviewList
                                }
                            }
                        }
                    }
                }
                .onReceive(NotificationCenter.default.publisher(for: Notification.Name.taskOpenLoginView)) { notification in
                    if let status = notification.object as? Bool, status == true {
                        print("received taskOpenLoginView")
                        openLoginView()
                    }
                }
                .overlay {
                    if showingCategorySubcategoryDetail == true {
                        CategorySubCategoryPopView(data: moreDataStringArray) {
                            self.showingCategorySubcategoryDetail = false
                        }
                    }
                }
            }
            
            if viewModel.isLoading {
                SpinnerView()
            }
            
            
        }
        .onReceive(NotificationCenter.default.publisher(for: Notification.Name.taskBackAccountScreen)) { notification in
            if let status = notification.object as? Bool, status == true {
                print("received taskBackAccountScreen")
                withAnimation(.none) {
                    isActiveBusinessInfoSupplierPortfolioView = false
                    isActiveSupplierAddInformationView = false
                    isActivePersonalSupplierAddInformationView = false
                }
            }
        }
//        .onAppear {
//            paymentViewModel.validationRestoreSubscription()
//        }
        .task {
            if (Prefs.shared.isAccessToken.isEmpty == false) {
                if Prefs.shared.isSupplierAccount {
                    viewModel.fetchSupplierInfoApi { status in
                        isCustomerAccount = !Prefs.shared.isSupplierAccount
                        if isCustomerAccount == true {
                            viewModel.fetchUserInfoApi { status in }
                        }
                    }
                } else {
                    viewModel.fetchUserInfoApi { status in
                        isCustomerAccount = !Prefs.shared.isSupplierAccount
                        if isCustomerAccount == false {
                            viewModel.fetchSupplierInfoApi { status in }
                        }
                    }
                }
            }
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
    
    var guestUserAccountView: some View {
        GeometryReader { geometryReader in
            VStack {
                VStack(spacing: 0) {
                    GeometryReader { proxy in
                        VStack(spacing: 0) {
                            HStack { }
                                .frame(height: proxy.safeAreaInsets.top)
                            HStack {
                                Spacer()
                                Button {
                                    isActiveGuestSettingView.toggle()
                                } label: {
                                    Image(.iconSetting)
                                        .resizable()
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
                .frame(height: 123)
                
//                VStack {
//                    
//                }
//                .frame(height: 160.0)
//                .background(LinearGradient.gradient)
//                .ignoresSafeArea()
               
                
//                Text(LocalizedText.account.localized())
//                    .font(MeiFontMontserrat.bold(size: 16))
//                    .foregroundColor(MeiColor.black)
//                    .padding(.top,20)
                VStack {
                    Spacer()
                    Image(.placeholderAccount)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 85)
                    Spacer()
                }
                .frame(height: geometryReader.size.height*0.44)
                ZStack {
                    
                    VStack(spacing: 20.0) {
//                        Text(LocalizedText.access_waits_before_logging_in.localized()) // before use message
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
    
    var accountHeaderView: some View {
        VStack(spacing: 0) {
            GeometryReader { proxy in
                VStack(spacing: 0) {
                    HStack { }
                        .frame(height: proxy.safeAreaInsets.top)
                    HStack {
                        Spacer()
                        Button {
                            actionSettingButton()
                        } label: {
                            Image(.iconSetting)
                                .resizable()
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
        .frame(height: 123)
    }
    
    var accountProfileView: some View {
        VStack(spacing: 0) {
            VStack(spacing: 0){
                ZStack {
                    AsyncImage(url: URL(string: ServerURL.imageUrl+Prefs.shared.isProfileImage)) { phase in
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
                    .frame(width: 103, height: 103)
                    .background(MeiColor.white)
                    .clipShape(Circle())
                    .overlay {
                        Circle().stroke(MeiColor.white, lineWidth: 3.0)
                        if viewModel.userInfo?.user_document_status == UserStatus.approved.rawValue {
                            VStack {
                                Spacer()
                                HStack {
                                    Circle()
                                        .fill(.clear)
                                        .background(
                                            Image("code_applied2")
                                                .frame(width: 24, height: 24)
                                                .padding(3 )
                                        )
                                        .frame(width: 24, height: 24)
                                        .cornerRadius(12)
                                        .padding(.leading,6)
                                        .padding(.bottom,5)
                                    Spacer()
                                }
                            }
                        }
                    }
                    .shadow(color: MeiColor.black.opacity(0.13), radius: 4, x: 0, y: 0)
                    if viewModel.userInfo?.supplier_user_status == UserStatus.approved.rawValue && viewModel.userInfo?.supplier_status == UserStatus.approved.rawValue && isCustomerAccount == false {
                        Button {
                            actionShareButton()
                        } label: {
                            VStack {
                                Image(.iconShare)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 14.4, height: 16)
                            }
                            .frame(width: 29, height: 29)
                            .background(MeiColor.white)
                            .clipShape(Circle())
                            .shadow(color: MeiColor.black.opacity(0.13), radius: 4, x: 0, y: 0)
                        }
                        .position(x: 85, y: 85)
                    }
                }
                .frame(width: 103, height: 103)
            }
            .position(x: ((UIScreen.main.bounds.size.width)/2), y: -0)
            .frame(height: 52)
            Spacer().frame(height: 8)
            Text("\(Prefs.shared.isFirstName)\(Prefs.shared.isLastName)".isEmpty ? "" : "\(Prefs.shared.isFirstName) \(Prefs.shared.isLastName)")
                .font(MeiFontMontserrat.bold(size: 20.0))
                .multilineTextAlignment(.center)
                .foregroundColor(MeiColor.black)
                .padding(.horizontal, 20)
            Text(viewModel.userInfo?.company_name ?? "")
                .font(MeiFontMontserrat.bold(size: 18.0))
                .foregroundColor(MeiColor.black)
                .padding(.horizontal, 20)
            if isCustomerAccount {
                let userStatus: UserStatus? = UserStatus(rawValue: (viewModel.userInfo?.user_status ?? ""))
                if userStatus == .incomplete {
                    if viewModel.userInfo?.is_user_profile_complete == false {
                        Text(LocalizedText.complete_your_profile.localized())
                            .font(MeiFontMontserrat.medium(size: 12.0))
                            .foregroundColor(userStatus!.color)
                            .padding(.horizontal, 20)
                            .multilineTextAlignment(.center)
                    } else {
                        Text(userStatus!.textMessage.underline(font: MeiFontMontserrat.medium(size: 12), underlineStyle: .single, color: userStatus!.color))
                            .font(MeiFontMontserrat.medium(size: 12.0))
                            .foregroundColor(userStatus!.color)
                            .padding(.horizontal, 20)
                            .multilineTextAlignment(.center)
                            .onTapGesture {
                                isActiveSettingsView.toggle()
                            }
                    }
                } else if userStatus == .approved {
                    Text(userStatus!.textMessage)
                        .font(MeiFontMontserrat.medium(size: 12.0))
                        .foregroundColor(userStatus!.color)
                        .padding(.horizontal, 20)
                        .multilineTextAlignment(.center)
                } else {
                    Text(viewModel.userInfo?.status_reason ?? "")
                        .font(MeiFontMontserrat.medium(size: 12.0))
                        .foregroundColor(MeiColor.red)
                        .padding(.horizontal, 20)
                        .multilineTextAlignment(.center)
                }
            } else {
                let userStatus: UserStatus? = UserStatus(rawValue: (viewModel.userInfo?.supplier_user_status ?? ""))
                if userStatus == .incomplete {
                    if viewModel.userInfo?.is_user_profile_complete == false {
                        Text(LocalizedText.complete_your_profile.localized())
                            .font(MeiFontMontserrat.medium(size: 12.0))
                            .foregroundColor(userStatus!.color)
                            .padding(.horizontal, 20)
                            .multilineTextAlignment(.center)
                    } else {
                        Text(userStatus!.textMessage.underline(font: MeiFontMontserrat.medium(size: 12), underlineStyle: .single, color: userStatus!.color))
                            .font(MeiFontMontserrat.medium(size: 12.0))
                            .foregroundColor(userStatus!.color)
                            .padding(.horizontal, 20)
                            .multilineTextAlignment(.center)
                            .onTapGesture {
                                isActiveSettingsView.toggle()
                            }
                    }
                } else if userStatus == .approved {
                  
                    if viewModel.userInfo?.supplier_status == UserStatus.approved.rawValue {
//                        Text(LocalizedText.approved.localized())
                        Text(LocalizedText.approved_supplier.localized())
                            .font(MeiFontMontserrat.medium(size: 12.0))
                            .foregroundColor(MeiColor.green)
                            .padding(.horizontal, 20)
                            .multilineTextAlignment(.center)
                    } else if viewModel.userInfo?.supplier_status == UserStatus.pendingApproval.rawValue {
                        Text(LocalizedText.supplier_approval_pending.localized())
                            .font(MeiFontMontserrat.medium(size: 12.0))
                            .foregroundColor(MeiColor.yellow)
                            .padding(.horizontal, 20)
                            .multilineTextAlignment(.center)
                    } else if viewModel.userInfo?.supplier_status == UserStatus.rejected.rawValue {
                        Text(LocalizedText.supplier_approval_rejected.localized())
                            .font(MeiFontMontserrat.medium(size: 12.0))
                            .foregroundColor(MeiColor.red)
                            .padding(.horizontal, 20)
                            .multilineTextAlignment(.center)
                    }
                    
                } else {
                    Text(viewModel.userInfo?.supplier_user_status_reason ?? "")
                        .font(MeiFontMontserrat.medium(size: 12.0))
                        .foregroundColor(MeiColor.red)
                        .padding(.horizontal, 20)
                        .multilineTextAlignment(.center)
                }
            }
            
            
//            if let status_reason = viewModel.userInfo?.status_reason, status_reason.isEmpty == false {
//                Spacer().frame(height: 11)
//                Text(status_reason)
//                    .font(MeiFontMontserrat.medium(size: 12.0))
//                    .foregroundColor(MeiColor.red)
//                    .padding(.horizontal, 20)
//                    .multilineTextAlignment(.center)
//            } else if let userStatus: UserStatus? = UserStatus(rawValue: (viewModel.userInfo?.user_status ?? "")), userStatus != nil  {
//                Spacer().frame(height: 11)
//                Text(userStatus!.textMessage)
//                    .font(MeiFontMontserrat.medium(size: 12.0))
//                    .foregroundColor(userStatus!.color)
//                    .padding(.horizontal, 20)
//                    .multilineTextAlignment(.center)
//            }
            Spacer().frame(height: 11)
            HStack(spacing: 0) {
                HStack {
                    Button {
                        if isCustomerAccount {
                            actionBecomeASupplierButton()
                        } else {
                            actionBusinessInfoButton()
                        }
                    } label: {
                        HStack(spacing: 6) {
                            VStack {
                                Image(isCustomerAccount ? .iconBusinessSupplier : .iconEdit)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: isCustomerAccount ? 9 : 12, height: isCustomerAccount ? 9 : 12 )
                            }
                            .frame(width: 22, height: 22)
                            .background(MeiColor.red)
                            .cornerRadius(5)
                            Text((isCustomerAccount ? LocalizedText.become_a_supplier.localized() : LocalizedText.business_info.localized()).underline(font: MeiFontMontserrat.medium(size: 12.0), underlineStyle: .single, color: MeiColor.black))
                                .lineLimit(2)
                                .multilineTextAlignment(.leading)
                        }
                    }
                    Spacer()
                }
                .frame(width: (UIScreen.main.bounds.size.width-40)/2)
                HStack {
                    Spacer()
                    Button {
                        actionPersonalInfoButton()
                    } label: {
                        HStack(spacing: 6) {
                            VStack {
                                Image(.iconEdit)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 9, height: 9)
                            }
                            .frame(width: 22, height: 22)
                            .background(MeiColor.red)
                            .cornerRadius(5)
                            Text(LocalizedText.personal_info.localized().underline(font: MeiFontMontserrat.medium(size: 12.0), underlineStyle: .single, color: MeiColor.black))
                                .lineLimit(2)
                                .multilineTextAlignment(.leading)
                        }
                    }
                }
                .frame(width: (UIScreen.main.bounds.size.width-40)/2)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 20)
        }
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
                Text(viewModel.userInfo?.about ?? LocalizedText.not_availabel.localized())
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
//                    let availabilityArray = (viewModel.userInfo?.supplier_schedules ?? []).compactMap({ $0.schedules.count > 0 ? $0 : nil })
                    ForEach(Array((viewModel.userInfo?.supplier_schedules ?? []).enumerated()), id: \.offset) { index, availability in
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
                    if (selectedTimeSlotIndex ==  index) {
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
                    Text("\(LocalizedText.see_all.localized()) (\(viewModel.userInfo?.total_items ?? 0))")
                        .font(MeiFontMontserrat.medium(size: 13.0))
                        .foregroundColor(MeiColor.red)
                })
            }
            .padding(.horizontal, 20)
            Spacer().frame(height: 14)
            ScrollView(.horizontal,showsIndicators: false) {
                LazyHStack(alignment: .top, spacing: 20) {
                    ForEach(Array((viewModel.userInfo?.portfolio_items ?? []).enumerated()), id: \.offset) { index, portfolio in
                        self.portfolio(index, portfolio)
                    }
                }
                .padding(.trailing, 20)
            }
            .padding(.leading, 20)
        }
    }
    
    
    func portfolio(_ index: Int,_ portfolio: PortfolioItem) -> some View {
        return VStack {
            VStack(spacing: 8.0, content: {
                HStack(spacing: 14.0, content: {
//                    AsyncImage(url: URL(string: ServerURL.imageUrl+(portfolio.categories?.first?.category_icon ?? ""))) { phase in // before use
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
                        Spacer().frame(height: 1.0)
                        let tempPrice = String(format: "%.2f", (Double(portfolio.item_price ?? 0.0)))
                        Text((viewModel.userInfo?.currency_symbol ?? "")+tempPrice+" / "+((portfolio.item_unit ?? "") == UnityMeasure.hourly.text ? LocalizedText.hourly.localized() : LocalizedText.qty_colon.localized() + " \(portfolio.item_quantity ?? 0)"))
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
//            .frame(width: 306, height: 108)
            .frame(width: customWidth)
            .frame(minHeight: 108)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(MeiColor.lightGray, lineWidth: 1)
                )
        }
    }
    
    var myReviewList: some View {
        reviewList(title: LocalizedText.my_reviews.localized(), itemCount: viewModel.userInfo?.total_review_as_customer ?? 0, reviews: viewModel.userInfo?.review_as_customer ?? [], isCustomer: true)
    }
    
    var customerReviewList: some View {
        reviewList(title: LocalizedText.reviews_as_customer.localized(), itemCount: viewModel.userInfo?.total_review_as_customer ?? 0, reviews: viewModel.userInfo?.review_as_customer ?? [], isCustomer: true)
    }
    
    var supplierReviewList: some View {
        reviewList(title: LocalizedText.reviews_as_supplier.localized(), itemCount: viewModel.userInfo?.total_review_as_supplier ?? 0, reviews: viewModel.userInfo?.review_as_supplier ?? [], isCustomer: false)
    }
    
    func reviewList(title:String, itemCount:Int, reviews: [Review], isCustomer: Bool) -> some View {
       return VStack {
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
            Spacer().frame(height: 14)
            ScrollView(.horizontal,showsIndicators: false) {
                LazyHStack(alignment: .top, spacing: 20) {
                    ForEach(Array(reviews.enumerated()), id: \.offset) { index, review in
                        self.review(1, review)
                    }
                }
                .padding(.trailing, 20)
            }
            .padding(.leading, 20)
        }
    }
    
    
    func review(_ index: Int,_ review: Review) -> some View {
        return VStack {
            VStack(alignment: .leading, spacing: 8.0, content: {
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
                    VStack(spacing: 3, content: {
                        HStack {
                            Text("\(review.first_name ?? "") \(review.last_name ?? "")")
                                   .font(MeiFontMontserrat.semiBold(size: 15.0))
                                   .foregroundColor(MeiColor.black)
                                   .lineLimit(1)
                            Spacer()
                        }
                        HStack {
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
    }
    
    private func openLoginView() {
        APIManager.shared.cancelAllRequests()
        AppData.shared.unAuthorizedUser = true
        Prefs.resetDefaults()
        appRootManager.currentRoot = .authentication
    }
    
    //MARK: Action
    func actionSettingButton() {
        debugPrint("account: action setting")
        self.isActiveSettingsView = true
    }
    
    func actionShareButton() {
        print("profile image:\(ServerURL.imageUrl+Prefs.shared.isProfileImage)")
        debugPrint("account: action share")
//        isActiveChooseServiceView = true
//        isActiveSupplierDetailsView = true
//        isActiveServiceSupplierView = true
//        isActiveRatingView = true
//        isActiveReceivedOrderDetailsView = true
//        isActivePaymentView = true
//        NotificationManager.shared.scheduleNotification(in: 0.1, title: "File downloaded successfully!", body: "Test 2", userInfo: ["type":"received_order", "order_id": "253"])
//        openFile(at: "file:///var/mobile/Containers/Data/Application/76386852-BD5D-4A3B-BB44-A951846BAC0D/Documents/chat_file_08c935de-f4ea-4e47-a420-32dec08f6e9d15-Jan-25-18:12:37.png")
//        openDownloadedFile(at: NSURL(string: "/var/mobile/Containers/Data/Application/4C37747A-F589-426B-85A4-F5489D939E19/Documents/chat_file_63d34c75-e254-4386-93f3-2aea596fff5915-Jan-25-18:25:16.jpg") as! URL)
        isActivityViewPresented.toggle()
    }
    
    func actionBusinessInfoButton() {
        debugPrint("account: action business info")
        self.isActiveBusinessInfoSupplierPortfolioView = true
    }
    
    func actionBecomeASupplierButton() {
        debugPrint("account: action become a supplier")
        self.isPersonalInfoFlow = false
        self.isActiveSupplierAddInformationView = true
    }
    
    func actionPersonalInfoButton() {
        debugPrint("account: action personal info")
        self.isPersonalInfoFlow = true
        self.isActivePersonalSupplierAddInformationView = true
    }
    
    func actionPortfolioSeeAll() {
        debugPrint("account: action porrtfolio see all")
        self.isActiveMyPortfolioView = true
    }
    
    func actionCustomerReviews() {
        debugPrint("account: action customer review")
        self.isActiveCustomerReviewView = true
    }
    func actionSupplierReviews() {
        debugPrint("account: action supplier review")
        self.isActiveSupplierReviewView = true
    }
    //this function called when login button on tapped.
    func actionLoginButton() {
        //navigate to Login screen
        debugPrint("account: action Login")
        Prefs.shared.isAccessToken = ""
        Prefs.shared.isAccessTokenType = ""
        appRootManager.currentRoot = .authentication
    }
    
    func actionMoreButton(_ index: Int,_ supplierService: PortfolioItem) {
        debugPrint("account: action more")
        let data: [String] = (supplierService.categories ?? []).map({ "\($0.category_name ?? "") | \($0.sub_category_name ?? "")" })
        if data.count > 1 {
            self.moreDataStringArray = data
            self.showingCategorySubcategoryDetail = true
        }
    }
    
    func openFile(at fileName: String) {
            let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            let fileURL = documentsURL.appendingPathComponent(fileName)
            
            // Ensure file exists
            if FileManager.default.fileExists(atPath: fileURL.path) {
                // Open the file using UIDocumentInteractionController (for example)
                openFileInApp(fileURL)
            } else {
                print("File does not exist.")
            }
        }

//        func openFileInAppold(_ fileURL: URL) {
//            // Use UIDocumentInteractionController to open the file in other apps if possible
//            let documentController = UIDocumentInteractionController(url: fileURL)
//            documentController.presentOptionsMenu(from: CGRect.zero, in: UIApplication.shared.windows.first!, animated: true)
//        }
    func openFileInApp(_ fileURL: URL) {
        guard let windowScene = UIApplication.shared.connectedScenes
            .first(where: { $0.activationState == .foregroundActive }) as? UIWindowScene,
            let window = windowScene.windows.first else {
                print("No active window scene found.")
                return
        }

        let documentController = UIDocumentInteractionController(url: fileURL)
        documentController.presentOptionsMenu(from: CGRect.zero, in: window, animated: true)
    }
  
}

#Preview {
    AccountView()
}
