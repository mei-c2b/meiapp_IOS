//
//  PaymentView.swift
//  MEI
//
//  Created by Visions  IOS on 23/07/24.
//

import SwiftUI
import StoreKit


struct PaymentView: View {
    @EnvironmentObject var appRootManager: AppRootManager
    @Environment(\.dismiss) var dismiss
    @StateObject var viewModel = PaymentViewModel()
//    @State var selectedSubscriptionIndex: Int?
    @State var selectedProductIdentifier: String?
    @State var selectedProduct: SKProduct?
//    @State var isActiveDashboardView: Bool = false
    @StateObject private var iapManager = IAPManager()
    @State var currencySymbol = LocalizedText.n_a.localized()
    @State private var isUpdateTransaction: Bool = false
    @State private var failedWithError: Bool = false
    @State private var isCheckActiveSubscription: Bool = false
    
    @State private var subscriptionIds: Set<String> = []
    
//    @State var subscriptions = [
//        MeiSubscription(id: "com.meiapp.c2b.monthly", price: 59.90, name: LocalizedText.monthly_subscription.localized(), currency_code: "BRL", currency_symbol: Constant.currencySymbol, creation_date: "23 july 2023", isActive: true),
//        MeiSubscription(id: "com.meiapp.c2b.annual", price: 499.90, name: LocalizedText.annual_subscription.localized(), currency_code: "BRL", currency_symbol: Constant.currencySymbol, creation_date: "23 july 2023", isActive: true)
//    ]
    
