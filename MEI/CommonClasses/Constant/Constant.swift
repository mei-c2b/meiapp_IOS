//
//  Constant.swift
//  MEI
//
//  Created by Visions  IOS on 04/07/24.
//

import SwiftUI

struct Constant {
    static let currencySymbol = "BRL"
    static let deviceType = "iOS"
    static let ipAddress = "0.0.0.0"
    static let supplierListFilterMinPrice: Double = 0.0
    static let supplierListFilterMaxPrice: Double = 10000.0
    static let supplierListMinRange: Double = 1.0
    static let supplierListMaxRange: Double = 50.0
    
    static let HereApiKey = "dcNwwD8eirIXzAYZNWCEHV08DgBhOYfUZsBzktI0XTM" //NewKey for production
    static let appSpecificSharedSecret = "5a63536d1a9048ea8b6c599a346b27a8"
    
    
//    static let StripeSecretKey = "sk_test_51Q7D8dCuAY6dKcvAPmyhq4IewppsP5eAWUQSSzlvJE6dUCp03STCV5NRxv8YoJBdko77iima5lK0m5r8SN3ggzjg00NoRiCCo8"
//    static let StripePublishingKey = "pk_test_51Q7D8dCuAY6dKcvAy3mIJ0MFQ13Osot6VXyMJGEwihFNFGPlCB7cgKpybp7GGyT0mKn5yoY8ffov8xYtZ24pl0xo006AFk5QI6"
//    static let HereApiKey = "PwQRhHJyPjxWkau2GUJwjSo4gsOJrboepqLUW-ZTU04" //old Key for testing
  
    static let VeriffApiKey = "3b639207-84a3-4069-ba7b-275bb16d646a" //Test
//    static let VeriffApiKey = "783d95c9-345b-4e9a-86bb-605e98a02bed" //Live
    
    static let safeArea: UIEdgeInsets = (UIApplication.shared.connectedScenes.first as? UIWindowScene)?.windows.first?.safeAreaInsets ?? .zero
}

struct WebViewCallbackKey {
    static let stripeReturn =  "stripe_return"
}

struct LocalizedText {

    static let subscriptionGranted = "Subscription Granted"
    static let subscriptionRevoked = "Subscription Revoked"
    static let pleaseEnterReferralCode = "Please enter referral code"
   
    
    static let your_MEIAPPLI_subscription_has_ended_Renew_now_to_keep_enjoying_your_services = "Your MEIAPPLI subscription has ended. Renew now to keep enjoying your services."
    static let subscription_Expired = "Subscription Expired"
    static let get_verified = "Get verified"
    static let you_currently_have_an_active_personal_subscription_Please_cancel_it_before_proceeding = "You currently have an active personal subscription. Please cancel it before proceeding."
    static let please_select_your_organization = "Please select your organization"

    static let enter_your_organization_identification_number = "Enter your organization identification number"
    static let organization_identification_number = "Organization Identification Number"
    static let your_organization_is_managed_externally_and_cannot_be_modified_in_the_app = "Your organization is managed externally and cannot be modified in the app. To update it, please contact the support team."
    static let referral_code = "Referral code"
    static let enter_your_code = "Enter Your Code"
    static let use_code = "Use code"
    static let remove_code = "Remove Code"
    static let have_a_referral_code = "Have a Referral code?"
    static let referral_code_is_applied = "Referral code is applied."
    static let overview = "Overview"
    static let available_points = "Available Points"
    static let claimed_points = "Claimed Points"
    static let referred_user_list = "Referred User List"
    static let points = "Points"
    static let total_points = "Total Points"
    static let user_name = "User Name"
    static let subscription_type = "Subscription Type"
    static let date = "Date"
    static let refer_and_earn = "Refer & Earn"
    static let refer_friends = "Refer Friends"
    static let earn_external_rewards = "Earn external Rewards"
    static let how_it_works = "How it works"
    static let tap_the_refer_now_button_on_this_page_to_send_your_personalized_referral_code_to_friends_via_your_favorite_apps = "Tap the Refer Now button on this page to send your personalized referral code to friends via your favorite apps."
    static let once_they_sign_up_and_purchases_an_annual_subscription_for_the_first_time = "Once they Sign Up and Purchases an annual subscription for the first time."
    static let referral_bonus_will_be_credited_to_your_account = "Referral bonus will be credited to your account."
    static let refer_now = "Refer Now"
    static let view_refer_and_earn = "View refer and earn"
    static let reward_and_earnings = "Reward & earnings"
    static let view_rewards_and_earning = "View rewards and earning"
    
