//
//  ServiceSupplierFilterView.swift
//  MEI
//
//  Created by Visions  IOS on 26/07/24.
//

import SwiftUI
import MultiSlider
import RangeUISlider

struct ServiceSupplierFilterView: View {
    @Environment(\.dismiss) var dismiss
//    @FocusState private var isOrganizationFocused:Bool
    @StateObject private var viewModel = ServiceSupplierFilterViewModel()
//    @State private var showingOrganization: Bool = false
    var selectedAddressCountryName: String = ""
    var setOldValue: (Double,Double,Double,Organization?,[Region],Int?)?
    var callbackApply: ((Double,Double,Double,Organization?,[Region],Int?) -> Void)
    @State private var refreshDoubleSlider: Bool = false
    @State private var refreshNationality: Bool = false
    @State private var previousSliderValues: [CGFloat] = [Constant.supplierListFilterMinPrice, Constant.supplierListFilterMaxPrice]
    @State private var minValueSelected: Double = 10
    @State private var maxValueSelected: Double = 40
    
    //new added filter
    @State var genderOption = [
        LocalizedText.male.localized(),
        LocalizedText.female.localized(),
        LocalizedText.not_identified.localized()
       ]
    
    var body: some View {
        VStack(spacing:0){
            ServiceSupplierFilterHeader
            ratingStar
            range
            filterOrganization
            filterGender
            filterNationality
            Spacer()
//            supplierFliterApplyBottomButton
            HStack(spacing: 20.0) {
                supplierFliterResetBottomButton
                supplierFliterApplyBottomButton
            }
            .padding(20)
        }
        .task {
            if let filter = setOldValue {
                viewModel.rating = filter.0
                refreshDoubleSlider.toggle()
//                viewModel.minRange = filter.1
//                viewModel.maxRange = filter.2
                viewModel.doubleValue = [filter.1, filter.2]
                previousSliderValues = [filter.1, filter.2]
                viewModel.organization = filter.3?.org_name
                viewModel.setGenderByTag(filter.5)
                viewModel.fetchOrganizations(countryName: selectedAddressCountryName) { status in
                    DispatchQueue.main.async {
                        for organization in viewModel.selectionOrganization {
                            if organization.id == filter.3?.id {
                                debugPrint("set old organization values")
                                viewModel.organization = filter.3?.org_name
                            }
                        }
                        if ((viewModel.organization?.isEmpty) == nil || viewModel.organization == "") {
                            viewModel.organization = viewModel.selectionOrganization.first?.org_name
                        }
                    }
                }
                viewModel.fetchRegions() { status in
                    DispatchQueue.main.async {
                        viewModel.loadPreviousFilterNationalitySelection(filter.4)
                    }
                }
                
            } else {
                viewModel.fetchOrganizations(countryName: selectedAddressCountryName) { status in
                    viewModel.fetchRegions() { status in }
                }
            }
        }
        .navigationBarHidden(true)
        .onAppear {
            self.enableLightStatusBar(viewName: .ServiceSupplierFilterView)
        }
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
                        .frame(width: 8, height: 13)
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
//            .overlay(content: {
//                HStack(content: {
//                    Spacer()
//                    Button {
//                        actionResetButton()
//                        self.viewModel.rating = 0.0
//                        self.viewModel.selectedOption = nil
//                    } label: {
//                        HStack(spacing:4) {
//                            Image(.iconReset)
//                                .resizable()
//                                .aspectRatio(contentMode: .fit)
//                                .frame(width: 14, height: 14)
//                            Text(LocalizedText.reset.localized())
//                                .font(MeiFontMontserrat.medium(size: 16))
//                                .foregroundColor(MeiColor.black)
//                                .lineLimit(1)
//                        }
//                    }
//                })
//            })
            .frame(height: 21)
            .padding(20)
        }
    }
//    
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
//                RatingsBindingView(value: $viewModel.rating, spacing: 2, starSize: 18)
                TomRatingView(rating: $viewModel.rating, starSize: 18, starSpacing: 2)
            }.frame(height: 23)
        }
        .padding(.horizontal, 20)
    }