    var body: some View {
        ZStack {
            VStack {
                //            NavigationLink(destination: DashboardView(selectedTab: DashboardScreens.account.rawValue), isActive: $isActiveDashboardView) {
                //                EmptyView()
                //            }
                paymentHeaderView
                ScrollView() {
                    //                testvier
                    aboutPayment
                    subscriptionOption
                        .alert(isPresented: $failedWithError) {
                            Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(iapManager.failedWithError), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())) {
                                iapManager.failedWithError = ""
                            })
                        }
                }
                .onAppear {
                    UIScrollView.appearance().bounces = false
                }
                .onDisappear() {
                    UIScrollView.appearance().bounces = true
                }
                paymentProceedButton
                    .alert(isPresented: $viewModel.isShowAlert) {
                        Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.alertMessage), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())) {
                            if viewModel.isDismiss == true {
                                if appRootManager.currentRoot == .dashboard {
                                    appRootManager.currentRoot = .showDashboard
                                } else {
                                    appRootManager.currentRoot = .dashboard
                                }
                            }
                        })
                    }
                    .disabled(selectedProductIdentifier == nil)
                restoreSubscription
            }
            .task {
                checkActiveSubscription { status in
                    
                }
            }
            .navigationBarHidden(true)
            if viewModel.isLoading || iapManager.restorePurchaseInProgress {
                SpinnerView()
            }
            if isUpdateTransaction {
                VStack {
                    Spacer()
                }
                .frame(width: UIScreen.main.bounds.size.width)
                .background(Color.black.opacity(0.4))
            }
        }
        .onAppear() {
            viewModel.getSubscriptionOption { status in
                if status {
                    subscriptionIds.removeAll()
                    if (viewModel.subscriptionOption?.monthly ?? "").isEmpty == false {
                        subscriptionIds.insert(viewModel.subscriptionOption!.monthly)
                    }
                    if (viewModel.subscriptionOption?.annually ?? "").isEmpty == false {
                        subscriptionIds.insert(viewModel.subscriptionOption!.annually)
                    }
                    print("options are: \(subscriptionIds)")
                    iapManager.fetchProducts(subscriptionIds)
                }
            }
        }
    }
    
    var paymentHeaderView: some View {
        VStack {
            HStack(spacing: 0) {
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
                Text(LocalizedText.payment_type.localized())
                    .font(MeiFontMontserrat.bold(size: 16))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal, 20)
                    .lineLimit(1)
                    .multilineTextAlignment(.center)
                Spacer()
               Spacer()
                    .frame(width: 20)
                
            }
            .padding(20)
        }
    }
    
    var aboutPayment: some View {
        VStack {
            VStack(alignment: .leading, spacing: 30) {
                ForEach(viewModel.paymentInfo, id: \.self) { item in
                    HStack(alignment: .top, spacing: 8) {
                        Circle()
                            .fill(MeiColor.red)
                            .frame(width: 7, height: 7)
                            .padding(.top, 4)
                        Text(item)
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.gray)
                    }
                }
            }
            .padding(EdgeInsets(top: 30, leading: 15, bottom: 30, trailing: 15))
            .background(MeiColor.lightPink)
            .cornerRadius(20)
        }
        .padding(EdgeInsets(top: 10, leading: 20, bottom: 30, trailing: 20))
    }
    
    var subscriptionOption: some View {
        VStack(spacing: 20.0) {
            if iapManager.products.isEmpty {
                Text(iapManager.getProductEnded ? "No Data Found" : "Loading products..." )
                    .onAppear {
//                        iapManager.fetchProducts()
                        SKPaymentQueue.default().add(iapManager) // Add observer
                    }
            } else {
                VStack(spacing:20.0) {
                    ForEach(iapManager.products,  id: \.productIdentifier) { product in
                        HStack(spacing: 0) {
                            HStack(spacing: 0){
                                Spacer().frame(width: 10)
                                Button { } label: {
                                    Image(selectedProductIdentifier == product.productIdentifier ? .iconSelectedSubscription : .iconUnselectedSubscription)
                                        .frame(width: 20, height: 20)
                                }
                                .allowsHitTesting(false)
                                Spacer().frame(width: 5)
                                Text("\(product.priceLocale.currencySymbol ?? currencySymbol)")
                                    .font(MeiFontMontserrat.medium(size: 16))
                                    .foregroundColor(MeiColor.black)
                                Text("\(product.price)")
                                //                                Text("\(product.localizedPrice ?? LocalizedText.n_a.localized())")
                                    .font(MeiFontMontserrat.bold(size: 20))
                                    .foregroundColor(MeiColor.black)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .multilineTextAlignment(.leading)
                            }
                            .frame(width:((UIScreen.main.bounds.size.width-40)*46)/100)
                            HStack(spacing: 0) {
                                Spacer().frame(width: 2)
                                Divider().padding(.vertical, 16)
                                Spacer().frame(width: 4)
                                Text(product.localizedTitle)
                                    .font(MeiFontMontserrat.medium(size: 15))
                                    .foregroundColor(MeiColor.black)
                                Spacer()
                            }
                            .frame(width:((UIScreen.main.bounds.size.width-40)*54)/100)
                            
                        }
                        .frame(minHeight: 62)
                        .overlay {
                            RoundedRectangle(cornerRadius: 15.0)
                                .stroke(selectedProductIdentifier == product.productIdentifier ? MeiColor.red : MeiColor.gray, lineWidth: 1)
                            
                        }
                        .contentShape(Rectangle())
                        .onTapGesture {
                            debugPrint("selected subscription is: \(product.productIdentifier)")
                            self.selectedProductIdentifier = product.productIdentifier == selectedProductIdentifier ? nil : product.productIdentifier
                            self.selectedProduct =  selectedProduct == product ? nil : product
                        }
                        .disabled(iapManager.purchaseInProgress)
                    }
                }
                .onAppear {
                    
                    if let index = iapManager.products.firstIndex(where: { $0.productIdentifier.contains("monthly") }) {
                        self.selectedProductIdentifier = iapManager.products[index].productIdentifier == selectedProductIdentifier ? nil : iapManager.products[index].productIdentifier
                        self.selectedProduct =  selectedProduct == iapManager.products[index] ? nil : iapManager.products[index]
                    }
                    
                }
            }
        }
        .onChange(of: iapManager.failedWithError) { newValue in
            print("end proceed action with error \(!iapManager.failedWithError.isEmpty)")
            if iapManager.failedWithError != "Purchase canceled by the user." {
                failedWithError = !iapManager.failedWithError.isEmpty
            }
        }
        .onChange(of: iapManager.purchaseInProgress) {newValue in
            if iapManager.isTransactionSuccess == false && iapManager.purchaseInProgress == false {
                print("end proceed action 2")
                isUpdateTransaction = false
            }
        }
        .onChange(of: iapManager.transaction) { newValue in
            if let transaction = newValue {
                if iapManager.isTransactionSuccess && isUpdateTransaction && iapManager.purchaseInProgress == false {
                    print("end proceed action 1")
                    isUpdateTransaction = false
//                    if isCheckActiveSubscription {
//                        viewModel.alertMessage = "Device Apple ID already have an active subscription connected with other account. use other Apple ID"
//                        viewModel.isShowAlert = true
//                        print("Device Apple ID already have an active subscription connected with other account. use other Apple ID")
//                    } else {
                    
                    inAppPurchaseEndProccess(transaction: transaction) // dav use when purchase on procced button tapped
//                        if let receiptData = iapManager.getReceiptData() {
//                            print("Receipt Data: \(receiptData)")
                            
                            
                            
//                            viewModel.appleReciptVerify(receiptData: receiptData, compilation: { status, response in
//                                if status {
//                                    if let latestReceiptInfo = response?.latest_receipt_info.first {
////                                        viewModel.addSubscription(transaction,receiptDatabase64EncodedString: receiptData,latestReceipt: latestReceiptInfo)
//                                    } else {
//                                        print("appleReciptVerify failed to get latest receipt info")
//                                    }
//                                } else {
//                                    print("appleReciptVerify failed")
//                                }
//                            })
                            
                           
//                        } else {
//                            print("get receipt data failed")
////                            viewModel.addSubscription(transaction,receiptDatabase64EncodedString: "")
//                        }
//                    }
                } else {
                    print("end proceed action 3")
                    print("iapManager.isTransactionSuccess: \(iapManager.isTransactionSuccess), isUpdateTransaction: \(isUpdateTransaction), purchaseInProgress: \(iapManager.purchaseInProgress)")
                }
            }
        }
    }
    
    var restoreSubscription: some View {
        
        Button {
            print("restore in progress")
//            Task {
//                await actionRestorePurchases()
//            }
            iapManager.restorePurchaseInProgress = true
            iapManager.restorePurchases()
            
        } label: {
            Text(LocalizedText.restore.localized())
                .padding()
                .font(MeiFontMontserrat.bold(size: 14))
                .foregroundColor(MeiColor.red)
        }
        .onChange(of: iapManager.restorePurchaseInProgress) { newValue in
            if newValue == false {
                print("Restore Purchase process end.")
                
                let isPurchased: Bool = Prefs.shared.isSupplierAccount
                
                guard let restorePurchaseTransaction = iapManager.restorePurchaseTransaction else {
                    print("Restore Purchase transaction not found")
//                    viewModel.alertMessage = "Restore Purchase transaction not found"
                    viewModel.alertMessage = LocalizedText.unable_to_fetch_the_record_Please_contac_the_admin.localized()
                    viewModel.isShowAlert = true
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

    }
    
    private func restorePurchaseEndProcess(appStore isRestored: Bool, server isPurchased: Bool, restorePurchaseTransaction: SKPaymentTransaction) {
        if isRestored == true && isPurchased == true {
            print("restore purchase succesfully")
            inRestorePurchaseEndProccess(transaction: restorePurchaseTransaction)
//            viewModel.alertMessage = "restore purchase succesfully"
        } else if isRestored == false && isPurchased == true {
            print("restore purchase: no data found in appstore")
            inRestorePurchaseEndProccess(transaction: restorePurchaseTransaction)
//            viewModel.alertMessage = "restore purchase: no data found in appstore"
        } else if isRestored == true && isPurchased == false {
            print("restore purchase: no data found in server")
//            viewModel.alertMessage = "restore purchase: no data found in server"
            inRestorePurchaseEndProccess(transaction: restorePurchaseTransaction)
        } else {
            print("restore purchase denied not any purchase found.")
//            viewModel.alertMessage = "restore purchase denied not any purchase found."
            viewModel.alertMessage = LocalizedText.unable_to_fetch_the_record_Please_contac_the_admin.localized()
            viewModel.isShowAlert = true
        }
    }
    
    private func actionRestorePurchases() async {
        do {
            try await AppStore.sync()
        } catch {
            print(error)
        }
    }
    
    /* var subscriptionOption: some View { //before use
            VStack(spacing: 20){
                ForEach(Array(subscriptions.enumerated()), id:\.offset) { index, subscription in
                    HStack(spacing: 0) {
                        HStack(spacing: 0){
                                Spacer().frame(width: 10)
                                Button { } label: {
                                    Image(selectedSubscriptionIndex == index ? .iconSelectedSubscription : .iconUnselectedSubscription)
                                        .frame(width: 20, height: 20)
                                }
                                .allowsHitTesting(false)
                                Spacer().frame(width: 5)
                                Text(subscription.currency_symbol)
                                    .font(MeiFontMontserrat.medium(size: 16))
                                    .foregroundColor(MeiColor.black)
                                Text("\(subscription.price, specifier: "%.2f")")
                                    .font(MeiFontMontserrat.bold(size: 20))
                                    .foregroundColor(MeiColor.black)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .multilineTextAlignment(.leading)
                                    .lineLimit(1)
                            }
                        .frame(width:((UIScreen.main.bounds.size.width-40)*46)/100)
                            HStack(spacing: 0) {
                                Spacer().frame(width: 2)
                                Divider().padding(.vertical, 16)
                                Spacer().frame(width: 4)
                                Text(subscription.name)
                                    .font(MeiFontMontserrat.medium(size: 15))
                                    .foregroundColor(MeiColor.black)
                                    .padding(0)
                                    .lineLimit(1)
                                Spacer()
                            }
                            .frame(width:((UIScreen.main.bounds.size.width-40)*54)/100)
                            
                    }
                    .frame(minHeight: 62)
                    .overlay {
                        RoundedRectangle(cornerRadius: 15.0)
                            .stroke(selectedSubscriptionIndex == index ? MeiColor.red : MeiColor.gray, lineWidth: 1)
                            
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        self.selectedSubscriptionIndex = selectedSubscriptionIndex == index ? nil : index
                    }
                }
            }
            .padding(.all, 20)
    } */
    
    var paymentProceedButton: some View {
            Button {
                actionProceedButton()
            } label: {
                Text(LocalizedText.proceed.localized().uppercased())
                    .font(MeiFontMontserrat.extraBold(size: 16.0))
                    .foregroundColor(MeiColor.white)
                    .frame(maxWidth: .infinity)
                    .contentShape(Rectangle())
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(LinearGradient.buttonGradient)
            .clipShape(RoundedRectangle(cornerRadius: 7.0))
//            .padding(20.0)
            .padding(.horizontal, 20.0)
            .padding(.top, 20.0)
    }
    
    
//    var testvier: some View {
//        NavigationView {
//                   VStack {
//                       if iapManager.products.isEmpty {
//                           Text("Loading products...")
//                               .onAppear {
//                                   iapManager.fetchProducts()
//                                   SKPaymentQueue.default().add(iapManager) // Add observer
//                               }
//                       } else {
//                           List(iapManager.products, id: \.productIdentifier) { product in
//                               VStack(alignment: .leading) {
//                                   Text(product.localizedTitle)
//                                       .font(.headline)
//                                   Text(product.localizedDescription)
//                                       .font(.subheadline)
//                                   Button("Buy for \(product.priceLocale.currencySymbol ?? "$")\(product.price)") {
//                                       iapManager.purchaseProduct(product)
//                                   }
//                                   .padding()
//                                   .disabled(iapManager.purchaseInProgress)
//                               }
//                           }
//                       }
//
//                       Button("Restore Purchases") {
//                           iapManager.restorePurchases()
//                       }
//                       .padding()
//
//                       Button("fetch Products") {
//                           iapManager.fetchProducts()
//                       }
//                       .padding()
//                   }
//                   .onAppear {
//                       SKPaymentQueue.default().add(iapManager) // Add observer
//                   }
//                   .navigationTitle("In-App Purchases")
//               }
//
//    }
   
    
    func checkActiveSubscription( compilation: @escaping (_ status: Bool) -> Void) {
        // Read receiptData.
        if let receiptData = iapManager.getReceiptData() {
            viewModel.appleReciptVerify(receiptData: receiptData) { status in
                isCheckActiveSubscription = status
                compilation(status)
            }
        } else {
            isCheckActiveSubscription = false
            compilation(false)
        }
    }
        
//    func oldcheckActiveSubscription() -> Bool {
//        guard let receiptURL = Bundle.main.appStoreReceiptURL, let receiptData = try? Data(contentsOf: receiptURL) else { isCheckActiveSubscription = false; print("checkActiveSubscription end"); return false }
//        // Send `receiptData` to your server for validation or decode locally
//        isCheckActiveSubscription = true
//        print("checkActiveSubscription end")
//
//
//        // Get the receipt if it's available.
//        if let appStoreReceiptURL = Bundle.main.appStoreReceiptURL,
//            FileManager.default.fileExists(atPath: appStoreReceiptURL.path) {
//
//
//            do {
//                let receiptData = try Data(contentsOf: appStoreReceiptURL, options: .alwaysMapped)
//                print(receiptData)
//
//
//                let receiptString = receiptData.base64EncodedString(options: [])
//                viewModel.appleReciptVerify(receiptData: receiptString)
//
//            }
//            catch { print("Couldn't read receipt data with error: " + error.localizedDescription) }
//        }
//
//        return true
//        // Return true if subscription is active
//
//        // Inform the user that they already have an active subscription
////        viewModel.alertMessage = "Device Apple ID already have an active subscription connected with other account. use other Apple ID"
////        viewModel.isShowAlert = true
//    }
    
    //MARK: Action
    
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("action back button")
        self.dismiss()
    }
    //this function called when proceed button on tapped.
    func actionProceedButton() {
        // Trigger the purchase flow
        debugPrint("action proceed button")
//        checkActiveSubscription { status in
//            if status == false {
                if isUpdateTransaction == false {
                    print("start proceed action")
                    isUpdateTransaction = true
                    if let product = selectedProduct, let _ = selectedProductIdentifier {
                        //            self.isActiveDashboardView = true
                        //            appRootManager.currentRoot = .dashboard
                        iapManager.purchaseProduct(product)
                        //            iapManager.restorePurchases()
                    } else {
                        isUpdateTransaction = false
                    }
                }
//            } else {
//                viewModel.alertMessage = "Device Apple ID already have an active subscription connected with other account. use other Apple ID"
//                viewModel.isShowAlert = true
//            }
//        }
    }

}
    
//struct PaymentView: View {
//    
//    @EnvironmentObject var appRootManager: AppRootManager
//    @Environment(\.dismiss) var dismiss
//    
//    @StateObject var viewModel = PaymentViewModel()
//    @StateObject private var iapManager = IAPManager()
//    
//    @State var selectedProductIdentifier: String?
//    @State var selectedProduct: SKProduct?
//   
//
//    @State private var isUpdateTransaction: Bool = false
//    @State private var failedWithError: Bool = false
//
//    let currentDate = Date()
//
//    var body: some View {
//        ZStack {
//            VStack {
//                paymentHeaderView
//                ScrollView() {
//                    aboutPayment
//                    subscriptionOption
//                        .alert(isPresented: $failedWithError) {
//                            Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(iapManager.failedWithError), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())) {
//                                iapManager.failedWithError = ""
//                            })
//                        }
//                }
//                .onAppear {
//                    UIScrollView.appearance().bounces = false
//                }
//                .onDisappear() {
//                    UIScrollView.appearance().bounces = true
//                }
//                paymentProceedButton
//                    .alert(isPresented: $viewModel.isShowAlert) {
//                        Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.alertMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())) {
//                            if viewModel.isDismiss == true {
//                                if appRootManager.currentRoot == .dashboard {
//                                    appRootManager.currentRoot = .showDashboard
//                                } else {
//                                    appRootManager.currentRoot = .dashboard
//                                }
//                            }
//                        })
//                    }
//                    .disabled(selectedProductIdentifier == nil)
//            }
//            .navigationBarHidden(true)
//            if viewModel.isLoading {
//                SpinnerView()
//            }
//            if isUpdateTransaction {
//                VStack {
//                    Spacer()
//                }
//                .frame(width: UIScreen.main.bounds.size.width)
//                .background(Color.black.opacity(0.4))
//            } 
//        }
//    }
//    
//    var paymentHeaderView: some View {
//        VStack {
//            HStack(spacing: 20) {
//                Button {
//                    actionBackButton()
//                } label: {
//                    Image(.iconBack)
//                        .resizable()
//                        .aspectRatio(contentMode: .fit)
//                        .frame(width: 8, height: 13)
//                }
//                .frame(width: 20)
//                Spacer()
//                Text(LocalizedText.payment_type.localized())
//                    .font(MeiFontMontserrat.bold(size: 16))
//                    .foregroundColor(MeiColor.black)
//                    .padding(.horizontal, 20)
//                    .lineLimit(1)
//                Spacer()
//               Spacer()
//                    .frame(width: 20)
//                
//            }
//            .frame(height: 21)
//            .padding(20)
//        }
//    }
//    
//    var aboutPayment: some View {
//        VStack {
//            VStack(alignment: .leading, spacing: 30) {
//                ForEach(viewModel.paymentInfo, id: \.self) { item in
//                    HStack(alignment: .top, spacing: 8) {
//                        Circle()
//                            .fill(MeiColor.red)
//                            .frame(width: 7, height: 7)
//                            .padding(.top, 4)
//                        Text(item)
//                            .font(MeiFontMontserrat.medium(size: 13))
//                            .foregroundColor(MeiColor.gray)
//                    }
//                }
//            }
//            .padding(EdgeInsets(top: 30, leading: 15, bottom: 30, trailing: 15))
//            .background(MeiColor.lightPink)
//            .cornerRadius(20)
//        }
//        .padding(EdgeInsets(top: 10, leading: 20, bottom: 30, trailing: 20))
//    }
//    
//    var subscriptionOption: some View {
//        VStack(spacing: 20.0) {
//            if iapManager.products.isEmpty {
//                Text("Loading products...")
//                    .onAppear {
//                        iapManager.fetchProducts()
//                        SKPaymentQueue.default().add(iapManager) // Add observer
//                    }
//            } else {
//                VStack(spacing:20.0) {
//                    ForEach(iapManager.products,  id: \.productIdentifier) { product in
//                        HStack(spacing: 0) {
//                            HStack(spacing: 0){
//                                Spacer().frame(width: 10)
//                                Button { } label: {
//                                    Image(selectedProductIdentifier == product.productIdentifier ? .iconSelectedSubscription : .iconUnselectedSubscription)
//                                        .frame(width: 20, height: 20)
//                                }
//                                .allowsHitTesting(false)
//                                Spacer().frame(width: 5)
//                                Text("\(product.priceLocale.currencySymbol ?? "N/A")")
//                                    .font(MeiFontMontserrat.medium(size: 16))
//                                    .foregroundColor(MeiColor.black)
//                                Text("\(product.price)")
//                                //                                Text("\(product.localizedPrice ?? LocalizedText.n_a.localized())")
//                                    .font(MeiFontMontserrat.bold(size: 20))
//                                    .foregroundColor(MeiColor.black)
//                                    .frame(maxWidth: .infinity, alignment: .leading)
//                                    .multilineTextAlignment(.leading)
//                            }
//                            .frame(width:((UIScreen.main.bounds.size.width-40)*46)/100)
//                            HStack(spacing: 0) {
//                                Spacer().frame(width: 2)
//                                Divider().padding(.vertical, 16)
//                                Spacer().frame(width: 4)
//                                Text(product.localizedTitle)
//                                    .font(MeiFontMontserrat.medium(size: 15))
//                                    .foregroundColor(MeiColor.black)
//                                Spacer()
//                            }
//                            .frame(width:((UIScreen.main.bounds.size.width-40)*54)/100)
//                            
//                        }
//                        .frame(minHeight: 62)
//                        .overlay {
//                            RoundedRectangle(cornerRadius: 15.0)
//                                .stroke(selectedProductIdentifier == product.productIdentifier ? MeiColor.red : MeiColor.gray, lineWidth: 1)
//                            
//                        }
//                        .contentShape(Rectangle())
//                        .onTapGesture {
//                            debugPrint("selected subscription is: \(product.productIdentifier)")
//                            self.selectedProductIdentifier = product.productIdentifier == selectedProductIdentifier ? nil : product.productIdentifier
//                            self.selectedProduct =  selectedProduct == product ? nil : product
//                        }
//                        .disabled(iapManager.purchaseInProgress)
//                    }
//                }
//                .onAppear {
//                    
//                    if let index = iapManager.products.firstIndex(where: { $0.productIdentifier.contains("monthly") }) {
//                        self.selectedProductIdentifier = iapManager.products[index].productIdentifier == selectedProductIdentifier ? nil : iapManager.products[index].productIdentifier
//                        self.selectedProduct =  selectedProduct == iapManager.products[index] ? nil : iapManager.products[index]
//                    }
//                    
//                }
//            }
//        }
//        .onChange(of: iapManager.failedWithError) { newValue in
//            print("end proceed action with error \(!iapManager.failedWithError.isEmpty)")
//            failedWithError = !iapManager.failedWithError.isEmpty
//        }
//        .onChange(of: iapManager.purchaseInProgress) {newValue in
//            if iapManager.isTransactionSuccess == false && iapManager.purchaseInProgress == false {
//                print("end proceed action 2")
//                isUpdateTransaction = false
//            }
//        }
//        .onChange(of: iapManager.transaction) { newValue in
//            if let transaction = newValue {
//                if iapManager.isTransactionSuccess && isUpdateTransaction && iapManager.purchaseInProgress == false {
//                    print("end proceed action 1")
//                    inAppPurchaseEndProccess(transaction: transaction)
//                } else {
//                    isUpdateTransaction = false
//                    print("end proceed action 3")
//                    print("iapManager.isTransactionSuccess: \(iapManager.isTransactionSuccess), isUpdateTransaction: \(isUpdateTransaction), purchaseInProgress: \(iapManager.purchaseInProgress)")
//                }
//            }
//        }
//    }
//
//    
//    var paymentProceedButton: some View {
//            Button {
//                actionProceedButton()
//            } label: {
//                Text(LocalizedText.proceed.localized().uppercased())
//                    .font(MeiFontMontserrat.extraBold(size: 16.0))
//                    .foregroundColor(MeiColor.white)
//                    .frame(maxWidth: .infinity)
//                    .contentShape(Rectangle())
//            }
//            .frame(maxWidth: .infinity)
//            .frame(height: 50)
//            .background(LinearGradient.buttonGradient)
//            .clipShape(RoundedRectangle(cornerRadius: 7.0))
//            .padding(20.0)
//    }
//    
//    
//  
//    
//    //MARK: Action
//    
//    //this function called when back button on tapped
//    func actionBackButton() {
//        //navigate to previous open screen
//        debugPrint("action back button")
//        self.dismiss()
//    }
//    
//    //this function called when proceed button on tapped.
//    func actionProceedButton() {
//        debugPrint("action proceed button")
//        inAppPurchaseStartProccess()
//    }
//    
//}

#Preview {
    PaymentView()
}

//MARK: New method to handle receipt validation
extension PaymentView {
    
    private func inAppPurchaseStartProccess() {
        debugPrint("in app purchase start")
        isUpdateTransaction = true
        
//        //task 1
//        let receiptData = getReceiptData()
//        guard let receiptData = receiptData else {
        if let product = selectedProduct, selectedProductIdentifier?.isEmpty == false {
                iapManager.purchaseProduct(product)
            } else {
                debugPrint("in app purchase failed empty product id")
                isUpdateTransaction = false
                viewModel.alertMessage = LocalizedText.product_id_not_found.localized()//"Product ID not found!"
                viewModel.isShowAlert = true
            }
//            return
//        }
        
//        isActiveSubscription(receiptData: receiptData) { isActive in
//            if isActive {
//                if let product = selectedProduct, let productIdentifier = selectedProductIdentifier {
//                    iapManager.purchaseProduct(product)
//                } else {
//                    debugPrint("in app purchase failed empty product id")
//                    isUpdateTransaction = false
//                    viewModel.alertMessage = "Product ID not found!"
//                    viewModel.isShowAlert = true
//                }
//            } else {
//                isUpdateTransaction = false
//                viewModel.alertMessage = "Device Apple ID already have an active subscription connected with other account. use other Apple ID"
//                viewModel.isShowAlert = true
//            }
//        }
    }
    
    private func inAppPurchaseEndProccess(transaction: SKPaymentTransaction) {
        debugPrint("in app purchase end")
        isUpdateTransaction = false
        guard let receiptData = getReceiptData() else {
            viewModel.alertMessage = LocalizedText.failed_to_fetch_transaction_receipt.localized()//"failed to fetch transaction receipt"
            viewModel.isShowAlert = true
            return
        }
        viewModel.addSubscription(transaction, receiptDatabase64EncodedString: receiptData)
    }
    
    private func inRestorePurchaseEndProccess(transaction: SKPaymentTransaction) {
        debugPrint("in app purchase end")
        isUpdateTransaction = false
        guard let receiptData = getReceiptData() else {
//            viewModel.alertMessage = "failed to fetch transaction receipt"
            viewModel.alertMessage = LocalizedText.unable_to_fetch_the_record_Please_contac_the_admin.localized()
            viewModel.isShowAlert = true
            return
        }
        viewModel.addSubscription(transaction, receiptDatabase64EncodedString: receiptData)
        
        guard let transactionIdentifier = transaction.original?.transactionIdentifier as? String else {
//            viewModel.alertMessage = "failed to fetch transactionIdentifier"
            viewModel.alertMessage = LocalizedText.unable_to_fetch_the_record_Please_contac_the_admin.localized()
            viewModel.isShowAlert = true
            return
        }
        
        viewModel.appleReciptVerify(receiptData: receiptData) { status in
            print("")
            if status {
                viewModel.verifyTransactionID(transactionIdentifier: transactionIdentifier) { status in
                    print("transactionIdentifier matched with this user \(status)")
                    if status {
                        viewModel.addSubscription(transaction, receiptDatabase64EncodedString: receiptData)
                    } else {
        //                viewModel.alertMessage = "transactionIdentifier matched with other user: \(!status)"
                        viewModel.alertMessage = LocalizedText.transaction_record_no_matched_with_current_user.localized()
                        viewModel.isShowAlert = true
                    }
                }
            } else {
//                        viewModel.alertMessage = "transactionIdentifier purchase status: false"
                viewModel.alertMessage = LocalizedText.unable_to_fetch_the_record_Please_contac_the_admin.localized()
                viewModel.isShowAlert = true
            }
        }
        
        
        
    }
    
//    private func isActiveSubscription(receiptData: String, completion: @escaping (Bool) -> Void) {
//        //task 2
//        viewModel.appleReciptVerifyResponse(receiptData: receiptData) { status, response, responseData in
//            if response != nil && status == true {
//                //task 3
//                let isActiveSubscription = isActiveSubscription(receiptValidationResponse: response!)
//                completion(isActiveSubscription)
//            } else if responseData != nil && status == true {
//                //task 3
//                let isActiveSubscription = isActiveSubscription(receiptValidationData: responseData!)
//                completion(isActiveSubscription)
//            } else {
//                completion(false)
//            }
//        }
//    }
    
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
    
//    private func isActiveSubscription(receiptValidationResponse: ReceiptValidationResponse) -> Bool {
//        guard let expires_date_ms = Int(receiptValidationResponse.latest_receipt_info.first!.expires_date_ms) else {
//            return false
//        }
//        let current_date_ms = Int(currentDate.timeIntervalSince1970 * 1000)
//
//        if expires_date_ms > current_date_ms {
//            return true
//        } else {
//            return false
//        }
//    }
    
//    private func isActiveSubscription(receiptValidationData: Data) -> Bool {
//        do {
//            if let jsonValue = try JSONSerialization.jsonObject(with: receiptValidationData) as? [String: Any] {
//                let latestReceiptInfo = jsonValue["latest_receipt_info"] as? [NSDictionary]
//                if let receipt = latestReceiptInfo?.first {
//                    let expires_date_ms = Int(receipt["expires_date_ms"] as? String ?? "") ?? 0
//                    let current_date_ms = Int(currentDate.timeIntervalSince1970 * 1000)
//                    if expires_date_ms > current_date_ms {
//                        return true
//                    } else {
//                        return false
//                    }
//                } else {
//                    return false
//                }
//            } else {
//                return false
//            }
//        } catch {
//            return false
//        }
//    }
    
}

/*
 //MARK: Previous Used method
 extension PaymentView {
 //    @State private var isCheckActiveSubscription: Bool = false
 //    @State var selectedSubscriptionIndex: Int?
 //    @State var isActiveDashboardView: Bool = false
 //    @State var subscriptions = [
 //        MeiSubscription(id: "com.meiapp.c2b.monthly", price: 59.90, name: LocalizedText.monthly_subscription.localized(), currency_code: "BRL", currency_symbol: Constant.currencySymbol, creation_date: "23 july 2023", isActive: true),
 //        MeiSubscription(id: "com.meiapp.c2b.annual", price: 499.90, name: LocalizedText.annual_subscription.localized(), currency_code: "BRL", currency_symbol: Constant.currencySymbol, creation_date: "23 july 2023", isActive: true)
 //    ]
 
 /* var subscriptionOption: some View { //before use
  VStack(spacing: 20){
  ForEach(Array(subscriptions.enumerated()), id:\.offset) { index, subscription in
  HStack(spacing: 0) {
  HStack(spacing: 0){
  Spacer().frame(width: 10)
  Button { } label: {
  Image(selectedSubscriptionIndex == index ? .iconSelectedSubscription : .iconUnselectedSubscription)
  .frame(width: 20, height: 20)
  }
  .allowsHitTesting(false)
  Spacer().frame(width: 5)
  Text(subscription.currency_symbol)
  .font(MeiFontMontserrat.medium(size: 16))
  .foregroundColor(MeiColor.black)
  Text("\(subscription.price, specifier: "%.2f")")
  .font(MeiFontMontserrat.bold(size: 20))
  .foregroundColor(MeiColor.black)
  .frame(maxWidth: .infinity, alignment: .leading)
  .multilineTextAlignment(.leading)
  .lineLimit(1)
  }
  .frame(width:((UIScreen.main.bounds.size.width-40)*46)/100)
  HStack(spacing: 0) {
  Spacer().frame(width: 2)
  Divider().padding(.vertical, 16)
  Spacer().frame(width: 4)
  Text(subscription.name)
  .font(MeiFontMontserrat.medium(size: 15))
  .foregroundColor(MeiColor.black)
  .padding(0)
  .lineLimit(1)
  Spacer()
  }
  .frame(width:((UIScreen.main.bounds.size.width-40)*54)/100)
  
  }
  .frame(minHeight: 62)
  .overlay {
  RoundedRectangle(cornerRadius: 15.0)
  .stroke(selectedSubscriptionIndex == index ? MeiColor.red : MeiColor.gray, lineWidth: 1)
  
  }
  .contentShape(Rectangle())
  .onTapGesture {
  self.selectedSubscriptionIndex = selectedSubscriptionIndex == index ? nil : index
  }
  }
  }
  .padding(.all, 20)
  } */
 
 /*
  func actionProceedButton() {
  // Trigger the purchase flow
  debugPrint("action proceed button")
  checkActiveSubscription { status in
  //            if status == false {
  if isUpdateTransaction == false {
  print("start proceed action")
  isUpdateTransaction = true
  if let product = selectedProduct, let productIdentifier = selectedProductIdentifier {
  //            self.isActiveDashboardView = true
  //            appRootManager.currentRoot = .dashboard
  iapManager.purchaseProduct(product)
  //            iapManager.restorePurchases()
  } else {
  isUpdateTransaction = false
  }
  }
  //            } else {
  //                viewModel.alertMessage = "Device Apple ID already have an active subscription connected with other account. use other Apple ID"
  //                viewModel.isShowAlert = true
  //            }
  }
  }
  */
 
 //    func oldcheckActiveSubscription() -> Bool {
 //        guard let receiptURL = Bundle.main.appStoreReceiptURL, let receiptData = try? Data(contentsOf: receiptURL) else { isCheckActiveSubscription = false; print("checkActiveSubscription end"); return false }
 //        // Send `receiptData` to your server for validation or decode locally
 //        isCheckActiveSubscription = true
 //        print("checkActiveSubscription end")
 //
 //
 //        // Get the receipt if it's available.
 //        if let appStoreReceiptURL = Bundle.main.appStoreReceiptURL,
 //            FileManager.default.fileExists(atPath: appStoreReceiptURL.path) {
 //
 //
 //            do {
 //                let receiptData = try Data(contentsOf: appStoreReceiptURL, options: .alwaysMapped)
 //                print(receiptData)
 //
 //
 //                let receiptString = receiptData.base64EncodedString(options: [])
 //                viewModel.appleReciptVerify(receiptData: receiptString)
 //
 //            }
 //            catch { print("Couldn't read receipt data with error: " + error.localizedDescription) }
 //        }
 //
 //        return true
 //        // Return true if subscription is active
 //
 //        // Inform the user that they already have an active subscription
 ////        viewModel.alertMessage = "Device Apple ID already have an active subscription connected with other account. use other Apple ID"
 ////        viewModel.isShowAlert = true
 //    }
 
 //    var testvier: some View {
 //        NavigationView {
 //                   VStack {
 //                       if iapManager.products.isEmpty {
 //                           Text("Loading products...")
 //                               .onAppear {
 //                                   iapManager.fetchProducts()
 //                                   SKPaymentQueue.default().add(iapManager) // Add observer
 //                               }
 //                       } else {
 //                           List(iapManager.products, id: \.productIdentifier) { product in
 //                               VStack(alignment: .leading) {
 //                                   Text(product.localizedTitle)
 //                                       .font(.headline)
 //                                   Text(product.localizedDescription)
 //                                       .font(.subheadline)
 //                                   Button("Buy for \(product.priceLocale.currencySymbol ?? "$")\(product.price)") {
 //                                       iapManager.purchaseProduct(product)
 //                                   }
 //                                   .padding()
 //                                   .disabled(iapManager.purchaseInProgress)
 //                               }
 //                           }
 //                       }
 //
 //                       Button("Restore Purchases") {
 //                           iapManager.restorePurchases()
 //                       }
 //                       .padding()
 //
 //                       Button("fetch Products") {
 //                           iapManager.fetchProducts()
 //                       }
 //                       .padding()
 //                   }
 //                   .onAppear {
 //                       SKPaymentQueue.default().add(iapManager) // Add observer
 //                   }
 //                   .navigationTitle("In-App Purchases")
 //               }
 //
 //    }
 
 /*
  .onChange(of: iapManager.transaction) { newValue in
  if let transaction = newValue {
  if iapManager.isTransactionSuccess && isUpdateTransaction && iapManager.purchaseInProgress == false {
  print("end proceed action 1")
  isUpdateTransaction = false
  //                    if isCheckActiveSubscription {
  //                        viewModel.alertMessage = "Device Apple ID already have an active subscription connected with other account. use other Apple ID"
  //                        viewModel.isShowAlert = true
  //                        print("Device Apple ID already have an active subscription connected with other account. use other Apple ID")
  //                    } else {
  if let receiptData = iapManager.getReceiptData() {
  print("Receipt Data: \(receiptData)")
  
  viewModel.appleReciptVerify(receiptData: receiptData, compilation: { status, response in
  if status {
  if let latestReceiptInfo = response?.latest_receipt_info.first {
  viewModel.addSubscription(transaction,receiptDatabase64EncodedString: receiptData,latestReceipt: latestReceiptInfo)
  } else {
  print("appleReciptVerify failed to get latest receipt info")
  }
  } else {
  print("appleReciptVerify failed")
  }
  })
  
  
  } else {
  print("get receipt data failed")
  //                            viewModel.addSubscription(transaction,receiptDatabase64EncodedString: "")
  }
  //                    }
  } else {
  print("end proceed action 3")
  print("iapManager.isTransactionSuccess: \(iapManager.isTransactionSuccess), isUpdateTransaction: \(isUpdateTransaction), purchaseInProgress: \(iapManager.purchaseInProgress)")
  }
  }
  }
  */
 
 //            NavigationLink(destination: DashboardView(selectedTab: DashboardScreens.account.rawValue), isActive: $isActiveDashboardView) {
 //                EmptyView()
 //            }
 
 /*
  func checkActiveSubscription( compilation: @escaping (_ status: Bool) -> Void) {
  // Read receiptData.
  if let receiptData = iapManager.getReceiptData() {
  viewModel.appleReciptVerify(receiptData: receiptData) { status in
  isCheckActiveSubscription = status
  compilation(status)
  }
  } else {
  isCheckActiveSubscription = false
  compilation(false)
  }
  }
  */
 }
 */
