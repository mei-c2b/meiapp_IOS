//
//  ApiConstant.swift
//  MEI
//
//  Created by Visions  IOS on 19/09/24.
//


import SwiftUI
//import Stripe

enum AppURL: String {
    case localSecond = "http://192.168.25.44:8000"
    case local = "http://192.168.25.47:8000/api/"
    case visionsdemo = "https://meiapp-api.visionsdemo.com/"
    case development = "https://api-dev.meiapp.app/"
    case staging = "https://api-stg.meiapp.app/"
    case production = "https://api.meiapp.app/"
    
    var base: String {
        switch self {
        case .localSecond:
            "http://192.168.25.44:8000/api/"
        case .local:
            "http://192.168.25.47:8000/api/"
        case .visionsdemo:
            "https://meiapp-api.visionsdemo.com/api/"
        case .development:
            "https://api-dev.meiapp.app/api/"
        case .staging:
            "https://api-stg.meiapp.app/api/"
        case .production:
            "https://api.meiapp.app/api/"
        }
    }
    
    var image: String {
        switch self {
        case .localSecond:
            "http://192.168.25.44:8000/"
        case .local:
            "http://192.168.25.47:8000/"
        case .visionsdemo:
            "https://meiapp-api.visionsdemo.com/"
        case .development:
            "https://api-dev.meiapp.app/"
        case .staging:
            "https://api-stg.meiapp.app/"
        case .production:
            "https://api.meiapp.app/"
        }
    }
    
    var socket: String {
        switch self {
        case .localSecond:
            "http://192.168.25.44:8000"
        case .local:
            "http://192.168.25.47:8000"
        case .visionsdemo:
            "https://meiapp-api.visionsdemo.com"
        case .development:
            "https://ws-dev.meiapp.app"
        case .staging:
            "https://ws-stg.meiapp.app" //wss:
        case .production:
            "https://ws.meiapp.app" //wss:
        }
    }
    
    var socketHeader: String {
        switch self {
        case .localSecond:
            ""
        case .local:
            ""
        case .visionsdemo:
            "" //12
        case .development:
            "#1Ax|uS47w+]"
        case .staging:
            "K}Gi8l3?|5[r"
        case .production:
            "45e~4rW%(9UY"
        }
    }
    var StripeSecretKey: String {
        switch self {
        case .localSecond:
            "sk_test_51Q7D8dCuAY6dKcvAPmyhq4IewppsP5eAWUQSSzlvJE6dUCp03STCV5NRxv8YoJBdko77iima5lK0m5r8SN3ggzjg00NoRiCCo8"
        case .local:
            "sk_test_51Q7D8dCuAY6dKcvAPmyhq4IewppsP5eAWUQSSzlvJE6dUCp03STCV5NRxv8YoJBdko77iima5lK0m5r8SN3ggzjg00NoRiCCo8"
        case .visionsdemo:
            "sk_test_51Q7D8dCuAY6dKcvAPmyhq4IewppsP5eAWUQSSzlvJE6dUCp03STCV5NRxv8YoJBdko77iima5lK0m5r8SN3ggzjg00NoRiCCo8"
        case .development:
            "sk_test_51Q7D8dCuAY6dKcvAPmyhq4IewppsP5eAWUQSSzlvJE6dUCp03STCV5NRxv8YoJBdko77iima5lK0m5r8SN3ggzjg00NoRiCCo8"
        case .staging:
            "sk_test_51Q7D8dCuAY6dKcvAPmyhq4IewppsP5eAWUQSSzlvJE6dUCp03STCV5NRxv8YoJBdko77iima5lK0m5r8SN3ggzjg00NoRiCCo8"
        case .production:
            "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"
        }
    }
    
