//
//  ReviewsViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 18/07/24.
//

import Foundation

class ReviewsViewModel: ObservableObject {
    @Published var actualReviews: [Review] = []
    @Published var reviews: [Review] = []
    
    func fetchReview() {
        actualReviews = [
           Review(id: "#544564564", image: "profile", message: "test review message", creation_date: "15 Jun 24  |  10:00"),
           Review(id: "#544564564", image: "profile", message: "test review message", creation_date: "15 Jun 24  |  10:00"),
           Review(id: "#544564564", image: "profile", message: "test review message", creation_date: "15 Jun 24  |  10:00"),
           Review(id: "#544564564", image: "profile", message: "test review message", creation_date: "15 Jun 24  |  10:00"),
           Review(id: "#544564564", image: "profile", message: "test review message", creation_date: "15 Jun 24  |  10:00"),
           Review(id: "#544564564", image: "profile", message: "test review message", creation_date: "15 Jun 24  |  10:00")
        ]
        reviews = actualReviews
    }
    
    
}
