//
//  ServiceSupplierView.swift
//  MEI
//
//  Created by Visions  IOS on 25/07/24.
//

import SwiftUI
import GooglePlaces

struct ServiceSupplierView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var locationManager = LocationManager()
    @StateObject private var locationInfo = LocationInfo()
    @StateObject private var viewModel = ServiceSupplierViewModel()
    @State var searchText: String = ""
    @State var isActiveSortbyView: Bool = false
    @State var isActiveServiceSupplierFilterView: Bool = false
    @State var isActiveSupplierDetailsView: Bool = false
    @State var selectedRange: Double = Constant.supplierListMaxRange
    @State var minRange: Double = Constant.supplierListMinRange
    @State var maxRange: Double = Constant.supplierListMaxRange
    
    @State var headerSize: CGSize = CGSizeZero
    @State var safeAreaInsets: EdgeInsets = EdgeInsets()
//    @State var colorScheme: ColorScheme = .light
    @Environment(\.colorScheme) var colorScheme
    @Binding var categoriesIds: [String]
    @State private var supplierID: Int = -1
    @State private var selectedPlace: GMSPlace? = nil
    @State private var currentLocation: LocationInformation? = nil
    @State private var showingPlacePicker = false
    
//    init() {
//        let thumbImage = UIImage(named: "icon_slider_thumb")
//        UISlider.appearance().setThumbImage(thumbImage, for: .normal)
//    }
   
    
    //MARK: View
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                NavigationLink(destination: ServiceSupplierFilterView(selectedAddressCountryName: viewModel.countryName, setOldValue: (viewModel.average_rating, viewModel.price_min, viewModel.price_max, viewModel.organization, viewModel.region), callbackApply: { averageRating,minPrice,maxPrice,organization,region in
                    print("service supplier: callback apply received")
                    
                    Prefs.shared.filterSuppliers = FilterSuppliers(rating: averageRating, minPrice: minPrice, maxPrice: maxPrice, organization: organization, region: region)
                    
                    viewModel.average_rating = averageRating
                    viewModel.price_min = minPrice
                    viewModel.price_max = maxPrice
                    viewModel.organization = organization
                    viewModel.region = region
                    viewModel.callSupplierListApi(categoriesIds: categoriesIds) { status in }
                }), isActive: $isActiveServiceSupplierFilterView) {
                    EmptyView()
                }
                NavigationLink(destination: SupplierDetailsView(supplierID: $supplierID), isActive: $isActiveSupplierDetailsView) {
                    EmptyView()
                }
                serviceSupplierHeaderWithBackgroundOnTopSaveArea
                serviceSupplierList
            }
            // .environment(\.colorScheme, .dark)
            .alert(isPresented: $viewModel.showAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $isActiveSortbyView) {
                if #available(iOS 16.4, *) {
                    ServiceSupplierSortbyView(isSelectedSortBy: viewModel.sortBy, isSelectedItemID: viewModel.sortOrder?.text, callbackServiceSupplierSort: { sortBy, sortOrder in
                        print("supplier list: callback placed orders sortby")
                        Prefs.shared.sortbySuppliers = SortBySuppliers(sortBy: sortBy?.rawValue, sortOrder: sortOrder?.rawValue)
                        viewModel.sortBy = sortBy
                        viewModel.sortOrder = sortOrder
                        viewModel.callSupplierListApi(categoriesIds: categoriesIds) { status in }
                    })
                        .presentationDetents([.height(500)])
                        .presentationDragIndicator(.visible)
                        .presentationCornerRadius(40)
                } else {
                    // Fallback on earlier versions
                    ServiceSupplierSortbyView(isSelectedSortBy: viewModel.sortBy, isSelectedItemID: viewModel.sortOrder?.text, callbackServiceSupplierSort: { sortBy, sortOrder in
                        print("supplier list: callback placed orders sortby")
                        Prefs.shared.sortbySuppliers = SortBySuppliers(sortBy: sortBy?.rawValue, sortOrder: sortOrder?.rawValue)
                        viewModel.sortBy = sortBy
                        viewModel.sortOrder = sortOrder
                        viewModel.callSupplierListApi(categoriesIds: categoriesIds) { status in }
                    })
                        .presentationDetents([.height(500)])
                        .presentationDragIndicator(.visible)
                }
            }
            .onAppear{
                let sortby = Prefs.shared.sortbySuppliers
                viewModel.sortBy = SortBy(rawValue: sortby.sortBy ?? "")
                viewModel.sortOrder = SortOrder(rawValue: sortby.sortOrder ?? "")
                
                let filter = Prefs.shared.filterSuppliers
                viewModel.average_rating = filter.rating ?? 0.0
                viewModel.price_min = filter.minPrice ?? Constant.supplierListFilterMinPrice
                viewModel.price_max = filter.maxPrice ?? Constant.supplierListFilterMaxPrice
                viewModel.organization = filter.organization
                viewModel.region = filter.region
            }