    var StripePublishingKey: String {
        switch self {
        case .localSecond:
            "pk_test_51Q7D8dCuAY6dKcvAy3mIJ0MFQ13Osot6VXyMJGEwihFNFGPlCB7cgKpybp7GGyT0mKn5yoY8ffov8xYtZ24pl0xo006AFk5QI6"
        case .local:
            "pk_test_51Q7D8dCuAY6dKcvAy3mIJ0MFQ13Osot6VXyMJGEwihFNFGPlCB7cgKpybp7GGyT0mKn5yoY8ffov8xYtZ24pl0xo006AFk5QI6"
        case .visionsdemo:
            "pk_test_51Q7D8dCuAY6dKcvAy3mIJ0MFQ13Osot6VXyMJGEwihFNFGPlCB7cgKpybp7GGyT0mKn5yoY8ffov8xYtZ24pl0xo006AFk5QI6"
        case .development:
            "pk_test_51Q7D8dCuAY6dKcvAy3mIJ0MFQ13Osot6VXyMJGEwihFNFGPlCB7cgKpybp7GGyT0mKn5yoY8ffov8xYtZ24pl0xo006AFk5QI6"
        case .staging:
            "pk_test_51Q7D8dCuAY6dKcvAy3mIJ0MFQ13Osot6VXyMJGEwihFNFGPlCB7cgKpybp7GGyT0mKn5yoY8ffov8xYtZ24pl0xo006AFk5QI6"
        case .production:
            "pk_live_51Q7D8dCuAY6dKcvAj77ifBgpFPsiGKO97CZERrPS8L6j2B5QWmdMAh72QRtS9kbDkEuULl96vrrdQMT7Vy1hUO2i005WjPO55U"
        }
    }
    
}

struct ServerURL {
    static private var serverBaseURL: AppURL = .visionsdemo
    static let constantKey: AppURL = serverBaseURL
    static let imageUrl = serverBaseURL.image
    static let baseUrl = serverBaseURL.base
    static let socketURL = serverBaseURL.socket
    static let languages = baseUrl+"languages"
    static let login = baseUrl+"auth/login"
    static let forgotPassword = baseUrl+"auth/forgot_password"
    static let signup = baseUrl+"auth/signup"
    static let profile = baseUrl+"auth/profile"
    static let logout = baseUrl+"auth/logout"
//    static let updateUser = baseUrl+"auth/update-user" //old url
    static let updateUser = baseUrl+"user/update-user"
    static let categories = baseUrl+"categories_v1" //categories
    static let countries = baseUrl+"countries"
    static let documentTypes = baseUrl+"user/document_types"
    static let organizations = baseUrl+"user/organizations"
    static let personalizeInfo = baseUrl+"user/personalize-Info"
    static let personalizeUserInfo = baseUrl+"user/personalize_user_info"
    static let items = baseUrl+"items" // this api use for delete, update, create and retrive portfolio item
    static let schedules = baseUrl+"schedules" // this api use for create and update schedules
    static let language = baseUrl+"user/language"
    static let notificationStatus = baseUrl+"user/notification-status_v1" //user/notification-status
    static let userInfo = baseUrl+"user-info" // this api use for get supplier and user info
//    static let supplierReviews = baseUrl+"supplier-reviews" //old url
    static let reviews = baseUrl+"reviews"
    static let createConnectedAccount = baseUrl+"create-connected-account"
    static let createAccountLink = baseUrl+"create-account-link"
    static let stripeWebhook = baseUrl+"stripe_webhook"
    static let supplierList = baseUrl+"supplier-list"
    static let createBookings = baseUrl+"create-bookings"
    static let getBookings = baseUrl+"get-bookings"
    static let getBooking = baseUrl+"get-booking"
    static let updateBooking = baseUrl+"update-booking"
    static let createReview = baseUrl+"create-reviews"
    static let regions = baseUrl+"regions"
    static let chats = baseUrl+"chats"
    static let sendMessage = baseUrl+"send-message"
    static let getDisputedBookings = baseUrl+"get-disputed_bookings"
    static let chatsBookingDispute = baseUrl+"chats/booking-dispute"
    static let chatUploadFile = baseUrl+"chat/upload-file"
    static let nationalities = baseUrl+"nationalities"
    static let deleteAccount = baseUrl+"auth/delete-account"
    static let bankAccountDetails = baseUrl+"bank-account-details"
    static let supplierSubscription = baseUrl+"supplier-subscription"
    static let userDocumentApprovalStatus = baseUrl+"user/document-approval-status"
    static let bookingDisputeTypes = baseUrl+"booking-dispute-types"
    static let raiseDispute = baseUrl+"raise-dispute"
    static let measurementUnits = baseUrl+"measurement-units"
    static let updateSupplierStripe = baseUrl+"update_supplier_stripe"
    static let documentSession = baseUrl+"document-session"
    static let userUpdateApprovalStatus = baseUrl+"user/update-approval-status"
    static let checkUserTransactionID = baseUrl+"check-user-transaction?transaction_id="
    static let referralInfo = baseUrl+"referral/referral-info"
    static let subscriptionOptions = baseUrl+"subscription-options"
    static let verifyDocument = baseUrl+"user/verify-document"
    
    
}
//MARK: Request
struct CreateSignupRequest: Codable {
    var email : String?
    var password : String?
    var time_zone : String?
    var fcm_token : String?
    var device_type : String?
    var language_id : Int?
    var ip_address : String?
    var referred_by : String?
}

