//
//  SupplierAddServiceView.swift
//  MEI
//
//  Created by Visions  IOS on 22/07/24.
//

import SwiftUI

struct SupplierAddServiceView: View {
    
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel = SupplierAddServiceViewModel()
    @FocusState var isServiceFocused:Bool
    @FocusState var isCategoryFocused:Bool
    @FocusState var isSubCategoryFocused:Bool
    @FocusState var isUnityMeasureFocused:Bool
    @FocusState var isPriceFocused:Bool
    @State var itemWith: CGFloat = 50
    
    let data = ["Short Text", "A Bit Longer Text", "Longer Text Here", "Very Long Text Can Go On and On"] // Example data
    
    @State var columns = [
        GridItem(.adaptive(minimum: 50, maximum: .infinity))
    ]
    
    let columns3: [GridItem] = Array(repeating: .init(.flexible()), count: 3)
   
    @State private var itemCount = 20 // Initial count of items
    @State private var itemWidth: CGFloat = 150 // Initial width of items
        
//    var columns: [GridItem] {
//        Array(repeating: .init(.flexible(minimum: itemWidth, maximum: .infinity)), count: itemCount)
//    }
    
    var body: some View {
        VStack{
            addServiceHeaderView
            addSupplierServiceTextFields
            portfolioNextBottomButton
        }
        .navigationBarHidden(true)
    }
    
    var addServiceHeaderView: some View {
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
                Text(LocalizedText.portfolio)
                    .font(MeiFontMontserrat.bold(size: 15))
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
    
    var addSupplierServiceTextFields: some View {
        ZStack {
            ScrollViewReader { reader in
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 29, content: {
                        HStack(content: {
                            Image(.placeholderAddSupplierService)
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 82, height: 82)
                        })
                        
                        //service
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconEditService),
                            frameTitleIcon: CGSize(width: 18, height: 18),
                            title: LocalizedText.item.uppercased(),
                            text: $viewModel.service,
                            placeholder: LocalizedText.enter_service___,focusedField: isServiceFocused
                        ).id(Field.serviceField)
                        
                        VStack {
                            VStack(spacing:0) {
                                if viewModel.categorySubcategaoryCount != 0 {
                                    categorySubCategoryList
                                    Spacer().frame(height: 20)
                                }
                                //category
                                TextFieldWithIconButtons(
                                    titleIcon: Image(.iconCategory),
                                    frameTitleIcon: CGSize(width: 16, height: 16),
                                    title: LocalizedText.category.uppercased(),
                                    text: $viewModel.category,
                                    placeholder: LocalizedText.__Select__,
                                    rightButtonIcon: Image(.iconDown),
                                    frameRightButtonIcon: CGSize(width: 9, height:4),
                                    onRightButtonTap: {
                                        print("category down button tapped")
                                    },
                                    rightIconColor: MeiColor.gray,
                                    focusedField: isCategoryFocused
                                ).id(Field.categoryField)
                                Spacer().frame(height: 20)
                                //sub category
                                TextFieldWithIconButtons(
                                    titleIcon: Image(.iconSubCategory),
                                    frameTitleIcon: CGSize(width: 16, height: 16),
                                    title: LocalizedText.sub_category.uppercased(),
                                    text: $viewModel.subCategory,
                                    placeholder: LocalizedText.__Select__,
                                    rightButtonIcon: Image(.iconDown),
                                    frameRightButtonIcon: CGSize(width: 9, height:4),
                                    onRightButtonTap: {
                                        print("sub category down button tapped")
                                    },
                                    rightIconColor: MeiColor.gray,
                                    focusedField: isSubCategoryFocused
                                ).id(Field.subCategoryField)
                                Spacer()
                                    .frame(height: 14)
                                HStack {
                                    Spacer()
                                    Button {
                                        //add supplier service category and subcategory action
                                        actionAddIconButton()
                                    } label: {
                                        Image(.iconAdd2)
                                            .frame(width: 24, height: 24)
                                            .aspectRatio(contentMode: .fit)
                                    }
                                    .frame(width: 25, height: 25)
                                    .background(MeiColor.red)
                                    .cornerRadius(5)
                                }
                            }
                            .padding(.all,20)
                        }
                        .background(MeiColor.lightPink)
                        .cornerRadius(5.0)
                        
                        //unity_measure
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconMeasure),
                            frameTitleIcon: CGSize(width: 18, height: 13),
                            title: LocalizedText.unity_of_measure.uppercased(),
                            text: $viewModel.unityMeasure,
                            placeholder: LocalizedText.__Select__,
                            rightButtonIcon: Image(.iconDown),
                            frameRightButtonIcon: CGSize(width: 9, height:4),
                            onRightButtonTap: {
                                print("unity measure down button tapped")
                            },
                            rightIconColor: MeiColor.gray,
                            focusedField: isUnityMeasureFocused
                        ).id(Field.addressField)
                        
