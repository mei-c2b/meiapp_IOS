//
//  ServiceSupplierFilterView.swift
//  MEI
//
//  Created by Visions  IOS on 26/07/24.
//

import SwiftUI

struct ServiceSupplierFilterView: View {
    @Environment(\.dismiss) var dismiss
   
//    @State private var organization: String = ""
    @FocusState private var isOrganizationFocused:Bool
    @StateObject private var viewModel = ServiceSupplierFilterViewModel()
    @State private var showingOrganization: Bool = false
  
//    @State var minRange: CGFloat = 0.0
//    @State var maxRange: CGFloat = 200
    
//    @State var minValue: Double = 0
//    @State var maxValue: Double = 100
    
   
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
                        .renderingMode(.template)
                        .tint(MeiColor.black)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 6, height: 11)
                }
                .frame(width: 20)
                Spacer()
                Text(LocalizedText.filter.localized())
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
                        self.viewModel.rating = 0.0
                        self.viewModel.selectedOption = nil
                    } label: {
                        HStack(spacing:4) {
                            Image(.iconReset)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 14, height: 14)
                            Text(LocalizedText.reset.localized())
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
                Text(LocalizedText.rating.localized())
                    .font(MeiFontMontserrat.bold(size: 15))
                    .foregroundColor(MeiColor.black)
                    .lineLimit(1)
                Spacer()
            }
            .padding(.top, 10)
            
            HStack {
                RatingsBindingView(value: $viewModel.rating, spacing: 2, starSize: 18)
            }.frame(height: 23)
        }
        .padding(.horizontal, 20)
    }
    
    var range: some View {
        VStack {
            VStack {
                HStack {
                    Text(LocalizedText.cost.localized())
                        .font(MeiFontMontserrat.bold(size: 14))
                        .foregroundColor(MeiColor.black)
                        .lineLimit(1)
                    Spacer()
                    Text("\(Constant.currencySymbol)\(viewModel.minRange, specifier: "%.2f") - $\(viewModel.maxRange, specifier: "%.2f")")
                        .font(MeiFontMontserrat.medium(size: 12))
                        .foregroundColor(MeiColor.gray)
                        .lineLimit(1)
                }
                DavRangeSlider(
                    rangeValue: viewModel.rangeValue,
                    lowerRange: $viewModel.minRange,
                    upperRange: $viewModel.maxRange,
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
        TextFieldDropDownView(title: LocalizedText.organization.localized(),selectionOption: $viewModel.selectionOrganization, selectedOption: $viewModel.selectedOrganization, tag: $viewModel.selectedOrganizationIndex)
            .id(Field.categoryField)
            .padding(.horizontal, 20)
            .padding(.top, 20)
    }
    
    var filterNationality: some View {
        GeometryReader { geometry in
            VStack(spacing:8) {
                HStack {
                    Text(LocalizedText.nationality.localized())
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
                                .frame(maxWidth: .infinity, alignment: .leading)
                            if viewModel.selectedNationality?.id == item.id {
                                Text("\(viewModel.selectedStates.count)")
                                    .font(MeiFontMontserrat.medium(size: 13))
                                    .foregroundColor(MeiColor.gray)
                            }
                        }
                        .frame(height: 40)
                        .padding(.horizontal, 14)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(viewModel.selectedNationality?.id == item.id ? MeiColor.red : MeiColor.gray, lineWidth: 0.3)
                        )
                    }
                    .contentShape(Rectangle())
                    .padding(.all, 1)
                    .onTapGesture {
                        print("select nationality")
                        viewModel.selectedNationality = item
                        viewModel.updateStateList()
                    }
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
                    Text(LocalizedText.select_all.localized().underline(font: MeiFontMontserrat.medium(size: 13), underlineStyle: .single, color: MeiColor.red))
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
                Text(LocalizedText.apply.localized().uppercased())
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
        self.dismiss()
        
    }
    
}

#Preview {
    ServiceSupplierFilterView()
}



