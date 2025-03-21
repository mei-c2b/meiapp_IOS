//
//  PlacedOrderDetailsView.swift
//  MEI
//
//  Created by Visions  IOS on 02/08/24.
//

import SwiftUI
import SwiftUITooltip
//import Stripe
import StripePaymentSheet


struct PlacedOrderDetailsView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appRootManager: AppRootManager
    @StateObject private var viewModel = PlacedOrderDetailsViewModel()
    @State private var isRequestOnlinePayment: Bool = false
//    @State private var ispayedOnlinePayment: Bool = false
    @State private var isActiveChatView: Bool = false
    @State private var isActiveRaiseDisputeView: Bool = false
    @State private var isActiveRatingView: Bool = false
    @State private var showingAlertRequestOnlinePayment: Bool = false
    @State private var toolTipDeliveryInfo: Bool = false
    @State private var scrollViewProxy: ScrollViewProxy?
    @State var infoSize: CGSize = CGSize.zero
    @State var isReviewPosted: Bool = false
    @State var showingAlertRaiseDisputePopUpView: Bool = false
//    @State var isShowDemo: Bool = true
    @Binding var orderID: Int
    
    //Stripe property
    @State private var paymentSheet: PaymentSheet? = nil
    @State private var isPaymentSheetPresented: Bool = false
    @State private var isPaymentComplete: Bool = false
    //- alert stripe
    @State private var alertOnlinePayment: Bool = false
    @State private var isActiveOnlinePaymentPopUpView: Bool = false
    @State private var alertCompleteOnlinePayment: Bool = false
    
    //reviews screen
    @State private var isActiveSupplierReviewView: Bool = false
    @State private var orderSupplierID: Int = -1
    @State private var orderBookingID: Int = -1
    @State private var orderBookingNo: String = ""
    
    @State var participant: ChatList?
    @State var comingFrom: ViewIdentifier?
    @EnvironmentObject var appData: AppData
    
    var body: some View {
        ZStack {
            if #available(iOS 16, *) {
                mainView
                    .navigationDestination(isPresented: $isActiveChatView) {
                        ChatView(participant: $participant)
                    }
                    .navigationDestination(isPresented: $isActiveRaiseDisputeView) {
                        RaiseDisputeView(bookingID: $orderBookingID, orderBookingNo: $orderBookingNo)
                    }
                    .navigationDestination(isPresented: $isActiveRatingView) {
                        RatingView(isSupplier: false, orderID: $orderID, reviewAdded: $isReviewPosted)
                    }
                    .navigationDestination(isPresented: $isActiveSupplierReviewView) {
                        ReviewsView(isCustomerReviews: false, supplierID: $orderSupplierID)
                    }
            } else {
                NavigationLink(destination: ChatView(participant: $participant), isActive: $isActiveChatView) {
                    EmptyView()
                }
                NavigationLink(destination: RaiseDisputeView(bookingID: $orderBookingID, orderBookingNo: $orderBookingNo)
                               , isActive: $isActiveRaiseDisputeView) {
                    EmptyView()
                }
                NavigationLink(destination: RatingView(isSupplier: false, orderID: $orderID, reviewAdded: $isReviewPosted), isActive: $isActiveRatingView) {
                    EmptyView()
                }
                NavigationLink(destination: ReviewsView(isCustomerReviews: false, supplierID: $orderSupplierID), isActive: $isActiveSupplierReviewView){
                    EmptyView()
                }
                mainView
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
//            // user_id or participate_id use for place order detail open chat = supplier_user_id
//            NavigationLink(destination: ChatView(participant: $participant), isActive: $isActiveChatView) {
//                EmptyView()
//            }
//            NavigationLink(destination: RaiseDisputeView(bookingID: $orderBookingID, orderBookingNo: $orderBookingNo)
////                               (onSubmit: {
////                    viewModel.fetchPlaceOrderDetail(orderID: orderID) { status in }
////                })
//                           , isActive: $isActiveRaiseDisputeView) {
//                EmptyView()
//            }
//            NavigationLink(destination: RatingView(isSupplier: false, orderID: $orderID, reviewAdded: $isReviewPosted), isActive: $isActiveRatingView) {
////                NavigationLink(destination: RatingView(isSupplier: false, orderID: $orderID, onAddReview: { isReview in
////                    if isReview == true {
////                        self.isReviewPosted = true
//////                        self.demoStatusUpdate()
////                    }
////                }), isActive: $isActiveRatingView) {
//                EmptyView()
//            }
//            if orderSupplierID != -1 {
//                NavigationLink(destination: ReviewsView(isCustomerReviews: false, supplierID: $orderSupplierID), isActive: $isActiveSupplierReviewView){
//                    EmptyView()
//                }
//            }
            
            placedOrderHeader
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(spacing:20) {
                        @State var orderStatus = OrderStatus(rawValue: viewModel.orderDetails.status) ?? OrderStatus.pending
                        placedOrderAmount
                        placedOrderPersonalDetails
                        placedOrderDetails
                        placedOrderSummary
                        if viewModel.orderDetails.payment_mode != PaymentMode.offline.text || orderStatus == .cancelled {
                            placedOrderPriceAdjustments
                        } else
                        if orderStatus != .pending {
                            placedOrderPriceAdjustments
                        }
                        VStack(spacing:0.0) {
                            placedOrderDelivery
                            placedOrderPaymentMode
                        }
                        placedOrderAdditionalInformation
                        if orderStatus == .confirmed || orderStatus == .supplierCompleted {
                            onlinePaymentStatusInfo
                        }
//                            VStack(spacing:20) {
//                                if orderStatus == .pending {
//                                    placedOrderCancelOrder
//                                } else if orderStatus == .cancelled {
//                                    if viewModel.orderDetails.is_customer_review_posted {
//                                        placedOrderReviewPosted
//                                    } else {
//                                        placedOrderAddReview
//                                    }
//                                } else if orderStatus == .accpeted && viewModel.orderDetails.is_cancel_active {
//                                    placedOrderCancelOrder
//                                } else if orderStatus == .supplierCompleted {
//                                    placedOrderCompleteThisOrder
//                                    placedOrderNotCompleted
//                                } else if orderStatus == .userCompleted {
//                                    if viewModel.orderDetails.is_customer_review_posted {
//                                        placedOrderReviewPosted
//                                    } else {
//                                        placedOrderAddReview
//                                    }
//                                } else if orderStatus == .rejected {
//
//                                } else if orderStatus == .paymentPending {
//                                    placedOrderPayOnlineOrder
//                                    placedOrderCancelOrder
//                                } else if orderStatus == .complete  {
//
//                                } else if orderStatus == .confirmed || orderStatus == .accpeted || orderStatus == .supplierCompleted {
//                                    placedOrderCompleteThisOrder
//                                    placedOrderNotCompleted
//                                } else if orderStatus == .uncomplete {
//                                    if viewModel.orderDetails.is_review_posted {
//                                        placedOrderReviewPosted
//                                    } else {
//                                        placedOrderAddReview
//                                    }
//                                    placedOrderRaiseDispute
//                                } else if orderStatus == .rejected || orderStatus == .cancelled || orderStatus == .completeClosed || orderStatus == .uncompleteClosed || orderStatus == .userCompleted || orderStatus == .dispute {
//                                    if viewModel.orderDetails.is_review_posted {
//                                        placedOrderReviewPosted
//                                    } else {
//                                        placedOrderAddReview
//                                    }
//                                }
//                            }.padding(.horizontal,20)
                        
                        Spacer()
                    }
                }
                .onAppear{
                    self.scrollViewProxy = proxy
                }
            }
            VStack(spacing:20) {
                @State var orderStatus = OrderStatus(rawValue: viewModel.orderDetails.status) ?? OrderStatus.pending
                if orderStatus == .pending && viewModel.orderDetails.is_cancel_active {
                    placedOrderCancelOrder
//                } else if orderStatus == .cancelled {
//                    if viewModel.orderDetails.is_customer_review_posted {
//                        placedOrderReviewPosted
//                    } else {
//                        placedOrderAddReview
//                    }
                } else if orderStatus == .accpeted && viewModel.orderDetails.is_cancel_active {
                    placedOrderCancelOrder
                } else if orderStatus == .supplierCompleted {
                    placedOrderCompleteThisOrder
                    placedOrderNotCompleted
                } else if orderStatus == .userCompleted {
                    if viewModel.orderDetails.is_customer_review_posted {
                        placedOrderReviewPosted
                    } else {
                        placedOrderAddReview
                    }
                } else if orderStatus == .rejected {
                    
                } else if orderStatus == .paymentPending {
                    placedOrderPayOnlineOrder
                    if viewModel.orderDetails.is_cancel_active {
                        placedOrderCancelOrder
                    }
                } else if orderStatus == .complete  {
                    
                } else if orderStatus == .confirmed {
                    placedOrderCancelOrder
                } else if orderStatus == .confirmed || orderStatus == .accpeted || orderStatus == .supplierCompleted {
                    placedOrderCompleteThisOrder
                    placedOrderNotCompleted
                } else if orderStatus == .dispute {
                    
                } else if orderStatus == .uncomplete {
                    if viewModel.orderDetails.is_review_posted {
                        placedOrderReviewPosted
                    } else {
                        placedOrderAddReview
                        if viewModel.orderDetails.payment_mode.lowercased() == PaymentMode.online.rawValue.lowercased() {
                            placedOrderRaiseDispute
                        }
                    }
//                        if viewModel.orderDetails.payment_mode.lowercased() == PaymentMode.online.rawValue.lowercased() {
//                            placedOrderRaiseDispute
//                        }
                } else if orderStatus == .rejected || orderStatus == .completeClosed || orderStatus == .uncompleteClosed || orderStatus == .userCompleted { //orderStatus == .cancelled ||
                    if viewModel.orderDetails.is_review_posted {
                        placedOrderReviewPosted
                    } else {
                        placedOrderAddReview
                    }
                }
            }.padding(.horizontal,20)
            .padding(.vertical,20)
        }
        .onAppear{
            appData.currentScreen = .PlacedOrderDetailsView
        }
        .onDisappear{
            appData.currentScreen = .None
        }
        .onReceive(NotificationCenter.default.publisher(for: Notification.Name.refreshPlacedOrderDetails)) { notification in
            if let userInfo = notification.object as? [String: Any] {
                print("placed pushNotificationTapped")
                
                guard let orderID = userInfo["order_id"] as? Int else {
                    return
                }
                self.orderID = orderID
                viewModel.fetchPlaceOrderDetail(orderID: orderID) { status in
                    print("order supplier id before update: \(orderSupplierID)")
                    orderSupplierID = viewModel.orderDetails.supplier_id
                    print("order supplier id after update: \(orderSupplierID)")
                    print("order booking id before update: \(orderBookingID)")
                    orderBookingID = viewModel.orderDetails.id
                    print("order booking id after update: \(orderBookingID)")
                    print("order booking no id before update: \(orderBookingNo)")
                    orderBookingNo = viewModel.orderDetails.order_number
                    print("order booking no id after update: \(orderBookingNo)")
                }
            }
        }
        .task {
            viewModel.fetchPlaceOrderDetail(orderID: orderID) { status in
                print("order supplier id before update: \(orderSupplierID)")
                orderSupplierID = viewModel.orderDetails.supplier_id
                print("order supplier id after update: \(orderSupplierID)")
                print("order booking id before update: \(orderBookingID)")
                orderBookingID = viewModel.orderDetails.id
                print("order booking id after update: \(orderBookingID)")
                print("order booking no id before update: \(orderBookingNo)")
                orderBookingNo = viewModel.orderDetails.order_number
                print("order booking no id after update: \(orderBookingNo)")
            }
        }
        .navigationBarHidden(true)
        .overlay {
            if isActiveOnlinePaymentPopUpView == true {
                OnlinePaymentPopUpView {
                    isActiveOnlinePaymentPopUpView = false
                    fetchClientSecret()
                } actionNo: {
                    isActiveOnlinePaymentPopUpView = false
                }
            }
            if showingAlertRequestOnlinePayment == true {
                additionalDeliveryFeeAlert
            }
            
            if showingAlertRaiseDisputePopUpView {
                RaiseDisputePopUpView(actionYes: {
                    self.showingAlertRaiseDisputePopUpView = false
                    self.isActiveRaiseDisputeView = true
                }, actionNo: {
                    self.showingAlertRaiseDisputePopUpView = false
                })
            }
        }
    }
    
    var placedOrderHeader: some View {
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
    
    var placedOrderAmount: some View {
        Text("-\(viewModel.orderDetails.currency_symbol)\(viewModel.orderDetails.total_price, specifier: "%.2f")")
            .font(MeiFontMontserrat.semiBold(size: 24))
            .foregroundColor(MeiColor.red)
            .padding(.horizontal, 20)
            .padding(.top,10)
    }
    
    var placedOrderPersonalDetails: some View {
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
                        isActiveSupplierReviewView.toggle()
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
                    Text(LocalizedText.supplier_name_colon.localized())
                        .font(MeiFontMontserrat.bold(size: 13))
                        .foregroundColor(MeiColor.black)
//                    Spacer()
                    Text("\(viewModel.orderDetails.supplier_name)")
                        .font(MeiFontMontserrat.medium(size: 13))
                        .foregroundColor(MeiColor.gray)
                }
                VStack(alignment:.leading,spacing:10){
                    Text(LocalizedText.email_address_colon.localized())
                        .font(MeiFontMontserrat.bold(size: 13))
                        .foregroundColor(MeiColor.black)
//                    Spacer()
                    Text("\(viewModel.orderDetails.supplier_email)")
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
    
   private var placedOrderDetails: some View {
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
                        Text(OrderStatus(rawValue: viewModel.orderDetails.status)?.text ?? "")
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.gray)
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
    
    var placedOrderSummary: some View {
        VStack(alignment:.leading,spacing:10) {
            Text(LocalizedText.order_summary_.localized())
                .font(MeiFontMontserrat.semiBold(size: 15))
                .foregroundColor(MeiColor.black)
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
//                Text((order.item_unit == UnityMeasure.quantity.text) ? "\(LocalizedText.qty.localized()): \(order.quantity)" : "\(LocalizedText.service_time.localized()): \("\(order.hours):\(order.minutes)".formattedServiceTime) ") //in figma UI formate
                Text((order.item_unit == UnityMeasure.quantity.text) ? "\(LocalizedText.ordered_quantity_colon.localized()) \(order.quantity)" : "\(LocalizedText.service_time_colon.localized()) \(order.hours):\(order.minutes) \(LocalizedText.hourly.localized())") // android app formate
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
    
    var placedOrderDelivery: some View {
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
                    .offset(x:-5)
                    
            }
            .tooltip(self.toolTipDeliveryInfo, config: viewModel.tooltipConfig) {
                Text(viewModel.orderDetails.is_delivery ? LocalizedText.delivery_is_required_for_this_order.localized() : LocalizedText.delivery_is_not_required_for_this_order.localized())
                    .font(MeiFontMontserrat.medium(size: 8))
                    .foregroundColor(MeiColor.gray)
                    .frame(width: 80)
            }
            .offset(x:5)
            Text(viewModel.orderDetails.is_delivery ? LocalizedText.yes.localized() : LocalizedText.no.localized())
                .font(MeiFontMontserrat.medium(size: 13))
                .foregroundColor(MeiColor.gray)
                .padding(.leading,4)
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 20)
    }
    
    var placedOrderPaymentMode: some View {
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
        .alert(isPresented: $alertCompleteOnlinePayment) {
            Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(LocalizedText.a_temporary_hold_has_been_placed_on_your_funds_you_have_4_days_to_contest_or_request_your_money_back.localized()), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())) {
                viewModel.fetchPlaceOrderDetail(orderID: orderID) { status in }
            })
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 20)
    }
    
    var placedOrderAdditionalInformation: some View {
        VStack(alignment: .leading,spacing:10) {
            Rectangle()
                .fill(MeiColor.lightGray)
                .frame(height: 1)
                .padding(.bottom, 10)
            Text(LocalizedText.additional_information_.localized())
                .font(MeiFontMontserrat.bold(size: 15))
                .foregroundColor(MeiColor.black)
            Text(viewModel.orderDetails.booking_additional_information.isEmpty ? LocalizedText.n_a.localized() : viewModel.orderDetails.booking_additional_information)
                .font(MeiFontMontserrat.medium(size: 13))
                .foregroundColor(MeiColor.gray)
        }
        .padding(.horizontal, 20)
    }
    
    var onlinePaymentStatusInfo: some View {
        HStack(alignment: .top, spacing: 5.0) {
            Image(.iconInfo2)
                .resizable()
                .renderingMode(.template)
                .foregroundColor(MeiColor.red)
                .aspectRatio(contentMode: .fit)
                .frame(width: 14, height: 14)
                .padding(.top,5.0)
            Text(LocalizedText.a_temporary_hold_has_been_placed_on_your_funds_on.localized() + "\(viewModel.orderDetails.order_date_time.formattedHoldDate) " + LocalizedText.you_have_four_days_from_this_date_to_contest_or_request_your_money_back.localized())
                .font(MeiFontMontserrat.semiBold(size: 12))
                .foregroundColor(MeiColor.red)
            Spacer()
        }
        .padding(.horizontal,20.0)
    }
    
    var placedOrderReason: some View {
        VStack(alignment: .leading,spacing:10) {
            Rectangle()
                .fill(MeiColor.lightGray)
                .frame(height: 1)
                .padding(.bottom, 10)
            Text(LocalizedText.reason.localized())
                .font(MeiFontMontserrat.extraBold(size: 15))
                .foregroundColor(MeiColor.black)
            Text(viewModel.orderDetails.cancelled_reason ?? "")
                .font(MeiFontMontserrat.medium(size: 13))
                .foregroundColor(MeiColor.gray)
        }
        .padding(.horizontal, 20)
    }

    var placedOrderCompleteThisOrder: some View {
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
    var placedOrderAddReview: some View {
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
    var placedOrderReviewPosted: some View {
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
    
    var placedOrderPayOnlineOrder: some View {
        Button(action: {actionPayOnlineButton()}) {
            Text(LocalizedText.pay_online.localized().uppercased())
                .font(MeiFontMontserrat.extraBold(size: 16.0))
                .foregroundColor(MeiColor.white)
                .frame(maxWidth: .infinity)
                .contentShape(Rectangle())
        }
        .alert(isPresented: $alertOnlinePayment) {
            Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(LocalizedText.you_are_up_to_make_an_online_payment.localized()), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())) {
                isActiveOnlinePaymentPopUpView = true
            })
        }
        .frame(maxWidth: .infinity)
        .frame(height: 50)
        .background(LinearGradient.buttonGradient)
        .clipShape(RoundedRectangle(cornerRadius: 7.0))
    }
    var placedOrderCancelOrder: some View {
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
    var placedOrderNotCompleted: some View {
        Button(action: {actionOrderNotCompletedButton()}) {
            Text(LocalizedText.order_not_completed.localized().uppercased())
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
    var placedOrderRaiseDispute: some View {
        Button(action: {actionOrderRaiseDisputeButton()}) {
            Text(LocalizedText.raise_dispute.localized().uppercased())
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
    
    var placedOrderPriceAdjustments: some View {
        VStack(alignment:.leading,spacing:10) {
            Text(LocalizedText.price_adjustments_colon.localized())
                .font(MeiFontMontserrat.semiBold(size: 15))
                .foregroundColor(MeiColor.black)
                VStack(alignment:.leading,spacing:10) {
                    HStack(alignment:.top,spacing:10){
                        Text(LocalizedText.additional_fee_colon.localized())
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.gray)
                            .frame(width: (((UIScreen.main.bounds.size.width-40)*30)/100), alignment: .leading)
                            .lineLimit(1)
                        Spacer()
                        Text("+\(viewModel.orderDetails.currency_symbol)\(viewModel.orderDetails.additional_fee, specifier: "%.2f")")
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.gray)
                    }
                    HStack(alignment:.top,spacing:10){
                        Text(LocalizedText.discount_colon.localized())
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.gray)
                            .frame(width: (((UIScreen.main.bounds.size.width-40)*30)/100), alignment: .leading)
                            .lineLimit(1)
                        Spacer()
                        Text("-\(viewModel.orderDetails.currency_symbol)\(viewModel.orderDetails.discount, specifier: "%.2f")")
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.gray)
                    }
                    HStack(alignment:.top,spacing:10){
                        Text(LocalizedText.reason_colon.localized())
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
    
    var additionalDeliveryFeeAlert: some View {
        AdditionalDeliveryFeePopUpView(message:LocalizedAlertText.additional_fees_for_administrative_and_payment_gateway_services_will_be_applied_to_your_account, actionYes: {
            self.isRequestOnlinePayment = true
            self.showingAlertRequestOnlinePayment = false
        }, actionNo: {
            self.isRequestOnlinePayment = false
            self.showingAlertRequestOnlinePayment = false
        })
    }
    
    func fetchClientSecret() {
            var configuration = PaymentSheet.Configuration()
            let billingAddress = PaymentSheet.Address(
                city: "",
                country: "",
                line1: "",
                postalCode: "",
                state: ""
            )
            let defaultBillingDetails = PaymentSheet.BillingDetails(
                address: billingAddress,
                email: "", name: "",
                phone: ""
            )
            configuration.defaultBillingDetails = defaultBillingDetails
            configuration.allowsDelayedPaymentMethods = true
            configuration.allowsPaymentMethodsRequiringShippingAddress = true
            configuration.billingDetailsCollectionConfiguration.attachDefaultsToPaymentMethod = true
            configuration.billingDetailsCollectionConfiguration.name = .always
            configuration.billingDetailsCollectionConfiguration.address = .full
            configuration.billingDetailsCollectionConfiguration.email = .never
            
            self.paymentSheet = PaymentSheet(
                paymentIntentClientSecret: viewModel.orderDetails.payment_intent,
                configuration: configuration
            )
            self.presentPaymentSheet()
    }

      func presentPaymentSheetold() {
          // Step 3: Present PaymentSheet
          if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
             let rootViewController = windowScene.windows.first(where: { $0.isKeyWindow })?.rootViewController {
//              paymentSheet?.present(from: UIApplication.shared.windows.first!.rootViewController!) { paymentResult in
//              paymentSheet?.present(from: UIApplication.shared.rootViewController!) { paymentResult in
              paymentSheet?.present(from: rootViewController) { paymentResult in
                  DispatchQueue.main.async {
                      switch paymentResult {
                      case .completed:
                          // Payment succeeded
                          self.isPaymentComplete = true
                          print("Payment complete")
                          viewModel.updateOrderDetail(orderID: orderID, status: .confirmed) { status in
                              if status {
                                  alertCompleteOnlinePayment = true
                                  //                          viewModel.fetchPlaceOrderDetail(orderID: orderID) { status in }
                              }
                          }
                      case .failed(let error):
                          // Payment failed
                          print("Payment failed: \(error.localizedDescription)")
                      case .canceled:
                          // Payment canceled
                          print("Payment canceled")
                      }
                      UIApplication.shared.windows.first?.isUserInteractionEnabled = true
                  }
              }
          }
      }
    
    func presentPaymentSheet() {
        guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let window = scene.windows.first else { return }
        // Get the top-most presented ViewController
        var topController = window.rootViewController
        while let presentedViewController = topController?.presentedViewController {
            topController = presentedViewController
        }
        // Create a hosting controller
        let hostingController = UIHostingController(rootView: EmptyView())
        hostingController.view.backgroundColor = .clear
        // Present PaymentSheet from Hosting Controller
        hostingController.modalPresentationStyle = .overCurrentContext
        topController?.present(hostingController, animated: false) {
            self.paymentSheet?.present(from: hostingController) { paymentResult in
                DispatchQueue.main.async {
                    switch paymentResult {
                    case .completed:
                        self.isPaymentComplete = true
                        print("Payment complete")
                        viewModel.updateOrderDetail(orderID: orderID, status: .confirmed) { status in
                            if status {
                                alertCompleteOnlinePayment = true
                            }
                        }
                    case .failed(let error):
                        print("Payment failed: \(error.localizedDescription)")
                    case .canceled:
                        print("Payment canceled")
                    }
                    // :white_tick: Properly dismiss and restore Safe Area
                    hostingController.dismiss(animated: false) {
//                        self.restoreSafeArea()
                    }
                }
            }
        }
    }
 
    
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
        participant = ChatList(conversation_id: -1, created_at: "", last_message: nil, profile_img: "", status: "", user_id: viewModel.orderDetails.supplier_user_id, user_name: "")
        self.isActiveChatView = true
    }
    
    func actionPayOnlineButton() {
        alertOnlinePayment = true
    }
    
    func actionCompleteThisOrderButton() {
        viewModel.updateOrderDetail(orderID: orderID, status: .userCompleted) { status in
            if status {
                viewModel.fetchPlaceOrderDetail(orderID: orderID) { status in }
            }
        }
    }
    
    func actionCancelOrderButton() {
        viewModel.updateOrderDetail(orderID: orderID, status: .cancelled) { status in
            if status {
                viewModel.fetchPlaceOrderDetail(orderID: orderID) { status in }
            }
        }
    }
    
    func actionOrderRaiseDisputeButton() {
        self.showingAlertRaiseDisputePopUpView = true
//        viewModel.updateOrderDetail(orderID: orderID, status: .dispute) { status in
//            if status {
//                viewModel.fetchPlaceOrderDetail(orderID: orderID) { status in }
//            }
//        }
    }
    
    func actionOrderNotCompletedButton() {
        viewModel.updateOrderDetail(orderID: orderID, status: .uncomplete) { status in
            if status {
                viewModel.fetchPlaceOrderDetail(orderID: orderID) { status in }
            }
        }
    }
    
    func actionAddReviewButton() {
        self.isActiveRatingView = true
    }
}

#Preview {
    PlacedOrderDetailsView(orderID: .constant(-1))
}