struct CreateLoginRequest: Codable {
    var username : String? //email
    var password : String?
    var time_zone : String?
    var fcm_token : String?
    var device_type : String?
    var language_id : Int?
    var ip_address : String?
}

struct CreateChangeLanguageRequest: Codable {
    var time_zone : String?
    var fcm_token : String?
    var device_type : String?
    var language_id : Int?
    var ip_address : String?
}

struct CreateLanguageRequest: Codable {
    var time_zone : String?
    var fcm_token : String?
    var device_type : String?
    var language_id : Int?
    var ip_address : String?
}

struct CreatePersonalDetailRequest: Codable {
    var company_name : String?
    var first_name : String?
    var last_name : String?
    var email : String?
    var password : String?
    var gender : String?
    var time_zone : String?
}

struct CreateVerifyEmailRequest: Codable {
    var token : String?
}

struct CreateLogoutRequest: Codable {
    var time_zone : String?
    var fcm_token : String?
    var device_type : String?
    var language_id : Int?
    var ip_address : String?
}

struct CreateForgotPasswordRequest: Codable {
    var email : String?
}

struct CreateUpdateUserRequest: Codable {
    var first_name : String
    var last_name : String
//    var email : String
//    var password : String
    var gender : String
    var company_name : String
    var address : String
    var apartment_zone : String
    var additional_direction : String
    var city : String
//    var time_zone : String
    var latitude: String
    var longitude: String
    var address_country: String
    var booking_address_response: BookingAddress
    var state: String
    var district: String
}
struct CreatePersonalizeInfoRequest: Codable {
    var information : String
    var nationality_id : Int
    var document_type_id : Int
    var document_number : String
    var organization_id : Int
    var organization_document_number : String
    var remove_org_doc : Bool
}

struct CreateItemsRequest: Codable {
    let item_name : String?
    let item_unit : String?
    let item_quantity : Int?
    let item_price : Double?
    let category_sub_category : [PortfolioItemCategories]?
    let measurement_id: Int?
}

struct CreateSupplierListRequest: Codable {
    let limit: Int
    let page: Int
    let category_ids: String
    let organization_ids: String
    let country_ids: String
    let price_min: Double
    let price_max: Double
    let average_rating: Double
    let sort_by: String
    let sort_order: String
    let lat: Double
    let long: Double
    let range: Double
    let address_country: String
    let category_search_keyword: String
    let subcategory_ids: String
    let genderTag: Int?
}