    static let id_not_verified_click_here = "Id not verified (click here)"
    static let id_verified = "Id verified"
    static let enable_disable_order_email_messages = "Enable/Disable order email messages"
    static let emails_messages = "Email Messages"
    static let approved_supplier = "Approved Supplier"
    //restore subscription
    static let product_id_not_found = "Product ID not found!"
    static let purchase_canceled_by_the_user = "Purchase canceled by the user."
    static let the_payment_was_invalid = "Payment transaction failed"
    static let payments_are_not_allowed_on_this_device = "Payments are not allowed on this device."
    static let the_product_is_no_longer_available = "The product is no longer available."
    static let user_does_not_have_permission_to_access_the_store = "User does not have permission to access the store."
//    static let transaction_failed_with_error = "Transaction failed with error:"
    static let failed_to_fetch_transaction_receipt = "Failed to fetch transaction receipt"
//    static let unable_to_fetch_the_transaction_record = "Unable to fetch the transaction record"
    static let transaction_record_no_matched_with_current_user = "Transaction record no matched with current user"
    static let unable_to_fetch_the_record_Please_contac_the_admin = "Unable to fetch the records. Please contact the admin"
    
    
    //Regula SDK
    static let regula_start_verification = "Start Verification"
    static let regula_try_again = "Try Again"
    static let regula_livenessRetryTitleTryAgain = "Try Again"
    static let regula_verification = "Verification"
    static let regula_face_could_not_be_verified = "Face could not be verified"
    static let regula_document_could_not_be_verified = "Document could not be verified"
    static let regula_user_and_document_do_not_match = "User and document do not match"
    static let regula_document_was_not_verified_please_try_again = "Document was not verified, please try again"
    static let regula_face_was_not_verified_please_try_again = "Face was not verified, please try again"
    static let regula_it_can_take_some_minutes = "It can take some minutes…"
    static let regula_step1old = "Step 1 : Scan your ID document"
    static let regula_step1 = "Step 1 : Scan your ID, starting with the side containing the photo"
    static let regula_step2 = "Step 2 : Take a selfie to prove you’re the owner of the ID document"
    static let regula_hintFit2 = "Center your face"
    static let regula_hintStayStill = "Hold steady"
    static let regula_faceLivenessCameraLayoutPreparingService = "Preparing service"
    static let regula_livenessGuideHead = "Selfie time!"
    static let regula_livenssStartPromptTextGetReady = "Get ready"
    static let regula_livenssStartPromptTextIllumination = "Good illumination."
    static let regula_livenssStartPromptTextNoAccessories = "No accessories: glasses, mask, hat, etc."
    static let regula_livenssStartPromptTextCameraLevel = "Camera at eye level."
    static let regula_livenessGuideButton = "Go"
    static let regula_hintMoveAway = "Move away"
    static let regula_hintLookStraight = "Look straight"
    static let regula_turn_your_head_a_bit = "Turn your head a bit"
    static let regula_let_try_that_again = "Let's try that again"
    static let regula_livenessRetryTextGuidelines = "But please follow these guidelines:"
    static let regula_livenessRetryTextEnvironment = "Ambient lighting is not too bright or too dark and there are no shadows or glare on your face"
    static let regula_livenessRetryTextSubject = "Neutral facial expression (no smiling, eyes open and mouth closed), no mask, sunglasses or headwear"
    static let regula_retry = "Retry"
    static let regula_livenessRetryActionRetry = "Retry"
    static let regula_livenessProcessingTitleProcessing = "Processing..."
    static let regula_strPresentNextPage = "Please provide the next page"
    static let regula_strDocumentTooSmall = "Fit the document into the frame"
    static let regula_strPlaceDocumentInFrame = "Fit the document into the frame"
    static let regula_strProcessingDocument = "Document Processing..."
    static let regula_strGlaresOnDocument = "Avoid glare on the document"
    static let regula_strLookingDocument = "Searching for a document..."
    static let regula_strKeepDeviceStill = "Hold the device still"
    static let regula_instruction_Title = "You are about to undergo an identity check."
    static let regula_instruction1 = "regula_instruction1"//"- Go to a place with good lighting"
    static let regula_instruction2 = "regula_instruction2"//"- Have your valid ID document at hand"
    static let regula_instruction3 = "regula_instruction3"//"- Avoid reflections on your face and document"
    static let regula_instruction4 = "regula_instruction4"//"- Keep a neutral face, without smiling and with your eyes open"
    static let regula_instruction5 = "regula_instruction5"//"- Do not wear glasses, caps or any head covering"
    static let regula_instruction_all = "regula_instruction_all"
    
    
    static let please_add_the_services_or_products_you_want_to_sell = "Please add the services or products you want to sell"
    static let save_key_personal_info = "SaveKeyPersonalInfo"
    static let close = "Close"
    static let open = "Open"
   
    static let as_described_in_your_id_card = "(as described in your ID card)"
    static let download_complete_ = "Download Complete!"
    static let download_failed_ = "Download Failed!"
    static let camera = "Camera"
    static let choose_photo_by = "Choose Photo By"
    static let photo_library = "Photo Library"
    static let network_connection_seems_to_be_offline = "Network connection seems to be offline."
    static let document_verification_is_required_please_go_to_settings_and_verify_your_identity = "Document verification is required please go to settings and verify your identity"
    static let complete_your_profile = "Complete your profile"
    static let add_change_identity_details = "Add/Change Identity Details"
    static let verify_your_identity = "Verify your identity"
    static let your_order = "Your order"
    static let has_been_placed = "has been placed."
    static let country = "Country"
    static let enter_country = "Enter Country"
    static let please_select_the_expected_delivery_time_for_your_order = "Please select the expected delivery time for your order."
    static let invalid_schedule_range = "Invalid schedule range"
    static let schedule_day_is_full = "Schedule day is full"
    static let the_selected_date_and_time_must_be_in_the_future = "The selected date and time must be in the future."
    static let please_select_the_booking_address = "Please select the booking address"
    static let not_available = "Not Available"
    static let order_status_updated = "Order status updated"
    

    
    static let the_location_permission_is_disabled_Do_you_want_to_enable_it = "The location permission is disabled. Do you want to enable it?"
    static let please_enable_location_permissions_Allow_the_app_to_use_your_location_or_manually_select_a_location = "Please enable location permissions. Allow the app to use your location, or manually select a location"
    static let please_allow_access_to_camera_and_photo_library = "Please allow access to camera and photo library"
    
  
    static let restore = "Restore Purchase"
    static let success = "Success"
    static let off = "Off"
    static let app_name = "MEIAPPLI"
    static let camera_is_not_available = "Camera is not available."
    
    // -- start
    static let please_add_your_review = "Please add your review"
    static let n_a = "N/A"
    static let service_time_colon = "Service Time:"
    static let unit_of_measure = "Unit of Measure"
    static let unit_of_selling = "Unit of selling"
    static let not_identified = "Not Identified"
    static let please_select_rating = "Please select rating"
    static let something_went_wrong = "Something went wrong"
    static let session_expired_please_login = "Session expired. Please logIn"
    //-- end
    
    static let manage_your_subscription = "Manage your subscription"
    static let action_required = "Action Required"
    static let unverified = "Unverified"
    static let supplier_approval_rejected = "Supplier Approval rejected"
    static let supplier_approval_pending = "Supplier Approval pending"
    static let approved = "Approved"
//    static let unity_of_selling = "Unity of Selling"
    static let closed = "Closed"
    static let by_colon = "By:"
    static let please_select_a_reason_for_the_dispute = "Please select a reason for the dispute"
    static let a_temporary_hold_has_been_placed_on_your_funds_you_have_4_days_to_contest_or_request_your_money_back = "A temporary hold has been placed on your funds. You have 4 days to contest or request your money back"
    static let you_are_up_to_make_an_online_payment = "You're up to make an online payment"
    static let after_payment_you_will_have_four_days_to_dispute_the_completion_of_the_order_or_get_your_money_back = "After payment you will have 4 days to dispute the completion of the order or get your money back"
    static let a_temporary_hold_has_been_placed_on_your_funds_on = "A temporary hold has been placed on your funds on "
    static let you_have_four_days_from_this_date_to_contest_or_request_your_money_back = "You have 4 days from this date to contest or request your money back"
    static let select_date_slash_Time = "Select Date/Time"
    static let delivery_is_required_for_this_order = "Delivery is required for this order"
    static let the_discount_price_must_be_less_than_the_total_order_price = "The discount price must be less than the total order price"
    static let supplier_completed2 = "Supplier - Completed"
    static let customer_completed2 = "Customer - Completed"
    static let incomplete_closed = "Incomplete - Closed"
    static let offline = "Offline"
    static let online = "Online"
    static let ordered_quantity_colon = "Ordered Quantity:"
    static let anonymous_user = "Anonymous User"
    static let bank_details_are_not_verified_or_added = "Bank details are not verified or added"
    static let subscription = "Subscription"
    static let search_by_location = "Search by location"
    static let allow_the_app_to_use_your_position_or_choose_a_location_from_the_location_icon_above = "Allow the app to use your position or choose a location from the location icon above"
    static let unavailable = "Unavailable"
    static let login_required = "Login required"
    static let payment_mode_colon = "Payment Mode:"
    static let male = "Male"
    static let female = "Female"
    static let gender = "Gender"
    static let quantity = "Quantity"
    static let enter_quantity___ = "Enter Quantity..."
    static let select_date___ = "Select Date..."
    static let order_number___ = "Order Number..." // not found
    static let my_portfolio = "My Portfolio"
    static let documents_approved = "Documents Approved"
    static let incomplete_document_approval = "Incomplete Document Approval" 
    static let please_add_portfolio_items = "Please add portfolio items"
    static let delete_item = "Delete Item"
    static let update_item = "Update Item"
    static let not_availabel = "Not Availabel"
//    static let day_off = "Day Off"
//    static let select_a_date = "Select a Date"
    static let complete_closed = "Complete - Closed"
//    static let in_complete_closed = "In Complete Closed" 
    static let supplier_completed = "Supplier Completed"
    static let customer_completed = "Customer Completed"
    