                        //price
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconPriceTag),
                            frameTitleIcon: CGSize(width: 17, height: 17),
                            title: LocalizedText.price.uppercased(),
                            text: $viewModel.price,
                            placeholder: LocalizedText.__Select__, focusedField: isPriceFocused
                        ).id(Field.priceField)
                    })
                    .padding(.top, 10)
                    .padding(.horizontal,20.0)
                    .navigationBarHidden(true)
//                    .onAppear{
//                        self.keyboard.addObserver()
//                    }.onDisappear {
//                        self.keyboard.removeObserver()
//                    }
//                    .padding(.bottom, keyboard.height > 0 ? (keyboard.height - 90) : keyboard.height)
                }
            }
        }
        
    }
    
    var categorySubCategoryList: some View {
//        FlexibleCategoryPicker<SelectableModel>(inputData: $viewModel.data)
//        ScrollView(.vertical,showsIndicators: false) {
//            LazyHStack(alignment: .top, spacing: 20) {
//                ForEach(0..<viewModel.categorySubcategaoryCount, id:\.self) { index in
//                    self.categorySubCategory()
//                }
//            }
//            .padding(.trailing, 20)
//        }
        
//        LazyVGrid(columns: <#T##[GridItem]#>) {
//            HStack {
//                ForEach(0..<viewModel.categorySubcategaoryCount, id:\.self) { index in
//                    self.categorySubCategory()
//                }
//            }
//        }
        
//        VStack(alignment: .leading, spacing: 10) {
//                       Text("Interests")
////            HStack {
//                LazyVGrid(columns: columns, spacing: 10) {
//                    
//                    ForEach(0..<viewModel.categorySubcategaoryCount, id:\.self) { index in
//                        GeometryReader { proxy in
//                            self.categorySubCategory()
//                                .fixedSize()
//                         
//                        }
//                    }
//                }
////                Spacer()
////            }
//                   }
        
//        GeometryReader { geometryProxy in
//               FlexibleView(
//                availableWidth: geometryProxy.size.width, data: viewModel.data,
//                           spacing: 0,
//                           alignment: .leading
//                         ) { item in
//                             Text("\(item.displayedName)")
//                             .padding(8)
//                             .background(
//                               RoundedRectangle(cornerRadius: 8)
//                                 .fill(Color.gray.opacity(0.2))
//                              )
//                         }
//                         .padding(.horizontal, 10)
//               
//           }
        
//        ScrollView {
//                  LazyVGrid(columns: columns, spacing: 20) {
//                      ForEach(viewModel.data, id: \.self) { item in
////                          GridViewCell(text: item.displayedName)
////                              .frame(maxWidth: .infinity, minHeight: 100)
//                          self.categorySubCategory()
//                              .fixedSize()
//                      }
//                  }
//                  .padding()
//              }
        
        ScrollView {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))], spacing: 20) {
                        ForEach(data, id: \.self) { item in
                            GeometryReader { geometry in
                                FlexibleView2(text: item)
                                    .frame(width: geometry.size.width)
                            }
                            .aspectRatio(1.0, contentMode: .fit) // Maintain aspect ratio if needed
                        }
                    }
                    .padding()
                }
        
    }
    
    func categorySubCategory() -> some View {
        return HStack {
            Spacer().frame(height: 13)
            Text("Art  |  Craft")
                .font(MeiFontMontserrat.medium(size: 12))
                .foregroundColor(MeiColor.black)
                .lineLimit(1)
            Spacer().frame(height: 12)
            Button {
                //delete supplier service category and subcategory action
                actionCrossIconButton()
            } label: {
                Image(.iconAdd2)
                    .frame(width: 9.12, height: 9.12)
                    .aspectRatio(contentMode: .fit)
            }
            .frame(width: 19, height: 19)
            .background(MeiColor.red)
            .cornerRadius(5)
            .padding(EdgeInsets(top: 3, leading: 0, bottom: 3, trailing: 3))
        }
        .background(MeiColor.white)
        .cornerRadius(7.0)
        .shadow(color: MeiColor.shadow, radius: 4)
    }
    
    var portfolioNextBottomButton: some View {
            Button {
                actionNextButton()
            } label: {
                Text(LocalizedText.next.uppercased())
                    .font(MeiFontMontserrat.extraBold(size: 16.0))
                    .foregroundColor(MeiColor.white)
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
    }
    
    //this function called when add icon button on tapped.
    func actionAddIconButton() {
        debugPrint("action add icon button")
        viewModel.categorySubcategaoryCount += 1
    }
    //this function called when cross icon button on tapped.
    func actionCrossIconButton() {
        debugPrint("action cross icon button")
        viewModel.categorySubcategaoryCount -= 1
    }
}

