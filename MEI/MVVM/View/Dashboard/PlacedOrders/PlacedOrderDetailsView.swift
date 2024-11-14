//
//  PlacedOrderDetailsView.swift
//  MEI
//
//  Created by Visions  IOS on 02/08/24.
//

import SwiftUI
import SwiftUITooltip

struct PlacedOrderDetailsView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = PlacedOrderDetailsViewModel()
    @State private var isRequestOnlinePayment: Bool = false
    @State private var ispayedOnlinePayment: Bool = false
    @State private var isActiveChatView: Bool = false
    @State private var isActiveRaiseDisputeView: Bool = false
    @State private var isActiveRatingView: Bool = false
    @State private var showingAlertRequestOnlinePayment: Bool = false
    @State private var toolTipDeliveryInfo: Bool = false
    @State private var scrollViewProxy: ScrollViewProxy?
//    @State private var demoOrderStatus: Int = 0
//    @State private var demoOrderStatusString: String = ""
//    @State private var demoOrderStatusColor: Color = MeiColor.orange
    @State var infoSize: CGSize = CGSize.zero
    @State var isReviewPosted: Bool = false
    @State var showingAlertRaiseDisputePopUpView: Bool = false
    @State var isShowDemo: Bool = true
    @Binding var orderID: Int
    
    var body: some View {
        ZStack {
            VStack(spacing:0) {
                NavigationLink(destination: ChatView(participant: .constant(ChatList(conversation_id: -1, status: "", created_at: "", user_name: "", profile_img: "", user_id: viewModel.orderDetails.supplier_id, last_message: nil))), isActive: $isActiveChatView) {
                    EmptyView()
                }
                NavigationLink(destination: RaiseDisputeView(onSubmit: {
//                    self.demoOrderStatus = 7
//                    self.demoStatusUpdate()
                }), isActive: $isActiveRaiseDisputeView) {
                    EmptyView()
                }
                NavigationLink(destination: RatingView(isSupplier: false, orderID: $orderID, onAddReview: { isReview in
                    if isReview == true {
                        self.isReviewPosted = true
//                        self.demoStatusUpdate()
                    }
                }), isActive: $isActiveRatingView) {
                    EmptyView()
                }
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
                            }
                            placedOrderDelivery
                            placedOrderPaymentMode
                            placedOrderAdditionalInformation
                            VStack(spacing:20) {
                              
                                if orderStatus == .pending {
                                    placedOrderCancelOrder
                                } else if orderStatus == .paymentPending {
                                    placedOrderPayOnlineOrder
                                    placedOrderCancelOrder
                                } else if orderStatus == .complete  {
                                    
                                } else if orderStatus == .confirmed || orderStatus == .accpeted || orderStatus == .supplierCompleted {
                                    placedOrderCompleteThisOrder
                                    placedOrderNotCompleted
                                } else if orderStatus == .uncomplete {
                                    if viewModel.orderDetails.is_review_posted {
                                        placedOrderReviewPosted
                                    } else {
                                        placedOrderAddReview
                                    }
                                    placedOrderRaiseDispute
                                } else if orderStatus == .rejected || orderStatus == .cancelled || orderStatus == .completeClosed || orderStatus == .uncompleteClosed || orderStatus == .userCompleted || orderStatus == .dispute {
                                    if viewModel.orderDetails.is_review_posted {
                                        placedOrderReviewPosted
                                    } else {
                                        placedOrderAddReview
                                    }
                                }
                            }.padding(.horizontal,20)
                            
                            Spacer()
//                            VStack(spacing:20) {
//                                if demoOrderStatus == 0 {
//                                    placedOrderCancelOrder
//                                } else if demoOrderStatus == 1 {
//                                    if isRequestOnlinePayment {
//                                        placedOrderPayOnlineOrder
//                                    }
//                                    placedOrderCancelOrder
//                                } else if demoOrderStatus == 2  {
//                                    placedOrderCompleteThisOrder
//                                    placedOrderNotCompleted
//                                } else if demoOrderStatus == 6 {
//                                    if isReviewPosted {
//                                        placedOrderReviewPosted
//                                    } else {
//                                        placedOrderAddReview
//                                    }
//                                    placedOrderRaiseDispute
//                                } else if demoOrderStatus == 8 || demoOrderStatus == 7 {
//                                    if isReviewPosted {
//                                        placedOrderReviewPosted
//                                    } else {
//                                        placedOrderAddReview
//                                    }
//                                }
//                            }.padding(.horizontal,20)
                        }
                    }
                    .onAppear{
                        self.scrollViewProxy = proxy
//                        self.demoStatusUpdate()
                    }
                }
