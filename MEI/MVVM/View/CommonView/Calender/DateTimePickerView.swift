//
//  DateTimePickerView.swift
//  MEI
//
//  Created by Visions  IOS on 04/12/24.
//

import SwiftUI

struct DateTimePickerView: View {
    var date: Date?
    @State var selectedDate: Date = Date.now
    var onCancel: () -> Void
    var onOk: (Date) -> Void
    
    var body: some View {
        HStack {
            Spacer()
            VStack{
                Spacer()
                VStack(spacing:0.0) {
                    // Title
                    //            Text("Select Date and Time")
                    //                .font(.title)
                    //                .padding()

                    // Date and Time Picker
                    DatePicker(
                        "Select Date and Time",
                        selection: $selectedDate,
                        in: Date()...,
                        displayedComponents: [.date, .hourAndMinute]  // Show both date and time
                    )
                    .datePickerStyle(.graphical)  // Using the graphical style
                    .padding()
                    .padding(.bottom, 0.0)

                    // Display the selected date and time
                    //            Text("Selected: \(selectedDate, formatter: dateFormatter)")
                    //                .padding()
                    HStack(spacing:20.0) {
                        Button(action: {
                            debugPrint("Cancel")
                            onCancel()
                        }) {
                            Text(LocalizedText.cancel.localized())
                                .padding()
                                .font(MeiFontMontserrat.semiBold(size: 18.0))
                                .foregroundColor(MeiColor.black)
                        }
                        Spacer()
                        Button(action: {
                            debugPrint("Ok")
                            onOk(selectedDate)
                        }) {
                            Text(LocalizedText.ok.localized())
                                .padding()
                                .font(MeiFontMontserrat.semiBold(size: 18.0))
                                .foregroundColor(MeiColor.black)
                        }
                    }
                    .padding(.horizontal,10)
                    .padding(.bottom,20)
                }
                .background(.white)
                .cornerRadius(10.0)
                .padding()
                .shadow(radius: 20)
                .padding(.horizontal, 20)
                .padding(.vertical, 20)
                .transition(.scale)
                Spacer()
            }
            .onAppear{
                if let updatedDate = date {
                    selectedDate = updatedDate
                }
            }
            Spacer()
        }
        .background(Color.black.opacity(0.4).edgesIgnoringSafeArea(.all))
    }
    
    // Formatter to display the selected date in a custom format
    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter
    }
}

//#Preview {
//    DateTimePickerView(date: Date(), onCancel: {}, onOk: {_ in })
//}

