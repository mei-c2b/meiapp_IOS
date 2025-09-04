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
    @State var selectedProductIdentifier: String?
    @State var selectedProduct: SKProduct?
    @StateObject private var iapManager = IAPManager()
    @State var currencySymbol = LocalizedText.n_a.localized()
    @State private var isUpdateTransaction: Bool = false
    @State private var failedWithError: Bool = false
    @State private var isCheckActiveSubscription: Bool = false
    
    @State private var subscriptionIds: Set<String> = []
    
    var body: some View {
        ZStack {
            VStack {
                paymentHeaderView
                ScrollView() {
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
                    
                    
                    // THIS PRODUCT ID FROM PRIVAT GROUP
//                    subscriptionIds.insert("annually_10_percent_discount_p")
//                    subscriptionIds.insert("annually_5_percent_discount_p")
                    
                    // THIS PRODUCT ID FOR NEW CREATE
//                    subscriptionIds.insert("annually_10_percent_off")
//                    subscriptionIds.insert("annually_5_percent_off")
                    
                    
//                    ["annually_10_percent_discount", "annually_5_percent_discount"]
                    print("STATUS CHICK IN PAYMENT \(subscriptionIds)")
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
                Text(iapManager.getProductEnded ? LocalizedText.no_data_found.localized() : LocalizedText.loading_product.localized() )
                    .onAppear {
                        SKPaymentQueue.default().add(iapManager) // Add observer
                    }
            } else {
                VStack(spacing:20.0) {
                    ForEach(iapManager.products,  id: \.productIdentifier) { product in
                       
                        //com.meiapp.c2b.monthly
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
                                Text(product.productIdentifier == "com.meiapp.c2b.monthly" ? LocalizedText.monthly_subscription.localized() : LocalizedText.annual_subscription.localized())
                                    .font(MeiFontMontserrat.medium(size: 15))
                                    .foregroundColor(MeiColor.black)
                                Spacer()
//                                Text(LocalizedText.annual_subscription.localized())
//                                    .font(MeiFontMontserrat.medium(size: 15))
//                                    .foregroundColor(MeiColor.black)
//                                Spacer()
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
                    inAppPurchaseEndProccess(transaction: transaction)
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
        } else if isRestored == false && isPurchased == true {
            print("restore purchase: no data found in appstore")
            inRestorePurchaseEndProccess(transaction: restorePurchaseTransaction)
        } else if isRestored == true && isPurchased == false {
            print("restore purchase: no data found in server")
            inRestorePurchaseEndProccess(transaction: restorePurchaseTransaction)
        } else {
            print("restore purchase denied not any purchase found.")
            viewModel.alertMessage = LocalizedText.unable_to_fetch_the_record_Please_contac_the_admin.localized()
            viewModel.isShowAlert = true
        }
    }
    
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
            .padding(.horizontal, 20.0)
            .padding(.top, 20.0)
    }
    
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
        if isUpdateTransaction == false {
            print("start proceed action")
            isUpdateTransaction = true
            if let product = selectedProduct, let _ = selectedProductIdentifier {
                iapManager.purchaseProduct(product)
            } else {
                isUpdateTransaction = false
            }
        }
    }

}

#Preview {
    PaymentView()
}

//MARK: New method to handle receipt validation
extension PaymentView {
    
    private func inAppPurchaseStartProccess() {
        debugPrint("in app purchase start")
        isUpdateTransaction = true
        if let product = selectedProduct, selectedProductIdentifier?.isEmpty == false {
            iapManager.purchaseProduct(product)
        } else {
            debugPrint("in app purchase failed empty product id")
            isUpdateTransaction = false
            viewModel.alertMessage = LocalizedText.product_id_not_found.localized()//"Product ID not found!"
            viewModel.isShowAlert = true
        }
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
            viewModel.alertMessage = LocalizedText.unable_to_fetch_the_record_Please_contac_the_admin.localized()
            viewModel.isShowAlert = true
            return
        }
        viewModel.addSubscription(transaction, receiptDatabase64EncodedString: receiptData)
        
        guard let transactionIdentifier = transaction.original?.transactionIdentifier as? String else {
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
                        viewModel.alertMessage = LocalizedText.transaction_record_no_matched_with_current_user.localized()
                        viewModel.isShowAlert = true
                    }
                }
            } else {
                viewModel.alertMessage = LocalizedText.unable_to_fetch_the_record_Please_contac_the_admin.localized()
                viewModel.isShowAlert = true
            }
        }
        
    }
    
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
    
}
