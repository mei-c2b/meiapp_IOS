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
    
    var body: some View {
        ZStack {
            VStack(spacing:0) {
                NavigationLink(destination: ChatView(participant: .constant(ChatList(conversation_id: -1, status: "", created_at: "", user_name: "", profile_img: "", user_id: viewModel.orderDetails.user_id, last_message: nil))), isActive: $isActiveChatView) {
                    EmptyView()
                }
                NavigationLink(destination: RatingView(isSupplier: true, orderID: $orderID, onAddReview: { isReview in
                    if isReview == true {
                        //                    self.demoOrderStatus = 5
                        //                    self.demoStatusUpdate()
                    }
                }), isActive: $isActiveRatingView) {
                    EmptyView()
                }
                receivedOrderHeader
                ScrollViewReader { proxy in
                    ScrollView {
                        @State var orderStatus = OrderStatus(rawValue: viewModel.orderDetails.status) ?? OrderStatus.pending
                        VStack(spacing:20) {
                            receivedOrderAmount
                            receivedOrderPersonalDetails
                            receivedOrderDetails
                            receivedOrderSummary
                            if  viewModel.orderDetails.payment_mode == PaymentMode.online.text {
                                receivedOrderPriceAdjustments
                            }
                            receivedOrderDelivery
                            receivedOrderPaymentMode
                            receivedOrderAdditionalInformation
                            if  viewModel.orderDetails.payment_mode == PaymentMode.offline.text && orderStatus == .pending {
                                receivedOrderTextFields
                                receivedOrderRequestOnlinePayment
                            }
                            VStack(spacing:20) {
                                if orderStatus == .pending || orderStatus == .paymentPending || orderStatus == .complete {
                                    receivedOrderAcceptOrder
                                    receivedOrderRejectOrder
                                } else if orderStatus == .accpeted || orderStatus == .confirmed || orderStatus == .userCompleted {
                                    receivedOrderCompleteThisOrder
                                    receivedOrderCancelOrder
                                } else if orderStatus == .cancelled || orderStatus == .supplierCompleted || orderStatus == .completeClosed || orderStatus == .uncompleteClosed || orderStatus == .rejected || orderStatus == .dispute || orderStatus == .uncomplete {
                                    if viewModel.orderDetails.is_review_posted {
                                        receivedOrderReviewPosted
                                    } else {
                                        receivedOrderAddReview
                                    }
                                }
                            }.padding(.horizontal,20)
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
            }
            .task {
                viewModel.fetchPlaceOrderDetail(orderID: orderID) { status in }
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
            if viewModel.isLoading {
                SpinnerView()
            }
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
    
    var receivedOrderDetails: some View {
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
    
    var receivedOrderSummary: some View {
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
                        Text(LocalizedText.delivery_is_not_required_for_this_order.localized())
                            .font(MeiFontMontserrat.medium(size: 8))
                            .foregroundColor(MeiColor.gray)
//                            }
//                            .padding(.all,6)
                    .frame(width: 80)
//                            .background(MeiColor.lightPink)
//                            .cornerRadius(7)
                
                }
            .offset(x:-5)
            Text(LocalizedText.no.localized())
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
            Text(viewModel.orderDetails.payment_mode)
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
            Text(viewModel.orderDetails.booking_additional_information)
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
            .font(MeiFontMontserrat.medium(size: 13.0))
            .padding(.horizontal, 14.0)
            .frame(height: 48.0)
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
            .font(MeiFontMontserrat.medium(size: 13.0))
            .padding(.horizontal, 14.0)
            .frame(height: 48.0)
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
            HStack(alignment: .top, spacing:10) {
                if viewModel.orderDetails.bank_details_verified == BankDetailsVerifiedStatus.verified.rawValue {
                    VStack(alignment:.leading,spacing:10){
                        Text(LocalizedText.request_online_payment.localized())
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.black)
                        Text(BankDetailsVerifiedStatus.verified.textMessage)
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.green)
                    }
                    Spacer()
                    Button(action: {
                        self.showingAlertRequestOnlinePayment.toggle()
                    }) {
                        Image(self.isRequestOnlinePayment ? .iconSelectedCheckbox : .iconUnselectedCheckbox)
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 15,height: 15)
                    }
                } else {
                    Text(BankDetailsVerifiedStatus.unverified.textMessage)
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
            Text(LocalizedText.price_adjustments_.localized())
                .font(MeiFontMontserrat.semiBold(size: 15))
                .foregroundColor(MeiColor.black)
                VStack(alignment:.leading,spacing:18) {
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
                        Text("\(viewModel.orderDetails.additional_fee_reason)")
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
        self.dismiss()
    }
    
    func actionChatButton() {
        self.isActiveChatView = true
    }
    
    func actionAcceptOrderButton() {
//        self.demoOrderStatus = 1
//        self.demoStatusUpdate()
        viewModel.updateOrderDetail(orderID: orderID, status: .accpeted) { status in }
    }
    func actionRejectOrderButton() {
//        self.demoOrderStatus = 3
//        self.demoStatusUpdate()
        viewModel.updateOrderDetail(orderID: orderID, status: .rejected) { status in }
    }
    func actionCompleteThisOrderButton() {
//        self.demoOrderStatus = 2
//        self.demoStatusUpdate()
        viewModel.updateOrderDetail(orderID: orderID, status: .supplierCompleted) { status in }
    }
    func actionCancelOrderButton() {
//        self.demoOrderStatus = 4
//        self.demoStatusUpdate()
        viewModel.updateOrderDetail(orderID: orderID, status: .cancelled) { status in }
    }
    func actionAddReviewButton() {
        self.isActiveRatingView = true
    }
}

#Preview {
    ReceivedOrderDetailsView(orderID: .constant(-1))
}
