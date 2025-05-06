//
//  ReceivedOrderDetailsView.swift
//  MEI
//
//  Created by Visions  IOS on 01/08/24.
//

import SwiftUI
import SwiftUITooltip

struct ReceivedOrderDetailsView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appRootManager: AppRootManager
    @StateObject private var viewModel = ReceivedOrderDetailsViewModel()
    @State private var additionalFee: String = ""
    @State private var discount: String = ""
    @State private var reason: String = ""
    @State private var isRequestOnlinePayment: Bool = false
    @State private var isActiveChatView: Bool = false
    @State private var isActiveRatingView: Bool = false
    @State private var showingAlertRequestOnlinePayment: Bool = false
    @State private var toolTipDeliveryInfo: Bool = false
    @State private var scrollViewProxy: ScrollViewProxy?
//    @State private var demoOrderStatus: Int = 0
//    @State private var demoOrderStatusString: String = ""
//    @State private var demoOrderStatusColor: Color = MeiColor.orange
    @State var infoSize: CGSize = CGSize.zero
    @State var deliveryInfoCenter: CGPoint = CGPoint()
    @State var deliveryInfoSize: CGSize = CGSizeZero
    @Binding var orderID: Int
    
    @FocusState var isAdditionalFee: Bool
    @FocusState var isDiscount: Bool
    
    @State private var isReviewPosted: Bool = false
    @State private var isActiveCustomerReviewView: Bool = false
    @State private var orderCustomerID: Int = -1
    
    @State var participant: ChatList?
    @State var comingFrom: ViewIdentifier?
    @EnvironmentObject var appData: AppData
    
    var body: some View {
        ZStack {
            VStack(spacing:0) {
                if #available(iOS 16.0, *) {
                    mainView
                        .navigationDestination(isPresented: $isActiveChatView) {
                            ChatView(participant: $participant)
                        }
                        .navigationDestination(isPresented: $isActiveRatingView) {
                            RatingView(isSupplier: true, orderID: $orderID, reviewAdded: $isReviewPosted)
                        }
                        .navigationDestination(isPresented: $isActiveCustomerReviewView) {
                            ReviewsView(isCustomerReviews: true, supplierID: $orderCustomerID)
                        }
                } else {
                    // user_id or participate_id use for place order detail open chat = supplier_user_id
                    NavigationLink(destination: ChatView(participant: $participant), isActive: $isActiveChatView) {
                        EmptyView()
                    }
                    NavigationLink(destination: RatingView(isSupplier: true, orderID: $orderID, reviewAdded: $isReviewPosted), isActive: $isActiveRatingView) {
                        EmptyView()
                    }
                    if orderCustomerID != -1 {
                        NavigationLink(destination: ReviewsView(isCustomerReviews: true, supplierID: $orderCustomerID), isActive: $isActiveCustomerReviewView){
                            EmptyView()
                        }
                    }
                    mainView
                }
                
//                // user_id or participate_id use for place order detail open chat = supplier_user_id
//                NavigationLink(destination: ChatView(participant: $participant), isActive: $isActiveChatView) {
//                    EmptyView()
//                }
//                NavigationLink(destination: RatingView(isSupplier: true, orderID: $orderID, reviewAdded: $isReviewPosted), isActive: $isActiveRatingView) {
//                    EmptyView()
//                }
//                if orderCustomerID != -1 {
//                    NavigationLink(destination: ReviewsView(isCustomerReviews: true, supplierID: $orderCustomerID), isActive: $isActiveCustomerReviewView){
//                        EmptyView()
//                    }
//                }
////                NavigationLink(destination: DemoReviewView(), isActive: $isActiveCustomerReviewView){
////                    EmptyView()
////                }
//                receivedOrderHeader
//                ScrollViewReader { proxy in
//                    ScrollView {
//                        @State var orderStatus = OrderStatus(rawValue: viewModel.orderDetails.status) ?? OrderStatus.pending
//                        VStack(spacing:20) {
//                            receivedOrderAmount
//                            receivedOrderPersonalDetails
//                            receivedOrderDetails
//                            receivedOrderSummary
////                            if  viewModel.orderDetails.payment_mode == PaymentMode.online.text {
//                            if orderStatus != .pending {
//                                receivedOrderPriceAdjustments
//                            }
//                            VStack(spacing:0.0) {
//                                receivedOrderDelivery
//                                receivedOrderPaymentMode
//                            }
//                            receivedOrderAdditionalInformation
//                            if  viewModel.orderDetails.payment_mode == PaymentMode.offline.text && orderStatus == .pending {
//                                receivedOrderTextFields
//                                receivedOrderRequestOnlinePayment
//                            }
////                            VStack(spacing:20) {
////                                if orderStatus == .pending || orderStatus == .paymentPending || orderStatus == .complete {
////                                    receivedOrderAcceptOrder
////                                    receivedOrderRejectOrder
////                                } else if orderStatus == .accpeted || orderStatus == .confirmed || orderStatus == .userCompleted {
////                                    receivedOrderCompleteThisOrder
////                                    receivedOrderCancelOrder
////                                } else if orderStatus == .cancelled || orderStatus == .supplierCompleted || orderStatus == .completeClosed || orderStatus == .uncompleteClosed || orderStatus == .rejected || orderStatus == .dispute || orderStatus == .uncomplete {
////                                    if viewModel.orderDetails.is_review_posted {
////                                        receivedOrderReviewPosted
////                                    } else {
////                                        receivedOrderAddReview
////                                    }
////                                }
////                            }.padding(.horizontal,20)
//                            Spacer()
//                            
//                            //                        VStack(spacing:20) {
//                            //                            if demoOrderStatus == 0 {
//                            //                                receivedOrderAcceptOrder
//                            //                                receivedOrderRejectOrder
//                            //                            } else if demoOrderStatus == 1 {
//                            //                                receivedOrderCompleteThisOrder
//                            //                                receivedOrderCancelOrder
//                            //                            } else if demoOrderStatus == 2 || demoOrderStatus == 4 {
//                            //                                receivedOrderAddReview
//                            //                            } else if demoOrderStatus == 5 {
//                            //                                receivedOrderReviewPosted
//                            //                            }
//                            //                        }.padding(.horizontal,20)
//                            
//                        }
//                        
//                        .overlay {
//                            Group {
//                                VStack(spacing:0) {
//                                    HStack {
//                                        Spacer()
//                                        VStack{
//                                            Text(LocalizedText.delivery_is_not_required_for_this_order.localized())
//                                                .font(MeiFontMontserrat.medium(size: 8))
//                                                .foregroundColor(MeiColor.gray)
//                                        }
//                                        .padding(.all,6)
//                                        .frame(width: 107)
//                                        .background(MeiColor.lightPink)
//                                        .cornerRadius(7)
//                                        .readSize(onChange: { size in
//                                            //                                        self.infoSize = size
//                                        })
//                                        
//                                    }
//                                    HStack {
//                                        Spacer()
//                                        Triangle()
//                                            .fill(MeiColor.lightPink)
//                                            .frame(width: 20, height: 15)
//                                            .rotationEffect(Angle(degrees: 180))
//                                    }
//                                    .padding(.horizontal, 20)
//                                }
//                            }
//                            .readSize(onChange: { size in
//                                deliveryInfoSize = size
//                            })
//                            .offset(y: -(deliveryInfoCenter.y - deliveryInfoSize.height))
//                            .padding(.horizontal, 20)
//                        }
//                    }
//                    .onAppear{
//                        self.scrollViewProxy = proxy
//                        //                    self.demoStatusUpdate()
//                    }
//                }
//                // Saves the positions of the boxes to the state, so we can draw the line
//                .onPreferenceChange(AbsolutePositionKey.self) { preferences in
//                    for pref in preferences {
//                        if (pref.id == "deliveryInfo") { deliveryInfoCenter = pref.absolutePosition }
//                    }
//                }
//                //            VStack(spacing:20) {
//                //                if demoOrderStatus == 0 {
//                //                    receivedOrderAcceptOrder
//                //                    receivedOrderRejectOrder
//                //                } else if demoOrderStatus == 1 {
//                //                    receivedOrderCompleteThisOrder
//                //                    receivedOrderCancelOrder
//                //                } else if demoOrderStatus == 2 || demoOrderStatus == 4 {
//                //                    receivedOrderAddReview
//                //                } else if demoOrderStatus == 5 {
//                //                    receivedOrderReviewPosted
//                //                }
//                //            }.padding(.all,20)
//                VStack(spacing:20) {
//                    @State var orderStatus = OrderStatus(rawValue: viewModel.orderDetails.status) ?? OrderStatus.pending
////                    if orderStatus == .pending || orderStatus == .paymentPending || orderStatus == .complete {
//                    if orderStatus == .pending {
//                        receivedOrderAcceptOrder
//                        receivedOrderRejectOrder
////                    } else if orderStatus == .accpeted || orderStatus == .confirmed || orderStatus == .userCompleted {
//                    } else if orderStatus == .accpeted {
//                        receivedOrderCompleteThisOrder
//                        receivedOrderCancelOrder
//                    } else if orderStatus == .rejected {
//                        
//                    } else if orderStatus == .confirmed {
//                        receivedOrderCompleteThisOrder
//                        receivedOrderCancelOrder
//                    } else if orderStatus == .dispute {
//                        
//                    } else if orderStatus == .completeClosed {
//                        if viewModel.orderDetails.is_review_posted {
//                            receivedOrderReviewPosted
//                        } else {
//                            receivedOrderAddReview
//                        }
////                    } else if orderStatus == .uncomplete && viewModel.orderDetails.payment_mode == PaymentMode.online.rawValue {
//                        
//                    } else if orderStatus == .uncomplete { //}&& viewModel.orderDetails.payment_mode == PaymentMode.offline.rawValue {
//                        if viewModel.orderDetails.is_customer_review_posted {
//                            if viewModel.orderDetails.is_review_posted {
//                                receivedOrderReviewPosted
//                            } else {
//                                receivedOrderAddReview
//                            }
//                        }
//                    } else if orderStatus == .supplierCompleted {
//                        
//                    } else if orderStatus == .userCompleted {
//                        completeOrderView
//                    } else if orderStatus == .paymentPending {
//                        receivedOrderCancelOrder
//                    } else if orderStatus == .supplierCompleted || orderStatus == .uncompleteClosed { // orderStatus == .cancelled 
//                        completeOrderView
//                    }
//                }.padding(.horizontal,20)
//                    .padding(.vertical,20.0)
            }
            .onAppear{
                appData.currentScreen = .ReceivedOrderDetailsView
            }
            .onDisappear{
                appData.currentScreen = .None
            }
            .onReceive(NotificationCenter.default.publisher(for: Notification.Name.refreshReceivedOrderDetails)) { notification in
                if let userInfo = notification.object as? [String: Any] {
                    print("received pushNotificationTapped")
                    
                    guard let orderID = userInfo["order_id"] as? Int else {
                        return
                    }
                    self.orderID = orderID
                    viewModel.fetchReceivedOrderDetail(orderID: orderID) { status in
                        print("order customer id before update: \(orderCustomerID)")
                        orderCustomerID = viewModel.orderDetails.user_id
                        print("order customer id after update: \(orderCustomerID)")
                    }
                }
            }
            .task {
                print("received orderID: \(orderID)")
                viewModel.fetchReceivedOrderDetail(orderID: orderID) { status in
                    print("order customer id before update: \(orderCustomerID)")
                    orderCustomerID = viewModel.orderDetails.user_id
                    print("order customer id after update: \(orderCustomerID)")
                }
            }
            .navigationBarHidden(true)
            .overlay {
                if showingAlertRequestOnlinePayment == true {
                    AdditionalDeliveryFeePopUpView(message:LocalizedAlertText.additional_fees_for_administrative_and_payment_gateway_services_will_be_applied_to_your_account.localized(), actionYes: {
                        self.isRequestOnlinePayment = true
                        self.showingAlertRequestOnlinePayment = false
                    }, actionNo: {
                        self.isRequestOnlinePayment = false
                        self.showingAlertRequestOnlinePayment = false
                    })
                }
            }
            .alert(isPresented: $viewModel.showAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
            }
            if viewModel.isLoading {
                SpinnerView()
            }
        }
        .onAppear {
            self.enableLightStatusBar(viewName: .PlacedOrderDetailsView)
        }
    }
    
    private var mainView: some View {
        VStack(spacing:0) {
            receivedOrderHeader
            ScrollViewReader { proxy in
                ScrollView {
                    @State var orderStatus = OrderStatus(rawValue: viewModel.orderDetails.status) ?? OrderStatus.pending
                    VStack(spacing:20) {
                        receivedOrderAmount
                        receivedOrderPersonalDetails
                        receivedOrderDetails
                        receivedOrderSummary
//                            if  viewModel.orderDetails.payment_mode == PaymentMode.online.text {
                        if orderStatus != .pending {
                            receivedOrderPriceAdjustments
                        }
                        VStack(spacing:0.0) {
                            receivedOrderDelivery
                            receivedOrderPaymentMode
                        }
                        receivedOrderAdditionalInformation
                        if  viewModel.orderDetails.payment_mode == PaymentMode.offline.text && orderStatus == .pending {
                            receivedOrderTextFields
                            receivedOrderRequestOnlinePayment
                        }
//                            VStack(spacing:20) {
//                                if orderStatus == .pending || orderStatus == .paymentPending || orderStatus == .complete {
//                                    receivedOrderAcceptOrder
//                                    receivedOrderRejectOrder
//                                } else if orderStatus == .accpeted || orderStatus == .confirmed || orderStatus == .userCompleted {
//                                    receivedOrderCompleteThisOrder
//                                    receivedOrderCancelOrder
//                                } else if orderStatus == .cancelled || orderStatus == .supplierCompleted || orderStatus == .completeClosed || orderStatus == .uncompleteClosed || orderStatus == .rejected || orderStatus == .dispute || orderStatus == .uncomplete {
//                                    if viewModel.orderDetails.is_review_posted {
//                                        receivedOrderReviewPosted
//                                    } else {
//                                        receivedOrderAddReview
//                                    }
//                                }
//                            }.padding(.horizontal,20)
                        Spacer()
                        
                        //                        VStack(spacing:20) {
                        //                            if demoOrderStatus == 0 {
                        //                                receivedOrderAcceptOrder
                        //                                receivedOrderRejectOrder
                        //                            } else if demoOrderStatus == 1 {
                        //                                receivedOrderCompleteThisOrder
                        //                                receivedOrderCancelOrder
                        //                            } else if demoOrderStatus == 2 || demoOrderStatus == 4 {
                        //                                receivedOrderAddReview
                        //                            } else if demoOrderStatus == 5 {
                        //                                receivedOrderReviewPosted
                        //                            }
                        //                        }.padding(.horizontal,20)
                        
                    }
                    
                    .overlay {
                        Group {
                            VStack(spacing:0) {
                                HStack {
                                    Spacer()
                                    VStack{
                                        Text(LocalizedText.delivery_is_not_required_for_this_order.localized())
                                            .font(MeiFontMontserrat.medium(size: 8))
                                            .foregroundColor(MeiColor.gray)
                                    }
                                    .padding(.all,6)
                                    .frame(width: 107)
                                    .background(MeiColor.lightPink)
                                    .cornerRadius(7)
                                    .readSize(onChange: { size in
                                        //                                        self.infoSize = size
                                    })
                                    
                                }
                                HStack {
                                    Spacer()
                                    Triangle()
                                        .fill(MeiColor.lightPink)
                                        .frame(width: 20, height: 15)
                                        .rotationEffect(Angle(degrees: 180))
                                }
                                .padding(.horizontal, 20)
                            }
                        }
                        .readSize(onChange: { size in
                            deliveryInfoSize = size
                        })
                        .offset(y: -(deliveryInfoCenter.y - deliveryInfoSize.height))
                        .padding(.horizontal, 20)
                    }
                }
                .onAppear{
                    self.scrollViewProxy = proxy
                    //                    self.demoStatusUpdate()
                }
            }
            // Saves the positions of the boxes to the state, so we can draw the line
            .onPreferenceChange(AbsolutePositionKey.self) { preferences in
                for pref in preferences {
                    if (pref.id == "deliveryInfo") { deliveryInfoCenter = pref.absolutePosition }
                }
            }
            //            VStack(spacing:20) {
            //                if demoOrderStatus == 0 {
            //                    receivedOrderAcceptOrder
            //                    receivedOrderRejectOrder
            //                } else if demoOrderStatus == 1 {
            //                    receivedOrderCompleteThisOrder
            //                    receivedOrderCancelOrder
            //                } else if demoOrderStatus == 2 || demoOrderStatus == 4 {
            //                    receivedOrderAddReview
            //                } else if demoOrderStatus == 5 {
            //                    receivedOrderReviewPosted
            //                }
            //            }.padding(.all,20)
            VStack(spacing:20) {
                @State var orderStatus = OrderStatus(rawValue: viewModel.orderDetails.status) ?? OrderStatus.pending
//                    if orderStatus == .pending || orderStatus == .paymentPending || orderStatus == .complete {
                if orderStatus == .pending {
                    receivedOrderAcceptOrder
                    receivedOrderRejectOrder
//                    } else if orderStatus == .accpeted || orderStatus == .confirmed || orderStatus == .userCompleted {
                } else if orderStatus == .accpeted {
                    receivedOrderCompleteThisOrder
                    receivedOrderCancelOrder
                } else if orderStatus == .rejected {
                    
                } else if orderStatus == .confirmed {
                    receivedOrderCompleteThisOrder
                    receivedOrderCancelOrder
                } else if orderStatus == .dispute {
                    
                } else if orderStatus == .completeClosed {
                    if viewModel.orderDetails.is_review_posted {
                        receivedOrderReviewPosted
                    } else {
                        receivedOrderAddReview
                    }
//                    } else if orderStatus == .uncomplete && viewModel.orderDetails.payment_mode == PaymentMode.online.rawValue {
                    
                } else if orderStatus == .uncomplete { //}&& viewModel.orderDetails.payment_mode == PaymentMode.offline.rawValue {
                    if viewModel.orderDetails.is_customer_review_posted {
                        if viewModel.orderDetails.is_review_posted {
                            receivedOrderReviewPosted
                        } else {
                            receivedOrderAddReview
                        }
                    }
                } else if orderStatus == .supplierCompleted {
                    
                } else if orderStatus == .userCompleted {
                    completeOrderView
                } else if orderStatus == .paymentPending {
                    receivedOrderCancelOrder
                } else if orderStatus == .supplierCompleted || orderStatus == .uncompleteClosed { // orderStatus == .cancelled
                    completeOrderView
                }
            }.padding(.horizontal,20)
                .padding(.vertical,20.0)
        }
    }
    
    var receivedOrderHeader: some View {
        VStack {
            HStack(spacing: 0) {
                Button {
                    actionBackButton()
                } label: {
                    Image(.iconBack)
                        .renderingMode(.template)
                        .tint(MeiColor.black)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 8, height: 13)
                }
                .frame(width: 20)
                Spacer()
                Text(LocalizedText.order_details.localized())
                    .font(MeiFontMontserrat.bold(size: 16))
                    .foregroundColor(MeiColor.black)
                Spacer()
                Button(action: {actionChatButton()}) {
                    Image(.iconChat)
                        .renderingMode(.template)
                        .foregroundColor(MeiColor.red)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 20, height: 20)
                }
            }
            .frame(height: 60)
            .padding(.horizontal,20)
        }
    }
    
    var receivedOrderAmount: some View {
        Text("+\(viewModel.orderDetails.currency_symbol)\(viewModel.orderDetails.total_price, specifier: "%.2f")")
            .font(MeiFontMontserrat.semiBold(size: 24))
            .foregroundColor(MeiColor.red)
            .padding(.horizontal, 20)
            .padding(.top,10)
    }
    
    var receivedOrderPersonalDetails: some View {
        VStack(alignment:.leading,spacing:0) {
            VStack(alignment:.leading,spacing:18) {
                HStack(alignment:.top,spacing:10){
                    Image(.iconUser)
                        .renderingMode(.template)
                        .foregroundColor(MeiColor.red)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 14, height: 14)
                    Text(LocalizedText.personal_details.localized().uppercased())
                        .font(MeiFontMontserrat.bold(size: 14))
                        .foregroundColor(MeiColor.black)
                    Spacer()
                    Button(action: {
                        isActiveCustomerReviewView.toggle()
                    }) {
                        HStack(spacing:4){
                            Image(.iconFilledStar)
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 11, height: 11)
                            Text("\(viewModel.orderDetails.rating)".underline(font: MeiFontMontserrat.medium(size: 13), underlineStyle: .single, color: MeiColor.gray))
                                .font(MeiFontMontserrat.medium(size: 13))
                                .foregroundColor(MeiColor.gray)
                        }
                    }
                }
                VStack(alignment:.leading,spacing:10){
                    Text(LocalizedText.customer_name_colon.localized())
                        .font(MeiFontMontserrat.bold(size: 13))
                        .foregroundColor(MeiColor.black)
//                    Spacer()
                    Text("\(viewModel.orderDetails.customer_name)")
                        .font(MeiFontMontserrat.medium(size: 13))
                        .foregroundColor(MeiColor.gray)
                }
                VStack(alignment:.leading,spacing:10){
                    Text(LocalizedText.email_address_colon.localized())
                        .font(MeiFontMontserrat.bold(size: 13))
                        .foregroundColor(MeiColor.black)
//                    Spacer()
                    Text("\(viewModel.orderDetails.customer_email)")
                        .font(MeiFontMontserrat.medium(size: 13))
                        .foregroundColor(MeiColor.gray)
                        .allowsHitTesting(false)
                }
                VStack(alignment: .leading,spacing:10) {
                    Text(LocalizedText.booking_address_colon.localized())
                        .font(MeiFontMontserrat.bold(size: 13))
                        .foregroundColor(MeiColor.black)
                    Text("\(viewModel.orderDetails.apartment_zone.isEmpty ? "" : viewModel.orderDetails.apartment_zone + ", ")\(viewModel.orderDetails.booking_address)")
                        .font(MeiFontMontserrat.medium(size: 13))
                        .foregroundColor(MeiColor.gray)
                }
                VStack(alignment: .leading,spacing:10) {
                    Text(LocalizedText.additional_directions_colon.localized())
                        .font(MeiFontMontserrat.bold(size: 13))
                        .foregroundColor(MeiColor.black)
                    Text("\(viewModel.orderDetails.booking_address_additional_direction)")
                        .font(MeiFontMontserrat.semiBold(size: 13))
                        .foregroundColor(MeiColor.gray)
                }
            }
            .padding(.all, 18)
            .background(MeiColor.lightPink)
            .cornerRadius(10.0)
        }
        .padding(.horizontal, 20)
    }
    
    private var receivedOrderDetails: some View {
        VStack(alignment:.leading,spacing:0) {
            VStack(alignment:.leading,spacing:18) {
                HStack(alignment:.top,spacing:10){
                    Image("icon_order")
                        .renderingMode(.template)
                        .foregroundColor(MeiColor.red)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 14, height: 14)
                    Text(LocalizedText.order_details.localized().uppercased())
                        .font(MeiFontMontserrat.bold(size: 14))
                        .foregroundColor(MeiColor.black)
                    Spacer()
                }
                VStack(alignment:.leading,spacing:10){
                    Text(LocalizedText.order_number_colon.localized())
                        .font(MeiFontMontserrat.bold(size: 13))
                        .foregroundColor(MeiColor.black)
//                    Spacer()
                    Text("\(viewModel.orderDetails.order_number)")
                        .font(MeiFontMontserrat.medium(size: 13))
                        .foregroundColor(MeiColor.gray)
                }
                VStack(alignment:.leading,spacing:10){
                    Text(LocalizedText.order_status_colon.localized())
                        .font(MeiFontMontserrat.bold(size: 13))
                        .foregroundColor(MeiColor.black)
//                    Spacer()
                    HStack(spacing:4) {
                        Rectangle()
                            .fill(OrderStatus(rawValue: viewModel.orderDetails.status)?.color ?? .clear)
                            .frame(width: 7, height: 7)
                        if viewModel.orderDetails.status == OrderStatus.confirmed.rawValue {
                            Text(LocalizedText.accepted.localized())
                                .font(MeiFontMontserrat.medium(size: 13))
                                .foregroundColor(MeiColor.gray)
                        } else {
                            Text(OrderStatus(rawValue: viewModel.orderDetails.status)?.text ?? "")
                                .font(MeiFontMontserrat.medium(size: 13))
                                .foregroundColor(MeiColor.gray)
                        }
                    }
                }
                VStack(alignment:.leading,spacing:10){
                    Text(LocalizedText.order_date_colon.localized())
                        .font(MeiFontMontserrat.bold(size: 13))
                        .foregroundColor(MeiColor.black)
//                    Spacer()
                    Text("\(viewModel.orderDetails.order_date_time.formattedOrderDate)")
                        .font(MeiFontMontserrat.medium(size: 13))
                        .foregroundColor(MeiColor.gray)
                }
                VStack(alignment:.leading,spacing:10){
                    Text(LocalizedText.booking_date_colon.localized())
                        .font(MeiFontMontserrat.bold(size: 13))
                        .foregroundColor(MeiColor.black)
//                    Spacer()
                    Text("\(viewModel.orderDetails.booking_date_time.formattedBookingDate)")
                        .font(MeiFontMontserrat.medium(size: 13))
                        .foregroundColor(MeiColor.gray)
                }
            }
            .padding(.all, 18)
            .background(MeiColor.lightPink)
            .cornerRadius(10.0)
        }
        .padding(.horizontal, 20)
    }
    
    var receivedOrderSummary: some View {
        VStack(alignment:.leading,spacing:10) {
            HStack(spacing:0.0){
                Text(LocalizedText.order_summary_.localized())
                    .font(MeiFontMontserrat.semiBold(size: 15))
                    .foregroundColor(MeiColor.black)
                Spacer()
            }
            VStack(spacing:1){
                ForEach(Array(viewModel.orderDetails.booking_items.enumerated()), id: \.offset) { index, order in
                    self.order(index, order)
                }
            }
            .background(MeiColor.lightGray)
            .cornerRadius(10)
        }
        .padding(.horizontal, 20)
    }
    
    private func order(_ index:Int,_ order: OrderItem) -> some View {
        HStack{
            AsyncImage(url: URL(string: ServerURL.imageUrl+order.item_image)) { phase in
                switch phase {
                case .failure:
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
            .frame(width: 29, height: 29)
            .clipShape(Circle())
            .overlay {
                Circle()
                    .stroke(MeiColor.red, lineWidth: 1)
                    .frame(width: 29, height: 29)
            }
            VStack(alignment:.leading, spacing: 10){
                Text("\(order.item_name)")
                    .font(MeiFontMontserrat.semiBold(size: 15))
                    .foregroundColor(MeiColor.black)
//                Text((order.item_unit == UnityMeasure.quantity.text) ? "\(LocalizedText.qty.localized()): \(order.quantity)" : "\(LocalizedText.service_time.localized()): \("\(order.hours):\(order.minutes)".formattedServiceTime) ") // in figma UI formate
                Text((order.item_unit == UnityMeasure.quantity.text) ? "\(LocalizedText.ordered_quantity_colon.localized()) \(order.quantity)" : "\(LocalizedText.service_time_colon.localized()) \(order.hours):\(order.minutes) \(LocalizedText.hourly.localized())") // anroid app formate
                    .font(MeiFontMontserrat.medium(size: 13))
                    .foregroundColor(MeiColor.gray)
            }
            Spacer()
            VStack{
                Text("\(order.currency_symbol)\(order.item_price, specifier: "%.2f")")
                    .font(MeiFontMontserrat.semiBold(size: 13))
                    .foregroundColor(MeiColor.red)
                Spacer()
            }
        }
        .padding(.all, 14)
        .background(MeiColor.lightPink)
    }
    
    var receivedOrderDelivery: some View {
        HStack(spacing:0){
            Text(LocalizedText.delivery_colon.localized())
                .font(MeiFontMontserrat.semiBold(size: 15))
                .foregroundColor(MeiColor.black)
            Spacer()
            Button(action: { 
                self.toolTipDeliveryInfo.toggle()
            }) {
                Image(.iconInfo2)
                    .resizable()
                    .renderingMode(.template)
                    .foregroundColor(MeiColor.black)
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 11, height: 11)
                    .overlay(AbsolutePositionReader("deliveryInfo"))
                    .offset(x:5)
            }
            .tooltip(self.toolTipDeliveryInfo, config: viewModel.tooltipConfig) {
//                            VStack{
                Text(viewModel.orderDetails.is_delivery ? LocalizedText.delivery_is_required_for_this_order.localized() : LocalizedText.delivery_is_not_required_for_this_order.localized())
                            .font(MeiFontMontserrat.medium(size: 8))
                            .foregroundColor(MeiColor.gray)
//                            }
//                            .padding(.all,6)
                    .frame(width: 80)
//                            .background(MeiColor.lightPink)
//                            .cornerRadius(7)
                
                }
            .offset(x:-5)
            Text(viewModel.orderDetails.is_delivery ? LocalizedText.yes.localized() : LocalizedText.no.localized())
                .font(MeiFontMontserrat.medium(size: 13))
                .foregroundColor(MeiColor.gray)
                .padding(.leading,4)
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 20)
        
    }
    
    var receivedOrderPaymentMode: some View {
        HStack(spacing:0){
            Text(LocalizedText.payment_mode_colon.localized())
                .font(MeiFontMontserrat.semiBold(size: 15))
                .foregroundColor(MeiColor.black)
            Spacer()
            Text(PaymentMode(rawValue: viewModel.orderDetails.payment_mode)?.textMessage ?? "")
                .font(MeiFontMontserrat.medium(size: 13))
                .foregroundColor(MeiColor.gray)
                .padding(.leading,4)
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 20)
    }
    
    var receivedOrderAdditionalInformation: some View {
        VStack(alignment: .leading,spacing:10) {
            Rectangle()
                .fill(MeiColor.lightGray)
                .frame(height: 1)
                .padding(.bottom, 10)
            Text(LocalizedText.add_information_colon.localized())
                .font(MeiFontMontserrat.bold(size: 15))
                .foregroundColor(MeiColor.black)
            Text(viewModel.orderDetails.booking_additional_information.isEmpty ? LocalizedText.n_a.localized() : viewModel.orderDetails.booking_additional_information)
                .font(MeiFontMontserrat.medium(size: 13))
                .foregroundColor(MeiColor.gray)
        }
        .padding(.horizontal, 20)
    }
    
    var receivedOrderTextFields: some View {
        VStack(spacing:20) {
            Rectangle()
                .fill(MeiColor.lightGray)
                .frame(height: 1)
            HStack(spacing:20) {
                textFieldAdditionalFee
                textFieldDiscount
            }
            textFieldReason
        }
        .padding(.horizontal, 20)
    }
    
    private var textFieldAdditionalFee: some View {
        VStack(spacing: 4) {
            HStack {
                HStack(spacing: 0) {
                    Image(.iconFee)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 4.51, height: 9.44)
                    Spacer()
                }
                .frame(width: 5, height: 10)
                Text(LocalizedText.additional_fee.localized().uppercased())
                    .font(MeiFontMontserrat.bold(size: 15.0))
                Spacer()
            }
            TextField(LocalizedText.enter_fee___.localized(), text: $additionalFee, onEditingChanged: { (editingChanged) in
                debugPrint("additionalFee text editingChanged")
            })
            .keyboardType(.decimalPad)
            .font(MeiFontMontserrat.medium(size: 13.0))
            .padding(.horizontal, 14.0)
            .frame(height: 48.0)
            .focused($isAdditionalFee)
            .toolbar {
                if isAdditionalFee == true {
                    ToolbarItemGroup(placement: .keyboard) {
//                                HStack{
                            Spacer()
                            Button("Done") {
                                print("Done")
                                isAdditionalFee = false
                            }
//                                }
//                                .padding()
                    }
                }
            }
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.gray, lineWidth: 1) // Border color and width
            )
            .onTapGesture {
                self.scrollViewProxy?.scrollTo(Field.additionalFeeField)
            }
        }
        .id(Field.additionalFeeField)
    }
    
    private var textFieldDiscount: some View {
        VStack(spacing: 4) {
            HStack {
                HStack(spacing: 0) {
                    Image("discount2")
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 16.31, height: 17)
                    Spacer()
                }
                .frame(width: 17, height: 18)
                Text(LocalizedText.discount.localized().uppercased())
                    .font(MeiFontMontserrat.bold(size: 15.0))
                Spacer()
            }
            TextField(LocalizedText.enter_discount___.localized(), text: $discount, onEditingChanged: { (editingChanged) in
                debugPrint("discount text editingChanged")
            })
            .keyboardType(.decimalPad)
            .font(MeiFontMontserrat.medium(size: 13.0))
            .padding(.horizontal, 14.0)
            .frame(height: 48.0)
            .focused($isDiscount)
            .toolbar {
                if isDiscount == true {
                    ToolbarItemGroup(placement: .keyboard) {
//                                HStack{
                            Spacer()
                            Button("Done") {
                                print("Done")
                                isDiscount = false
                            }
//                                }
//                                .padding()
                    }
                }
            }
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.gray, lineWidth: 1) // Border color and width
            )
            .onTapGesture {
                self.scrollViewProxy?.scrollTo(Field.discountField)
            }
        }
        .id(Field.discountField)
    }
    
    private var textFieldReason: some View {
        VStack(spacing: 4) {
            HStack {
                HStack(spacing: 0) {
                    Image(.iconReason)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 16, height: 16)
                    Spacer()
                }
                .frame(width: 16, height: 16)
                Text(LocalizedText.reason.localized().uppercased())
                    .font(MeiFontMontserrat.bold(size: 15.0))
                Spacer()
            }
            TextField(LocalizedText.enter_your_reason___.localized(), text: $reason, onEditingChanged: { (editingChanged) in
                debugPrint("reason text editingChanged")
            })
            .frame(height: 48.0)
            .font(MeiFontMontserrat.medium(size: 13.0))
            .padding(.horizontal, 14.0)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.gray, lineWidth: 1) // Border color and width
            )
            .onTapGesture {
                self.scrollViewProxy?.scrollTo(Field.reasonField)
            }
        }
        .id(Field.reasonField)
    }
    
    var receivedOrderRequestOnlinePayment: some View {
        VStack {
            VStack(alignment: .leading, spacing:10) {
                if viewModel.orderDetails.bank_details_verified == BankDetailsVerifiedStatus.verified.rawValue {
                    HStack(alignment:.top,spacing:10){
                        Text(LocalizedText.request_online_payment.localized())
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.black)

                        
                        Spacer()
                        Button(action: {
    //                        if isRequestOnlinePayment {
    //                            self.isRequestOnlinePayment = false
    //                            self.showingAlertRequestOnlinePayment = false
    //                        } else {
    //                            self.showingAlertRequestOnlinePayment.toggle()
    //                        }
                        }) {
                            Image(self.isRequestOnlinePayment ? .iconSelectedCheckbox : .iconUnselectedCheckbox)
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 15,height: 15)
                        }
                    }
//                        Text(BankDetailsVerifiedStatus.verified.textMessage)
//                            .font(MeiFontMontserrat.medium(size: 13))
//                            .foregroundColor(MeiColor.green)
                    Text(LocalizedText.online_payment_not_available_for_this_subscription_and_or_region.localized())
                        .font(MeiFontMontserrat.medium(size: 13))
                        .foregroundColor(MeiColor.red)

                } else {
//                    Text(BankDetailsVerifiedStatus.unverified.textMessage)
                    Text(LocalizedText.online_payment_not_available_for_this_subscription_and_or_region.localized())
                        .font(MeiFontMontserrat.medium(size: 13))
                        .foregroundColor(MeiColor.red)
                    Spacer()
                }
            }
            .padding(.all, 20)
            .background(MeiColor.lightPink)
            .cornerRadius(10)
        }
        .padding(.horizontal, 20)
    }
    
    var receivedOrderAcceptOrder: some View {
        Button(action: {actionAcceptOrderButton()}) {
            Text(LocalizedText.accept_order.localized().uppercased())
                .font(MeiFontMontserrat.extraBold(size: 16.0))
                .foregroundColor(MeiColor.white)
                .frame(maxWidth: .infinity)
                .contentShape(Rectangle())
        }
        .frame(maxWidth: .infinity)
        .frame(height: 50)
        .background(LinearGradient.buttonGradient)
        .clipShape(RoundedRectangle(cornerRadius: 7.0))
    }
    var receivedOrderCompleteThisOrder: some View {
        Button(action: {actionCompleteThisOrderButton()}) {
            Text(LocalizedText.complete_this_order.localized().uppercased())
                .font(MeiFontMontserrat.extraBold(size: 16.0))
                .foregroundColor(MeiColor.white)
                .frame(maxWidth: .infinity)
                .contentShape(Rectangle())
        }
        .frame(maxWidth: .infinity)
        .frame(height: 50)
        .background(LinearGradient.buttonGradient)
        .clipShape(RoundedRectangle(cornerRadius: 7.0))
    }
    var receivedOrderAddReview: some View {
        Button(action: {actionAddReviewButton()}) {
            Text(LocalizedText.add_review.localized().uppercased())
                .font(MeiFontMontserrat.extraBold(size: 16.0))
                .foregroundColor(MeiColor.white)
                .frame(maxWidth: .infinity)
                .contentShape(Rectangle())
        }
        .frame(maxWidth: .infinity)
        .frame(height: 50)
        .background(LinearGradient.buttonGradient)
        .clipShape(RoundedRectangle(cornerRadius: 7.0))
    }
    
    var completeOrderView: some View {
        VStack(spacing:0.0) {
            if viewModel.orderDetails.is_review_posted {
                receivedOrderReviewPosted
            } else {
                receivedOrderAddReview
            }
        }
    }
    
    var receivedOrderReviewPosted: some View {
        Button(action: {}) {
            Text(LocalizedText.review_posted.localized().uppercased())
                .font(MeiFontMontserrat.extraBold(size: 16.0))
                .foregroundColor(MeiColor.black)
                .frame(maxWidth: .infinity)
                .contentShape(Rectangle())
        }
        .frame(maxWidth: .infinity)
        .frame(height: 50)
        .overlay {
            RoundedRectangle(cornerRadius: 7.0)
                .stroke(MeiColor.black,lineWidth: 1)
        }
    }
    
    var receivedOrderRejectOrder: some View {
        Button(action: {actionRejectOrderButton()}) {
            Text(LocalizedText.reject_order.localized().uppercased())
                .font(MeiFontMontserrat.extraBold(size: 16.0))
                .foregroundColor(MeiColor.black)
                .frame(maxWidth: .infinity)
                .contentShape(Rectangle())
        }
        .frame(maxWidth: .infinity)
        .frame(height: 50)
        .overlay {
            RoundedRectangle(cornerRadius: 7.0)
                .stroke(MeiColor.black,lineWidth: 1)
        }
    }
    var receivedOrderCancelOrder: some View {
        Button(action: {actionCancelOrderButton()}) {
            Text(LocalizedText.cancel_order.localized().uppercased())
                .font(MeiFontMontserrat.extraBold(size: 16.0))
                .foregroundColor(MeiColor.black)
                .frame(maxWidth: .infinity)
                .contentShape(Rectangle())
        }
        .frame(maxWidth: .infinity)
        .frame(height: 50)
        .overlay {
            RoundedRectangle(cornerRadius: 7.0)
                .stroke(MeiColor.black,lineWidth: 1)
        }
    }
    
    var receivedOrderPriceAdjustments: some View {
        VStack(alignment:.leading,spacing:10) {
            Text(LocalizedText.price_adjustments_colon.localized())
                .font(MeiFontMontserrat.semiBold(size: 15))
                .foregroundColor(MeiColor.black)
                VStack(alignment:.leading,spacing:10) {
                    HStack(alignment:.top,spacing:4){
                        Text(LocalizedText.additional_fee.localized()+":")
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.gray)
                            .frame(width: (((UIScreen.main.bounds.size.width-40)*30)/100), alignment: .leading)
                            .lineLimit(1)
                        Spacer()
                        Text("+\(viewModel.orderDetails.currency_symbol)\(viewModel.orderDetails.additional_fee, specifier: "%.2f")")
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.gray)
                    }
                    HStack(alignment:.top,spacing:4){
                        Text(LocalizedText.discount.localized()+":")
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.gray)
                            .frame(width: (((UIScreen.main.bounds.size.width-40)*30)/100), alignment: .leading)
                            .lineLimit(1)
                        Spacer()
                        Text("-\(viewModel.orderDetails.currency_symbol)\(viewModel.orderDetails.discount, specifier: "%.2f")")
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.gray)
                    }
                    HStack(alignment:.top,spacing:4){
                        Text(LocalizedText.reason.localized()+":")
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.gray)
                            .frame(width: (((UIScreen.main.bounds.size.width-40)*30)/100), alignment: .leading)
                            .lineLimit(1)
                        Spacer()
                        Text("\(viewModel.orderDetails.additional_fee_reason.isEmpty ? LocalizedText.n_a.localized() : viewModel.orderDetails.additional_fee_reason)")
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.gray)
                            .multilineTextAlignment(.trailing)
                    }
                }
                .padding(.all, 18)
                .background(MeiColor.lightPink)
                .cornerRadius(10.0)
        }
        .padding(.horizontal, 20)
    }
    
    //MARK: Function
    