struct CreateUpdateBookingAdditionalFeeRequest: Codable {
    let additional_fee: Double
    let discount: Double
    let additional_fee_reason: String
    let payment_mode: String
    let status: OrderStatus.RawValue
}

struct CreateReviewRequest: Codable {
    let review_text: String
    let rating_value: Double
    let review_anonymous: String
}

struct CreateBookingRequest: Codable {
    let booking_type: BookingType.RawValue
    let page: String
    let limit: String
    let order_status: OrderStatus.RawValue?
    let order_number: String?
    let order_date: Date?
    let booking_date: Date?
    let sort_by: String?
    let sort_order: String?
    let search: String?
}

struct CreateSendMessageRequest: Codable {
    let conversation_id: Int
    let body: String
    let attach_doc: String
}

struct CreatePortfolioItemsRequest: Codable {
    var supplier_id : Int
    var limit : Int
    var page : Int
//    var per_page : Int
}

struct CreateSupplierSubscriptionRequest: Codable {
    let orderId: String
    let productId: String
    let purchaseTime: String
    let purchaseState: Int
    let purchaseToken: String
    let receiptDatabase64EncodedString: String
    let quantity: Int
    let autoRenewing: Bool
    let acknowledged: Bool
    let appleID: String
    let deviceType: String
    let userID: String
}

//MARK: Response
struct CreateSignupResponse: Codable {
    let status: Bool?
    let statusCode: Int?
    let message: String?
}

struct CreateLoginResponse: Codable {
  var data: LoginModel?
  var status: Bool?
  var statusCode: Int?
  var message: String?
}

struct CreateForgotPasswordResponse: Codable {
  var status: Bool
  var statusCode: Int
  var message: String
}

struct CreateChangeLanguageResponse: Codable {
    var time_zone : String?
    var fcm_token : String?
    var device_type : String?
    var language_id : Int?
    var ip_address : String?
}

struct CreateLanguageResponse: Codable {
    var data : [LanguageModel]?
    var status : Bool
    var statusCode : Int?
    var message : String?
}

struct CreateLogoutResponse: Codable {
    var time_zone : String?
    var fcm_token : String?
    var device_type : String?
    var language_id : Int?
    var ip_address : String?
}

