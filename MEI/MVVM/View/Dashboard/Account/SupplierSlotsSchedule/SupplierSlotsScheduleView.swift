//
//  SupplierSlotsScheduleView.swift
//  MEI
//
//  Created by Visions  IOS on 23/07/24.
//

import SwiftUI

struct SupplierSlotsScheduleView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appRootManager: AppRootManager
    @EnvironmentObject var appData: AppData
    @StateObject var viewModel = SupplierSlotScheduleViewModel()
//    @State private var showDatePicker1 = false
    @State var selectedDataIndex: Int?
    @State private var isActivePaymentView: Bool = false
    var dateClosedRange: ClosedRange<Date> = {
        let startDate = Calendar.current.date(bySettingHour: 0, minute: 0, second: 0, of: Date())!
        let endDate = Calendar.current.date(bySettingHour: 23, minute: 59, second: 59, of: Date())!
        return startDate...endDate
    }()
    
    @State private var updateSchedule: Bool = false
    @State var isBusinessInfoFlow: Bool = false
    
    @Binding var hasDirectAccess: Bool
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
//                if isBusinessInfoFlow == false {
//                    NavigationLink(destination: PaymentView(), isActive: $isActivePaymentView) {
//                        EmptyView()
//                    }
//                }
//                supplierSlotsScheduleHeaderView
//                ScrollView(showsIndicators: false) {
//                    VStack(spacing:20) {
//                        supplierSlotsScheduleSubHeaderView
//                        getDaysDataMainView
//                    }
//                }
//                .refreshable {
//                    viewModel.getSchedulesApiHit()
//                }
//                supplierSlotScheduleNextBottomButton
                
                if #available(iOS 16.0, *) {
                    mainView
                        .navigationDestination(isPresented: $isActivePaymentView) {
                            PaymentView()
                        }
                } else {
                    if isBusinessInfoFlow == false {
                        NavigationLink(destination: PaymentView(), isActive: $isActivePaymentView) {
                            EmptyView()
                        }
                    }
                    mainView
                }
                
            }.task {
                viewModel.getSchedulesApiHit()
            }
            .onAppear {
                updateSchedule = false
            }
            .alert(isPresented: $viewModel.showingAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.alertMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())) {
                    if updateSchedule {
                        if hasDirectAccess {
                            gotoDashboardView()
                        } else {
                            isActivePaymentView = updateSchedule
                        }
                    } else {
                        if isBusinessInfoFlow == true {
                            gotoDashboardView()
                        }
                    }
                })
            }
            .navigationBarHidden(true)
            .padding(0)
            if viewModel.isLoading {
                SpinnerView()
            }
        }
    }
    
    private func gotoDashboardView() {
        appData.selectedTab = .account
        if appRootManager.currentRoot == .dashboard {
            appRootManager.currentRoot = .showDashboard
        } else {
            appRootManager.currentRoot = .dashboard
        }
    }
    
    private var mainView: some View {
        VStack(spacing: 0) {
            supplierSlotsScheduleHeaderView
            ScrollView(showsIndicators: false) {
                VStack(spacing:20) {
                    supplierSlotsScheduleSubHeaderView
                    getDaysDataMainView
                }
            }
            .refreshable {
                viewModel.getSchedulesApiHit()
            }
            supplierSlotScheduleNextBottomButton
        }
    }
    
    var supplierSlotsScheduleHeaderView: some View {
        HStack(spacing: 0.0) {
                Button {
                    actionBackButton()
                } label: {
                    Image(.iconBack)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 8, height: 13)
                }
                .frame(width: 20)
                Text(LocalizedText.form_your_schedule.localized())
                    .font(MeiFontMontserrat.bold(size: 16))
                    .foregroundColor(MeiColor.black)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.trailing, 20)
                    .lineLimit(1)
            }
            .padding(.horizontal,20)
            .frame(height: 61)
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
    
    var getDaysDataMainView: some View {
        ForEach(0..<viewModel.schedulesDaysArr.count, id:\.self) { index in
            ZStack {
                RoundedRectangle(cornerRadius: 15)
                    .shadow(color: MeiColor.black.opacity(0.08), radius: 6, x: 0, y: 0)
                VStack {
                    HStack{
                        Text(viewModel.schedulesDaysArr[index].day_name ?? "")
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
                            
                            Toggle("", isOn: $viewModel.schedulesDaysArr[index].day_on)
                                .tint(MeiColor.green)
                                .frame(width:50, height: 30).onChange(of: viewModel.schedulesDaysArr[index].day_on) { newValue in
                                    // ADD TIME SLOT OR ON TIME SLOT MAIN
                                    viewModel.toggleMainDaySchedule(mainIndex: index)
                                }
                        }
                    }
                    
                    if viewModel.schedulesDaysArr[index].day_on {
                        ForEach(Array($viewModel.schedulesDaysArr[index].schedules.enumerated()), id: \.offset) {
                            indexInside, $item in
                            HStack(spacing:10) {
                                Button {
                                    
                                } label: {
                                    HStack(spacing:4){
                                        ZStack {
                                            // START TIME
                                            DatePicker( "Select Time", selection: $item.start_date, in: dateClosedRange, displayedComponents: [.hourAndMinute] ) .labelsHidden() .environment(\.locale, Locale(identifier: "en_GB")) // Sets to 24-hour format
                                                .accentColor(.clear)
                                                .background(.clear)
                                                .labelsHidden()
                                                .padding(.horizontal,0)
                                                .id(item.start_date)
                                            
                                                .overlay {
                                                        ZStack {
                                                            Color.white
                                                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                                                .cornerRadius(4)
                                                            HStack {
                                                                Text(formatedDateTo24String(item.start_date))
                                                                    .font(MeiFontMontserrat.medium(size: 13))
                                                                    .foregroundColor(MeiColor.gray)
                                                                Image(.iconDown)
                                                                    .renderingMode(.template)
                                                                    .aspectRatio(contentMode: .fit)
                                                                    .tint(MeiColor.gray)
                                                                    .frame(width: 9,height:4)
                                                            }
                                                        }
                                                        .allowsHitTesting(false)
                                                    }


                                                .onChange(of:  item.start_date) { newDate in
                                                    //                                                    print("selectedDate: \(selectedDate1)")
                                                    print("newDate: \(newDate)")
                                                    let dateFormatter = DateFormatter()
                                                    dateFormatter.dateFormat = "HH:mm"
                                                    item.start_time = dateFormatter.string(from: newDate)
//                                                    if item.start_time > item.end_time {
//                                                        viewModel.alertMessage = LocalizedAlertText.start_time_must_be_before_end_time
//                                                        viewModel.showingAlert = true
//                                                    }
                                                }
                                                .onAppear {
                                                    let dateFormatter = DateFormatter()
                                                    dateFormatter.dateFormat = "HH:mm"
                                                    item.start_time = dateFormatter.string(from: item.start_date)
                                                }
                                        }.background(.clear)
//                                        Image(.iconDown)
//                                            .renderingMode(.template)
//                                            .aspectRatio(contentMode: .fit)
//                                            .tint(MeiColor.gray)
//                                            .frame(width: 9,height:4)
                                    }
                                }
                                Image(.iconRightArrow2)
                                    .frame(width: 17, height: 9)
                                Button {
                                    
                                } label: {
                                    HStack(spacing:4){
//                                        let startDate = Calendar.current.date(bySettingHour: 0, minute: 0, second: 0, of: Date())!
                                        let endDate = Calendar.current.date(bySettingHour: 23, minute: 59, second: 59, of: Date())!
                                        let closedRange = (item.start_date.addingTimeInterval(60))...endDate
                                        // END TIME
                                        DatePicker("Select Time", selection: $item.end_date, in: closedRange, displayedComponents: [.hourAndMinute]) .labelsHidden() .environment(\.locale, Locale(identifier: "en_GB")) // Sets to 24-hour format
                                            .accentColor(.clear)
                                            .background(.clear)
                                            .labelsHidden()
                                            .padding(.horizontal,0)
                                            .id(item.end_date)
                                        
                                            .overlay {
                                                    ZStack {
                                                        Color.white
                                                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                                                            .cornerRadius(4)
                                                        HStack{
                                                            Text(formatedDateTo24String(item.end_date))
                                                                .font(MeiFontMontserrat.medium(size: 13))
                                                                .foregroundColor(MeiColor.gray)
                                                            Image(.iconDown)
                                                                .renderingMode(.template)
                                                                .aspectRatio(contentMode: .fit)
                                                                .tint(MeiColor.gray)
                                                                .frame(width: 9,height:4)
                                                        }
                                                    }
                                                    .allowsHitTesting(false)
                                                }
                                        
                                        //                                            .onChange(of: item.end_date) { newDate in
                                        ////                                                    print("selectedDate: \(selectedDate1)")
                                        //                                                print("newDate: \(newDate)")
                                        //                                            }
                                            .onChange(of:  item.end_date) { newDate in
                                                //                                                    print("selectedDate: \(selectedDate1)")
                                                print("newDate: \(newDate)")
                                                let dateFormatter = DateFormatter()
                                                dateFormatter.dateFormat = "HH:mm"
                                                item.end_time = dateFormatter.string(from: newDate)
                                                
//                                                if item.start_time > item.end_time {
//                                                    viewModel.alertMessage = LocalizedAlertText.start_time_must_be_before_end_time
//                                                    viewModel.showingAlert = true
//                                                }
                                            }
                                            .onAppear{
                                                let dateFormatter = DateFormatter()
                                                dateFormatter.dateFormat = "HH:mm"
                                                item.end_time = dateFormatter.string(from: item.end_date)
                                            }
                                        //                                            Text(item.end_time ?? "08:00")
                                        //                                                .font(MeiFontMontserrat.medium(size: 13))
                                        //                                                .foregroundColor(MeiColor.gray)
//                                        Image(.iconDown)
//                                            .renderingMode(.template)
//                                            .aspectRatio(contentMode: .fit)
//                                            .tint(MeiColor.gray)
//                                            .frame(width: 9,height:4)
                                    }
                                }
                                if indexInside == viewModel.schedulesDaysArr[index].schedules.count - 1 {
                                    Button {
                                        if viewModel.schedulesDaysArr.count > 1 {
                                            viewModel.checkAndAddInsideSchedule(mainIndex: index)
                                        }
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
                                if indexInside != 0 || viewModel.schedulesDaysArr[index].schedules.count > 1 {
                                    ZStack{
                                        RoundedRectangle(cornerRadius: 5)
                                            .shadow(color: MeiColor.black.opacity(0.25),radius: 5)
                                        Button {
                                            viewModel.removeInsideScheduleIn(mainIndex: index, indexInside: indexInside)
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
                                }
                                
                                ZStack {
                                    RoundedRectangle(cornerRadius: 25.0)
                                        .frame(width:50, height: 30)
                                        .background(.black)
                                        .cornerRadius(25)
                                        .offset(x:5)
                                    Toggle("", isOn: $item.availability)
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
                .overlay(
                    RoundedRectangle(cornerRadius: 15)
                        .stroke(MeiColor.lightGray, lineWidth: 1)
                    )
            }
            .padding(.horizontal, 20)
        }
    }
    
    var supplierSlotScheduleNextBottomButton: some View {
        Button {
            if isBusinessInfoFlow {
            
                actionSaveButton()
            } else {
                actionNextButton()
            }
        } label: {
            Text(isBusinessInfoFlow ? LocalizedText.save.localized().uppercased() : LocalizedText.next.localized().uppercased())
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
        debugPrint("supplier slots schedule: action back button")
        self.dismiss()
    }
    //this function called when next button on tapped.
    func actionNextButton() {
        debugPrint("supplier slots schedule: action next button")
        if viewModel.validation() {
            viewModel.postScheduleData { status in
                updateSchedule = status
                viewModel.showingAlert = true
            }
        }
    }
    
    func actionSaveButton() {
        debugPrint("supplier slots schedule: action save button")
        if viewModel.validation() {
            viewModel.postScheduleData { status in
                viewModel.showingAlert = true
            }
        }
    }
    
}

//#Preview {
//    SupplierSlotsScheduleView(hasDirectAccess: .constant(true))
//}