    //new added
    static let online_payment_not_available_for_this_subscription_and_or_region = "Online payment not available for this subscription and/or region"
    static let cancel = "Cancel"
    static let type_your_message_here = "Type your message here"
    static let select_the_language_of_your_app_from_the_list_below_ = "Select the language of your app from the list below."
    static let place_orders = "Place Orders"
    static let accepted = "Accepted"
    static let provider_name = "Provider Name"
    static let become_a_service_provider = "Become a service provider"
    static let reviews_as_provider = "Reviews as Provider"
    static let account_settings = "Account settings"
    static let enter_org__doc_number___ = "Enter org. doc number…"
    static let day_on_off = "Day On/Off"
    static let categories_sub_categories_of_driver_vip = "Categories/Sub-categories of Driver VIP"
    static let subscriptions_may_be_managed_by_the_user_and_auto_renewal_may_be_turned_off_by_going_to_the_user_s_account_settings_after_purchase = "Subscriptions may be managed by the user and auto-renewal may be turned off by going to the user's Account Settings after purchase."
    static let hours_colon = "Hours:"
    static let minutes_colon = "Minutes:"
    static let mins_colon = "Mins:"
    static let hrs_colon = "Hrs:"
    static let an_additional_delivery_fee_may_be_charged_later_by_the_provider_supplier = "An additional delivery fee may be charged later by the provider/supplier."
    static let schedule_date_colon = "Schedule Date:"
    static let customer_name_colon = "Customer Name:"
    static let email_address_colon = "Email Address:"
    static let booking_address_colon = "Booking Address:"
    static let order_number_colon = "Order Number:"
    static let order_status_colon = "Order Status:"
    static let additional_fee_colon = "Additional Fee:"
    static let discount_colon = "Discount:"
    static let total_colon = "Total:"
    static let description_colon = "Description:"
    static let reason_colon = "Reason:"
    static let enter_discount___ = "Enter Discount..."
    static let add_address = "Add Address"
    static let provider_supplier_name_colon = "Provider/Supplier Name:"
    static let type_your_message_here___ = "Type your message here…"
    static let no_internet_connection_found = "No internet connection found"
    static let go_to_settings_and_allow_the_required_permissions = "Go to settings and allow the required permissions"
    static let you_need_to_allow_access_to_both_the_permissions = "You need to allow access to both the permissions"
    static let choose_option = "Choose Option"
    static let gallery = "Gallery"
    static let verified = "Verified"
    static let add_bank_details = "Add Bank Details"
    static let Supplier = "Supplier"
    static let supplier_name_colon = "Supplier Name:"
    static let have_everything_you_need__tell_us_what_you_need__where_you_need_it__and_when_you_need_it = "Have everything you need! Tell us what you need, where you need it, and when you need it."
    
    //Not using yet
    static let check_your_mail_address_again = "Check your mail address again"
    static let enter_company_name___ = "Enter Company Name…"
    static let upload_national_id = "Upload National ID"

    static let select_your_nationality = "Select your Nationality"
    static let hey = "Hey"
    static let search_location = "Search Location"
    static let services = "Services"
    static let cost_hour = "Cost/Hour"
    static let no_reviews_yet = "No reviews yet"
    static let start_time_and_end_time_cannot_be_same = "Start time and End time cannot be same"
    static let start_time_should_be_less_than_end_time = "Start time should be less than end time"
 
    static let please_login_to_continue = "Please login to continue"
    static let select_your_qualifications = "Select your qualifications"
    static let change = "Change"
    static let your_picked_time_should_be_different = "Your picked time should be different"
    static let your_start_time_should_be_less_than_end_time_ = "Your start time should be less than end time."
    static let work_exactly_in_work_hours_you_d_like_to_ = "Work exactly in work hours you'd like to."
    static let start = "Start"
    static let finish = "Finish"
    static let sunday = "Sunday"
    static let monday = "Monday"
    static let tuesday = "Tuesday"
    static let wednesday = "Wednesday"
    static let thursday = "Thursday"
    static let friday = "Friday"
    static let saturday = "Saturday"
    static let payment_type = "Payment Type"
    static let payment_will_be_charged_to_play_store_account_at_confirmation_of_purchase_ = "Payment will be charged to Play Store Account at confirmation of purchase."
    static let subscription_automatically_renews_unless_auto_renew_is_turned_off_at_least_24_hours_before_the_end_of_the_current_period_ = "Subscription automatically renews unless auto-renew is turned off at least 24-hours before the end of the current period."
    static let account_will_be_charged_for_renewal_within_24_hours_prior_to_the_end_of_the_current_period__and_identify_the_cost_of_the_renewal_ = "Account will be charged for renewal within 24-hours prior to the end of the current period, and identify the cost of the renewal."
    static let payment_will_be_charged_to_iTunes_account_at_confirmation_of_purchase = "Payment will be charged to iTunes Account at confirmation of purchase"
    static let monthly_subscription = "Monthly Subscription"
    static let annual_subscription = "Annual Subscription"
    static let please_select_subscription_type = "Please select subscription type"
    static let no_data_found = "No data found"
    static let loading_product = "Loading products..."
    static let You_don_t_have_any_messages_yet_ = "You don't have any messages yet."
    static let accept = "Accept"
    static let decline = "Decline"
    static let booking_date_colon = "Booking Date:"
    static let total_hours = "Total hours"
    static let status = "Status"
    static let complete_this_job = "Complete this job"
    static let are_you_sure_you_want_to_Cancel_Request_ = "Are you sure you want to Cancel Request?"
    static let wait_for_the_job_to_complete_ = "Wait for the job to complete."
    static let review_submitted = "Review Submitted"
    static let order_cancelled = "Order Cancelled"