//                VStack(spacing:20) {
//                    if demoOrderStatus == 0 {
//                        placedOrderCancelOrder
//                    } else if demoOrderStatus == 1 {
//                        if isRequestOnlinePayment {
//                            placedOrderPayOnlineOrder
//                        }
//                        placedOrderCancelOrder
//                    } else if demoOrderStatus == 2  {
//                        placedOrderCompleteThisOrder
//                        placedOrderNotCompleted
//                    } else if demoOrderStatus == 6 {
//                        if isReviewPosted {
//                            placedOrderReviewPosted
//                        } else {
//                            placedOrderAddReview
//                        }
//                        placedOrderRaiseDispute
//                    } else if demoOrderStatus == 8 || demoOrderStatus == 7 {
//                        if isReviewPosted {
//                            placedOrderReviewPosted
//                        } else {
//                            placedOrderAddReview
//                        }
//                    }
//                }.padding(.all,20)
            }
            .task {
                viewModel.fetchPlaceOrderDetail(orderID: orderID) { status in }
            }
            .navigationBarHidden(true)
            .overlay {
                if showingAlertRequestOnlinePayment == true {
                    additionalDeliveryFeeAlert
                }
                //            demoPlacedOrder
                //            if isShowDemo == true {
                //                VStack {
                //                    HStack {
                //                        Spacer()
                //                        VStack {
                //                            Button(action: {
                //                                if demoOrderStatus == 0 {
                //                                    self.demoOrderStatus = 1
                //                                    self.isRequestOnlinePayment = true
                //                                    self.demoStatusUpdate()
                //                                } else if demoOrderStatus == 1 {
                //                                    self.demoOrderStatus = 2
                //                                    self.demoStatusUpdate()
                //                                }
                //                            }) {
                //                                if demoOrderStatus == 0 {
                //                                    Text("Supplier: Accpet Order with online payment")
                //                                } else {
                //                                    Text("Supplier: completed this order")
                //                                }
                //                            }
                //                            Button(action: {
                //                                if demoOrderStatus == 0 {
                //                                    self.demoOrderStatus = 1
                //                                    self.demoStatusUpdate()
                //                                    self.isShowDemo = false
                //                                    self.isShowDemo = true
                //                                } else if demoOrderStatus == 1 {
                //                                    self.demoOrderStatus = 4
                //                                    self.demoStatusUpdate()
                //                                }
                //                            }) {
                //                                if demoOrderStatus == 0 {
                //                                    Text("Supplier: Accpet Order")
                //                                } else {
                //                                    Text("Supplier: Cancel order")
                //                                }
                //                            }
                //                            if demoOrderStatus == 0 {
                //                                Button(action: {
                //                                    self.demoOrderStatus = 3
                //                                    self.demoStatusUpdate()
                //                                }) {
                //                                    Text("Supplier: Reject Order")
                //                                }
                //                            }
                //                        }
                //                    }
                //                    Spacer()
                //                }
                //                .onAppear {
                //                    DispatchQueue.main.asyncAfter(deadline: .now() + 10) {
                //                        self.isShowDemo = false
                //                    }
                //                }
                //            } else {
                //                EmptyView()
                //            }
                
                if showingAlertRaiseDisputePopUpView {
                    RaiseDisputePopUpView(actionYes: {
                        self.showingAlertRaiseDisputePopUpView = false
                        self.isActiveRaiseDisputeView = true
                    }, actionNo: {
                        self.showingAlertRaiseDisputePopUpView = false
                    })
                }
            }
            if viewModel.isLoading {
                SpinnerView()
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
                        .frame(width: 6, height: 11)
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
                    HStack(spacing:4){
                        Image(.iconFilledStar)
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 11, height: 11)
                        Text("\(viewModel.orderDetails.rating)".underline(font: MeiFontMontserrat.medium(size: 13), underlineStyle: .single, color: MeiColor.gray))
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.gray)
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
                    Text("\(viewModel.orderDetails.booking_address)")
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
    
    var placedOrderDetails: some View {
        VStack(alignment:.leading,spacing:0) {
            VStack(alignment:.leading,spacing:18) {
                HStack(alignment:.top,spacing:10){
                    Image(.iconDocument)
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
            VStack(alignment:.leading){
                Text("\(order.item_name)")
                    .font(MeiFontMontserrat.semiBold(size: 15))
                    .foregroundColor(MeiColor.black)
                Text((order.item_unit == UnityMeasure.quantity.text) ? "\(LocalizedText.qty.localized()): \(order.quantity)" : "\(LocalizedText.service_time.localized()): \("\(order.hours):\(order.minutes)".formattedServiceTime) ")
                    .font(MeiFontMontserrat.medium(size: 13))
                    .foregroundColor(MeiColor.gray)
            }
            Spacer()
            Text("\(order.currency_symbol)\(order.item_price, specifier: "%.2f")")
                .font(MeiFontMontserrat.semiBold(size: 13))
                .foregroundColor(MeiColor.red)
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
                Text(LocalizedText.delivery_is_not_required_for_this_order.localized())
                    .font(MeiFontMontserrat.medium(size: 8))
                    .foregroundColor(MeiColor.gray)
                    .frame(width: 80)
            }
            .offset(x:5)
            Text(LocalizedText.no.localized())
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
            Text(viewModel.orderDetails.payment_mode)
                .font(MeiFontMontserrat.medium(size: 13))
                .foregroundColor(MeiColor.gray)
                .padding(.leading,4)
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
            Text(viewModel.orderDetails.booking_additional_information)
                .font(MeiFontMontserrat.medium(size: 13))
                .foregroundColor(MeiColor.gray)
        }
        .padding(.horizontal, 20)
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
            Text(LocalizedText.price_adjustments.localized())
                .font(MeiFontMontserrat.semiBold(size: 15))
                .foregroundColor(MeiColor.black)
                VStack(alignment:.leading,spacing:18) {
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
                        Text("\(viewModel.orderDetails.additional_fee_reason)")
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.gray)
                            .multilineTextAlignment(.trailing)
                    }
//                    if demoOrderStatus == 8 {
//                        HStack(alignment:.top,spacing:10){
//                            Text(LocalizedText.total+":")
//                                .font(MeiFontMontserrat.bold(size: 13))
//                                .foregroundColor(MeiColor.gray)
//                            Spacer()
//                            Text("-$\(5.00, specifier: "%.2f")")
//                                .font(MeiFontMontserrat.medium(size: 13))
//                                .foregroundColor(MeiColor.gray)
//                        }
//                    }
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
//            if isRequestOnlinePayment && ispayedOnlinePayment == false {
//                self.demoOrderStatusString = LocalizedText.pending_payment.localized()
//            } else {
//                self.demoOrderStatusString = LocalizedText.confirmed.localized()
//            }
//            self.demoOrderStatusColor = MeiColor.yellow
//        case 2:
//            print("Supplier: completed this order")
//        case 3:
//            self.demoOrderStatusString = LocalizedText.rejected.localized()
//            self.demoOrderStatusColor = MeiColor.red
//        case 4:
//            print("Supplier: cancel order")
//            self.demoOrderStatusString = LocalizedText.cancelled.localized()
//            self.demoOrderStatusColor = MeiColor.red
//        case 5:
//            print("Supplier: add review to customer")
//        case 6:
//            self.demoOrderStatusString = LocalizedText.in_complete.localized()
//            self.demoOrderStatusColor = MeiColor.yellow
//        case 7:
//            self.demoOrderStatusString = LocalizedText.in_dispute.localized()
//            self.demoOrderStatusColor = MeiColor.red
//        case 8:
//            self.demoOrderStatusString = LocalizedText.completed.localized()
//            self.demoOrderStatusColor = MeiColor.green
//        case 9:
//            self.demoOrderStatusString = LocalizedText.cancelled.localized()
//            self.demoOrderStatusColor = MeiColor.red
//        default:
//            print("demoOrderStatus not matched.")
//        }
//    }
    
    var additionalDeliveryFeeAlert: some View {
        AdditionalDeliveryFeePopUpView(message:LocalizedAlertText.additional_fees_for_administrative_and_payment_gateway_services_will_be_applied_to_your_account, actionYes: {
            self.isRequestOnlinePayment = true
            self.showingAlertRequestOnlinePayment = false
        }, actionNo: {
            self.isRequestOnlinePayment = false
            self.showingAlertRequestOnlinePayment = false
        })
    }
    
    //MARK: Action
    
    //this function called when back button on tapped
    func actionBackButton() {
        //back to previous view
        debugPrint("action back")
        self.dismiss()
    }
    
    func actionChatButton() {
        self.isActiveChatView = true
    }
    
    func actionPayOnlineButton() {
//        self.ispayedOnlinePayment = true
//        self.demoStatusUpdate()
//        self.isShowDemo = true
        viewModel.updateOrderDetail(orderID: orderID, status: .complete) { status in }
    }
    
    func actionCompleteThisOrderButton() {
//        self.demoOrderStatus = 8
//        self.demoStatusUpdate()
        viewModel.updateOrderDetail(orderID: orderID, status: .userCompleted) { status in }
    }
    
    func actionCancelOrderButton() {
//        self.demoOrderStatus = 9
//        self.demoStatusUpdate()
        viewModel.updateOrderDetail(orderID: orderID, status: .cancelled) { status in }
    }
    
    func actionOrderRaiseDisputeButton() {
//        self.showingAlertRaiseDisputePopUpView = true
        viewModel.updateOrderDetail(orderID: orderID, status: .dispute) { status in }
    }
    
    func actionOrderNotCompletedButton() {
//        self.demoOrderStatus = 6
//        self.demoStatusUpdate()
        viewModel.updateOrderDetail(orderID: orderID, status: .uncomplete) { status in }
    }
    
    func actionAddReviewButton() {
        self.isActiveRatingView = true
    }
}

#Preview {
    PlacedOrderDetailsView(orderID: .constant(-1))
}
