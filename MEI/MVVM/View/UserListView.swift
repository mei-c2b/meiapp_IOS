//
//  UserListView.swift
//  MEI
//
//  Created by Visions  IOS on 04/07/24.
//

import SwiftUI

struct UserListView: View {
    @StateObject var viewModel = UsersViewModel(userService: UserService())
    
    var body: some View {
        List(viewModel.users) { user in
            Text(user.name)
        }
        .onAppear {
            viewModel.fetchUsers()
        }
    }
}