    static let your_nationality_document_verification_is_rejected_by_the_admin__so_please_refill_the_details_again_ = "Your nationality document verification is rejected by the admin. So please refill the details again."
    static let login_required_for_any_service_you_want_ = "Login required for any service you want."
    
    // in used
    static let next = "Next"
    static let add_item = "Add Item"
    static let notification = "Notification"
//    static let connected = "connected"
    static let not = "not"
    static let toTheInternet = "We're %@ to the Internet."
    static let english = "English"
    static let german = "German"
    static let french = "French"
    static let spanish = "Spanish"
    static let portuguese = "Portuguese"
    static let italian = "Italian"
    static let select = "Select"
    static let back = "Back"
    static let skip = "Skip"
    static let save = "Save"
    static let login = "Login"
    static let forgotPassword = "Forgot Password"
    static let forgotPassword_ = "Forgot Password?"
    static let email = "Email"
    static let name = "Name"
    static let error = "Error"
    static let selectAppLanguage = "Select App Language"
    static let selectAppLanguageSubTitle = "Select the language of your app from\nthe list below." //dublicate
    static let loginExistingAccount = "Login to your existing account"
    static let enterEmailAddress___ = "Enter Email Address…"
//    static let enterPassword = "Enter Password"
    static let password = "Password"
    static let dontHaveAccount = "Don’t have an account? Sign up now."
    static let get_anything_done = "Get Anything Done"
    static let tell_us_what_you_need_and_when_do_you_need_it = "Tell us what you need, and when do you need it."
    static let browse_trusted_providers = "Browse Trusted Providers"
    static let instantly_browse_available_providers_near_you_for_what_you_need = "Instantly browse available providers near you for what you need."
    static let compare_and_hire = "Compare and Hire"
    static let compare_rates_reviews_and_qualifications_then_hire_the_right_provider_for_you = "Compare rates, reviews and qualifications then hire the right provider for you."
    static let sign_up = "Sign up"
    static let sign_Up = "Sign Up"
    static let don_not_have_an_account = "Don’t have an account?"
    static let now = "now."
    static let create_a_new_account = "Create a new account"
    static let already_have_an_account = "Already have an account?"
    static let ok = "Ok"
    static let alert = "alert"
//    static let we_will_send_instructions_to_reset_password_on_your_email_address = "We will send instructions to reset password\non your email address"
    static let personal_details = "Personal Details"
    static let fill_your_personal_details = "Fill your personal details"
    static let enter_first_name = "Enter First Name..."
    static let enter_last_name = "Enter Last Name..."
    static let select_address = "Select Address..."
    static let enter_apartment_zone = "Enter Apartment/Zone..."
    static let enter_directions = "Enter Directions..."
    static let enter_city = "Enter City..."
    static let first_name = "First Name"
    static let last_name = "Last Name"
    static let company_name = "Company Name"
    static let address = "Address"
//    static let apartmentzone = "Apartment/Zone"
    static let apartmentzone_Number = "Apartment/Zone Number"
//    static let additional_direction = "Additional Direction" // not in use
    static let additional_directions = "Additional Directions"
    static let additional_directions_colon = "Additional Directions:"
    static let city = "City"
    static let what_are_you_looking_for_today = "What are you looking for today?"
    static let search_by_productservice = "Search by Product/Service..."
    static let or_choose_by_category = "Or choose by Category"
    static let home = "Home"
    static let received_orders = "Received Orders"
    static let chats = "Chats"
    static let placed_orders = "Placed Orders"
    static let account = "Account"
    static let search_orders = "Search Orders..."
    
    static let booking_date = "Booking Date"
    static let schedule_date = "Schedule Date"
    static let accpeted = "Accpeted"
    static let pending = "Pending"
    static let cancelled = "Cancelled"
    static let completed = "Completed"
    
    static let sort_by = "Sort By"
    static let order_number = "Order Number"
    static let order_status = "Order Status"
    static let creation_date = "Creation Date"
    static let customer_name = "Customer Name"
    static let amount = "Amount"
    
    static let oldest_to_newest = "Oldest to Newest"
    static let newest_to_oldest = "Newest to Oldest"
    static let lowest_to_hight = "Lowest to Highest"
    static let hight_to_lowest = "Highest to Lowest"
    static let closest_to_furthest = "Closest to Furthest"
    static let furthest_to_closest = "Furthest to Closest"
    static let low_to_high = "Low to High"
    static let high_to_low = "High to Low"
    static let a_to_z = "A to Z"
    static let z_to_a = "Z to A"
    
    static let search___ = "Search…"
    static let you_dont_have_any_messages_yet = "You don't have\nany messages yet."
    
    static let add_information = "Add Information"
    static let add_information_colon = "Additional Information:"
    static let reviews = "Reviews"
    static let supplier_reviews = "Supplier Reviews"
    static let customer_reviews = "Customer Reviews"
    static let my_qualification = "My Qualification"
    static let more___ = "More…"
    static let become_a_supplier = "Become a Supplier"
    static let business_info = "Business Info"
    static let personal_info = "Personal Info"
    static let about = "About"
    static let availability = "Availability"
    static let see_all = "See All"
    static let my_reviews = "My Reviews" // not found
    static let reviews_as_customer = "Reviews as Customer"
    static let reviews_as_supplier = "Reviews as Supplier"
    
