//
//  UsersViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 04/07/24.
//

//import Foundation
//import Combine
//
//class UsersViewModel: ObservableObject {
//    private var cancellables = Set<AnyCancellable>()
//    let userService: UserServiceProtocol
//    @Published var users: [User] = []
//    
//    init(userService: UserServiceProtocol) {
//        self.userService = userService
//    }
//    
//    func fetchUsers() {
//        userService.getUsers()
//            .receive(on: RunLoop.main)
//            .sink(receiveCompletion: { data in
//            
//        }, receiveValue: {[weak self] data in
//            self?.users = data
//        }).store(in: &cancellables)
//    }
//}

//struct UserListView: View {
//    @StateObject var viewModel = UsersViewModel(userService: UserService())
//    
//    var body: some View {
//        List(viewModel.users) { user in
//            Text(user.name)
//        }
//        .onAppear {
//            viewModel.fetchUsers()
//        }
//    }
//}
