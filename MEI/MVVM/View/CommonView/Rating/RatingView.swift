//
//  RatingView.swift
//  MEI
//
//  Created by Visions  IOS on 31/07/24.
//

import SwiftUI

struct RatingView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = RatingViewModel()
    @State var isSupplier: Bool
    @Binding var orderID: Int
    @Binding var reviewAdded: Bool
    
//    var onAddReview: ((Bool) -> Void)?
    
    var body: some View {
        ZStack {
            VStack(alignment: .center) {
                ratingHeader
                GeometryReader { geometry in
                    ScrollView {
                        VStack {
                            Spacer().frame(height: 40)
                            HStack {
                                Image(.placeholderStar)
                                    .aspectRatio(contentMode: .fit)
                            }
                            .frame(height: 114)
                            Spacer().frame(height: 60)
                            Text(LocalizedText.give_your_rating.localized())
                                .font(MeiFontMontserrat.bold(size: 15))
                                .foregroundColor(MeiColor.black)
                            Spacer().frame(height: 13)
                            HStack {
//                                RatingsView(value: viewModel.rating, spacing: 7, starSize: 24) { value in
//                                    DispatchQueue.main.async {
//                                        viewModel.rating = value
//                                    }
//                                }
                                TomRatingView(rating: $viewModel.rating, starSize: 24, starSpacing: 7)
                                    .padding(.top, 20)
                                
                            }.frame(height: 23)
                            Spacer().frame(height: 50)
                            TextEditorFieldView(text: $viewModel.textReview,placeholder: LocalizedText.your_review.localized())
                                .id(Field.reviewField)
                                .padding(.horizontal, 20)
                                .frame(height:110)
                            Spacer().frame(height: 20)
                            HStack(alignment: .top, spacing: 6) {
                                Button(action: { viewModel.isAnonymous.toggle() }) {
                                    Image(viewModel.isAnonymous ? .iconSelectedCheckbox : .iconUnselectedCheckbox)
                                        .frame(width: 15,height: 15)
                                }
                                Text(LocalizedText.post_review_as_anonymous.localized())
                                    .font(MeiFontMontserrat.medium(size: 13))
                                    .foregroundColor(MeiColor.gray)
                                Spacer()
                            }
                            .padding(.horizontal, 20)
                            Spacer()
                            postReviewBottomButton
                        }
                        .frame(height: geometry.size.height)
                    }
                }
            }
            .alert(isPresented: $viewModel.showAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
            }
            .navigationBarHidden(true)
            .onTapGesture {
                hideKeyboard()
            }
            if viewModel.isLoading {
                SpinnerView()
            }
        }
    }
    
    var ratingHeader: some View {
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
                Text(LocalizedText.rating.localized())
                    .font(MeiFontMontserrat.bold(size: 16))
                    .foregroundColor(MeiColor.black)
                Spacer()
               Spacer()
                    .frame(width: 20)
                
            }
            .frame(height: 21)
            .padding(20)
        }
    }
    
    var postReviewBottomButton: some View {
        Button {
            actionPostReviewButton()
        } label: {
            Text(LocalizedText.post_review.localized().uppercased())
                .font(MeiFontMontserrat.extraBold(size: 16.0))
                .foregroundColor(MeiColor.white)
                .frame(maxWidth: .infinity)
                .contentShape(Rectangle())
        }
        .frame(maxWidth: .infinity)
        .frame(height: 50)
        .background(LinearGradient.buttonGradient)
        .clipShape(RoundedRectangle(cornerRadius: 7.0))
        .padding(20.0)
    }
    
    //MARK: Action
    
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("action back button")
        self.dismiss()
    }
    
    func actionPostReviewButton() {
        //navigate to previous open screen
        print("action post review button")
        if viewModel.validate() {
            viewModel.createReview(isSupplier: isSupplier, orderID: orderID) { status in
//                self.onAddReview?(status)
                self.reviewAdded = status
                self.dismiss()
            }
        }
    }
}

//#Preview {
//    RatingView()
//}
