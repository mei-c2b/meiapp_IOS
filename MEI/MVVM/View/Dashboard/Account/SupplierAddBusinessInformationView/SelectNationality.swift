//
//  SelectNationality.swift
//  MEI
//
//  Created by Visions  IOS on 05/12/24.
//

import SwiftUI

struct SelectNationality: View {
    
    @Environment(\.dismiss) var dismiss
    @Binding var selectionOption: [String]
    @Binding var selectedOption: String?
    @Binding var tag: Int?
    @State private var searchText: String = ""
//    @State private var safeAreaEdgeInsets: EdgeInsets = EdgeInsets()
//    @State private var topSafeArea: CGFloat = 0.0
    
    var body: some View {
        ZStack {
//            VStack{ GeometryReader { gr in VStack{}.onAppear{
//                safeAreaEdgeInsets = gr.safeAreaInsets
//                topSafeArea = gr.safeAreaInsets.top
//            }}}
            VStack(spacing: 0.0){
                searchView
                nationalityList
            }
//            .ignoresSafeArea(edges: .top)
            .navigationBarHidden(true)
        }
    }
    
    private var searchView: some View {
        VStack(spacing:0.0) {
            GeometryReader { gr in
                VStack(spacing:0.0){
//                 Spacer().frame(height: topSafeArea)
                    Spacer().frame(height: gr.safeAreaInsets.top)

                    HStack {
                        Button {
                            actionBackButton()
                        } label: {
                            ZStack{
                                Image(.iconBack)
                                    .renderingMode(.template)
                                    .tint(MeiColor.white)
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 8, height: 13)
                                    .padding()
                            }
                            .frame(width: 30, height: 30)
                        }
                        .frame(width: 20, height: 20)
                        .padding(.vertical,20)
                        .padding(.trailing,20)
                        .padding(.leading,14)
                        Spacer()
                    }
                    VStack(spacing:0.0) {
                        HStack(spacing:0.0){
                            TextField("", text: $searchText, prompt: Text(LocalizedText.search___.localized()).foregroundColor(MeiColor.white).font(MeiFontMontserrat.medium(size: 12.0)))
                                .font(MeiFontMontserrat.medium(size: 12.0))
                                .foregroundColor(MeiColor.white)
                                .onSubmit {
                                    actionSearchButton()
                                }
                                .accentColor(.white)
                            Button {
                                actionSearchButton()
                            } label: {
                                Image(.iconSearch)
                                    .frame(width: 16.0, height: 16.0)
                            }
                            .padding(.vertical, 12.0)
                        }
                        .frame(height:40.0)
                        .padding(.horizontal, 14.0)
                        .background(MeiColor.midRed)
                        .cornerRadius(4.0)
                    }
                    .padding(.horizontal, 20).padding(.bottom, 20)
                    
                }
                .background(LinearGradient.gradient)
                .cornerRadius(30, corners: [.bottomLeft, .bottomRight])
                .ignoresSafeArea(edges: .top)
            }
        }.frame(height: 120)
        
    }
    
    private var nationalityList: some View {
        VStack(spacing: 0.0) {
            if selectionOption.isEmpty {
                ZStack {
                    NoDataFoundView()
                }
            } else {
                ScrollView{
                    ForEach(selectionOption.indices, id: \.self) { index in
                        if selectionOption[index].lowercased().contains(searchText.removeWhitespaces().lowercased()) || searchText.isEmpty {
                            Button {
                                print("tapped nationality")
                                selectedOption = selectionOption[index]
                                tag = index
                                actionBackButton()
                            } label: {
                                VStack(spacing:0.0) {
                                    HStack {
                                        Text(selectionOption[index])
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
    }
    
}

#Preview {
    SelectNationality(selectionOption: .constant(["da","e","ve","casvc"]), selectedOption: .constant(""), tag: .constant(-1))
}
