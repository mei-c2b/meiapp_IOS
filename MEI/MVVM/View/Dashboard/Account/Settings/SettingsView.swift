//
//  SettingsView.swift
//  MEI
//
//  Created by Visions  IOS on 24/07/24.
//

import SwiftUI
import StoreKit
import UserNotifications
import Foundation

struct SettingsView: View {
    
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appRootManager: AppRootManager
    @StateObject private var viewModel = SettingsViewModel()
    @StateObject private var verificationService = VerificationService()
    @State var email = Prefs.shared.isEmail.isEmpty ? "" : Prefs.shared.isEmail
    @State var openLinkViewTitle = "OpenLink Title"
    @State private var pushnotification: Bool = Prefs.shared.isSendPushNotification
    @State private var emailnotification: Bool = Prefs.shared.isSendEmailNotification
    @State private var showDeleteAccountAlert: Bool = false
    @State private var showLogoutAlert: Bool = false
    @State private var isActiveEditAccountView: Bool = false
    @State private var isActiveChangeLanguageView: Bool = false
    @State private var isActiveBankDetailsView: Bool = false
    @State private var isActiveDisputeView: Bool = false
    @State private var isActiveReferAndEarnView: Bool = false
    @State private var isActiveRewardAndEarningsView: Bool = false
    @State private var isActiveOpenLinkView: Bool = false
    @State private var isRegulaFullProcessing: Bool = false
    @State private var isRegulaVerificationPopUpView: Bool = false
//    @State private var isDisableVerifyYourIdentity: Bool = false
//    @State private var isActiveLoginView: Bool = false
//    @State private var isVeriffView: Bool = false
    @State private var urlString: String = ""
    @State private var isActivePaymentView: Bool = false
    
    private let face = FaceFacadee()
   // private let reader = ReaderFacade()
    @StateObject private var iapManager = IAPManager()
    @StateObject var payment = PaymentViewModel()
//    @StateObject private var signInManager = SignInWithAppleManager()
   
    //MARK: View
    
