//
//  MyQualificationViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 18/07/24.
//

import SwiftUI


class MyQualificationViewModel: ObservableObject {
    @Published var actualQualifications: [Qualification] = []
    @Published var qualifications: [Qualification] = []
    
    func fetchQualification() {
        actualQualifications = [
         Qualification(id: "#544564564", message: "test review Qualification", creation_date: "15 Jun 24  |  10:00"),
         Qualification(id: "#544564564", message: "test review Qualification", creation_date: "15 Jun 24  |  10:00"),
         Qualification(id: "#544564564", message: "test review Qualification", creation_date: "15 Jun 24  |  10:00"),
         Qualification(id: "#544564564", message: "test review Qualification", creation_date: "15 Jun 24  |  10:00"),
         Qualification(id: "#544564564", message: "test review Qualification", creation_date: "15 Jun 24  |  10:00"),
         Qualification(id: "#544564564", message: "test review Qualification", creation_date: "15 Jun 24  |  10:00"),
         Qualification(id: "#544564564", message: "test review Qualification", creation_date: "15 Jun 24  |  10:00"),
         Qualification(id: "#544564564", message: "test review Qualification", creation_date: "15 Jun 24  |  10:00")
        ]
        qualifications = actualQualifications
    }
    
}