#Preview {
    SupplierAddServiceView()
}

//======================================================================================
struct FlexibleCategoryPicker<T: Selectable>: View {
    
    @Binding var inputData: [T]
    
    var fontWeight: FontWeight = .medium
    var fontSize: CGFloat = 12
    var spacing: CGFloat = 0
    var textPadding: CGFloat = 0
    var textColor: Color = .black
//    var selectedColor: Color = .black
//    var notSelectedColor: Color = .clear
    var borderWidth: CGFloat = 0
//    var borderColor: Color = .blue
    var alignment: HorizontalAlignment = .leading
    var cornerRadius: CGFloat = 7
//    var isSelectable: Bool = true
    
    var body: some View {
        GeometryReader { geo in
            VStack(alignment: alignment, spacing: spacing) {
                ForEach(
                    divideDataIntoLines(lineWidth: geo.size.width)
                        .map { (data: $0, id: UUID()) },
                    id: \.id
                ) { dataArray in
                    Group {
                        HStack(spacing: spacing) {
                            ForEach(dataArray.data, id: \.id) { data in
                                HStack(spacing:0) {
//                                    Spacer().frame(height: 13)
                                    Text("Art  |  Craft")
                                        .font(MeiFontMontserrat.medium(size: fontSize))
                                        .foregroundColor(MeiColor.black)
                                        .lineLimit(1)
//                                        .padding(.leading,10)
//                                    Spacer().frame(height: 12)
                                    Button {
                                        //delete supplier service category and subcategory action
                                        
                                    } label: {
                                        Image(.iconAdd2)
                                            .frame(width: 9.12, height: 9.12)
                                            .aspectRatio(contentMode: .fit)
                                    }
                                    .frame(width: 19, height: 19)
                                    .background(MeiColor.red)
                                    .cornerRadius(5)
                                    .padding(EdgeInsets(top: 3, leading: 0, bottom: 3, trailing: 3))
                                }
                                .background(MeiColor.white)
                                .cornerRadius(7.0)
                                .shadow(color: MeiColor.shadow, radius: 4)
                            }
                            Spacer()
                        }
                    }
                }
            }
            .frame(width: geo.size.width, height: calculateVStackHeight(width: geo.size.width))
        }
        .background(.yellow)
    }
    
    private func updateSelectedData(with data: T) {
        guard let index = inputData.indices
                .first(where: { inputData[$0] == data }) else { return }
        inputData[index].isSelected.toggle()
    }
    
    private func divideDataIntoLines(lineWidth: CGFloat) -> [[T]] {
        let data = calculateWidths(for: inputData)
        var singleLineWidth = lineWidth
        var allLinesResult = [[T]]()
        var singleLineResult = [T]()
        var partialWidthResult: CGFloat = 0
        data.forEach { (selectableType, width) in
            partialWidthResult = singleLineWidth - width
            if partialWidthResult > 0 {
                singleLineResult.append(selectableType)
                singleLineWidth -= width
            } else {
                allLinesResult.append(singleLineResult)
                singleLineResult = [selectableType]
                singleLineWidth = lineWidth - width
            }
        }
        guard !singleLineResult.isEmpty else { return allLinesResult }
        allLinesResult.append(singleLineResult)
        return allLinesResult
    }
    
