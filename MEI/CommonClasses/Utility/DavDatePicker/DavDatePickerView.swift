//
//  DavDatePickerView.swift
//  MEI
//
//  Created by Visions  IOS on 14/10/24.
//

import SwiftUI

struct DavDatePickerView: View {
    
    var dateClosedRange: ClosedRange<Date> {
        let min = Calendar.current.date(byAdding: .year, value: -200, to: Date())!
        let max = Calendar.current.date(byAdding: .year, value: -18, to: Date())!
        return min...max
    }
    @State private var placeHolderText = "Enter Your Date Of Birth…"
    @State private var showDatePicker = false
    @State private var finalSelectedDateString : String?
    @State private var selectedDate = Date()
    @State private var dob = Date()
    @State private var newSelectedDate = Date()
    let textColor: Color = .black
    
    
  
    // Sample data for the number picker (1 to 10)
       let numbers = Array(22...60).map { String($0) }
       
       // State variable to hold the selected number
       @State var selectedNumber: String = "1"
    @State var show = false
    @State var index = 0
       
       var body: some View {
           VStack {
//               DropDownMenu(options: numbers, selectedOptionIndex: $index, showDropdown: $show)
               // Fixed-width Dropdown Picker
               Picker("Select a Number", selection: $selectedNumber) {
                   ForEach(numbers, id: \.self) { number in
                       Text(number).tag(number)
                   }
               }
               .pickerStyle(MenuPickerStyle())
//               .frame(width: 100) // Set fixed width here
               .frame(maxWidth: 100, maxHeight: .infinity, alignment: .center)
                       .background(Color(UIColor.lightGray).opacity(0.4))
               .padding()
               
               // Display the selected number
               Text("Selected Number: \(selectedNumber)")
                   .padding()
                   .onTapGesture {
                       show.toggle()
                   }
           }
           .navigationTitle("Number Picker")
       }
    

    
    
//    var body: some View {
//        ZStack {
//            
//            VStack(alignment: .leading, spacing: 0) {
//                
//                VStack(alignment: .leading, spacing: 10.0){
//                    Text("Select Date")
//                        .fontWeight(.semibold)
////                        .font(Font.custom(Font.montserrat, size: 16.0))
//                        .foregroundStyle(Color.white)
//                        .padding(.all,10)
//                    Text(formatDate(newSelectedDate))
//                        .fontWeight(.semibold)
////                        .font(Font.custom(Font.montserrat, size: 32.0))
//                        .foregroundStyle(Color.white)
//                        .padding(.all,10)
//                }
//                .padding(.horizontal,15.0)
//                .padding(.top,15.0)
//                Divider().background(Color.white)
//                DatePicker(
//                    placeHolderText,
//                    selection: $newSelectedDate, in: dateClosedRange,
//                    displayedComponents: [.date]
//                )
//                .frame(width: UIScreen.main.bounds.width - 65, height: UIScreen.main.bounds.width - 65)
//                //                        .previewLayout(.sizeThatFits)
//                //                        .frame(maxWidth: .infinity)
//                .datePickerStyle(.automatic)
//                .background(.clear)
//                .labelsHidden()
//                .tint(.white)
//                .padding(.horizontal,15.0)
//                .id(newSelectedDate)
//                .onChange(of: newSelectedDate) { newDate in
//                    print("selectedDate: \(selectedDate)")
//                    print("newDate: \(newDate)")
//                }
//                //                        .accentColor(.white)
//                //                        .colorMultiply(Color.white)
//                //                        .background(.clear).tint(.white)
//                //                        .foregroundColor(.white)
//                //                        .fontWeight(.light)
//                HStack {
//                    Spacer()
//                    Button(action: {
//                        self.newSelectedDate = selectedDate
//                        self.showDatePicker = false
//                    }) {
//                        Text("Cancel")
//                            .fontWeight(.medium)
////                            .font(Font.custom(Font.montserrat, size: 16.0))
//                            .foregroundStyle(Color.white)
//                            .padding(.all,10)
//                    }
//                    Button(action: {
//                        self.selectedDate = newSelectedDate
//                        self.finalSelectedDateString = formatDate(newSelectedDate)
//                        self.showDatePicker = false
//                    }) {
//                        Text(LocalizedText.ok.localized())
//                            .fontWeight(.medium)
////                            .font(Font.custom(Font.montserrat, size: 16.0))
//                            .foregroundStyle(Color.white)
//                            .padding(.all,10)
//                    }
//                }
//                .padding(.horizontal,15.0)
//                .padding(.bottom,15.0)
//                
//            }
//            .background(LinearGradient(colors: [.orange, .yellow.opacity(0.5)], startPoint: UnitPoint(x: 1, y: 0), endPoint: UnitPoint(x: 1, y: 0))
//            )
//            .cornerRadius(20.0)
//            .padding(.all,20)
//        }
//        .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
//        .background(.black .opacity(0.7))
//    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
    
}

#Preview {
    DavDatePickerView()
}
