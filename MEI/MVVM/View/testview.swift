//import SwiftUI
//
//struct ReviewViewCustom: View {
//    
//    // Sample data for the number picker (1 to 10)
//    let numbers = Array(22...60).map { String($0) }
//    // State variable to hold the selected number
//    @State var selectedNumber: String = "1"
//    @State var datas: [(Bool,Int?)] = [(true,0),(true,0),(true,0),(true,0),(true,0),(true,0),(true,0),(true,0)]
//   
//    @State var size: CGSize = .zero
//    @State var show: Bool = false
//    @State var selectedItem: Int?
//
////    DropDownMenu(options: numbers, selectedOptionIndex: $selectedItem, showDropdown: $show)
//    var body: some View {
//        VStack {
//            ScrollView {
//                VStack {
//                    ForEach(Array($datas.enumerated()), id: \.offset) { index, $itemsd in
//                        VStack {
//                            Text("Item \(index) selectedItem: \(itemsd.1 ?? 0)")
//                            Text("Item \(index) selectedItem: \(itemsd.1 ?? 0)")
//                            Text("Item \(index) selectedItem: \(itemsd.1 ?? 0)")
//                            Text("Item \(index) selectedItem: \(itemsd.1 ?? 0)")
//                            Text("Item \(index) selectedItem: \(itemsd.1 ?? 0)")
//                            Text("Item \(index) selectedItem: \(itemsd.1 ?? 0)")
//                                .onTapGesture {
//                                    show = true
//                                    selectedItem = index
//                                }
//                        }
//                        //                .overlay {
//                        //                    VStack{
//                        //                        DropDownMenu(options: numbers, selectedOptionIndex: $item.1, showDropdown: $item.0)
//                        //                            .offset(size)
//                        //                    }
//                        //                }
//                    }
//                    Spacer()
//                }
//               
//            }
//            .overlay {
//                
//                VStack {
//                    ForEach(Array($datas.enumerated()), id: \.offset) { index, $item in
//                            VStack{
//                                if show == true && selectedItem == index {
//                                    DropDownMenu(options: numbers, selectedOptionIndex: $item.1, showDropdown: $item.0)
//                                        .onChange(of: item.0) { newValue in
//                                            show = false
//                                            item.0 = newValue
//                                        }
//                                }
//                            }
//                        
//                    }
//                    Spacer()
//                }
//            }
//           
//        }
//    }
//    
//}
//
//
//#Preview {
//    ReviewViewCustom()
//}

import SwiftUI

struct NumberSelectionView: View {
    @State private var selectedNumber: Int? = nil
    @State private var showDropdown = false
    @State private var addedNumbers: [Int] = []
    let numbers = Array(1...100) // Adjust the range as needed

    var body: some View {
        VStack {
            // Selected number display
            Text("Selected Number: \(selectedNumber != nil ? "\(selectedNumber!)" : "None")")
                .font(.title)
                .padding()

            // Button to toggle dropdown
            Button(action: {
                showDropdown.toggle()
            }) {
                Text("Select a Number")
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }

            // Dropdown for number selection
            if showDropdown {
                ScrollView {
                    VStack(spacing: 10) {
                        ForEach(numbers, id: \.self) { number in
                            HStack {
                                Button(action: {
                                    selectedNumber = number
                                    showDropdown = false // Close dropdown after selection
                                }) {
                                    Text("\(number)")
                                        .frame(maxWidth: .infinity)
                                        .padding()
                                        .background(Color.gray.opacity(0.2))
                                        .cornerRadius(8)
                                }
                                
                                // Add button for each number
                                Button(action: {
                                    if !addedNumbers.contains(number) {
                                        addedNumbers.append(number)
                                    }
                                }) {
                                    Text("Add")
                                        .padding(5)
                                        .background(Color.green)
                                        .foregroundColor(.white)
                                        .cornerRadius(5)
                                }
                            }
                        }
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(10)
                    .shadow(radius: 5)
                }
                .frame(maxHeight: 300) // Limit the height of the dropdown
            }

            // Display added numbers
            VStack {
                Text("Added Numbers:")
                    .font(.headline)
                ForEach(addedNumbers, id: \.self) { number in
                    Text("\(number)")
                }
            }
            .padding()
        }
        .padding()
        .animation(.easeInOut, value: showDropdown)
    }
}

struct NumberSelectionView_Previews: PreviewProvider {
    static var previews: some View {
        NumberSelectionView()
    }
}
