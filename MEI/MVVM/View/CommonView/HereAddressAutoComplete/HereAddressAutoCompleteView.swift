//
//  HereAddressAutoCompleteView.swift
//  MEI
//
//  Created by Visions  IOS on 04/12/24.
//

import SwiftUI

struct erw: View {
  
    @State var isActive: Bool = false
    @StateObject var viewmodel = ServiceSupplierViewModel()
    @State private var autocompleteAddress: HereLookup?
    
    var body: some View {
        NavigationLink(destination: HereAddressAutoCompleteView(hereAddressLookup: $autocompleteAddress), isActive: $isActive) {
            EmptyView()
        }
        VStack {
            Text(autocompleteAddress?.title ?? "choose address")
            Text("choose address")
            Button(action: {
                isActive = true
            }) {
                Text("HereAddressAutoCompleteView")
            }
        }
    }
    
}


//struct HereAddressAutoCompleteView: View {
//    @Environment(\.dismiss) var dismiss
//    @StateObject private var objHereAddressAutoCompleteViewModel = HereAddressAutoCompleteViewModel()
//    var onSelect: ((HereLookup) -> Void)?
//    
//    var body: some View {
//        VStack {
//            Button(action: {
//                Task {
//                    // Perform any async tasks here, like network calls
//                   let ade = HereLookup()
//                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
//                        onSelect?(ade)
//                        self.dismiss()
//                    }
//                }
//            }) {
//                Text("djksnfcjkdsnkjcsdnjklcdsl")
//            }
//        }
//    }
//    
//}

struct HereAddressAutoCompleteView: View {
    @Binding var hereAddressLookup: HereLookup?
//    @Binding var formattedAddress: String?
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var sharedData: SharedData
    @StateObject private var objHereAddressAutoCompleteViewModel = HereAddressAutoCompleteViewModel()
//    var onSelect: ((HereLookup) -> Void)?
    @FocusState private var isFocused: Bool
    @State var comingFrom: ViewIdentifier?
 
    var body: some View {
        ZStack{
            VStack {
            }
            .frame(height: 50)
            .background(MeiColor.red)
            VStack(spacing: 0.0){
                searchView
                addressList
            }
            .navigationBarHidden(true)
            if objHereAddressAutoCompleteViewModel.isLoading && objHereAddressAutoCompleteViewModel.searchKeyword.isEmpty == false {
                SpinnerView()
            }
        }
    }
    
