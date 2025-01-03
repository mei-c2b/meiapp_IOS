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