//    private func demoStatusUpdate() {
//        switch demoOrderStatus {
//        case 0:
//            self.demoOrderStatusString = LocalizedText.pending.localized()
//            self.demoOrderStatusColor = MeiColor.yellow
//        case 1:
//            if isRequestOnlinePayment {
//                self.demoOrderStatusString = LocalizedText.pending_payment.localized()
//            } else {
//                self.demoOrderStatusString = LocalizedText.confirmed.localized()
//            }
//            self.demoOrderStatusColor = MeiColor.yellow
//        case 2:
//            self.demoOrderStatusString = LocalizedText.completed.localized()
//            self.demoOrderStatusColor = MeiColor.green
//        case 3:
//            self.demoOrderStatusString = LocalizedText.rejected.localized()
//            self.demoOrderStatusColor = MeiColor.red
//        case 4:
//            self.demoOrderStatusString = LocalizedText.cancelled.localized()
//            self.demoOrderStatusColor = MeiColor.red
//        case 5:
//            print("check it")
//        default:
//            print("demoOrderStatus not matched.")
//        }
//    }
    
//    func roundTwoDecimal(value: Double) -> String {
//        var text = ""
//        text = ("\(value, specifier: "%.2f")")
//       return text
//    }
    
    //MARK: Action
    
    //this function called when back button on tapped
    func actionBackButton() {
        //back to previous view
        debugPrint("action back")
        if comingFrom == .WindowGroup {
//            if appData.notificationOrderID != nil {
//                appData.notificationOrderID = nil
//                appData.notificationType = ""
                appRootManager.currentRoot = .dashboard
//            }
        } else {
            self.dismiss()
        }
    }
    
    func actionChatButton() {
        participant = ChatList(conversation_id: -1, created_at: "", last_message: nil, profile_img: "", status: "", user_id: viewModel.orderDetails.user_id, user_name: "")
        self.isActiveChatView = true
    }
    
    func actionAcceptOrderButton() {
//        self.demoOrderStatus = 1
//        self.demoStatusUpdate()
        let discountedPrice: Double = Double(discount) ?? 0.0
        let additionalFee: Double = Double(additionalFee) ?? 0.0
        let totalPrice: Double = viewModel.orderDetails.total_price
        let paymentMode: String = isRequestOnlinePayment ? PaymentMode.online.rawValue : PaymentMode.offline.rawValue
        if (totalPrice > discountedPrice) {
            let request = CreateUpdateBookingAdditionalFeeRequest(additional_fee: additionalFee, discount: discountedPrice, additional_fee_reason: reason, payment_mode: paymentMode, status: OrderStatus.accpeted.rawValue)
            print("request param online payment: \(request)")
            viewModel.updateOrderDetail(orderID: orderID, status: .accpeted, request: request) { status in
                if status {
                    viewModel.fetchReceivedOrderDetail(orderID: orderID) { status in }
                }
            }
        } else {
            viewModel.errorMessage = LocalizedText.the_discount_price_must_be_less_than_the_total_order_price.localized()
            viewModel.showAlert = true
        }
    }
    func actionRejectOrderButton() {
//        self.demoOrderStatus = 3
//        self.demoStatusUpdate()
        viewModel.updateOrderDetail(orderID: orderID, status: .rejected) { status in
            if status {
                viewModel.fetchReceivedOrderDetail(orderID: orderID) { status in }
            }
        }
    }
    func actionCompleteThisOrderButton() {
//        self.demoOrderStatus = 2
//        self.demoStatusUpdate()
        viewModel.updateOrderDetail(orderID: orderID, status: .supplierCompleted) { status in
            if status {
                viewModel.fetchReceivedOrderDetail(orderID: orderID) { status in }
            }
        }
    }
    func actionCancelOrderButton() {
//        self.demoOrderStatus = 4
//        self.demoStatusUpdate()
        viewModel.updateOrderDetail(orderID: orderID, status: .cancelled) { status in
            if status {
                viewModel.fetchReceivedOrderDetail(orderID: orderID) { status in }
            }
        }
    }
    func actionAddReviewButton() {
        self.isActiveRatingView = true
    }
}

#Preview {
    ReceivedOrderDetailsView(orderID: .constant(-1))
}