//    
    var range: some View {
        VStack(spacing: 0.0) {
            VStack(spacing: 0.0) {
                HStack {
                    Text(LocalizedText.cost.localized())
                        .font(MeiFontMontserrat.bold(size: 14))
                        .foregroundColor(MeiColor.black)
                        .lineLimit(1)
                    Spacer()
//                    Text("\(Constant.currencySymbol)\(viewModel.minRange, specifier: "%.2f") - $\(viewModel.maxRange, specifier: "%.2f")")
                    Text("\(viewModel.doubleValue[0], specifier: "%.2f") - \(viewModel.doubleValue[1], specifier: "%.2f")")
                        .font(MeiFontMontserrat.medium(size: 12))
                        .foregroundColor(MeiColor.gray)
                        .lineLimit(1)
                }
                .frame(height: 10.0)
                .padding(.horizontal, 20)
                .padding(.top, 10)
                if refreshDoubleSlider {
                    doubleSlider
                } else {
                    doubleSlider
                }
                Spacer().frame(height: 10)
            }
            .padding(.top, 10)
//            .frame(height: 10) //90
            .background(MeiColor.lightPink)
            .cornerRadius(8)
        }
        .padding(.horizontal, 20)
        .padding(.top, 30)
        
    }
//    
    private var doubleSlider: some View {
//        DavRangeSlider(
//            rangeValue: viewModel.rangeValue,
//            lowerRange: $viewModel.minRange,
//            upperRange: $viewModel.maxRange,
//            trackColor: MeiColor.lightPink2,
//            activeTrackColor: MeiColor.red,
//            trackHeight: 8,
//            leftKnobImage: Image(.iconSliderThumb),
//            rightKnobImage: Image(.iconSliderThumb),
//            thumbShadowColor: MeiColor.lightPink2
//        )
        
        VStack(spacing: 0.0) {
           
                MultiValueSlider(
                    //                value: $doubleValue,
                    //                maximumValue: 5,
                    //                valueLabelPosition: .right,
                    //                orientation: .vertical,
                    //                valueLabelColor: .systemGreen,
                    //                valueLabelFont: .boldSystemFont(ofSize: 20),
                    //                trackWidth: 12
                    
                    
                    value: $viewModel.doubleValue,
                    maximumValue: Constant.supplierListFilterMaxPrice,
//                    isHapticSnap: true,
                    snapStepSize: 1.0,
                    orientation: .horizontal,
                    outerTrackColor: UIColor(MeiColor.lightPink2),
                    //                valueLabelColor: .systemGreen,
                    valueLabelColor: .systemGreen,
                    
                    thumbImage: UIImage(resource: .iconSliderThumb), //icon_slider_thumb
                    trackWidth: 8,
                    distanceBetweenThumbs: 1
//                    keepsDistanceBetweenThumbs: true
                    
                    
                )
                .frame(height: 30.0)
                .onChange(of: viewModel.doubleValue) { newValues in
                               // Call custom method to check old and new values
                    print("before change value min: \(previousSliderValues[0]), max: \(previousSliderValues[1])")
                    if previousSliderValues[0] == newValues[0] && previousSliderValues[1] != newValues[1] {
                        print("max value move: \(newValues[1])")
                    } else if previousSliderValues[1] == newValues[1] && previousSliderValues[0] != newValues[0] {
                        print("min value move: \(newValues[0])")
                    }
                    print("after change value min: \(newValues[0]), max: \(newValues[1])")
                    previousSliderValues = newValues
                }
               
                .accentColor(MeiColor.red)
                //            .thumbTintColor(.red)
                //            .snapImage(.init(systemName: "line.diagonal"))
//                .frame(width: (UIScreen.main.bounds.size.width-80))
                .frame(width: (UIScreen.main.bounds.size.width-60))
                //            .frame(maxWidth: .infinity)
                .scaledToFit()
                
            }
        .padding(0)
       
        
//        VStack{
//            RangeSliderView(scaleMinValue: 5, scaleMaxValue: 80, slideMinRange: 0, slideMaxRange: 2000, minValue: self.$minValueSelected, maxValue: self.$maxValueSelected, minimumpercentageVal: 1, barWidth: 8)
////            RangeSlider(minValueSelected: self.$minValueSelected, maxValueSelected: self.$maxValueSelected)
////                         .scaleMinValue(5)
////                         .scaleMaxValue(80)
////                         .defaultValueLeftKnob(10)
////                         .defaultValueRightKnob(40)
////                         .leftKnobWidth(40)
////                         .leftKnobHeight(40)
////                         .leftKnobCorners(20)
////                         .rightKnobColor(Color(#colorLiteral(red: 0.5725490451, green: 0, blue: 0.2313725501, alpha: 1)))
////                         .rightKnobWidth(40)
////                         .rightKnobHeight(40)
////                         .rightKnobCorners(20)
//        }
//        .frame(width: 320)

    }
    
    var filterOrganization: some View {
        TextFieldDropDownView(title: LocalizedText.organization.localized(),selectionOption: $viewModel.selectionOrganizationString, selectedOption: $viewModel.organization, tag: $viewModel.organizationIndex)
            .id(Field.categoryField)
            .padding(.horizontal, 20)
            .padding(.top, 20)
    }
    
    var filterGender: some View {
        //gender
        TextFieldDropDownView(titleIcon: nil,frameTitleIcon: CGSize(width: 0, height: 20),title: LocalizedText.gender.localized(),selectionOption: $genderOption, selectedOption: $viewModel.gender, tag: $viewModel.genderIndex)
            .id(Field.genderField)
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
                    if refreshNationality {
                        nationalityList
                            .frame(width: geometry.size.width/2)
                    } else {
                        nationalityList
                            .frame(width: geometry.size.width/2)
                    }
                    if viewModel.regions.count > 0 {
                        countryList
                            .frame(width: geometry.size.width/2)
                    } else{
                        Spacer()
                    }
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 20)
    }
  
    var nationalityList: some View {
        ScrollView {
            VStack(spacing:15) {
                ForEach(Array($viewModel.regions.enumerated()), id: \.offset) { index, $region in
                    VStack{
                        HStack {
                            Text(region.region_name ?? "")
                                .font(MeiFontMontserrat.medium(size: 13))
                                .foregroundColor(MeiColor.gray)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            if region.totalCountryCount > 0 {
                                Text("\(region.totalCountryCount)")
                                    .font(MeiFontMontserrat.medium(size: 13))
                                    .foregroundColor(MeiColor.gray)
                            }
                        }
                        .frame(height: 40)
                        .padding(.horizontal, 14)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(viewModel.selectedRegion?.id == region.id ? MeiColor.red : MeiColor.gray, lineWidth: 0.3)
                        )
                    }
                    .contentShape(Rectangle())
                    .padding(.all, 1)
                    .onTapGesture {
                        print("select nationality")
                        viewModel.selectNationality(region)
                    }
                }
            }
            .onAppear(perform: {
                if refreshNationality == true {
                    refreshNationality.toggle()
                } else {
//                    viewModel.updateCountryList(Region(id: nil, region_name: nil, description: nil, countries: nil))
                }
            })
        }
    }
   
    var countryList: some View {
        VStack{
            if viewModel.countries.count > 0 {
                VStack(spacing:0){
                    if viewModel.countries.count > 1 {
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
                            ForEach(Array($viewModel.countries.enumerated()), id: \.offset) { index, $country in
                                HStack {
                                    Text(country.country_name ?? "")
                                        .font(MeiFontMontserrat.medium(size: 13))
                                        .foregroundColor(MeiColor.gray)
                                    Spacer()
                                    Button(action: {
                                        country.isSelected.toggle()
                                        viewModel.updateCountryDetail()
                                    }) {
                                        Image( country.isSelected ? .iconSelectedCheckbox : .iconUnselectedCheckbox)
                                    }
                                }
                            }
                        }
                        .padding(.all, 14)
                    }
                }.overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray, lineWidth: 0.5)
                )
            }
        }
    }
    
    
    
    var supplierFliterResetBottomButton: some View {
        Button(action: {actionResetButton()}) {
            Text(LocalizedText.reset.localized().uppercased())
                .font(MeiFontMontserrat.extraBold(size: 16.0))
                .foregroundColor(MeiColor.white)
                .frame(maxWidth: .infinity)
                .contentShape(Rectangle())
        }
        .frame(maxWidth: .infinity)
        .frame(height: 50)
        .background(MeiColor.gray)
        .clipShape(RoundedRectangle(cornerRadius: 7.0))
//        .overlay {
//            RoundedRectangle(cornerRadius: 7.0)
//                .stroke(MeiColor.black,lineWidth: 1)
//        }
        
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
//            .padding(20.0)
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
        viewModel.fetchRegions() { status in }
        
    }
    
    func actionSelectAllButton() {
        //select all
        debugPrint("action select all button")
        viewModel.toggleSelectAll()
    }

    func actionApplyButton() {
        //apply
        debugPrint("action apply button")
        let filter = viewModel.appliedValues()
//        callbackApply(filter.0,filter.1,filter.2,filter.3,filter.4)
        print("values:\(filter.4)")
        Prefs.shared.filterSuppliers = FilterSuppliers(rating: filter.0, minPrice: filter.1, maxPrice: filter.2, organization: filter.3, region: filter.4, genderTag: filter.5)
         let updatedfilter = Prefs.shared.filterSuppliers
        print("values:\(updatedfilter)")
        self.dismiss()
    }
    
}

//#Preview {
//    ServiceSupplierFilterView()
//}