    static let personalize_your_profile = "Personalize your profile"
    static let information = "Information"
    static let add_something_about_you_and_your_experience = "Add something about you and your experience"
    static let nationality = "Nationality"
    static let __Select__ = "--Select--"
    static let document_type = "Document Type"
    static let document_number = "Document Number"
    static let enter_number__ = "Enter Number..."
    static let document = "Document"
    static let upload_photo___ = "Upload Photo..."
    static let organization = "Organization"
    static let organization_doc_number = "Organization Doc Number"
    static let enter_doc_number___ = "Enter doc number..."
    static let organization_document = "Organization Document"
    static let portfolio = "Portfolio"
    static let item = "Item"
    static let enter_service___ = "Enter Service..."
    static let category = "Category"
    static let sub_category = "Sub Category"
//    static let unity_of_measure = "Unity of Measure"
    static let price = "Price"
    static let enter_price___ = "Enter Price..."
    
    
    static let enter_password___ = "Enter Password…"
//    static let payment = "Payment"
    static let proceed = "Proceed"
    static let form_your_schedule = "Form your Schedule"
    static let work_in_the_time_slots_that_are_most_convenient_for_you = "Work in the time slots that are most convenient for you"
    static let settings = "Settings"
    static let account_setting_and_login = "Account setting and login"
    static let change_language = "Change Language"
    static let change_app_language = "Change App Language"
    static let bank_account_details = "Bank Account Details"
    static let add_change_bank_details = "Add/Change Bank Details"
    static let push_notifications = "Push Notifications"
    static let set_up_push_notifications = "Set up push notification"
    static let faqs = "FAQs"
    static let frequently_asked_questions = "Frequently Asked Questions"
    static let privacy_policy = "Privacy Policy"
    static let view_privacy_policy = "View Privacy Policy"
    static let terms_and_conditions = "Terms and Conditions"
    static let view_terms_and_conditions = "View Terms and Conditions"
    static let logout = "Logout"
    static let in_case_you_want_to_switch_account = "In case you want to switch account"
    static let delete_account = "Delete Account"
    static let delete_your_account = "Delete Your Account"
    static let update = "Update"
    static let bank_details = "Bank Details"
//    static let is_Verified = "isVerified"
    static let range = "Range"
    static let km = "Km"
    static let filter = "Filter"
    static let reset = "Reset"
    static let rating = "Rating"
    static let cost = "Cost"
    static let select_all = "Select All"
    static let apply = "Apply"
    static let buy = "Buy"
    static let what_are_you_looking_for = "What are you looking for?"
    static let minutes = "Minutes"
    static let hours = "Hours"
//    static let hrs = "Hrs"
//    static let mins = "Mins"
//    static let qty = "Qty"
    static let qty_colon = "Qty:"
    static let hourly = "Hourly"
    static let delivery_at_your_address = "Delivery at your address"
    static let date_time = "Date/Time"
    static let an_additional_delivery_fee_may_be_charged_later_by_the_supplier = "An additional delivery fee may be charged later by the supplier." // not found
    static let please_choose_the_services_and_or_products_you_want = "Please choose the services and/or products you want."
    static let select_what_you_need = "Select what you need"
    static let no = "No"
    static let yes = "Yes"
    static let do_you_want_to_proceed = "Do you want to proceed?"
    static let done = "Done"
//    static let categories_sub_categories_n_of_driver_vip = "Categories/Sub-categories\nof Driver VIP"
    static let choose_your_address = "Choose Your Address"
    static let collect_services_and_products_at_the_following_address = "Collect Services and Products at the Following Address."
    static let book_for = "Book for"
    static let congratulations_ = "Congratulations!"
    static let your_order_id_has_been_placed__ = "Your order #%@ has been placed."
    static let give_your_rating = "Give your Rating"
    static let post_review_as_anonymous = "Post Review as Anonymous"
    static let post_review = "Post Review"
    static let your_review = "Your Review"
    static let access_waits_before_logging_in = "Access waits before\nlogging in"
    static let order_details = "Order Details"
//    static let email_address = "Email Address"
    static let booking_address = "Booking Address"
    static let order_date = "Order Date"
    static let order_date_colon = "Order Date:"
//    static let service_time = "Service Time"
//    static let order_summary = "Order Summary"
    static let order_summary_ = "Order Summary:"
//    static let delivery = "Delivery"
    static let delivery_colon = "Delivery:"
    static let additional_information = "Additional Information"
    static let additional_information_ = "Additional Information:"
    static let additional_fee = "Additional Fee"
    static let enter_fee___ = "Enter Fee..."
    static let discount = "Discount"
    static let reason = "Reason"
    static let enter_your_reason___ = "Enter Your Reason..."
    static let request_online_payment = "Request online payment"
    static let bank_details_are_verified = "Bank details are verified"
    static let accept_order = "Accept Order"
    static let reject_order = "Reject Order"
    static let price_adjustments = "Price Adjustments"
    static let price_adjustments_colon = "Price Adjustments:"
    static let complete_this_order = "Complete this order"
    static let cancel_order = "Cancel order"
    static let add_review = "Add Review"
    static let confirmed = "Confirmed"
    static let pending_payment = "Pending Payment"
    static let review_posted = "Review Posted"
    static let rejected = "Rejected"
    static let delivery_is_not_required_for_this_order = "Delivery is not required for this order"
//    static let total = "Total"
    static let order_not_completed = "Order Not Completed"
    static let raise_dispute = "Raise Dispute"
    static let dispute = "Dispute"
    static let disputes = "Disputes"
    static let supplier_name = "Supplier Name"
    static let pay_online = "Pay online"
    static let incomplete = "Incomplete"
    static let in_dispute = "In Dispute"
    static let are_you_sure_you_want_to_raise_the_dispute_ = "Are you sure you want to raise\nthe dispute?"
    static let submit = "Submit"
    static let welcome_to_mei_app = "Welcome to Mei-App"
    static let the_app_that_connects_amazing_customers_with_exceptional_suppliers = "The app that connects amazing customers with exceptional suppliers"
    static let for_customers = "For Customers"
    static let have_everything_you_need__Tell_us_what_you_need__where_you_need_it_and_when_you_need_it_ = "Have everything you need! Tell us what you need, where you need it, and when you need it."
    static let for_suppliers = "For Suppliers"
    static let be_found_easily_by_your_customers_the_success_of_your_business_in_just_a_few_clicks_ = "Be found easily by your customers. The success of your business in just a few clicks!"
    static let view_disputes_conversation = "View disputes conversation"
    static let conversation  = "Conversation "
    static let _continue = "Continue"
    static let please_enter_additional_information___  = "Please enter Additional information..."
    static let not_mandatory = "Not mandatory"
    static let all = "All"
    static let we_will_send_instructions_to_reset_password_on_your_email_address = "We will send instructions to reset password on your email address"
    static let logout_account = "Logout Account"
    static let are_you_sure_you_want_to_logout_ = "Are you sure you want to logout?"
    static let are_you_sure_you_want_to_delete_your_account__All_of_your_data_will_be_permanently_deleted_ = "Are you sure you want to delete your account? All of your data will be permanently deleted."
    static let delete = "Delete" //not found
    static let documents_approval_pending = "Documents Approval pending"
    static let distance = "Distance"
    
    /// 22 oct 2023
    static let step_1_Id_Verification = "Step 1: ID Verification"
    static let please_upload_your_ID_Front_and_Back_photo_below_to_complete_your_first_step_of_verification = "Please upload your ID Front and Back photo below to complete your first step of verification."
    static let Upload_Front_Side_of_your_ID = "Upload Front Side of your ID"
    static let Upload_plus = "Upload +"
    static let Remove = "Remove"
    static let Upload_Back_Side_of_your_ID = "Upload Back Side of your ID"
    static let Step_2_Face_Verification = "Step 2: Face Verification"
    static let Take_a_picture_of_yourself_to_match_your_face_to_your_ID_photo = "Take a picture of yourself to match your face to your ID photo."
    static let Click_here_to_take_a_picture_of_yourself = "Click here to take a picture of yourself"
    static let Take_Selfie = "Take Selfie"
    static let Verify = "Verify"
    static let Please_upload_front_side_of_your_ID_card = "Please upload front side of your ID card"
    static let Please_upload_your_selfie = "Please upload your selfie"
    
}

