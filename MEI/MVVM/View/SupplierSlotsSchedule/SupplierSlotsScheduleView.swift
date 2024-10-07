//
//  SupplierSlotsScheduleView.swift
//  MEI
//
//  Created by Visions  IOS on 23/07/24.
//

import SwiftUI

struct SupplierSlotsScheduleView: View {
    @Environment(\.dismiss) var dismiss
    
    var dateClosedRange: ClosedRange<Date> = {
        let startDate = Calendar.current.date(bySettingHour: 0, minute: 0, second: 0, of: Date())!
        let endDate = Calendar.current.date(bySettingHour: 23, minute: 59, second: 59, of: Date())!
        return startDate...endDate
    }()
//    var dateClosedRange: ClosedRange<Date> {
//        let min = Calendar.current.date(byAdding: .year, value: -200, to: Date())!
//        let max = Calendar.current.date(byAdding: .year, value: -18, to: Date())!
//        return min...max
//    }
    
    
//    @State private var newSelectedDate1: Date // Define a closed range for the date picker (24-hour range)

//let dateClosedRange: ClosedRange<Date> = {
//    let startDate = Calendar.current.date(bySettingHour: 0, minute: 0, second: 0, of: Date())!
//    let endDate = Calendar.current.date(bySettingHour: 23, minute: 59, second: 59, of: Date())! 
//    return startDate...endDate
//}()
//    
//    init() { // Initialize with 00:00
//        _newSelectedDate1_newSelectedDate1 = State(initialValue: Calendar.current.date(bySettingHour: 0, minute: 0, second: 0, of: Date())!)
//        _newSelectedDate2 = State(initialValue: Calendar.current.date(bySettingHour: 23, minute: 59, second: 0, of: Date())!)
//    }
    
    
//    @State var istoggle: Bool = false
    @State var data = [2,4,6,7,8,9,0]
    @State var selectedDataIndex: Int?
    @State private var isActivePaymentView: Bool = false
    @StateObject var viewModel = SupplierSlotScheduleViewModel()
        
    
//    @State private var selectedDate1 = Date()
    @State private var showDatePicker1 = false
    
//    @State private var newSelectedDate1 = Date()
//    @State private var newSelectedDate2 = Date()
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                NavigationLink(destination: PaymentView(), isActive: $isActivePaymentView) {
                    EmptyView()
                }
                supplierSlotsScheduleHeaderView
                ScrollView {
                    VStack(spacing:20) {
                        supplierSlotsScheduleSubHeaderView
                        getDaysDataMainView
                    }
                }
                supplierSlotScheduleNextBottomButton
            }.task {
                viewModel.getSchedulesApiHit()
            }
            .alert(isPresented: $viewModel.showingAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.alertMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
            }
            .navigationBarHidden(true)
            .padding(0)
            if viewModel.isLoading {
                SpinnerView()
            }
            
        }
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
    
    var getDaysDataMainView: some View {
        ForEach(0..<viewModel.schedulesDaysArr.count, id:\.self) { index in
                ZStack {
                    RoundedRectangle(cornerRadius: 15)
                        .shadow(color: MeiColor.gray, radius: 4, x: 0, y: 0)
                    VStack {
                        HStack{
//                            Text(LocalizedText.monday.localized())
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
//                                        /*viewModel.schedulesDaysArr[index].day_on = viewModel.schedulesDaysArr[index*/].day_on.toggle()
                                    }
                                
                                
                            }
                        }
                        
                        if viewModel.schedulesDaysArr[index].day_on {
                            ForEach(Array($viewModel.schedulesDaysArr[index].schedules.enumerated()), id: \.offset) {
                                indexInside, $item in
//                            ForEach(0..<(viewModel.schedulesDaysArr[index].schedules.count) , id:\.self) { indexInside in
                                HStack(spacing:10) {
                                    Button {
    
                                    } label: {
                                        HStack(spacing:4){
                                            
                                            ZStack {
                                                
//                                                DatePicker(
//                                                    item.start_time ?? "00:00",
//                                                    selection: $newSelectedDate1, in: dateClosedRange,
//                                                    displayedComponents: [.hourAndMinute]
//                                                )
//                                                DatePicker(
//                                                    item.start_time ?? "00:00",
//                                                    selection: $newSelectedDate1, in: dateClosedRange,
//                                                    displayedComponents: [.hourAndMinute]
//                                                )
                                                // START TIME
                                                DatePicker( "Select Time", selection: $item.start_date, in: dateClosedRange, displayedComponents: [.hourAndMinute] ) .labelsHidden() .environment(\.locale, Locale(identifier: "en_GB")) // Sets to 24-hour format
                                                .accentColor(.clear)
                                                .background(.clear)
                                                .labelsHidden()
                                                .padding(.horizontal,0)
                                                .id(item.start_date)
                                                .onChange(of:  item.start_date) { newDate in
//                                                    print("selectedDate: \(selectedDate1)")
                                                    print("newDate: \(newDate)")
                                                    let dateFormatter = DateFormatter()
                                                     dateFormatter.dateFormat = "HH:mm"
                                                    item.start_time = dateFormatter.string(from: newDate)
                                                }
                                                .onAppear {
                                                    let dateFormatter = DateFormatter()
                                                     dateFormatter.dateFormat = "HH:mm"
                                                    item.start_time = dateFormatter.string(from: item.start_date)
                                                }
                                            }.background(.clear)
                                            
//                                            Text(item.start_time ?? "0:0")
//                                                .font(MeiFontMontserrat.medium(size: 13))
//                                                .foregroundColor(MeiColor.gray).onTapGesture
//                                            {
//                                                showDatePicker1 = true
//                                                print("showDatePicker1 is \(showDatePicker1)")
//                                            }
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
                                            // END TIME
                                            DatePicker( "Select Time", selection: $item.end_date, in: dateClosedRange, displayedComponents: [.hourAndMinute] ) .labelsHidden() .environment(\.locale, Locale(identifier: "en_GB")) // Sets to 24-hour format
                                            .accentColor(.clear)
                                            .background(.clear)
                                            .labelsHidden()
                                            .padding(.horizontal,0)
                                            .id(item.end_date)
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
                                            }
                                            .onAppear{
                                                let dateFormatter = DateFormatter()
                                                 dateFormatter.dateFormat = "HH:mm"
                                                item.end_time = dateFormatter.string(from: item.end_date)
                                            }
//                                            Text(item.end_time ?? "08:00")
//                                                .font(MeiFontMontserrat.medium(size: 13))
//                                                .foregroundColor(MeiColor.gray)
                                            Image(.iconDown)
                                                .renderingMode(.template)
                                                .aspectRatio(contentMode: .fit)
                                                .tint(MeiColor.gray)
                                                .frame(width: 9,height:4)
                                        }
                                    }
                                    if indexInside == viewModel.schedulesDaysArr[index].schedules.count - 1 {
                                        Button {
                                            
                                            if viewModel.schedulesDaysArr.count > 1 {
                                                
//                                                var scheduleInsideArrayObject = viewModel.schedulesDaysArr[index]
//                                                
//                                                if Double("\(scheduleInsideArrayObject.start_date)".replacingOccurrences(of: ":", with: ".")) > Double("\(scheduleInsideArrayObject.end_date)".replacingOccurrences(of: ":", with: "."))
//                                                {
//                                                    // SHOW ALERT HERE
//                                                    print("SHOW ALERT HERE START DATE CAN NOT BE LESS THAN END DATE")
//                                                }
//                                                else {
                                                    viewModel.checkAndAddInsideSchedule(mainIndex: index)
//                                                }
                                            }
                                            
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
                                    
                                    if indexInside != 0 || viewModel.schedulesDaysArr[index].schedules.count > 1 {
                                        ZStack{
                                            RoundedRectangle(cornerRadius: 5)
                                                .shadow(color: MeiColor.black.opacity(0.25),radius: 5)
                                            Button {
                                                
                                                viewModel.removeInsideScheduleIn(mainIndex: index, indexInside: indexInside)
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
                    

                }
                .padding(.horizontal, 4)
            }
            
            
    }
    
//    var supplierSlotSchedule: some View {
//         
//        VStack {
//            ZStack {
//                RoundedRectangle(cornerRadius: 15)
//                    .shadow(color: MeiColor.gray, radius: 4, x: 0, y: 0)
//                VStack {
//                    HStack{
//                        Text(LocalizedText.monday.localized())
//                            .font(MeiFontMontserrat.semiBold(size: 15.0))
//                            .foregroundColor(MeiColor.black)
//                        Spacer()
//                        Text(LocalizedText.day_on_off.localized())
//                            .font(MeiFontMontserrat.medium(size: 11.0))
//                            .foregroundColor(MeiColor.gray)
//                        ZStack {
//                            RoundedRectangle(cornerRadius: 25.0)
//                                .frame(width:50, height: 30)
//                                .background(.black)
//                                .cornerRadius(25)
//                                .offset(x:5)
//                            Toggle("", isOn: $istoggle)
//                                .tint(MeiColor.green)
//                                .frame(width:50, height: 30)
//                        }
//                    }
////                    if istoggle {
////                    ForEach(0..<viewModel.schedulesDaysArr.count, id:\.self) { index in
////                            HStack(spacing:10) {
////                                Button {
////                                    
////                                } label: {
////                                    HStack(spacing:4){
////                                        Text("08:00")
////                                            .font(MeiFontMontserrat.medium(size: 13))
////                                            .foregroundColor(MeiColor.gray)
////                                        Image(.iconDown)
////                                            .renderingMode(.template)
////                                            .aspectRatio(contentMode: .fit)
////                                            .tint(MeiColor.gray)
////                                            .frame(width: 9,height:4)
////                                    }
////                                }
////                                Image(.iconRightArrow2)
////                                    .frame(width: 17, height: 9)
////                                Button {
////                                    
////                                } label: {
////                                    HStack(spacing:4){
////                                        Text("08:00")
////                                            .font(MeiFontMontserrat.medium(size: 13))
////                                            .foregroundColor(MeiColor.gray)
////                                        Image(.iconDown)
////                                            .renderingMode(.template)
////                                            .aspectRatio(contentMode: .fit)
////                                            .tint(MeiColor.gray)
////                                            .frame(width: 9,height:4)
////                                    }
////                                }
////                                if index == 1 {
////                                    Button {
////                                        //add supplier service category and subcategory action
////                                        //                                    actionAddIconButton()
////                                    } label: {
////                                        Image(.iconAdd2)
////                                            .frame(width: 9.12, height: 9.12)
////                                            .aspectRatio(contentMode: .fit)
////                                    }
////                                    .frame(width: 19, height: 19)
////                                    .background(MeiColor.red)
////                                    .cornerRadius(5)
////                                }
////                                Spacer()
////                                ZStack{
////                                    RoundedRectangle(cornerRadius: 5)
////                                        .shadow(color: MeiColor.black.opacity(0.25),radius: 5)
////                                    Button {
////                                        //add supplier service category and subcategory action
////    //                                    actionAddIconButton()
////                                    } label: {
////                                        Image(.iconClose)
////                                            .frame(width: 9.12, height: 9.12)
////                                            .aspectRatio(contentMode: .fit)
////                                    }
////                                    .frame(width: 19, height: 19)
////                                    .background(MeiColor.white)
////                                    .cornerRadius(5)
////                                }
////                                .frame(width: 19, height: 19)
////                                ZStack {
////                                    RoundedRectangle(cornerRadius: 25.0)
////                                        .frame(width:50, height: 30)
////                                        .background(.black)
////                                        .cornerRadius(25)
////                                        .offset(x:5)
////                                    Toggle("", isOn: $istoggle)
////                                        .tint(MeiColor.green)
////                                        .frame(width:50, height: 30)
////                                }
////                            }
////                        }
////                    }
//                }
//                .padding(.horizontal, 15)
//                .padding(.vertical, 7)
//                .background(MeiColor.white)
//                .cornerRadius(15.0)
//            }
//            .padding(.horizontal, 4)
//        }
//        .padding(.horizontal,16)
//    }
    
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
//        self.isActivePaymentView = true
        
        viewModel.postScheduleData()
//        APIServices.shared.postScheduleApi(parameters: para)
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        
        formatter.dateFormat = "HH"
//        let date = dateFormatter.dateFromString(dateAsString)
        
//        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
    
}

#Preview {
    SupplierSlotsScheduleView()
}



