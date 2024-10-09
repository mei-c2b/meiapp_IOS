//
//  AccountView.swift
//  MEI
//
//  Created by Visions  IOS on 17/07/24.
//

import SwiftUI

struct AccountView: View {
//    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appRootManager: AppRootManager
    @ObservedObject var viewModel = AccountViewModel()
    @State private var selectedTimeSlotIndex: Int?
    @State private var isActiveQualificationView: Bool = false
    @State private var isActiveCustomerReviewView: Bool = false
    @State private var isActiveSupplierReviewView: Bool = false
    @State private var isActiveSupplierAddInformationView: Bool = false
    @State private var isActiveSupplierAddBusinessInformationView: Bool = false
    @State private var isCustomerAccount: Bool = true
    @State private var isActiveSettingsView: Bool = false
//    @State private var isActiveLoginView: Bool = false
    @State private var showingCategorySubcategoryDetail: Bool = false
//    @State var colorScheme: ColorScheme = .light
    @Environment(\.colorScheme) var colorScheme
    
    let htmlText = """
        08:00 <span>&#8594;</span> 10:00 <br>
        08:00 <span>&#8594;</span> 10:00 <br>
        08:00 <span>&#8594;</span> 10:00 <br>
        08:00 <span>&#8594;</span> 10:00
        """
    //MyQualificationView
    