struct CreateVerifyEmailResponse: Codable {
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateUpdateUserResponse: Codable {
    var data: User?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateProfileResponse: Codable {
    var data: User?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateCategoryResponse: Codable {
    var data: CategoryModel?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateCountriesResponse: Codable {
    var data: [Country]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateOrganizationsResponse: Codable {
    var data: [Organization]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateDocumentTypeResponse: Codable {
    var data: [DocumentTypeNew]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreatePersonalizeInfoResponse: Codable {
    var data: PersonalizeInfo?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateItemsResponse: Codable {
    var data: [PortfolioItem]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
    var total : Int?
    var page : Int?
    var per_page : Int?
//    var skip : Int?
}

struct CreateItemIDResponse: Codable {
    var data: PortfolioItem?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateDeleteItemsResponse: Codable {
//    var data: [SupplierService]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateAddItemsResponse: Codable {
    var data: [PortfolioItem]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateUpdateItemsResponse: Codable {
    var data: [PortfolioItem]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateUpdateLanguageResponse: Codable {
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateUserInfoResponse: Codable {
    var data: UserInfoModel?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateSupplierReviewResponse: Codable {
    var data: ReviewData?
    var message : String?
    var status : Bool?
    var statusCode : Int?
    var total : Int?
    var page : Int?
    var per_page : Int?
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let dataValue = try container.decodeIfPresent([ReviewData].self, forKey: .data)
        self.data = dataValue != nil ? dataValue!.first : nil
        self.message = try container.decodeIfPresent(String.self, forKey: .message)
        self.status = try container.decodeIfPresent(Bool.self, forKey: .status)
        self.statusCode = try container.decodeIfPresent(Int.self, forKey: .statusCode)
        self.total = try container.decodeIfPresent(Int.self, forKey: .total)
        self.page = try container.decodeIfPresent(Int.self, forKey: .page)
        self.per_page = try container.decodeIfPresent(Int.self, forKey: .per_page)
    }
}

struct CreateConnectedAccountResponse: Codable {
//    var account_id: String? //before use
    var account_link: String?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateAccountLinkResponse: Codable {
    var account_link: String?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateStripeWebhookResponse: Codable {
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateSupplierListResponse: Codable {
    var data: [SupplierModel]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
    var total : Int?
    var page : Int?
    var per_page : Int?
//    var skip : String?
}

struct CreateSupplierInfoResponse: Codable {
    var data: UserInfoModel?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateSupplierItemsResponse: Codable {
    var data: [PortfolioItem]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
    var total : Int?
    var page : Int?
    var per_page : Int?
//    var skip : Int?
}

struct CreateBookingsResponse: Codable {
    var data : [BookingDataModel]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateGetBookingsResponse: Codable {
    var data: [OrderModel]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
    var total : Int?
    var page : Int?
    var per_page : Int?
}

struct CreateBookingResponse: Codable {
    var data: OrderDetails?
    var message : String?
    var status : Bool?
    var statusCode : Int?
    var total : Int?
    var page : Int?
    var per_page : Int?
}

struct CreateUpdateBookingResponse: Codable {
//    var data: OrderDetails?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateReviewResponse: Codable {
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateRegoinsResponse: Codable {
    var data: [Region]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateChatListResponse: Codable {
    var data: [ChatList]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateChatsResponse: Codable {
    var data: ChatModel?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateDesputeListResponse: Codable {
    var data: [DisputeChatList]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
    var total : Int?
    var page : Int?
    var per_page : Int?
}

struct CreateDisputeChatsResponse: Codable {
    var data: DisputeChatModel?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateChatUploadFileResponse: Codable {
  var data: ChatUploadFile?
  var status: Bool?
  var statusCode: Int?
  var message: String?
}

struct CreateNationalitiesResponse: Codable {
    var data: [Country]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateDeleteAccountResponse: Codable {
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateBankAccountDetailsResponse: Codable {
    var data : BankAccountDetails?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateSupplierSubscriptionResponse: Codable {
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateUserDocumentApprovalStatusResponse: Codable {
    var data: UserDocumentApprovalStatus?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateBookingDisputeTyeResponse: Codable {
    var data: [BookingDisputeType]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateRaiseDisputeResponse: Codable {
//    var data: [BookingDisputeType]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateMeasurementUnitResponse: Codable {
    var data: [MeasurementUnit]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateUpdateSupplierStripeResponse: Codable {
    var data: UpdateSupplierStripeModel?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateVeriffSessionResponse: Codable {
    var verification: VeriffVerification?
    var status : String?
}

struct CreateDocumentSessionResponse: Codable {
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateUserUpdateApprovalStatusResponse: Codable {
  var status: Bool
  var statusCode: Int
  var message: String
}
struct CreateSubscriptionTransactionIDResponse: Codable {
    var data : TransactionIDResponse
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct CreateReferralInfoResponse: Codable {
  var data: ReferralInfo?
  var status: Bool
  var statusCode: Int
  var message: String
}

struct CreateSubscriptionOptionResponse: Codable {
  var data: SubscriptionOption?
  var status: Bool
  var statusCode: Int
  var message: String
}

// MARK: - VerifyDocumentRequest
struct VerifyDocumentRequest: Codable {
    let data: VerifyStatus?
    let message: String
    let status: Bool
    let statusCode: Int
}

// MARK: - DataClass
struct VerifyStatus: Codable {
    let verificationStatus: String

    enum CodingKeys: String, CodingKey {
        case verificationStatus = "verification_status"
    }
}




