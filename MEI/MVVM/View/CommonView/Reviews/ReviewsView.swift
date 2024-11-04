//
//  ReviewsView.swift
//  MEI
//
//  Created by Visions  IOS on 18/07/24.
//

import SwiftUI

struct ReviewsView: View {
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = ReviewsViewModel()
    @State var isCustomerReviews: Bool = false

    //MARK: View
    
    var body: some View {
        ZStack {
            VStack(spacing:0) {
                reviewsHeaderView
                reviewSubHeaderView
                reviewsList
            }
            .navigationBarHidden(true)
            if viewModel.isLoading {
                SpinnerView()
            }
        }
    }
    
    var reviewsHeaderView: some View {
        VStack(spacing: 0) {
            HStack(spacing: 0) {
                Button { actionBackButton() } label: {
                    Image(.iconBack)
                        .renderingMode(.template)
                        .tint(MeiColor.black)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 6, height: 11)
                }
                .frame(width: 20)
                Text(LocalizedText.reviews.localized())
                    .font(MeiFontMontserrat.bold(size: 16))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal, 20)
                    .lineLimit(1)
                    .frame(maxWidth: .infinity)
                Spacer().frame(width: 20)
            }
            .padding(.horizontal,20)
        }
        .frame(height: 60)
    }
    
    
    var reviewSubHeaderView: some View {
        VStack(spacing: 0) {
            HStack(spacing: 14.0) {
                Image(.placeholderProfile)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .background(MeiColor.white)
                    .clipShape(Circle())
                    .frame(width: 74,height: 74)
                    .overlay {
                        Circle()
                            .stroke(MeiColor.red, lineWidth: 2)
                    }
                VStack(alignment: .leading, spacing:2) {
                    Text("John Doe")
                           .font(MeiFontMontserrat.bold(size: 15.0))
                           .foregroundColor(MeiColor.black)
                           .lineLimit(1)
                    Text(isCustomerReviews ? LocalizedText.supplier_reviews.localized() : LocalizedText.customer_reviews.localized())
                           .font(MeiFontMontserrat.medium(size: 13.0))
                           .foregroundColor(MeiColor.gray)
                           .lineLimit(1)
                }
                Spacer()
                HStack(spacing:2) {
                    Image(.iconFilledStar)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 11,height: 11)
                    Text("4.5")
                           .font(MeiFontMontserrat.medium(size: 13.0))
                           .foregroundColor(MeiColor.gray)
                           .lineLimit(1)
                    
                }
            }
            .padding(EdgeInsets(top: 10, leading: 20, bottom: 20, trailing: 20))
        }
    }
    
    
    var reviewsList: some View {
            VStack(spacing:0) {
                ScrollView(showsIndicators: false) {
                    LazyVGrid(columns: [GridItem(.flexible())], spacing: 20) {
                        ForEach(Array(viewModel.reviews.enumerated()), id: \.offset) { index, review in
                            self.review(index, review)
                        }
                        //Loading indicator
                         if viewModel.reviews.isEmpty == false {
                             ProgressView()
                                 .onAppear {
                                     viewModel.loadMoreItems()
                                 }
                         }
                    }
                    .padding(EdgeInsets(top: 0, leading: 20, bottom: 20, trailing: 20))
                }
                .onAppear() {
                    viewModel.callSupplierReview(isSupplier: !isCustomerReviews) { status in }
                }
                .refreshable {
                    viewModel.callSupplierReview(isSupplier: !isCustomerReviews) { status in }
                }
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
                            Text("\(review.first_name ?? "") \(review.last_name ?? "")")
                                   .font(MeiFontMontserrat.semiBold(size: 15.0))
                                   .foregroundColor(MeiColor.black)
                                   .lineLimit(1)
                            Spacer()
                            Text("15 Jan 24")
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                   .foregroundColor(MeiColor.gray)
                                   .lineLimit(1)
                                   .padding(.bottom,20)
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
            .frame(height: 133)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(MeiColor.lightGray, lineWidth: 1)
                )
        }
    }
    
    
    //MARK: Action
    
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("action back button")
        self.dismiss()
    }
    
}

#Preview {
    ReviewsView()
}
