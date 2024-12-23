//
//  OnboardingView.swift
//  MEI
//
//  Created by Visions  IOS on 08/07/24.
//

import SwiftUI

struct OnboardingView: View {
    //MARK: Property
    @EnvironmentObject var appRootManager: AppRootManager
//    @State private var isActiveLoginView: Bool = false
    @State private var selectedSlideIndex: Int = 0
    @State private var slides: [(String,String, ImageResource)] = []
    @State private var isHiddenBackButton: Bool = true
//    @State private var offset = CGFloat.zero
//    @State private var scrollOffset: CGFloat = 0
    @State private var scrollDisabled: Bool = true
    
    //MARK: View
    var body: some View {
        VStack(spacing: 0.0) {
//            if #available(iOS 16.0, *) {
//                VStack{
//                    
//                }.navigationDestination(isPresented: $isActiveLoginView) {
//                    LoginView()
//                }
//            } else {
//                NavigationLink(destination: LoginView(), isActive: $isActiveLoginView){
//                    EmptyView()
//                }
//            }
            //TopView : skip button view
            skip
            //CentreView : slides and indicator view
            slideAndIndicator
            //BottomView : back button and next arrow right icon view
            slideControls
        }
        .navigationBarHidden(true)
        .onAppear{
            slides = [(LocalizedText.welcome_to_mei_app.localized(), LocalizedText.the_app_that_connects_amazing_customers_with_exceptional_suppliers.localized(), .placeholderOnboarding1),
            (LocalizedText.for_customers.localized(), LocalizedText.have_everything_you_need__Tell_us_what_you_need__where_you_need_it_and_when_you_need_it_.localized(), .placeholderOnboarding2),
            (LocalizedText.for_suppliers.localized(), LocalizedText.be_found_easily_by_your_customers_the_success_of_your_business_in_just_a_few_clicks_.localized(), .placeholderOnboarding3)]
        }
    }
    
    private var skip: some View {
        HStack(content: {
            Spacer()
            Text(LocalizedText.skip.localized())
                .font(MeiFontMontserrat.medium(size: 16.0))
            Image(.iconSkip)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 21, height: 21)
        })
        .onTapGesture {
            actionSkip()
        }
        .padding(20)
    }
    
    private var slideAndIndicator: some View {
        GeometryReader { proxy in
            VStack {
                // slides view
                ScrollViewReader { scrollReader in
                    ScrollView(.horizontal, showsIndicators: false) {
                        LazyHStack(spacing: 0.0){
                            let size = proxy.size
                            ForEach(Array(slides.enumerated()), id: \.offset) { index, slide in
                                //SlideView: image, title and subtitle
                                VStack {
                                    Image(slide.2)
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: size.width, height: 238)
                                    Spacer()
                                        .frame(height: 100)
                                    Text(slide.0)
                                        .font(MeiFontMontserrat.bold(size: 22))
                                        .multilineTextAlignment(.center)
                                        .padding(.horizontal, 70)
                                    Spacer().frame(height: 6.0)
                                    TitleUnderlineView()
                                    Spacer().frame(height: 15.0)
                                    Text(slide.1)
                                        .font(MeiFontMontserrat.medium(size: 15.0))
                                        .foregroundColor(MeiColor.gray)
                                        .multilineTextAlignment(.center)
                                        .padding(.horizontal, 70)
                                }
                                .frame(width: size.width)
                            }
                        }
                        .frame(maxHeight: .infinity)
                    }
                    .scrollDisabled(scrollDisabled)
                    // Scroll to the desired row when the @State variable changes
                    .onChange(of: selectedSlideIndex) { target in
                        withAnimation {
                            scrollReader.scrollTo(target, anchor: .center)
                        }
                    }
                }
                // indicator view
                HStack(spacing: 10) {
                    ForEach(Array(slides.enumerated()), id: \.offset) { index, slide in
                        Circle()
                            .fill(selectedSlideIndex == index ? MeiColor.slideSelected : MeiColor.slideUnselected)
                            .frame(width: 6, height: 6)
                    }
                }
                .frame(height: 38.0)
                .padding(.bottom, 48.0)
            }
            .gesture(
                DragGesture()
                    .onChanged { gesture in
                        //self.offset = gesture.translation
                    }
                    .onEnded { gesture in
                        if gesture.translation.width < 0 {
                            // Swiped left
                            // Perform actions for left swipe
                            debugPrint("Swiped left")
                            if (selectedSlideIndex < 2) {
                                actionNextButton()
                            } else {
                                debugPrint("Slide reached at the end.")
                            }
                        } else {
                            // Swiped right
                            // Perform actions for right swipe
                            debugPrint("Swiped right")
                            actionBack()
                        }
//                            self.offset = .zero
                    }
            )
            .onAppear{
                Prefs.shared.isLanguageScreen = true
                Prefs.shared.isOnboardingScreen = true
            }
        }
    }
    
    private var slideControls: some View {
        HStack(content: {
            //back button
            if (self.isHiddenBackButton == false) {
                HStack {
                    Image(.iconBack)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 6, height: 11)
                    Text(LocalizedText.back.localized())
                        .font(MeiFontMontserrat.medium(size: 16.0))
                }
                .onTapGesture {
                    actionBack()
                }
            }
            Spacer()
            //next arrow right icon
            Button(action: { actionNextButton() }, label: {
                Image(.iconRightArrow)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 10, height: 17)
            })
            .frame(width: 50, height: 50)
            .background(MeiColor.red)
            .clipShape(RoundedRectangle(cornerRadius: 7.0))
        })
        .padding(20)
    }
    
    //MARK: Action
    
    // this function called when next arrow right icon tapped
    private func actionNextButton() {
        if self.selectedSlideIndex < 2 {
            self.isHiddenBackButton = false
            self.selectedSlideIndex += 1
        } else {
            //navigate to login screen
//            self.isActiveLoginView = true
            appRootManager.currentRoot = .authentication
        }
    }
    
    //this function called when back button onTapGesture call
    private func actionBack() {
        switch self.selectedSlideIndex {
        case 0:
            DispatchQueue.main.async {
                self.isHiddenBackButton = true
            }
            break;
        case 1:
            DispatchQueue.main.async {
                self.isHiddenBackButton = true
                self.selectedSlideIndex -= 1
            }
            break;
        case 2:
            DispatchQueue.main.async {
                self.isHiddenBackButton = false
                self.selectedSlideIndex -= 1
            }
            break;
        default:
            assertionFailure("OnboardingView: actionBack -> button selectedSlideIndex not matched")
        }
    }
    
    //this function called when skip button onTapGesture call
    private func actionSkip() {
        //navigate to onboarding screen
//        self.isActiveLoginView = true
        appRootManager.currentRoot = .authentication
    }
}

#Preview {
    OnboardingView()
}