    private var searchView: some View {
        VStack(spacing:0.0){
            HStack(alignment: .center) {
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
                HStack(spacing:0.0){
                    TextField("", text: $objHereAddressAutoCompleteViewModel.searchKeyword, prompt: Text(LocalizedText.search___.localized()).foregroundColor(MeiColor.white).font(MeiFontMontserrat.medium(size: 12.0)))
                        .autocorrectionDisabled()
                        .focused($isFocused)
                        .font(MeiFontMontserrat.medium(size: 12.0))
                        .foregroundColor(MeiColor.white)
                        .onSubmit {
                            actionSearchButton()
                        }
                        .accentColor(.white)
                        .onChange(of: objHereAddressAutoCompleteViewModel.searchKeyword) { newValue in
                            print("Text changed: \(newValue)")
                            objHereAddressAutoCompleteViewModel.onChangeSearchKeywordHereAutoCompleteList()
                        }
                    Button {
                        actionSearchButton()
                    } label: {
                        Image(.iconSearch)
                            .frame(width: 16.0, height: 16.0)
                    }
                    .padding(.vertical, 12.0)
                }
                .frame(height:40)
                .padding(.horizontal, 14.0)
                .background(MeiColor.midRed)
                .cornerRadius(4.0)
                .onTapGesture {
                    isFocused = true
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
        }
        .background(MeiColor.red)
    }
    
//    private var searchView: some View {
//        VStack(spacing:0.0) {
//            GeometryReader { gr in
//                VStack(spacing:0.0){
////                 Spacer().frame(height: topSafeArea)
//                    Spacer().frame(height: gr.safeAreaInsets.top)
//
//                    HStack {
//                        Button {
//                            actionBackButton()
//                        } label: {
//                            ZStack{
//                                Image(.iconBack)
//                                    .renderingMode(.template)
//                                    .tint(MeiColor.white)
//                                    .aspectRatio(contentMode: .fit)
//                                    .frame(width: 6, height: 11)
//                                    .padding()
//                            }
//                            .frame(width: 30, height: 30)
//                        }
//                        .frame(width: 20, height: 20)
//                        .padding(.vertical,20)
//                        .padding(.trailing,20)
//                        .padding(.leading,14)
//                        Spacer()
//                    }
//                    VStack(spacing:0.0) {
//                        HStack(spacing:0.0){
//                            TextField("", text: $objHereAddressAutoCompleteViewModel.searchKeyword, prompt: Text(LocalizedText.search_location.localized()).foregroundColor(MeiColor.white).font(MeiFontMontserrat.medium(size: 12.0)))
//                                .autocorrectionDisabled()
//                                .focused($isFocused)
//                                .font(MeiFontMontserrat.medium(size: 12.0))
//                                .foregroundColor(MeiColor.white)
//                                .onSubmit {
//                                    actionSearchButton()
//                                }
//                                .accentColor(.white)
//                                .onChange(of: objHereAddressAutoCompleteViewModel.searchKeyword) { newValue in
//                                    print("Text changed: \(newValue)")
//                                    objHereAddressAutoCompleteViewModel.onChangeSearchKeywordHereAutoCompleteList()
//                                }
//                            Button {
//                                actionSearchButton()
//                            } label: {
//                                Image(.iconSearch)
//                                    .frame(width: 16.0, height: 16.0)
//                            }
//                            .padding(.vertical, 12.0)
//                        }
//                        .frame(height:40.0)
//                        .padding(.horizontal, 14.0)
//                        .background(MeiColor.midRed)
//                        .cornerRadius(4.0)
//                        .onTapGesture {
//                            isFocused = true
//                        }
//                    }
//                    .padding(.horizontal, 20).padding(.bottom, 20)
//                    
//                }
//                .background(LinearGradient.gradient)
//                .cornerRadius(30, corners: [.bottomLeft, .bottomRight])
//                .ignoresSafeArea(edges: .top)
//            }
//        }.frame(height: 120)
//        
//    }
    
    private var addressList: some View {
        VStack(spacing: 0.0) {
            if objHereAddressAutoCompleteViewModel.autocompleteList.count == 0 {
                ZStack {
                    NoDataFoundView()
                }
            } else {
                ScrollView{
                    VStack {
                        ForEach(objHereAddressAutoCompleteViewModel.autocompleteList, id: \.id) { addressAutoCompleteItem in
                            Button {
                                print("Here Address Autocomplete: selected address title \(addressAutoCompleteItem.title)")
                                objHereAddressAutoCompleteViewModel.addressId = addressAutoCompleteItem.id
                                objHereAddressAutoCompleteViewModel.getHereAddressLookup { status in
                                    if status {
                                        print("received complete address")
                                        // Ensure UI updates are done on the main thread
                                        if let lookup = objHereAddressAutoCompleteViewModel.hereLookup {
                                            DispatchQueue.main.async {
//                                                ServiceSupplierViewModel().hereSelectedPlace = lookup
//                                                if comingFrom == .DropServiceAddressView {
//                                                    sharedData.dropHereSelectedPlace = lookup
//                                                    hereAddressLookup = lookup
//                                                } else {
//                                                    sharedData.hereSelectedPlace = lookup
//                                                    hereAddressLookup = lookup
//                                                }
                                                hereAddressLookup = lookup
//                                                onSelect?(lookup)
                                                self.dismiss()
                                            }
                                        }
                                    } else {
                                        print("failed received complete address")
                                    }
                                    
                                }
                            } label: {
                                VStack(spacing:0.0) {
                                    HStack {
                                        Text(addressAutoCompleteItem.title)
                                            .font(MeiFontMontserrat.medium(size: 13.0))
                                            .foregroundColor(MeiColor.black)
                                            .padding(.horizontal, 20)
                                            .padding(.vertical, 10)
                                        Spacer()
                                    }
                                    Divider()
                                        .padding(.horizontal, 20)
                                }
                            }
                        }
                    }
                }
            }
        }
        .padding(.vertical, 10.0)
    }
    
    //MARK: Action
    // this function called when back icon tapped
    func actionBackButton() {
        self.dismiss()
    }
    
    func actionSearchButton() {
        isFocused = false
//        objHereAddressAutoCompleteViewModel.getHereAutoCompleteList()
    }

}

//#Preview {
//    HereAddressAutoCompleteView()
//}
