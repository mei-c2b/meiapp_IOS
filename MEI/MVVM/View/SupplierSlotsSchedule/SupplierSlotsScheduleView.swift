//
//  SupplierSlotsScheduleView.swift
//  MEI
//
//  Created by Visions  IOS on 23/07/24.
//

import SwiftUI

struct SupplierSlotsScheduleView: View {
    @Environment(\.dismiss) var dismiss
    @State var istoggle: Bool = false
    @State var data = [2,4,6,7,8,9,0]
    @State var selectedDataIndex: Int?
    @State private var isActivePaymentView: Bool = false
    
    @ObservedObject var viewModel = SupplierSlotScheduleViewModel()
    
    var body: some View {
        VStack(spacing: 0) {
            NavigationLink(destination: PaymentView(), isActive: $isActivePaymentView) {
                EmptyView()
            }
            supplierSlotsScheduleHeaderView
            ScrollView {
                VStack(spacing:20) {
                    supplierSlotsScheduleSubHeaderView
                    supplierSlotsScheduleList
                }
            }
            supplierSlotScheduleNextBottomButton
        }
        .navigationBarHidden(true)
        .padding(0)
    }
    
    var supplierSlotsScheduleHeaderView: some View {
        VStack {
            HStack(spacing: 20) {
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
                Text(LocalizedText.form_your_schedule.localized())
                    .font(MeiFontMontserrat.bold(size: 16))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal, 20)
                    .lineLimit(1)
                Spacer()
               Spacer()
                    .frame(width: 20)
                
            }
            .frame(height: 21)
            .padding(20)
        }
    }
    
    var supplierSlotsScheduleSubHeaderView: some View {
        HStack {
            Text(LocalizedText.work_in_the_time_slots_that_are_most_convenient_for_you.localized())
                .font(MeiFontMontserrat.medium(size: 15.0))
                .foregroundColor(MeiColor.gray)
            Spacer()
        }
        .padding(.horizontal,20)
        .padding(.top,10)
    }
    
    var supplierSlotsScheduleList: some View {
        ForEach(0..<data.count, id:\.self) { index in
            if selectedDataIndex == index {
                supplierSlotSchedule()
            } else {
                supplierSlotSchedule()
            }
        }
    }
    
    func supplierSlotSchedule() -> some View {
        return 
        VStack {
            ZStack {
                RoundedRectangle(cornerRadius: 15)
                    .shadow(color: MeiColor.gray, radius: 4, x: 0, y: 0)
                VStack {
                    HStack{
                        Text(LocalizedText.monday.localized())
                            .font(MeiFontMontserrat.semiBold(size: 15.0))
                            .foregroundColor(MeiColor.black)
                        Spacer()
                        Text(LocalizedText.day_on_off.localized())
                            .font(MeiFontMontserrat.medium(size: 11.0))
                            .foregroundColor(MeiColor.gray)
                        ZStack {
                            RoundedRectangle(cornerRadius: 25.0)
                                .frame(width:50, height: 30)
                                .background(.black)
                                .cornerRadius(25)
                                .offset(x:5)
                            Toggle("", isOn: $istoggle)
                                .tint(MeiColor.green)
                                .frame(width:50, height: 30)
                        }
                    }
                    if istoggle {
                        ForEach(0..<2, id:\.self) { index in
                            HStack(spacing:10) {
                                Button {
                                    
                                } label: {
                                    HStack(spacing:4){
                                        Text("08:00")
                                            .font(MeiFontMontserrat.medium(size: 13))
                                            .foregroundColor(MeiColor.gray)
                                        Image(.iconDown)
                                            .renderingMode(.template)
                                            .aspectRatio(contentMode: .fit)
                                            .tint(MeiColor.gray)
                                            .frame(width: 9,height:4)
                                    }
                                }
                                Image(.iconRightArrow2)
                                    .frame(width: 17, height: 9)
                                Button {
                                    
                                } label: {
                                    HStack(spacing:4){
                                        Text("08:00")
                                            .font(MeiFontMontserrat.medium(size: 13))
                                            .foregroundColor(MeiColor.gray)
                                        Image(.iconDown)
                                            .renderingMode(.template)
                                            .aspectRatio(contentMode: .fit)
                                            .tint(MeiColor.gray)
                                            .frame(width: 9,height:4)
                                    }
                                }
                                if index == 1 {
                                    Button {
                                        //add supplier service category and subcategory action
                                        //                                    actionAddIconButton()
                                    } label: {
                                        Image(.iconAdd2)
                                            .frame(width: 9.12, height: 9.12)
                                            .aspectRatio(contentMode: .fit)
                                    }
                                    .frame(width: 19, height: 19)
                                    .background(MeiColor.red)
                                    .cornerRadius(5)
                                }
                                Spacer()
                                ZStack{
                                    RoundedRectangle(cornerRadius: 5)
                                        .shadow(color: MeiColor.black.opacity(0.25),radius: 5)
                                    Button {
                                        //add supplier service category and subcategory action
    //                                    actionAddIconButton()
                                    } label: {
                                        Image(.iconClose)
                                            .frame(width: 9.12, height: 9.12)
                                            .aspectRatio(contentMode: .fit)
                                    }
                                    .frame(width: 19, height: 19)
                                    .background(MeiColor.white)
                                    .cornerRadius(5)
                                }
                                .frame(width: 19, height: 19)
                                ZStack {
                                    RoundedRectangle(cornerRadius: 25.0)
                                        .frame(width:50, height: 30)
                                        .background(.black)
                                        .cornerRadius(25)
                                        .offset(x:5)
                                    Toggle("", isOn: $istoggle)
                                        .tint(MeiColor.green)
                                        .frame(width:50, height: 30)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 15)
                .padding(.vertical, 7)
                .background(MeiColor.white)
                .cornerRadius(15.0)
            }
            .padding(.horizontal, 4)
        }
        .padding(.horizontal,16)
    }
    
    var supplierSlotScheduleNextBottomButton: some View {
            Button {
                actionNextButton()
            } label: {
                Text(LocalizedText.next.localized().uppercased())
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
    //this function called when next button on tapped.
    func actionNextButton() {
        debugPrint("action next button")
        self.isActivePaymentView = true
    }
    
}

#Preview {
    SupplierSlotsScheduleView()
}