struct LocalizedAlertText {
    
    // new
    static let please_provide_the_organization_identification_document = "Please provide the organization Identification Document"
    static let please_enter_your_organization_identification_number = "Please enter your organization identification number"
//    self
    static let please_provide_the_organization_member_id_and_card_or_clean_the_organization_field = "Please provide the organization member id and card or clean the organization field"
    static let please_enter_the_complete_organization_details_or_remove_from_the_screen = "Please enter the complete organization details or remove from the screen"
    static let please_enter_select_the_unit_of_selling = "Please select the unit of selling"
    static let please_select_your_document_type = "Please select your document type"
    static let please_enter_your_document_number = "Please enter your document number"
    static let please_upload_your_document = "Please upload your document" // not found
    static let please_enter_your_organization_doc_number = "Please enter your organization doc number"
    static let please_upload_your_organization_document = "Please upload your organization document"
//    static let please_select_your_organization = "Please select your organization" // 2nd same value
    static let add_something_about_you_and_your_experience = "Add something about you and your experience"
    static let please_enter_the_quantity = "Please enter the quantity"
    static let please_select_category = "Please Select Category"
    static let please_select_subcategory = "Please Select SubCategory"
//    static let please_add_category_plus_icon_on_tapped = "Pease add category plus icon on tapped"
    static let subCategory_have_no_items_select_other_category = "SubCategory have no items select other category" // not founded in translation file
    static let please_enter_select_the_unit_of_measure = "Please select the unit of measure"
    static let please_enter_the_item_name = "Please enter the item name"
    static let please_enter_the_price = "Please enter the price"
    static let are_you_sure_you_want_to_delete_the_item = "Are you sure you want to delete the item"
    static let please_enter_your_information = "Please enter your information"
    
    static let At_least_one_time_schedule_required_in_the_available_day = "At least one time schedule required in the available day"
    static let start_time_must_be_before_end_time = "start time must be before end time"
    static let please_select_at_least_one_item_before_proceeding = "Please select at least one item before proceeding"
    static let please_select_the_booking_date = "Please select the booking date"
    
    //----
    static let please_enter_the_time_quantity_for_the_selected_items = "Please enter the time/quantity for the selected item(s)"
    static let please_select_your_nationality = "Please select your nationality"
    static let please_upload_your_national_id = "Please upload your National ID"
    static let please_select_your_gender = "Please select your gender"
    
    static let please_enter_your_email_address = "Please enter your email address"
    static let please_enter_your_password = "Please enter your password"
    static let please_check_your_email_address = "Please check your email address"
    static let password_validation = "Password must contain at least 8 characters"
    
    static let please_enter_your_first_name = "Please enter your first name"
    static let please_enter_your_last_name = "Please enter your last name"
    static let please_enter_your_company_name = "Please enter your company name"
    static let please_select_your_address = "Please select your address"
    static let please_enter_your_apartmentzone_name = "Please enter your Apartment/Zone"
    static let please_enter_your_additional_direction = "Please enter your additional direction" // not found
    static let please_enter_your_city_name = "Please enter your city"
    static let please_add_any_necessary_information_in_order_to_better_solve_this_dispute_You_can_manage_this_via_the_Settings_Dispute_menu = "Please add any necessary information in order to better solve this dispute. You can manage this via the Settings > Dispute menu"
    
    // NOT IN USE
    
    static let additional_fees_for_administrative_and_payment_gateway_services_will_be_applied_to_your_account = "Additional fees for administrative and payment gateway services will be applied to your account."
    
   
}

enum DashboardScreens: Int {
    case home = 0
    case receivedOrders = 1
    case chats = 2
    case placeOrders = 3
    case account = 4
}


enum Field: Hashable {
    case emailField
    case passwordField
    case firstNameField
    case lastNameField
    case companyNameField
    case addressField
    case apartmentzoneField
    case additionalDirectionField
    case cityField
    case searchField
    case informationField
    case nationalityField
    case documentTypeField
    case documentNumberField
    case documentField
    case organizationField
    case organizationDocNumberField
    case organizationDocumentField
    case serviceField
    case categoryField
    case subCategoryField
    case unityMeasureField
    case priceField
    case reviewField
    case additionalFeeField
    case discountField
    case reasonField
    case additionalInformationField
    case genderField
    case quantityField
    case messageField
}

enum FocusedView: Hashable {
    case emailView
    case passwordView
}

enum ViewIdentifier: Hashable {
    case HomeView
    case SplashView
    case SelectAppLanguage
    case OnboardingView
    case LoginView
    case SignupView
    case PersonalDetailView
    case DashboardView
    case ReceivedOrdersView
    case ChatListView
    case PlacedOrdersView
    case AccountView
    case MyQualificationView
    case ReviewsView
    case supplierServiceList
    case SupplierAddServiceView
    case SupplierSlotsScheduleView
    case PaymentView
    case SettingsView
    case DropServiceAddressView
    case SupplierAddInformationView
    case WindowGroup
    case PlacedOrderDetailsView
    case ReceivedOrderDetailsView
    case GuestSettingView
    case ChatView
    case ServiceSupplierFilterView
    case SupplierDetailsView
    case ChoosebyCategoryView
    case HereAddressAutoCompleteView
    case ChooseServiceView
    case ServiceSupplierView
    case EditAccountView
    case ReferAndEarnView
    case None
}

enum Regex: String {
    case login = "^[a-zA-Z][a-zA-Z0-9]{2,49}$"
    case email = "^[A-Z0-9a-z\\._%+-]+@([A-Za-z0-9-]+\\.)+[A-Za-z]{2,49}$"
    case password = "^[a-zA-Z0-9]{8}"//"^[a-zA-Z][a-zA-Z0-9]{7,11}$"
    
}

enum Gender: String { //gender: 'Male', 'Female', 'Non identified'
    case male = "Male" // tag: 0
    case female = "Female" // tag: 1
    case nonIdentified = "Not Identified" // tag: 2
}

func getGenderByTag(_ tag: Int?) -> String {
    switch tag {
    case 0:
        return Gender.male.rawValue.localized()
    case 1:
        return Gender.female.rawValue.localized()
    case 2:
        return Gender.nonIdentified.rawValue.localized()
    default:
        return ""
    }
}