//            .alert(isPresented: $viewModel.showAlert) {
//                Alert(title: Text(LocalizedText.alert.localized().capitalized),
//                      message: Text(viewModel.alertMessage ?? ""),
//                      dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())) {
//                    
//                })
//            }
            //        .background(.white)
            //        .preferredColorScheme(colorScheme)
//                    .onAppear{
//                        colorScheme = .dark
//                    }
            //        .onDisappear{
            //            colorScheme = .light
            //        }
            if viewModel.isLoading {
                SpinnerView()
            }
        }
    }
    
    var serviceSupplierHeaderWithBackgroundOnTopSaveArea: some View {
        GeometryReader { geometry in
            VStack{
            }
            .overlay(content: {
                VStack(content: {
                    serviceSupplierHeader
                })
                .readSize(onChange: { size in
                    headerSize = size
                })
                .frame(width: geometry.size.width, height: headerSize.height)
                .padding(.top, geometry.safeAreaInsets.top)
                .background(LinearGradient.gradient)
                .cornerRadius(30, corners: [.bottomLeft, .bottomRight])
                .edgesIgnoringSafeArea(.top)
            })
//            .frame(width: geometry.size.width, height: headerSize.height-geometry.safeAreaInsets.top)
            .frame(width: geometry.size.width, height: headerSize.height)
            .onAppear {
                safeAreaInsets = geometry.safeAreaInsets
            }
        }
//        .frame(height: headerSize.height-safeAreaInsets.top)
        .frame(height: headerSize.height)
    }
    
    var serviceSupplierHeader: some View {
        VStack(spacing: 0) {
            HStack(alignment: .center, spacing: 8) {
                Button {
                    actionBackButton()
                } label: {
                    ZStack{
                        Image(.iconBack)
                            .renderingMode(.template)
                            .tint(MeiColor.white)
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 6, height: 11)
                            .padding()
                    }
                    .frame(width: 30, height: 30)
                }
                .frame(width: 20, height: 20)
                .offset(x:-6)
                HStack(spacing: 0) {
                    Text(viewModel.address ?? LocalizedText.search_by_location.localized()) //"Avenida das Flores, 730 - Bom Jardim sector 47 dk"
                        .font(MeiFontMontserrat.semiBold(size: 13.0))
                        .foregroundColor(MeiColor.white)
                        .lineLimit(1)
                        .frame(height: 20)
                        .padding(.trailing, 6)
                    Spacer()
                }
                if viewModel.address?.isEmpty == false {
                    Button {
                        actionRemoveLocationButton()
                    } label: {
                        ZStack {
                            Image(.iconClose2)
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 6, height: 11)
                        }
                        .frame(width: 20, height: 20)
                    }
                    .frame(width: 20, height: 20)
                }
                Button { actionLocationButton() } label: {
                    Image(.iconLocation)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 13, height: 16)
                }
                .frame(width: 40, height: 40)
                .background(MeiColor.midRed)
                .clipShape(Circle())
                .sheet(isPresented: $showingPlacePicker) {
                    PlacePickerView(selectedPlace: $selectedPlace)
                }
                .onChange(of: selectedPlace) { newValue in
                    if let place = newValue {
                        viewModel.address = place.formattedAddress
                        viewModel.latitude = place.coordinate.latitude
                        viewModel.longitude = place.coordinate.longitude
                        updateCountryAndCordinates { status in
                            viewModel.callSupplierListApi(categoriesIds: categoriesIds) { status in }
                        }
                    }
                }
            }
            .frame(height: 40)
            Spacer().frame(height: 20)
            HStack(spacing: 20) {
                VStack(spacing:5) {
                    HStack {
                        Text(LocalizedText.range.localized())
                            .foregroundColor(MeiColor.white)
                            .font(MeiFontMontserrat.bold(size: 14))
                        Spacer()
//                        Text("\(preciseRound(selectedRange, precision: .ones)) " + LocalizedText.km.localized())
                        Text("\(Int(selectedRange))" + LocalizedText.km.localized())
                            .foregroundColor(MeiColor.white)
                            .font(MeiFontMontserrat.medium(size: 12.0))
                    }
//                    Slider(value: $selectedRange, in: -minRange...maxRange)
//                        .accentColor(MeiColor.white)
                    DavSlider(
                        rangeValue: minRange...maxRange,
                        slideValue: $selectedRange,
                        trackColor: MeiColor.midRed,
                        activeTrackColor: MeiColor.white,
                        trackHeight: 8.0,
                        knobImage: Image(.iconSliderThumb),
                        onRangeSubmit: { range in
                            print("supplier list: onRangeSubmit")
                            viewModel.callSupplierListApi(categoriesIds: categoriesIds) { status in }
                        }
                    )
                    .onChange(of: selectedRange) { newValue in
                        print("supplier list: selectedRange changed")
                        viewModel.range = newValue
                    }
                    HStack {
                        Text("\(minRange) " + LocalizedText.km.localized())
                            .foregroundColor(MeiColor.white)
                            .font(MeiFontMontserrat.medium(size: 12.0))
                        Spacer()
                        Text("\(Int(maxRange)) " + LocalizedText.km.localized())
                            .foregroundColor(MeiColor.white)
                            .font(MeiFontMontserrat.medium(size: 12.0))
                    }
                }
                Button {
                    actionSortByButton()
                } label: {
                    Image(.iconSortby)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 18, height: 15)
                }
                .frame(width: 40, height: 40)
                .background(MeiColor.midRed)
                .clipShape(Circle())
            }
            .padding(.bottom, 23.0)
        }
        .padding(.horizontal, 20)
    }
    
    var serviceSupplierList: some View {
            VStack(spacing:0) {
                ScrollView(showsIndicators: false) {
                    LazyVGrid(columns: [GridItem(.flexible())], spacing: 20) {
                        ForEach(Array(viewModel.serviceSupplier.enumerated()), id: \.offset) { index, serviceSupplier in
                            self.serviceSupplier(index, serviceSupplier)
                        }
                    }
                    .padding(.all, 20)
                }
                .onAppear() {
                   
                }
                .refreshable {
                    print("supplier list: refreshable")
                    updateCountryAndCordinates { status in
                        viewModel.callSupplierListApi(categoriesIds: categoriesIds) { status in }
                    }
                }
            }
            .overlay {
                ZStack{
                    VStack {
                        Spacer()
                        HStack {
                            Spacer()
                            //next arrow right icon
                            Button(action: { actionFilterButton() }, label: {
                                Image(.iconFilter)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 30, height: 24)
                            })
                            .frame(width: 50, height: 50)
                            .background(MeiColor.red)
                            .cornerRadius(7.0)
                        }
                    }
                    .padding(.all, 20)
                    if viewModel.serviceSupplier.isEmpty && !viewModel.isLoading {
                        if viewModel.address?.isEmpty == false {
                            NoDataFoundView()
                        } else {
                            ZStack {
                                Text(LocalizedText.allow_the_app_to_use_your_position_or_choose_a_location_from_the_location_icon_above.localized())
                                    .font(MeiFontMontserrat.medium(size: 14))
                                    .foregroundColor(MeiColor.black)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal,20)
                            }
                        }
                    }
                }
            }
            .task {
                updateCountryAndCordinates { status in
                    viewModel.callSupplierListApi(categoriesIds: categoriesIds) { status in }
                }
            }
    }
    
    func serviceSupplier(_ index: Int,_ serviceSupplier: SupplierModel) -> some View {
        return VStack {
            VStack(alignment: .leading, spacing: 8.0, content: {
                HStack(spacing: 14.0, content: {
                    let urlString: String = ServerURL.imageUrl+(serviceSupplier.profile_img ?? "")
                    AsyncImage(url: URL(string: urlString)) { phase in
                        switch phase {
                        case .failure:
                            Image(.placeholderProfile)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                        case .success(let image):
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                        default:
                            ProgressView()
                        }
                    }
                    .frame(width: 56,height: 56)
                        .background(MeiColor.white)
                        .clipShape(Circle())
                        
//                        .overlay {
//                            Circle()
//                                .stroke(MeiColor.white, lineWidth: 3.0)
//                        }
                        .shadow(color: MeiColor.black.opacity(0.13), radius: 4, x: 0, y: 0)
                    VStack(spacing: 3, content: {
                        HStack {
                            Text("\(serviceSupplier.first_name ?? "") \(serviceSupplier.last_name ?? "")")
                                   .font(MeiFontMontserrat.semiBold(size: 15.0))
                                   .foregroundColor(MeiColor.black)
                                   .lineLimit(1)
                            Spacer()
                            Text("\(serviceSupplier.distance_from_location ?? 0.0) " + LocalizedText.km.localized())
                                .font(MeiFontMontserrat.semiBold(size: 12.0))
                                   .foregroundColor(MeiColor.gray)
                                   .lineLimit(1)
                        }
                        HStack {
                            HStack(spacing: 2, content: {
                                RatingsView(value: serviceSupplier.average_review ?? 0.0, spacing: 2, starSize: 11) { value in
                                    print("supplier list: rating changed")
                                }
                                .allowsHitTesting(false)
                            })
                            Text("\(serviceSupplier.average_review ?? 0.0, specifier: "%.1f")")
                                .font(MeiFontMontserrat.medium(size: 12.0))
                                   .foregroundColor(MeiColor.gray)
                                   .lineLimit(1)
                            Spacer()
                        }
                        HStack{
                            Text("\(serviceSupplier.currency_symbol)\(serviceSupplier.min_price ?? 0.0, specifier: "%.2f") - \(serviceSupplier.currency_symbol)\(serviceSupplier.max_price ?? 0.0, specifier: "%.2f")")
                                .font(MeiFontMontserrat.semiBold(size: 13))
                                   .foregroundColor(MeiColor.red)
                                   .lineLimit(1)
                            Spacer()
                        }
                    })
                })
                Text(serviceSupplier.about ?? "")
                    .font(MeiFontMontserrat.medium(size: 13.0))
                       .foregroundColor(MeiColor.gray)
            })
            .padding(EdgeInsets(top: 15, leading: 20, bottom: 20, trailing: 20))
            .clipShape(RoundedRectangle(cornerRadius: 15))
            .frame(height: 133)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(MeiColor.lightGray, lineWidth: 1)
                )
            .onTapGesture {
                supplierID = -1
                //navigate to SupplierDetailsView
                supplierID = serviceSupplier.supplier_id ?? -1
                if supplierID != -1 {
                    self.isActiveSupplierDetailsView = true
                }
            }
        }
    }
    
  
    //MARK: Functions
    private func updateCountryAndCordinates(compilation: @escaping ((_ status: Bool) -> Void)) {
        if selectedPlace != nil {
            if let location = selectedPlace?.coordinate {
                viewModel.latitude =  location.latitude
                viewModel.longitude =  location.longitude
                locationInfo.getCityAndCountryLocation(latitude: location.latitude, longitude: location.longitude, completion: { city, country in
                    viewModel.countryName = country ?? ""
                    compilation(true)
                })
            } else {
                compilation(false)
            }
        } else {
            if let location = locationManager.location {
                if currentLocation == nil {
                    viewModel.latitude =  location.latitude
                    viewModel.longitude =  location.longitude
                }
//                if let countryName = locationManager.countryName {
//                    viewModel.countryName = countryName
//                } else {
//                    locationInfo.getCityAndCountryLocation(latitude: location.latitude, longitude: location.longitude) { cityName, countryName in
//                        viewModel.countryName = countryName ?? ""
//                    }
//                }
                locationInfo.getAddressLocation(latitude: location.latitude, longitude: location.longitude) { location in
                    if let location = location {
                        if currentLocation == nil {
                            viewModel.latitude =  location.latitude
                            viewModel.longitude =  location.longitude
                            viewModel.address = location.formattedAddress
                            viewModel.countryName = location.country
                            currentLocation = location
                        }
                        compilation(true)
                    } else {
                        compilation(false)
                    }
                }
                print(viewModel.countryName)
            } else {
                compilation(false)
            }
        }
    }
    
    
    //MARK: Action
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("supplier list: action back button")
        self.dismiss()
        print("location: ",viewModel.latitude ?? 0.0, viewModel.longitude ?? 0.0)
        print("country: ",viewModel.countryName)
        print("authorizationStatus: ",locationManager.authorizationStatus?.rawValue)
    }
    
    func actionSortByButton() {
        debugPrint("supplier list: action sortby button")
        isActiveSortbyView.toggle()
    }
    
    func actionLocationButton() {
        debugPrint("supplier list: action location button")
        showingPlacePicker.toggle()
    }
    
    func actionRemoveLocationButton() {
        debugPrint("supplier list: action remove location button")
        selectedPlace = nil
        viewModel.address = nil
        viewModel.latitude = nil
        viewModel.longitude = nil
        updateCountryAndCordinates { status in
            viewModel.callSupplierListApi(categoriesIds: categoriesIds) { status in }
        }
    }
    
    func actionFilterButton() {
        debugPrint("supplier list: action filter button")
        updateCountryAndCordinates { status in
            self.isActiveServiceSupplierFilterView = true
        }
    }
    
    
}

#Preview {
    ServiceSupplierView(categoriesIds: .constant(["1"]))
}