    var body: some View {
////        NavigationLink(destination: VeriffView(), isActive: $isVeriffView) {
////            EmptyView()
////        }
//        NavigationLink(destination: PaymentView(), isActive: $isActivePaymentView){
//            EmptyView()
//        }
//        NavigationLink(destination: EditAccountView(), isActive: $isActiveEditAccountView) {
//            EmptyView()
//        }
//        NavigationLink(destination: BankDetailsView(), isActive: $isActiveBankDetailsView) {
//            EmptyView()
//        }
//        NavigationLink(destination: SelectAppLanguage(isComingFrom: .SettingsView), isActive: $isActiveChangeLanguageView) {
//            EmptyView()
//        }
////                    NavigationLink(destination: LoginView(), isActive: $isActiveLoginView) {
////                        EmptyView()
////                    }
//        NavigationLink(destination: DisputeView(), isActive: $isActiveDisputeView) {
//            EmptyView()
//        }
//        NavigationLink(destination: OpenLinkView(titleString: openLinkViewTitle, urlString: $urlString), isActive:$isActiveOpenLinkView) {
//            EmptyView()
//        }
        
        ZStack{
            VStack {
//                settingsHeader
//                settingsSubHeader
//                settingList
                if #available(iOS 16.0, *) {
                    mainView
                        .navigationDestination(isPresented: $isActivePaymentView) {
                            PaymentView()
                        }
                        .navigationDestination(isPresented: $isActiveEditAccountView) {
                            EditAccountView()
                        }
                        .navigationDestination(isPresented: $isActiveBankDetailsView) {
                            BankDetailsView()
                        }
                        .navigationDestination(isPresented: $isActiveChangeLanguageView) {
                            SelectAppLanguage(isComingFrom: .SettingsView)
                        }
                        .navigationDestination(isPresented: $isActiveDisputeView) {
                            DisputeView()
                        }
                        .navigationDestination(isPresented: $isActiveReferAndEarnView) {
                            ReferAndEarnView()
                        }
                        .navigationDestination(isPresented: $isActiveRewardAndEarningsView) {
                            RewardAndEarningsView()
                        }
                        .navigationDestination(isPresented: $isActiveOpenLinkView) {
                            OpenLinkView(titleString: openLinkViewTitle, urlString: $urlString)
                        }
                } else {
                    NavigationLink(destination: PaymentView(), isActive: $isActivePaymentView){
                        EmptyView()
                    }
                    NavigationLink(destination: EditAccountView(), isActive: $isActiveEditAccountView) {
                        EmptyView()
                    }
                    NavigationLink(destination: BankDetailsView(), isActive: $isActiveBankDetailsView) {
                        EmptyView()
                    }
                    NavigationLink(destination: SelectAppLanguage(isComingFrom: .SettingsView), isActive: $isActiveChangeLanguageView) {
                        EmptyView()
                    }
                    NavigationLink(destination: DisputeView(), isActive: $isActiveDisputeView) {
                        EmptyView()
                    }
                    NavigationLink(destination: ReferAndEarnView(), isActive: $isActiveReferAndEarnView) {
                        EmptyView()
                    }
                    NavigationLink(destination: RewardAndEarningsView(), isActive: $isActiveRewardAndEarningsView) {
                        EmptyView()
                    }
                    NavigationLink(destination: OpenLinkView(titleString: openLinkViewTitle, urlString: $urlString), isActive:$isActiveOpenLinkView) {
                        EmptyView()
                    }
                    mainView
                }
            }
            .overlay(content: {
                if isRegulaVerificationPopUpView {
                    RegulaVerificationPopUpView {
                        isRegulaVerificationPopUpView = false
                        isRegulaFullProcessing = true
                      
                    } actionNo: {
                        isRegulaVerificationPopUpView = false
                    }
                }
            })
            .onAppear {
//                pushnotification = Prefs.shared.isSendPushNotification
                viewModel.fetchSettings()
            }
            .navigationBarHidden(true)
            if viewModel.isLoading || verificationService.isLoading || iapManager.restorePurchaseInProgress || payment.isLoading {
                SpinnerView()
            }
        }
        .onAppear {
            self.enableLightStatusBar(viewName: .SettingsView)
        }
        .alert(isPresented: $viewModel.showAlert) {
            Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
        }
        .alert(isPresented: $payment.isShowAlert) {
            Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(payment.alertMessage), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
        }
        .task {
//            if Prefs.shared.isSupplierAccount {
                viewModel.getUpdateSupplierStripe { status in }
//            }
        }
        .navigationDestination(isPresented: $isRegulaFullProcessing) {
      //     RegulaFullProcessing(reader: reader, face: face)
//            MainView(reader: reader)
   //         FaceMainView(face: face)
            StepForVerification()
        }
    }
    
    
    private var mainView: some View {
        VStack {
            settingsHeader
            settingsSubHeader
            settingList
        }
    }
    
    var settingsHeader: some View {
        HStack(spacing:0.0) {
            Button {
                actionBackButton()
            } label: {
                Image(.iconBack)
                    .frame(width: 20,height: 20)
            }
            Spacer()
            Text(LocalizedText.settings.localized())
                .font(MeiFontMontserrat.bold(size: 15))
                .foregroundColor(MeiColor.black)
                .padding(.leading, 20)
                .padding(.trailing,40)
            Spacer()
        }
        .padding(.all,20)
    }
    
    var settingsSubHeader: some View {
        VStack(spacing: 0) {
            HStack(spacing: 14.0) {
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
                .frame(width: 78,height: 78)
                .background(MeiColor.white)
                .clipShape(Circle())
                .overlay {
                    Circle()
                        .stroke(MeiColor.red, lineWidth: 2)
                }
                VStack(alignment: .leading, spacing:2) {
                    Text("\(Prefs.shared.isFirstName)\(Prefs.shared.isLastName)".isEmpty ? "" : "\(Prefs.shared.isFirstName) \(Prefs.shared.isLastName)")
                        .font(MeiFontMontserrat.bold(size: 15.0))
                        .foregroundColor(MeiColor.black)
                        .lineLimit(1)
                    Text(email)
                        .font(MeiFontMontserrat.medium(size: 13.0))
                        .foregroundColor(MeiColor.gray)
                        .tint(MeiColor.gray)
                        .lineLimit(1)
                        .allowsHitTesting(false)
                }
                Spacer()
            }
            .padding(EdgeInsets(top: 10, leading: 20, bottom: 0, trailing: 20))
        }
    }
    
    var settingList: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing:20){
                ForEach(Array(viewModel.settings.enumerated()), id: \.offset) { index, setting in
                    if Prefs.shared.isSupplierAccount == false && LocalizedText.bank_account_details.localized() == setting.title {
                        
                    } else if Prefs.shared.isSupplierAccount == false && LocalizedText.subscription.localized() == setting.title {
                        //                    } else if viewModel.showVerification == false && LocalizedText.verify_your_identity.localized() == setting.title {
                    } else if LocalizedText.restore.localized() == setting.title {
                        if Prefs.shared.isSupplierAccount == false {
                            self.setting(setting)
                                .onChange(of: iapManager.restorePurchaseInProgress) { newValue in
                                    if newValue == false {
                                        print("Restore Purchase process end.")
                                        
                                        let isPurchased: Bool = Prefs.shared.isSupplierAccount
                                        
                                        guard let restorePurchaseTransaction = iapManager.restorePurchaseTransaction else {
                                            print("Restore Purchase transaction not found")
                                            //                                        payment.alertMessage = "No purchase found"
                                            payment.alertMessage = LocalizedText.unable_to_fetch_the_record_Please_contac_the_admin.localized()
                                            payment.isShowAlert = true
                                            return
                                        }
                                        
                                        switch restorePurchaseTransaction.original?.transactionState {
                                        case .purchased:
                                            print("Restore Purchase transactionState purchased")
                                            restorePurchaseEndProcess(appStore: true, server: isPurchased, restorePurchaseTransaction: restorePurchaseTransaction)
                                            break;
                                        case .restored:
                                            print("Restore Purchase transactionState restored")
                                            restorePurchaseEndProcess(appStore: true, server: isPurchased, restorePurchaseTransaction: restorePurchaseTransaction)
                                            break;
                                        case .failed:
                                            print("Restore Purchase transactionState failed")
                                            restorePurchaseEndProcess(appStore: false, server: isPurchased, restorePurchaseTransaction: restorePurchaseTransaction)
                                            break;
                                        case .deferred:
                                            print("Restore Purchase transactionState deferred")
                                            restorePurchaseEndProcess(appStore: false, server: isPurchased, restorePurchaseTransaction: restorePurchaseTransaction)
                                            break;
                                        case .purchasing:
                                            print("Restore Purchase transactionState purchasing")
                                            restorePurchaseEndProcess(appStore: false, server: isPurchased, restorePurchaseTransaction: restorePurchaseTransaction)
                                            break;
                                        default:
                                            print("Restore Purchase transactionState default")
                                            restorePurchaseEndProcess(appStore: false, server: isPurchased, restorePurchaseTransaction: restorePurchaseTransaction)
                                            break;
                                        }
                                    }
                                }
                            //                            .onChange(of: signInManager.isAuthenticated) { newValue in
                            //                                if newValue == true {
                            //                                    iapManager.restorePurchaseInProgress = true
                            //                                    iapManager.restorePurchases()
                            //                                }
                            //                            }
                            //                            .onChange(of: signInManager.isAuthenticatError) { newValue in
                            //                                if let errMsg = newValue {
                            //                                    payment.alertMessage = errMsg
                            //                                    payment.isShowAlert = true
                            //                                } else {
                            //                                    payment.alertMessage = "failed to fetch account"
                            //                                    payment.isShowAlert = true
                            //                                }
                            //                            }
                        } else {
                            EmptyView()
                        }
                    } else {
                        self.setting(setting)
                    }
                }
            }
            .padding(.all, 20)
        }
    }
    
    func setting(_ data:Setting) -> some View {
        HStack(spacing:14) {
            VStack(alignment: .leading, spacing:6) {
                Text(data.title)
                    .font(MeiFontMontserrat.semiBold(size: 15))
                    .foregroundColor(MeiColor.black)
                    .lineLimit(1)
                Text(data.subTitle)
                    .font(MeiFontMontserrat.medium(size: 13))
                    .foregroundColor(MeiColor.gray)
//                    .lineLimit(1)
                if LocalizedText.bank_account_details.localized() == data.title {
                    let stripeinfo = viewModel.getStipeStatusText()
                    Text(stripeinfo.0)
                        .font(MeiFontMontserrat.medium(size: 10))
                        .foregroundColor(stripeinfo.1)
                        .lineLimit(1)
                } else if LocalizedText.verify_your_identity.localized() == data.title {
                    let verificationInfo = viewModel.getVerificationStatusText()
                    Text(verificationInfo.0)
                        .font(MeiFontMontserrat.medium(size: 10))
                        .foregroundColor(verificationInfo.1)
                        .lineLimit(1)
//                        .onAppear() {
//                            if verificationInfo.2 == .approved {
//                                isDisableVerifyYourIdentity = true
//                            } else {
//                                isDisableVerifyYourIdentity = false
//                            }
//                        }
                }
            }
            Spacer()
            if data.showToggle == true {
                if data.title == LocalizedText.emails_messages.localized() {
                    ZStack {
                        RoundedRectangle(cornerRadius: 25.0)
                            .frame(width:50, height: 30)
                            .background(.black)
                            .cornerRadius(25)
                            .offset(x:5)
                        Toggle("", isOn: $emailnotification)
                            .tint(MeiColor.green)
                            .frame(width:50, height: 30)
                            .onTapGesture {
//                                viewModel.callUpdateEmailNotificationApi(toggle: !emailnotification) { status in
                                viewModel.callUpdateEmailOrPushNotificationApi(pushNotification: pushnotification, emailNotification: !emailnotification, updateEmail: true) { status in
                                    if status == false {
                                        emailnotification.toggle()
                                    }
                                }
                            }
                    }
                } else {
                    ZStack {
                        RoundedRectangle(cornerRadius: 25.0)
                            .frame(width:50, height: 30)
                            .background(.black)
                            .cornerRadius(25)
                            .offset(x:5)
                        Toggle("", isOn: $pushnotification)
                            .tint(MeiColor.green)
                            .frame(width:50, height: 30)
                            .onTapGesture {
//                                viewModel.callUpdatePushNotificationApi(toggle: !pushnotification) { status in
                                viewModel.callUpdateEmailOrPushNotificationApi(pushNotification: !pushnotification, emailNotification: emailnotification, updateEmail: true) { status in
                                    if status == false {
                                        pushnotification.toggle()
                                    }
                                }
                            }
                    }
                }
            } else {
                Button { } label: {
                    Image(.iconRightArrow3)
                        .renderingMode(.template)
                        .aspectRatio(contentMode: .fit)
                        .tint(MeiColor.red)
                        .frame(width: 4, height: 8)
                }
                .allowsHitTesting(false)
                .frame(width: 19, height: 19)
                .background(MeiColor.lightGray)
                .clipShape(RoundedRectangle(cornerRadius: 5))
            }
        }
        .padding(.all, 15)
//        .background(.white)
        .background((LocalizedText.verify_your_identity.localized() == data.title && viewModel.isDisableVerifyYourIdentity) ? MeiColor.highlight : MeiColor.white)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(MeiColor.lightGray, lineWidth: 1) //highlight
//                .stroke(LocalizedText.verify_your_identity.localized() == data.title ? MeiColor.green : MeiColor.lightGray, lineWidth: 1)
        )
        .onTapGesture {
            debugPrint("setting: list item tapped.")
            settingItemOnTapped(data.title)
        }
        .alert(Text(LocalizedText.delete_account.localized()),isPresented: $showDeleteAccountAlert) {
            Button(role: .cancel) { } label: {
                Text(LocalizedText.cancel.localized())
            }
            Button(role: .destructive) {
                // Handle the deletion.
                actionDeteleButton()
            } label: {
                Text(LocalizedText.delete.localized())
            }
        } message: {
            Text(LocalizedText.are_you_sure_you_want_to_delete_your_account__All_of_your_data_will_be_permanently_deleted_.localized())
        }
        .alert(Text(LocalizedText.logout.localized()),isPresented: $showLogoutAlert) {
            Button(role: .cancel) { } label: {
                Text(LocalizedText.cancel.localized())
            }
            Button(role: .destructive) {
                // Handle the logout.
                actionLoginButton()
            } label: {
                Text(LocalizedText.logout.localized())
            }
        } message: {
            Text(LocalizedText.are_you_sure_you_want_to_logout_.localized())
        }
        .alert(isPresented: $verificationService.showAlert) {
            Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(verificationService.message), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
        }
        
    }
    
    //MARK: Function
    
    func settingItemOnTapped(_ title: String) {
        switch title {
//        case "Payment IAP":
//            debugPrint("-- Payment IAP --")
//            DispatchQueue.main.async {
////                self.isRegulaFullProcessing = true
//                self.isActivePaymentView = true
//            }
//            break;
        case LocalizedText.account.localized():
            debugPrint("-- account --")
            DispatchQueue.main.async {
                self.isActiveEditAccountView = true
            }
            break;
        case LocalizedText.change_language.localized():
            debugPrint("-- change language --")
            DispatchQueue.main.async {
                self.isActiveChangeLanguageView = true
            }
            break; 
        case LocalizedText.verify_your_identity.localized():
            debugPrint("-- verify your identity --")
            if viewModel.isDisableVerifyYourIdentity == false {
                DispatchQueue.main.async {
                    //                self.isVeriffView = true
                    //                verificationService.veriffSession()
//                    self.isRegulaFullProcessing = true
                    self.isRegulaVerificationPopUpView = true
                }
            }
            break;
        case LocalizedText.bank_account_details.localized():
            debugPrint("-- bank account details --")
            DispatchQueue.main.async {
                self.isActiveBankDetailsView = true
            }
            break;
        case LocalizedText.push_notifications.localized():
            debugPrint("-- push notifications --")
            break;
        case LocalizedText.disputes.localized(): //dispute
            debugPrint("-- dispute --")
            DispatchQueue.main.async {
                self.isActiveDisputeView = true
            }
            break;
        case LocalizedText.refer_and_earn.localized(): //Refer & Earn
            debugPrint("-- Refer & Earn --")
            DispatchQueue.main.async {
                self.isActiveReferAndEarnView = true
            }
            break;
        case LocalizedText.reward_and_earnings.localized(): //Reward & Earnings
            debugPrint("-- Reward & Earnings --")
            DispatchQueue.main.async {
                self.isActiveRewardAndEarningsView = true
            }
            break;
        case LocalizedText.faqs.localized():
            debugPrint("-- faqs --")
            self.urlString = Prefs.shared.isFAQ
            self.openLinkViewTitle = LocalizedText.faqs.localized()
            DispatchQueue.main.async {
                print("url value before open Link: \( self.urlString)")
                self.isActiveOpenLinkView = true
            }
            break;
        case LocalizedText.privacy_policy.localized():
            debugPrint("-- privacy policy --")
            DispatchQueue.main.async {
                self.urlString = Prefs.shared.isPrivacyPolicy
                print("url value before open Link: \( self.urlString)")
                self.openLinkViewTitle = LocalizedText.privacy_policy.localized()
                self.isActiveOpenLinkView = true
            }
            break;
        case LocalizedText.terms_and_conditions.localized():
            debugPrint("-- terms and conditions --")
            DispatchQueue.main.async {
                self.urlString = Prefs.shared.isTermsCondition
                print("url value before open Link: \( self.urlString)")
                self.openLinkViewTitle = LocalizedText.terms_and_conditions.localized()
                self.isActiveOpenLinkView = true
            }
            break;  
        case LocalizedText.restore.localized():
            debugPrint("-- restore subscription --")
//            self.isActivePaymentView = true
//            if signInManager.isAuthenticated {
                self.iapManager.restorePurchaseInProgress = true
                self.iapManager.restorePurchases()
//            } else {
//                signInManager.startSignInWithAppleFlow()
//            }
            break;
        case LocalizedText.subscription.localized():
            debugPrint("-- subscription --")
//            let url = URL(string: "https://apps.apple.com/account/subscriptions")
//        //        let url = URL(string: "https://apps.apple.com/account/subscriptions=MEI-com.meiapp.c2b")
//        //        let url = URL(string: "https://apps.apple.com/account/subscriptions=MEI-com.meiapp.c2b&package=MEI-APP")
//            UIApplication.shared.open(url!, options: [:])
            Task {
                await showManageSubscription()
            }
            break;
        case LocalizedText.logout.localized():
            debugPrint("-- logout --")
            DispatchQueue.main.async {
                self.showLogoutAlert = true
            }
            break;
        case LocalizedText.delete_account.localized():
            debugPrint("-- delete account --")
            DispatchQueue.main.async {
                self.showDeleteAccountAlert = true
            }
            break;
        default:
            debugPrint("some thing went wrong")
        }
  
    }
    
    func showManageSubscription() async {
            do {
                if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
                    try await StoreKit.AppStore.showManageSubscriptions(in: windowScene)
                    print("Sheet is closed")
                } else {
                    print("No valid window scene found")
                }
            } catch {
                print("Sheet can not be opened: \(error.localizedDescription)")
            }
        }
    
    //MARK: Action
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("setting: action back button")
        self.dismiss()
    }
    
    //this function called when delete button on tapped from delete account alert
    func actionDeteleButton() {
        //navigate to logout screen
        debugPrint("setting: action delete button")
        viewModel.callDeleteAccountApi { status, message in
            if status {
//                Prefs.shared.isAccessToken = ""
//                Prefs.shared.isAccessTokenType = ""
//                self.isActiveLoginView = true
                Prefs.resetDefaults()
//                // Unregister from push notifications
//                     UIApplication.shared.unregisterForRemoteNotifications()
                     // Clear all notifications
                     UNUserNotificationCenter.current().removeAllDeliveredNotifications()
                     
                     // Optionally reset badge count
                     UIApplication.shared.applicationIconBadgeNumber = 0
                
                appRootManager.currentRoot = .authentication
            }
        }
    }
    
    //this function called when logout button on tapped from logout account alert
    func actionLoginButton() {
        //navigate to login screen
        debugPrint("setting: action logout button")
        viewModel.callLogoutAccountApi { status, message in
            
//            if status {
//                Prefs.shared.isAccessToken = ""
//                Prefs.shared.isAccessTokenType = ""
//                self.isActiveLoginView = true
                Prefs.resetDefaults()
                appRootManager.currentRoot = .authentication
//            }
        }
    }
    
    func removeAppStoreReceiptURL() {
        // Request a new receipt
        if let receiptURL = Bundle.main.appStoreReceiptURL,
           FileManager.default.fileExists(atPath: receiptURL.path) {
            // Receipt exists
            do { try FileManager.default.removeItem(atPath: receiptURL.path)
            } catch {
                print("failed to remove")
            }
            print("Receipt exists: \(receiptURL)")
        } else {
            // If the receipt doesn't exist, request it
        }
    }
    
    //Restore Purchase
    private func getReceiptData() -> String? {
        guard let receiptURL = Bundle.main.appStoreReceiptURL else {
            print("Receipt URL is nil, no receipt found.")
            return nil
        }

        do {
            let receiptData = try Data(contentsOf: receiptURL)
            return receiptData.base64EncodedString(options: [])
        } catch {
            print("Failed to load receipt data: \(error.localizedDescription)")
            return nil
        }
    }
    
    private func inAppPurchaseEndProccess(transaction: SKPaymentTransaction) {
        debugPrint("in app purchase end")
        guard let receiptData = getReceiptData() else {
//            payment.alertMessage = "Failed to fetch transaction receipt"
            payment.alertMessage = LocalizedText.unable_to_fetch_the_record_Please_contac_the_admin.localized()
            payment.isShowAlert = true
            return
        }
        
        guard let transactionIdentifier = transaction.original?.transactionIdentifier as? String else {
//            payment.alertMessage = "Failed to fetch transactionIdentifier"
            payment.alertMessage = LocalizedText.unable_to_fetch_the_record_Please_contac_the_admin.localized()
            payment.isShowAlert = true
            return
        }
        
        payment.appleReciptVerify(receiptData: receiptData) { status in
            print("")
            if status {
                payment.verifyTransactionID(transactionIdentifier: transactionIdentifier) { status in //2000000872299387
                    print("transactionIdentifier matched with this user \(status)")
                    if status {
                        payment.addSubscription(transaction, receiptDatabase64EncodedString: receiptData)
                    } else {
        //                payment.alertMessage = "transactionIdentifier matched with other user: \(!status)"
                        payment.alertMessage = LocalizedText.transaction_record_no_matched_with_current_user.localized()
                        payment.isShowAlert = true
                    }
                }
            } else {
//                        payment.alertMessage = "transactionIdentifier purchase status: false"
                payment.alertMessage = LocalizedText.unable_to_fetch_the_record_Please_contac_the_admin.localized()
                payment.isShowAlert = true
            }
        }
        
    }
    
    private func restorePurchaseEndProcess(appStore isRestored: Bool, server isPurchased: Bool, restorePurchaseTransaction: SKPaymentTransaction) {
        if isRestored == true && isPurchased == true {
            print("restore purchase succesfully")
//            payment.alertMessage = "restore purchase succesfully"
            inAppPurchaseEndProccess(transaction: restorePurchaseTransaction)
        } else if isRestored == false && isPurchased == true {
            print("restore purchase: no data found in appstore")
//            payment.alertMessage = "restore purchase: no data found in appstore"
            inAppPurchaseEndProccess(transaction: restorePurchaseTransaction)
        } else if isRestored == true && isPurchased == false {
            print("restore purchase: no data found in server")
//            payment.alertMessage = "restore purchase: no data found in server"
            inAppPurchaseEndProccess(transaction: restorePurchaseTransaction)
        } else {
            print("restore purchase denied not any purchase found.")
//            payment.alertMessage = "restore purchase denied not any purchase found."
            payment.alertMessage = LocalizedText.unable_to_fetch_the_record_Please_contac_the_admin.localized()
            payment.isShowAlert = true
        }
    }
    
    private func actionRestorePurchases() async {
        do {
            try await AppStore.sync()
        } catch {
            print(error)
        }
    }
    
}