//func getTagByGender(_ tag: String?) -> Int {
//    switch tag {
//    case Gender.male.rawValue:
//        return 0
//    case Gender.female.rawValue:
//        return 1
//    case Gender.nonIdentified.rawValue:
//        return 2
//    default:
//        return -1
//    }
//}

enum OrderStatus: String {
    case all = "all"  // this case used by only orders filter
    case pending = "pending" // this OrderStatus also use for orders filter
    case accpeted = "accepted" // this OrderStatus also use for orders filter
    case cancelled = "cancelled" // this OrderStatus also use for orders filter
    case paymentPending = "payment_pending" // this OrderStatus also use for orders filter
    case confirmed = "confirmed" // this OrderStatus also use for orders filter
    case complete = "complete" // this OrderStatus also use for orders filter
    case completeClosed = "complete_closed" // this OrderStatus also use for orders filter
    case uncomplete = "uncomplete" // this OrderStatus also use for orders filter
    case uncompleteClosed = "uncomplete_closed" // this OrderStatus also use for orders filter
    case supplierCompleted = "supplier_completed" // this OrderStatus also use for orders filter
    case userCompleted = "user_completed" // this OrderStatus also use for orders filter
    case rejected = "rejected" // this OrderStatus also use for orders filter
    case dispute = "dispute" // this OrderStatus also use for orders filter
}

extension OrderStatus {
    var text: String { // Localized text
        switch self {
        case .all:
            return LocalizedText.all.localized()//"All"
        case .accpeted:
            return LocalizedText.accepted.localized()//"Accpeted"
        case .pending:
            return LocalizedText.pending.localized()//"Pending"
        case .cancelled:
            return LocalizedText.cancelled.localized()//"Canceled"
        case .complete:
            return LocalizedText.completed.localized()//"Completed"
        case .paymentPending:
            return LocalizedText.pending_payment.localized()//"Pending Payment"
        case .confirmed:
            return LocalizedText.confirmed.localized()//"Confirmed"
        case .completeClosed:
            return LocalizedText.complete_closed.localized()//"Complete - Closed"
        case .uncomplete:
            return LocalizedText.incomplete.localized()//"Incomplete"
        case .uncompleteClosed:
            return LocalizedText.incomplete_closed.localized()//"Incomplete - Closed"
        case .supplierCompleted:
            return LocalizedText.supplier_completed2.localized()//"Supplier - Completed"
        case .userCompleted:
            return LocalizedText.completed.localized()//"Completed"
        case .rejected:
            return LocalizedText.rejected.localized()//"Rejected"
        case .dispute:
            return LocalizedText.in_dispute.localized()//"In Dispute"
        }
 
    }
    
//    var value: Int {
//        switch self {
//        case .all:
//            return -1
//        case .accpeted:
//            return 2
//        case .pending:
//            return 0
//        case .cancelled:
//            return 3
//        case .complete:
//            return 4
//        case .paymentPending:
//            return 3233
//        case .confirmed:
//            return 3233
//        case .completeClosed:
//            return 3233
//        case .uncomplete:
//            return 3233
//        case .uncompleteClosed:
//            return 3233
//        case .supplierCompleted:
//            return 3233
//        case .userCompleted:
//            return 3233
//        case .rejected:
//            return 3233
//        case .dispute:
//            return 3233
//        }
//    }
    
    var color: Color {
        switch self {
        case .all:
            return MeiColor.yellow
        case .accpeted:
            return MeiColor.yellow
        case .pending:
            return MeiColor.yellow//MeiColor.orange
        case .cancelled:
            return MeiColor.red
        case .complete:
            return MeiColor.green
        case .paymentPending:
            return MeiColor.yellow//MeiColor.orange
        case .confirmed:
            return MeiColor.yellow
        case .completeClosed:
            return MeiColor.green
        case .uncomplete:
            return MeiColor.yellow
        case .uncompleteClosed:
            return MeiColor.yellow
        case .supplierCompleted:
            return MeiColor.yellow
        case .userCompleted:
            return MeiColor.green
        case .rejected:
            return MeiColor.red
        case .dispute:
            return MeiColor.red
        }
    }
}


public enum SelectedLanguage: String {
    case english = "en"
    case french = "fr"
    case portuguese = "pt"
    case spanish = "es"
    case italian = "it"
    case german = "de"
}

enum UnityMeasure: Int {
    case hourly = 0
    case quantity = 1
    
    var text: String {
        return "\(self.rawValue)"
    }
}

enum PaymentMode: String {
    case offline = "offline"
    case online = "online"
    
    var text: String {
        return "\(self.rawValue)"
    }
    
    var textMessage: String {
        switch self {
        case .offline:
            return LocalizedText.offline.localized()
        case .online:
            return LocalizedText.online.localized()
        }
    }
}

enum ReviewType: Int {
    case supplier = 0
    case customer = 1
    
    var text: String {
        return "\(self.rawValue)"
    }
}

enum BookingType: String {
    case received = "received"
    case placed = "placed"
    
    var text: String {
        return "\(self.rawValue)"
    }
}

enum SortBy: String {
    case orderNumber = "order_number"
    case orderStatus = "status"//"order_status"
    case orderDate = "order_date"
    case bookingDate = "booking_date"
    case customerName = "customer_name" // used for received order sortby only // actul value: name
    case supplierName = "supplier_name" // used for placed order sortby only // actul value: name
    case amount = "amount"
    case distance = "distance"
    case rating = "rating"
    case name = "name" // used for service supplier sortby only
    case price = "price" // used for service supplier sortby only
    
    var text: String {
        return "\(self.rawValue)"
    }
}

enum SortOrder: String {
    case lowestToHighest =  "Lowest to Highest"
    case hightToLowest = "Highest to Lowest"
    case newestToOldest = "Newest to Oldest"
    case oldestToNewest = "Oldest to Newest"
    case aToZ = "A to Z"
    case zToA = "Z to A"
    case lowToHigh = "Low to High"
    case highToLow = "High to Low"
    case closest_to_furthest = "Closest to Furthest"
    case furthest_to_closest = "Furthest to Closest"
    
    var text: String {
        switch self {
        case .lowestToHighest:
            return LocalizedText.lowest_to_hight.localized()
        case .hightToLowest:
            return LocalizedText.hight_to_lowest.localized()
        case .newestToOldest:
            return LocalizedText.newest_to_oldest.localized()
        case .oldestToNewest:
            return LocalizedText.oldest_to_newest.localized()
        case .aToZ:
            return LocalizedText.a_to_z.localized()
        case .zToA:
            return LocalizedText.z_to_a.localized()
        case .lowToHigh:
            return LocalizedText.low_to_high.localized()
        case .highToLow:
            return LocalizedText.high_to_low.localized()
        case .closest_to_furthest:
            return LocalizedText.closest_to_furthest.localized()
        case .furthest_to_closest:
            return LocalizedText.furthest_to_closest.localized()
        }
    }
    