    private func calculateWidths(for data: [T]) -> [(value: T, width: CGFloat)] {
        return data.map { selectableType -> (T, CGFloat) in
//            let font = UIFont.systemFont(ofSize: fontSize, weight: fontWeight.uiFontWeight)
            let font = UIFont(name: "Montserrat-Medium", size: fontSize)!
            let textWidth = selectableType.displayedName.getWidth(with: font)
            let width = [textPadding, textPadding, borderWidth, borderWidth, spacing]
                .reduce(textWidth, +)
            return (selectableType, width)
        }
    }
    
    private func calculateVStackHeight(width: CGFloat) -> CGFloat {
        let data = divideDataIntoLines(lineWidth: width)
//        let font = UIFont.systemFont(ofSize: fontSize, weight: fontWeight.uiFontWeight)
        let font = UIFont(name: "Montserrat-Medium", size: fontSize)!
        guard let textHeight = data.first?.first?.displayedName
                .getHeight(with: font) else { return 16 }
        let result = [textPadding, textPadding, borderWidth, borderWidth, spacing]
            .reduce(textHeight, +)
        return result * CGFloat(data.count)
    }
}

struct FlexibleCategoryPicker_Previews: PreviewProvider {
    static var previews: some View {
        FlexibleCategoryPicker<SelectableModel>(inputData: .constant([]))
    }
}


///bdcjsk
///
///
///
///



// MARK: - EXTENSION

extension View {
    func readSize(onChange: @escaping (CGSize) -> Void) -> some View {
        background(
          GeometryReader { geometryProxy in
            Color.clear
              .preference(key: SizePreferenceKey.self, value: geometryProxy.size)
          }
        )
        .onPreferenceChange(SizePreferenceKey.self, perform: onChange)
    }
}

private struct SizePreferenceKey: PreferenceKey {
    static var defaultValue: CGSize = .zero
    static func reduce(value: inout CGSize, nextValue: () -> CGSize) {}
}

//

// MARK: - FLEXIBLE VIEW

struct FlexibleView<Data: Collection, Content: View>: View where Data.Element: Hashable {
let availableWidth: CGFloat
let data: Data
let spacing: CGFloat
let alignment: HorizontalAlignment
let content: (Data.Element) -> Content
@State var elementsSize: [Data.Element: CGSize] = [:]

var body : some View {
    VStack(alignment: alignment, spacing: spacing) {
        ForEach(computeRows(), id: \.self) { rowElements in
            HStack(spacing: spacing) {
                ForEach(rowElements, id: \.self) { element in
                content(element)
                        .fixedSize()
                        .readSize { size in
                            elementsSize[element] = size
                        }
                }
            }
        }
    }
}

func computeRows() -> [[Data.Element]] {
    var rows: [[Data.Element]] = [[]]
    var currentRow = 0
    var remainingWidth = availableWidth

    for element in data {
      let elementSize = elementsSize[element, default: CGSize(width: availableWidth, height: 1)]

      if remainingWidth - (elementSize.width + spacing) >= 0 {
        rows[currentRow].append(element)
      } else {
        currentRow = currentRow + 1
        rows.append([element])
        remainingWidth = availableWidth
      }

      remainingWidth = remainingWidth - (elementSize.width + spacing)
    }

    return rows
}
}



//

struct GridViewCell: View {
    var text: String
    
    var body: some View {
        Text(text)
            .font(.title)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity, minHeight: 100)
            .background(Color.blue)
            .cornerRadius(10)
    }
}

struct FlexibleView2: View {
    var text: String
    
    var body: some View {
        Text(text)
            .font(.title)
            .foregroundColor(.white)
            .padding(10)
            .background(Color.blue)
            .cornerRadius(10)
            .frame(maxWidth: .infinity)
            .lineLimit(1)
    }
}
