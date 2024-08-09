//
//  ServiceSupplierFilterView.swift
//  MEI
//
//  Created by Visions  IOS on 26/07/24.
//

import SwiftUI

struct FilterItemList: Equatable {
    let id: String
    let item : String
    
    init(id: String, item: String) {
        self.id = id
        self.item = item
    }
}

class ServiceSupplierFilterViewModel: ObservableObject {
    @Published var nationalityArray: [FilterItemList] = []
    @Published var states: [FilterItemList] = []
    @Published var selectedStates: [FilterItemList] = []
    @Published var selectedNationality: FilterItemList?
    @Published var selectAll:Bool = false
    
    
    
    var europeCapitals: [FilterItemList] = [
        FilterItemList(id: "0", item: "Liechtenstein"),
        FilterItemList(id: "1", item: "Monaco"),
        FilterItemList(id: "2", item: "San Marino"),
        FilterItemList(id: "3", item: "Holy See"),
        FilterItemList(id: "4", item: "Belgium"),
        FilterItemList(id: "5", item: "Sweden"),
        FilterItemList(id: "6", item: "Portugal"),
    ]
    var asiaCapitals: [FilterItemList] = [
        FilterItemList(id: "0", item: "Liechtenstein"),
        FilterItemList(id: "1", item: "Monaco"),
        FilterItemList(id: "2", item: "San Marino"),
        FilterItemList(id: "5", item: "Sweden"),
        FilterItemList(id: "6", item: "Portugal")
    ]
    var africaCapitals: [FilterItemList] = [
        FilterItemList(id: "0", item: "Liechtenstein"),
        FilterItemList(id: "1", item: "Monaco"),
        FilterItemList(id: "2", item: "San Marino"),
        FilterItemList(id: "3", item: "Holy See"),
        FilterItemList(id: "4", item: "Belgium")
    ]
    var oceanaCapitals: [FilterItemList] = [
        FilterItemList(id: "4", item: "Belgium"),
        FilterItemList(id: "5", item: "Sweden"),
        FilterItemList(id: "6", item: "Portugal")
    ]
    
    func fetchNationality() {
        nationalityArray = [
            FilterItemList(id: "0", item: "Europe"),
            FilterItemList(id: "1", item: "Asia"),
            FilterItemList(id: "2", item: "Africa"),
            FilterItemList(id: "3", item: "Oceana")
        ]
    }
    
    
    var selectionOrganization = [
           "Private",
           "Goverment",
           "Private Limited"
       ]
    
    func updateStateList() {
        guard let selectedNationality = selectedNationality else {
            return
        }
        
        switch selectedNationality.id {
        case "0":
            if states != europeCapitals {
                states = europeCapitals
                selectedStates = []
                selectAll = false
            }
        case "1":
            if states != asiaCapitals {
                states = asiaCapitals
                selectedStates = []
                selectAll = false
            }
        case "2":
            if states != africaCapitals {
                states = africaCapitals
                selectedStates = []
                selectAll = false
            }
        case "3":
            if states != oceanaCapitals {
                states = oceanaCapitals
                selectedStates = []
                selectAll = false
            }
        default:
            states = []
        }
      
        print("states count:",states.count)
    }
    
    func toggleState(_ item: FilterItemList) {
        if isStateSelected(item) {
            removeItemState(item)
        } else {
            addItemState(item)
        }
    }
    
    private func removeItemState(_ item: FilterItemList) {
        self.selectedStates.removeAll { value in
            value.id == item.id
        }
        self.updateSelectAllStatus()
    }
    
    private func addItemState(_ item: FilterItemList) {
        self.selectedStates.append(item)
        self.updateSelectAllStatus()
    }
    
    private func updateSelectAllStatus() {
        selectAll = selectedStates.count == states.count
    }
    
    func toggleSelectAll() {
        if selectedStates.count == states.count {
            selectedStates.removeAll()
        } else {
            selectedStates.removeAll()
            for item in states {
                selectedStates.append(item)
            }
        }
        self.updateSelectAllStatus()
    }
    
    func isStateSelected(_ item: FilterItemList) -> Bool {
        var values: [Bool] = selectedStates.compactMap({ value in
            if value.id == item.id {
                return true
            } else {
                return nil
            }
        })
        return values.first ?? false
    }
    
