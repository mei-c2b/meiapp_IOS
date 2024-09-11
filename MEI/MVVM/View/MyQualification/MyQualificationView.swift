//
//  MyQualificationView.swift
//  MEI
//
//  Created by Visions  IOS on 18/07/24.
//

import SwiftUI

struct MyQualificationView: View {
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = MyQualificationViewModel()
    @State private var showingCategorySubcategoryDetail: Bool = false
    //MARK: View
    
    var body: some View {
        VStack(spacing:0) {
            qualificationHeaderView
            qualificationList
        }
        .navigationBarHidden(true)
        .overlay {
            if showingCategorySubcategoryDetail == true {
                CategorySubCategoryPopView {
                    self.showingCategorySubcategoryDetail = false
                }
            }
        }
    }
    
    var qualificationHeaderView: some View {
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
                Text(LocalizedText.my_qualification.localized())
                    .font(MeiFontMontserrat.bold(size: 16))
                    .foregroundColor(MeiColor.black)
                    .lineLimit(1)
                    .frame(maxWidth: .infinity)
                Spacer().frame(width: 20)
            }
            .padding(.horizontal,20)
        }
        .frame(height: 60)
    }
    
    var qualificationList: some View {
            VStack(spacing:0) {
                ScrollView(showsIndicators: false) {
                    LazyVGrid(columns: [GridItem(.flexible())], spacing: 20) {
                        ForEach(Array(viewModel.qualifications.enumerated()), id: \.offset) { index, qualification in
                            self.qualification(index, qualification)
                        }
                    }
                    .padding(EdgeInsets(top: 10, leading: 20, bottom: 20, trailing: 20))
                }
                .onAppear() {
                    viewModel.fetchQualification()
                }
            }
    }
    
    func qualification(_ index: Int,_ qualification: Qualification) -> some View {
        return VStack {
            VStack(spacing: 8.0, content: {
                HStack(spacing: 14.0, content: {
                    VStack {
                        ZStack {
                            Image(.iconAirplane)
                                .resizable()
                                .aspectRatio(contentMode: .fit)                                .frame(width: 46,height: 33)
//                                .clipShape(Circle())
                        }
                        .frame(width: 46,height: 33)
                    }
                    .frame(width: 77, height: 77)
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
                                       actionMoreButton(index, qualification)
                                   }
                        }
                    })
                })
                
            })
            .padding(EdgeInsets(top: 15, leading: 20, bottom: 20, trailing: 20))
            .clipShape(RoundedRectangle(cornerRadius: 15))
            .frame(height: 108)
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
    
    func actionMoreButton(_ index: Int,_ supplierService: Qualification) {
        self.showingCategorySubcategoryDetail = true
    }
}

#Preview {
    MyQualificationView()
}
