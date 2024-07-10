//
//  PersonalDetailView.swift
//  MEI
//
//  Created by Visions  IOS on 10/07/24.
//

import SwiftUI

struct PersonalDetailView: View {
    
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel = PersonalDetailViewModel()
    @State private var showingAlert = false
    @State private var isActiveHomeView = false

    
    //MARK: View
    var body: some View {
        //ContentView
        ZStack {
            GeometryReader{ gr_main in
                ScrollView {
                    VStack(spacing: 0, content: {
                        //TopView : back button view
                        HStack {
                            Image(.iconBack)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 6, height: 11)
                            Spacer()
                        }
                        .frame(height: 21, alignment: Alignment.leading)
                        .onTapGesture {
                            actionBack()
                        }
                        .padding(20)
                        Spacer()
                            .frame(height: 66.0)
                        //SignupView : title and subtitle
                        Text(LocalizedText.personal_details)
                            .font(MeiFontMontserrat.extraBold(size: 22))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 30.0)
                        Spacer().frame(height: 6.0)
                        TitleUnderlineView()
                        Spacer().frame(height: 15.0)
                        Text(LocalizedText.fill_your_personal_details)
                            .font(MeiFontMontserrat.medium(size: 15.0))
                            .foregroundColor(MeiColor.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 30.0)
                        //input fields : email and password
                        //                GeometryReader(content: { centerProxy in
                        VStack {
                            Spacer()
                                .frame(height: 120.0)
                            VStack(spacing: 29.0) {
                                //first_name
                                TextFieldWithIconButtons(
                                    titleIcon: Image(.iconUser),
                                    frameTitleIcon: CGSize(width: 14.3, height: 11),
                                    title: LocalizedText.first_name.uppercased(),
                                    text: $viewModel.firstName,
                                    placeholder: LocalizedText.enter_first_name
                                )
                                //last_name
                                TextFieldWithIconButtons(
                                    titleIcon: Image(.iconUser),
                                    frameTitleIcon: CGSize(width: 14.3, height: 11),
                                    title: LocalizedText.last_name.uppercased(),
                                    text: $viewModel.lastName,
                                    placeholder: LocalizedText.enter_last_name
                                )
                                //company_name
                                TextFieldWithIconButtons(
                                    titleIcon: Image(.iconCompany),
                                    frameTitleIcon: CGSize(width: 14.3, height: 11),
                                    title: LocalizedText.company_name.uppercased(),
                                    text: $viewModel.companyName,
                                    placeholder: LocalizedText.enter_company_name
                                )
                                //address
                                TextFieldWithIconButtons(
                                    titleIcon: Image(.iconAddress),
                                    frameTitleIcon: CGSize(width: 14.3, height: 11),
                                    title: LocalizedText.address.uppercased(),
                                    text: $viewModel.address,
                                    placeholder: LocalizedText.select_address
                                )
                                //apartment
                                TextFieldWithIconButtons(
                                    titleIcon: Image(.iconApartmentzone),
                                    frameTitleIcon: CGSize(width: 14.3, height: 11),
                                    title: LocalizedText.apartmentzone.uppercased(),
                                    text: $viewModel.apartmentzone,
                                    placeholder: LocalizedText.enter_apartment_zone
                                )
                                //additional_direction
                                TextFieldWithIconButtons(
                                    titleIcon: Image(.iconInfo),
                                    frameTitleIcon: CGSize(width: 14.3, height: 11),
                                    title: LocalizedText.additional_direction.uppercased(),
                                    text: $viewModel.additionalDirection,
                                    placeholder: LocalizedText.enter_directions
                                )
                                //city
                                TextFieldWithIconButtons(
                                    titleIcon: Image(.iconCity),
                                    frameTitleIcon: CGSize(width: 14.3, height: 11),
                                    title: LocalizedText.city.uppercased(),
                                    text: $viewModel.city,
                                    placeholder: LocalizedText.enter_city
                                )
                            }
                            .padding(.horizontal,20.0)
                            Spacer()
                                .frame(minHeight: 100.0)
                        }
                        //                    .frame(height: centerProxy.size.height)
                        //
                        //                })
                        VStack(spacing: 0.0) {
                            Button {
                                actionSaveButton()
                            } label: {
                                Text(LocalizedText.save.uppercased())
                                    .font(MeiFontMontserrat.extraBold(size: 16.0))
                                    .foregroundColor(MeiColor.white)
                            }
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(LinearGradient.buttonGradient)
                            .clipShape(RoundedRectangle(cornerRadius: 7.0))
                            .alert(isPresented: $showingAlert) {
                                Alert(title: Text(LocalizedText.alert.capitalized), message: Text(viewModel.alertMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.uppercased())))
                                    }
                        }
                        .padding(20.0)
                    })
                    .navigationBarHidden(true)
                    .frame(minHeight: gr_main.size.height)
                }
            }
        }
        
    }
    
    //MARK: Function
  
    
    //MARK: Action
    
    //this function called when skip button onTapGesture call
    func actionBack() {
        //back to previous view
        debugPrint("action back")
        self.dismiss()
    }
    //this function called when save button on tapped.
    func actionSaveButton() {
        debugPrint("action save button")
        if (viewModel.validate() == true) {
            //navigate to Home screen
            self.isActiveHomeView = true
        } else {
            self.showingAlert = true
        }
    }
    
}

#Preview {
    PersonalDetailView()
}