    func reset() {
        selectAll = false
        selectedStates = []
        states = []
        selectedNationality = nil
        
    }
    
}



struct ServiceSupplierFilterView: View {
    @Environment(\.dismiss) var dismiss
   
//    @State private var organization: String = ""
    @FocusState var isOrganizationFocused:Bool
    @StateObject private var viewModel = ServiceSupplierFilterViewModel()
    
  
    @State private var rating: Double = 0.0
    @State var selectedOption: String?
    
//    @State var minRange: CGFloat = 0.0
//    @State var maxRange: CGFloat = 200
    
    
//    @State var minValue: Double = 0
//    @State var maxValue: Double = 100
    
    @State private var showingOrganization: Bool = false
    @State private var selectedOrganization: String?
    
    let rangeValue: ClosedRange<Double> = 0...200
    @State var minRange: Double = 20
    @State var maxRange: Double = 80
  
    
    
    var body: some View {
        VStack(spacing:0){
            ServiceSupplierFilterHeader
            ratingStar
            range
            filterOrganization
            filterNationality
            supplierFliterApplyBottomButton
        }
        .navigationBarHidden(true)
    }
    
    var ServiceSupplierFilterHeader: some View {
        VStack {
            HStack(spacing: 0) {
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
                Text(LocalizedText.filter)
                    .font(MeiFontMontserrat.bold(size: 16))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal, 20)
                    .lineLimit(1)
                Spacer()
                Spacer().frame(width: 20)
            }
            .overlay(content: {
                HStack(content: {
                    Spacer()
                    Button {
                        actionResetButton()
                        self.rating = 0.0
                        self.selectedOption = nil
                    } label: {
                        HStack(spacing:4) {
                            Image(.iconReset)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 14, height: 14)
                            Text(LocalizedText.reset)
                                .font(MeiFontMontserrat.medium(size: 16))
                                .foregroundColor(MeiColor.black)
                                .lineLimit(1)
                        }
                    }
                })
            })
            .frame(height: 21)
            .padding(20)
        }
    }
    
    var ratingStar: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack{
                Text(LocalizedText.rating)
                    .font(MeiFontMontserrat.bold(size: 15))
                    .foregroundColor(MeiColor.black)
                    .lineLimit(1)
                Spacer()
            }
            .padding(.top, 10)
            
            HStack {
                RatingsBindingView(value: $rating, spacing: 2, starSize: 18)
            }.frame(height: 23)
        }
        .padding(.horizontal, 20)
    }
    
    var range: some View {
        VStack {
            VStack {
                HStack {
                    Text(LocalizedText.cost)
                        .font(MeiFontMontserrat.bold(size: 14))
                        .foregroundColor(MeiColor.black)
                        .lineLimit(1)
                    Spacer()
                    Text("$\(minRange, specifier: "%.2f") - $\(maxRange, specifier: "%.2f")")
                        .font(MeiFontMontserrat.medium(size: 12))
                        .foregroundColor(MeiColor.gray)
                        .lineLimit(1)
                }
                DavRangeSlider(
                    rangeValue: rangeValue,
                    lowerRange: $minRange,
                    upperRange: $maxRange,
                    trackColor: MeiColor.lightPink2,
                    activeTrackColor: MeiColor.red,
                    trackHeight: 8,
                    leftKnobImage: Image(.iconSliderThumb),
                    rightKnobImage: Image(.iconSliderThumb),
                    thumbShadowColor: MeiColor.lightPink2
                )
//                GeometryReader { geometry in
//                    VStack {
//                        RangeSliderView(scaleMinValue: 0, scaleMaxValue: 0,slideMinRange: 0, slideMaxRange: 400, minValue: $minValue, maxValue: $maxValue, minimumpercentageVal: 40, barWidth: 300, backgroundTrackColor: MeiColor.lightPink2, selectedTrackColor: MeiColor.red, lableWidth: 89)
//                    }
//                }
                Spacer().frame(height: 20)
            }
            .frame(height: 90)
            .padding(.horizontal, 20)
            .padding(.top, 30)
            .background(MeiColor.lightPink)
            .cornerRadius(8)
        }
        .padding(.horizontal, 20)
        .padding(.top, 30)
        
    }
    
    var filterOrganization: some View {
        TextFieldDropDownView(title: LocalizedText.organization.uppercased(),selectionOption: self.viewModel.selectionOrganization, selectedOption: $selectedOrganization)
            .id(Field.categoryField)
            .padding(.horizontal, 20)
            .padding(.top, 20)
    }
    
    var filterNationality: some View {
        GeometryReader { geometry in
            VStack(spacing:8) {
                HStack {
                    Text(LocalizedText.nationality)
                        .font(MeiFontMontserrat.bold(size: 15.0))
                    Spacer()
                }
                HStack {
                    nationalityList
                        .frame(width: geometry.size.width/2)
                    if viewModel.states.count > 0 {
                        stateList
                            .frame(width: geometry.size.width/2)
                    } else{
                        Spacer()
                    }
                }
            }
        }
        .onAppear(perform: {
            self.viewModel.fetchNationality()
        })
        .padding(.horizontal, 20)
        .padding(.top, 20)
    }
    
    var nationalityList: some View {
        ScrollView {
            VStack(spacing:15) {
                ForEach(Array(viewModel.nationalityArray.enumerated()), id: \.offset) { index, item in
                    VStack{
                        HStack {
                            Text(item.item)
                                .font(MeiFontMontserrat.medium(size: 13))
                                .foregroundColor(MeiColor.gray)
                            Spacer()
                            if viewModel.selectedNationality?.id == item.id {
                                Text("\(viewModel.selectedStates.count)")
                                    .font(MeiFontMontserrat.medium(size: 13))
                                    .foregroundColor(MeiColor.gray)
                            }
                        }
                        .frame(height: 40)
                        .padding(.horizontal, 14)
                        .onTapGesture {
                            print("select nationality")
                            viewModel.selectedNationality = item
                            viewModel.updateStateList()
                        }
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(viewModel.selectedNationality?.id == item.id ? MeiColor.red : MeiColor.gray, lineWidth: 1)
                        )
                    }
                    .padding(.all, 1)
                }
            }
            .onAppear(perform: {
                viewModel.updateStateList()
            })
        }
    }
    
    var stateList: some View {
        VStack(spacing:0){
            if viewModel.states.count > 1 {
                HStack {
                    Text(LocalizedText.select_all.underline(font: MeiFontMontserrat.medium(size: 13), underlineStyle: .single, color: MeiColor.red))
                        .font(MeiFontMontserrat.medium(size: 13))
                        .foregroundColor(MeiColor.gray)
                    Spacer()
                    Button(action: { actionSelectAllButton() }) {
                        Image(viewModel.selectAll ? .iconSelectedCheckbox : .iconUnselectedCheckbox)
                    }
                }
                .padding(EdgeInsets(top: 14, leading: 14, bottom: 6, trailing: 14))
            }
            ScrollView {
                VStack(spacing:20) {
                    ForEach(Array(viewModel.states.enumerated()), id: \.offset) { index, item in
                        HStack {
                            Text(item.item)
                                .font(MeiFontMontserrat.medium(size: 13))
                                .foregroundColor(MeiColor.gray)
                            Spacer()
                            Button(action: {
                                viewModel.toggleState(item)
                            }) {
                                Image( viewModel.isStateSelected(item) ? .iconSelectedCheckbox : .iconUnselectedCheckbox)
                            }
                        }
                    }
                }
                .padding(.all, 14)
            }
        }.overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.gray, lineWidth: 1)
        )
    }
    
    var supplierFliterApplyBottomButton: some View {
            Button {
                actionApplyButton()
            } label: {
                Text(LocalizedText.apply.uppercased())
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
    
    func actionResetButton() {
        //reset filter
        debugPrint("action reset filter button")
        viewModel.reset()
    }
    
    func actionSelectAllButton() {
        //select all
        debugPrint("action select all button")
        viewModel.toggleSelectAll()
    }
    
    func actionApplyButton() {
        //apply
        debugPrint("action apply button")
        
    }
    
}

#Preview {
    ServiceSupplierFilterView()
}