    var sortOrderText: String { // this variable use for sort_order
        switch self {
        case .lowestToHighest:
            return "asc"
        case .hightToLowest:
            return "desc"
        case .newestToOldest:
            return "desc"
        case .oldestToNewest:
            return "asc"
        case .aToZ:
            return "asc"
        case .zToA:
            return "desc"
        case .lowToHigh:
            return "desc"
        case .highToLow:
            return "asc"
        case .closest_to_furthest:
            return "desc"
        case .furthest_to_closest:
            return "asc"
        }
    }
}

func convertToSortOrder(_ locaizedString: String) -> SortOrder? {
    switch locaizedString {
    case LocalizedText.lowest_to_hight.localized():
        return .lowestToHighest
    case LocalizedText.hight_to_lowest.localized():
        return .hightToLowest
    case LocalizedText.newest_to_oldest.localized():
        return .newestToOldest
    case LocalizedText.oldest_to_newest.localized():
        return .oldestToNewest
    case LocalizedText.a_to_z.localized():
        return .aToZ
    case LocalizedText.z_to_a.localized():
        return .zToA
    case LocalizedText.low_to_high.localized():
        return .lowToHigh
    case LocalizedText.high_to_low.localized():
        return .highToLow
    case LocalizedText.closest_to_furthest.localized():
        return .closest_to_furthest
    case LocalizedText.furthest_to_closest.localized():
        return .furthest_to_closest
    default:
        return nil
    }
}

func convertToOrderStatus(_ localizedString: String) -> OrderStatus? {  
    switch localizedString {
    case LocalizedText.all.localized(): // this case used by only orders filter
        return .all
    case LocalizedText.accepted.localized(): // this OrderStatus also use for orders filter
        return .accpeted
    case LocalizedText.pending.localized(): // this OrderStatus also use for orders filter
        return .pending
    case LocalizedText.completed.localized(): // this OrderStatus also use for orders filter
        return .userCompleted
    case LocalizedText.cancelled.localized(): // this OrderStatus also use for orders filter
        return .cancelled
    case LocalizedText.pending_payment.localized():
        return .paymentPending
    case LocalizedText.confirmed.localized():
        return .confirmed
    case LocalizedText.complete_closed.localized():
        return .completeClosed
    case LocalizedText.incomplete.localized():
        return .uncomplete
    case LocalizedText.incomplete_closed.localized():
        return .uncompleteClosed
    case LocalizedText.incomplete_closed.localized():
        return .uncompleteClosed
    case LocalizedText.supplier_completed.localized():
        return .supplierCompleted
    case LocalizedText.supplier_completed2.localized():
        return .supplierCompleted
    case LocalizedText.rejected.localized():
        return .rejected
    case LocalizedText.completed.localized():
        return .complete
    case LocalizedText.in_dispute.localized():
        return .dispute
    default:
        return nil
    }
}


//let provideAPIKey = "AIzaSyBFvxU1iHzA1HWiE22TP91oLvPn0ULGzfo"
//let provideAPIKey = "AIzaSyDUNVuF-PmeUPmSgfJUF9t2ljuLjEhDUfs"
let provideAPIKey = "AIzaSyBXkJ86bMlH9870Aezua_HPJztAtFJIkwU"


struct DateFormate {
    static let dd_MMM_yy_Line_HHColonmm = "dd MMM yy | HH:mm"
    static let dd_MMM_yy_HHColonmm = "dd MMM yy HH:mm"
    static let bookingDateRequest = "dd/MM/yy HH:mm" // "29/11/24 16:32"
    static let dd_MMM_yy = "dd MMM yy"
    static let ddslashMMslashyy = "dd/MM/yy"
    static let dd_MMM_yy_HHColonmmColonss = "dd-MMM-yy-HH:mm:ss" //file time stamp
}

enum PersonalizeDocumentStatus: String {
    case incomplete = "Incomplete"
    case pending = "Pending"
//    case complete = "Complete"
    case approved = "Approved"
}

enum AccessTokenType: String {
    case bearer = "Bearer"
}

enum UserStatus: String {
    case approved = "Approved"
    case incomplete = "Incomplete"
    case pending = "Pending"
    case deleted = "Deleted"
    case rejected = "Rejected"
    case pendingApproval = "Pending Approval"
    
    var textMessage: String {
        switch self {
        case .approved:
//            LocalizedText.documents_approved.localized()
//            LocalizedText.id_verified.localized()
            LocalizedText.approved.localized()
        case .incomplete:
//            LocalizedText.incomplete_document_approval.localized()
            LocalizedText.id_not_verified_click_here.localized()
        case .pending:
            "Pending"//LocalizedText.incomplete_document_approval.localized()
        case .deleted:
            "Delete"//LocalizedText.incomplete_document_approval.localized()
        case .rejected:
            "Reject"//LocalizedText.incomplete_document_approval.localized()
        case .pendingApproval:
            "Pending Approval"
        }
    }
    
    var color: Color {
        switch self {
        case .approved:
            MeiColor.green
        case .incomplete:
            MeiColor.red//MeiColor.orange
        case .pending:
            MeiColor.red
        case .deleted:
            MeiColor.red
        case .pendingApproval:
            MeiColor.red
        case .rejected:
            MeiColor.red
        }
    }
}


enum BankAccountStatus: String {
    case pending = "pending"
    case complete = "complete"
    
    var textMessage: String {
        switch self {
        case .pending:
            LocalizedText.pending.localized()
        case .complete:
            LocalizedText.verified.localized()
        }
    }
}

enum BankDetailsVerifiedStatus: String {
    case unverified = "unverified"
    case verified = "verified"
    case pending = "Pending"
    
    var textMessage: String {
        switch self {
        case .unverified:
            LocalizedText.bank_details_are_not_verified_or_added.localized()
        case .verified:
            LocalizedText.bank_details_are_verified.localized()
        case .pending:
            LocalizedText.pending.localized()
        }
    }
}

enum UserUpdateApprovalStatus: String {
    case pending = "Pending"
    case approved = "Approved"
    case rejected = "Rejected"
}

enum UserUpdateApprovalStatusReason: String {
    case document_could_not_be_verified = "document_could_not_be_verified"
    case user_and_document_do_not_match = "user_and_document_do_not_match"
    case face_could_not_be_verified = "face_could_not_be_verified"
    case verified = "verified"
    case empty = ""
}

enum UserVerificationStatus: String {
    case incomplete = "incomplete"
    case rejected = "rejected"
    case approved = "approved"
    case pending = "pending"
    case action_required = "action_required"
    case unknown = "unknown"
}