    var body: some View {
        ZStack {
            if (Prefs.shared.isAccessToken.isEmpty == true) {
//                NavigationLink(destination: LoginView(isComingFrom: .ChatListView), isActive: $isActiveLoginView){
//                    EmptyView()
//                }
                guestUserAccountView
            } else {
                NavigationLink(destination: SettingsView(), isActive: $isActiveSettingsView) {
                    EmptyView()
                }
                NavigationLink(destination: MyQualificationView(), isActive: $isActiveQualificationView){
                    EmptyView()
                }
                NavigationLink(destination: ReviewsView(isCustomerReviews: true), isActive: $isActiveCustomerReviewView){
                    EmptyView()
                }
                NavigationLink(destination: ReviewsView(isCustomerReviews: false), isActive: $isActiveSupplierReviewView){
                    EmptyView()
                }
                NavigationLink(destination: SupplierAddInformationView(), isActive: $isActiveSupplierAddInformationView){
                    EmptyView()
                }
                NavigationLink(destination: SupplierAddBusinessInformationView(), isActive: $isActiveSupplierAddBusinessInformationView){
                    EmptyView()
                }
                VStack(spacing: 0) {
                    accountHeaderView
                    accountProfileView
                    ScrollView {
                        VStack(spacing: 20) {
//                            if isCustomerAccount {
//                                aboutView
//                                myReviewList
//                            } else {
                                aboutView
                                availabilityList
                                qualificationList
                                customerReviewList
                                supplierReviewList
//                            }
                        }
                    }
                }
                .onAppear() {
                    viewModel.fetchAvailability()
                    viewModel.fetchQualification()
                    viewModel.fetchReview()
                }
                .overlay {
                    if showingCategorySubcategoryDetail == true {
                        CategorySubCategoryPopView {
                            self.showingCategorySubcategoryDetail = false
                        }
                    }
                }
            }
        }
       // .environment(\.colorScheme, .dark)
        .background(.white)
        .task {
            viewModel.callUserInfoApi { status in
                
            }
        }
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
                Text(LocalizedText.account.localized())
                    .font(MeiFontMontserrat.bold(size: 16))
                    .foregroundColor(MeiColor.black)
                    .padding(.top,20)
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
                        Text(LocalizedText.access_waits_before_logging_in.localized())
                            .font(MeiFontMontserrat.medium(size: 20))
                            .foregroundColor(MeiColor.black)
                            .multilineTextAlignment(.center)
                        Button(action: {
                            actionLoginButton()
                        }, label: {
                            Text(LocalizedText.login.localized())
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
            GeometryReader { proxy in
                VStack(spacing: 0) {
                    VStack(spacing: 0){
                        ZStack {
                            Image(.placeholderProfile)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .background(MeiColor.white)
                                .clipShape(Circle())
                                .overlay {
                                    Circle()
                                        .stroke(MeiColor.white, lineWidth: 3.0)
                                }
                                .shadow(color: MeiColor.black.opacity(0.13), radius: 4, x: 0, y: 0)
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
                        .frame(width: 103, height: 103)
                        .position(x: proxy.size.width/2, y: -16)
                        .background(ignoresSafeAreaEdges: .top)
                    }
                    .frame(height: 44)
                    Text("\(Prefs.shared.isFirstName)\(Prefs.shared.isLastName)".isEmpty ? "John Doe" : "\(Prefs.shared.isFirstName) \(Prefs.shared.isLastName)")
                        .font(MeiFontMontserrat.bold(size: 20.0))
                        .foregroundColor(MeiColor.black)
                        .padding(.horizontal, 20)
                    Spacer()
                        .frame(height: 11)
                    GeometryReader { hstackGR in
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
                                            Image(isCustomerAccount ? .iconEdit : .iconBusinessSupplier)
                                                .resizable()
                                                .aspectRatio(contentMode: .fit)
                                                .frame(width: isCustomerAccount ? 9 : 12, height: isCustomerAccount ? 9 : 12 )
                                        }
                                        .frame(width: 22, height: 22)
                                        .background(MeiColor.red)
                                        .cornerRadius(5)
                                        Text((isCustomerAccount ? LocalizedText.become_a_supplier.localized() : LocalizedText.business_info.localized()).underline(font: MeiFontMontserrat.medium(size: 12.0), underlineStyle: .single, color: MeiColor.black))
                                            .lineLimit(1)
                                    }
                                }
                                Spacer()
                            }
                            .frame(width: hstackGR.size.width/2)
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
                                            .lineLimit(1)
                                    }
                                }
                            }
                            .frame(width: hstackGR.size.width/2)
                        }
                    }
                    .padding(.horizontal, 20)
                }
                
            }
        }
        .frame(height: 122)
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
                Text("Lorem im dolor sit amet, consectetur adipising elit. Pellentesque et ligula id psunulla")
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
                        ForEach(Array(viewModel.availability.enumerated()), id: \.offset) { index, availability in
                                self.availability(index, availability)
                        }
                }
                .padding(.trailing, 20)
            }
            .padding(.leading, 20)
        }
    }
    
    /*func availability(_ index: Int,_ availability: Availability) -> some View { // old availability use for html text
        return VStack(spacing: 0) {
            VStack(alignment: .center, spacing: 0) {
                HStack {
                    Text(availability.day)
                        .font(MeiFontMontserrat.semiBold(size: 14))
                        .foregroundColor(MeiColor.black)
                        .frame(alignment: .leading)
                        .lineLimit(1)
                    Spacer()
                }
                Spacer().frame(height: 7)
                if self.selectedTimeSlotIndex == index {
                    AttributedText(html: htmlText, numberOfLines: 0)
                        .padding(0)
                } else {
                    AttributedText(html: htmlText, numberOfLines: 1)
                        .padding(0)
                }
                /* used this scroll view foreach loop if slot time is not html string
                 ScrollView(.vertical,showsIndicators: false) {
                 LazyVStack(spacing: 3) {
                 ForEach(Array(availability.slots.enumerated()), id: \.offset) { index, slot in
                 availabilityTimeSlot(slot)
                 }
                 }
                 .padding(0)
                 }.padding(0)
                 */
                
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
    }*/
    func availability(_ index: Int,_ availability: Availability) -> some View {
        return VStack(spacing: 0) {
            VStack(alignment: .center, spacing: 0) {
                HStack {
                    Text(availability.day)
                        .font(MeiFontMontserrat.semiBold(size: 14))
                        .foregroundColor(MeiColor.black)
                        .frame(alignment: .leading)
                        .lineLimit(1)
                    Spacer()
                }
                Spacer().frame(height: 7)
              
               
                VStack(spacing: 5) {
                    if selectedTimeSlotIndex == index {
                        ForEach(Array(availability.slots.enumerated()), id: \.offset) { index, slot in
                            availabilityTimeSlot(slot)
                        }
                    } else {
                        if let slot = availability.slots.first {
                            availabilityTimeSlot(slot)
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
    
    func availabilityTimeSlot(_ slot: Slot) -> some View {
        return HStack(spacing: 10) {
            Text(slot.start_time)
                .font(MeiFontMontserrat.medium(size: 13.0))
                .foregroundColor(MeiColor.gray)
            Image(.iconRightArrow4)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 13,height: 9)
            Text(slot.end_time)
                .font(MeiFontMontserrat.medium(size: 13.0))
                .foregroundColor(MeiColor.gray)
        }
    }
    
    var qualificationList: some View {
        VStack {
            HStack {
                Text(LocalizedText.my_portfolio.localized())
                    .font(MeiFontMontserrat.bold(size: 15.0))
                    .foregroundColor(MeiColor.black)
                Spacer()
                Button(action: {
                    actionQualificationSeeAll()
                }, label: {
                    Text("\(LocalizedText.see_all.localized()) (20)")
                        .font(MeiFontMontserrat.medium(size: 13.0))
                        .foregroundColor(MeiColor.red)
                })
            }
            .padding(.horizontal, 20)
            Spacer().frame(height: 14)
            ScrollView(.horizontal,showsIndicators: false) {
                LazyHStack(alignment: .top, spacing: 20) {
                    ForEach(Array(viewModel.qualifications.enumerated()), id: \.offset) { index, qualification in
                        self.qualification(1, qualification)
                    }
                }
                .padding(.trailing, 20)
            }
            .padding(.leading, 20)
        }
    }
    
    
    func qualification(_ index: Int,_ qualification: Qualification) -> some View {
        return VStack {
            VStack(spacing: 8.0, content: {
                HStack(spacing: 14.0, content: {
                    Image(.placeholderProfile)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .background(MeiColor.white)
                        .clipShape(Circle())
                        .frame(width: 77,height: 77)
                        .overlay {
                            Circle()
                                .stroke(MeiColor.red, lineWidth: 1.3)
                        }
                    VStack(alignment: .leading,spacing: nil, content: {
                        Text("Transfer Center")
                               .font(MeiFontMontserrat.semiBold(size: 15.0))
                               .foregroundColor(MeiColor.black)
                               .lineLimit(1)
                        Spacer().frame(height: 1.0)
                        Text("$10.00 / Hourly")
                               .font(MeiFontMontserrat.semiBold(size: 13.0))
                               .foregroundColor(MeiColor.red)
                               .lineLimit(1)
                        Spacer().frame(height: 7.0)
                        
                        HStack {
                            Text("Transport  |  Transfer")
                                .font(MeiFontMontserrat.medium(size: 12.0))
                                .foregroundColor(MeiColor.gray)
                                .lineLimit(1)
                            Spacer()
                            Text(LocalizedText.more___.localized())
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                   .foregroundColor(MeiColor.red)
                                   .onTapGesture {
                                       self.actionMoreButton(index, qualification)
                                   }
                        }
                    })
                })
                
            })
            .padding(EdgeInsets(top: 15, leading: 20, bottom: 20, trailing: 20))
            .clipShape(RoundedRectangle(cornerRadius: 15))
            .frame(width: 306, height: 108)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(MeiColor.lightGray, lineWidth: 1)
                )
        }
    }
    
    var myReviewList: some View {
        reviewList(title: LocalizedText.my_reviews.localized(), itemCount: 20, reviews: viewModel.reviews, isCustomer: true)
    }
    
    var customerReviewList: some View {
        reviewList(title: LocalizedText.reviews_as_customer.localized(), itemCount: 20, reviews: viewModel.reviews, isCustomer: true)
    }
    
    var supplierReviewList: some View {
        reviewList(title: LocalizedText.reviews_as_supplier.localized(), itemCount: 20, reviews: viewModel.reviews, isCustomer: false)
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
                    Text("\(LocalizedText.see_all.localized()) (20)")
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
                    Image(.placeholderProfile)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .background(MeiColor.white)
                        .clipShape(Circle())
                        .frame(width: 56,height: 56)
//                        .overlay {
//                            Circle()
//                                .stroke(MeiColor.white, lineWidth: 3.0)
//                        }
                        .shadow(color: MeiColor.black.opacity(0.13), radius: 4, x: 0, y: 0)
                    VStack(spacing: 3, content: {
                        HStack {
                            Text("Johny Mira")
                                   .font(MeiFontMontserrat.semiBold(size: 15.0))
                                   .foregroundColor(MeiColor.black)
                                   .lineLimit(1)
                            Spacer()
                        }
                        HStack {
                            HStack(spacing: 2, content: {
                                ForEach(0..<5) { item in
                                    Image(.iconFilledStar)
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 11,height: 11)
                                }
                            })
                            Text("5.0")
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                   .foregroundColor(MeiColor.gray)
                                   .lineLimit(1)
                            Spacer()
                        }
                    })
                })
                Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pellentesque et ligula.")
                    .font(MeiFontMontserrat.medium(size: 13.0))
                       .foregroundColor(MeiColor.gray)
            })
            .padding(EdgeInsets(top: 15, leading: 20, bottom: 20, trailing: 20))
            .clipShape(RoundedRectangle(cornerRadius: 15))
            .frame(width: 307, height: 133)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(MeiColor.lightGray, lineWidth: 1)
                )
        }
    }
    
    //MARK: Action
    
    func actionSettingButton() {
//        self.isActiveSettingView = true
//        Prefs.shared.isDeviceToken = ""
        self.isActiveSettingsView = true
    }
    
    func actionShareButton() {
        //test
//        isCustomerAccount.toggle()
    }
    
    func actionBusinessInfoButton() {
        self.isActiveSupplierAddBusinessInformationView = true
    }
    
    func actionBecomeASupplierButton() {
        self.isActiveSupplierAddInformationView = true
    }
    
    func actionPersonalInfoButton() {
       
    }
    
    func actionQualificationSeeAll() {
        self.isActiveQualificationView = true
    }
    
    func actionCustomerReviews() {
        self.isActiveCustomerReviewView = true
    }
    func actionSupplierReviews() {
        self.isActiveSupplierReviewView = true
    }
    
    //this function called when login button on tapped.
    func actionLoginButton() {
        //navigate to Login screen
        debugPrint("action Login")
//        viewModel.callLoginApi { status in
//            self.isActiveLoginView = status
//        }
        Prefs.shared.isAccessToken = ""
        Prefs.shared.isAccessTokenType = ""
//        self.isActiveLoginView = true
        appRootManager.currentRoot = .authentication
//        dismiss()
    }
    
    func actionMoreButton(_ index: Int,_ supplierService: Qualification) {
        self.showingCategorySubcategoryDetail = true
    }
  
}


#Preview {
    AccountView()
}
