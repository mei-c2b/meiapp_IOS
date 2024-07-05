//
//  TitleUnderlineView.swift
//  MEI
//
//  Created by Visions  IOS on 05/07/24.
//

import SwiftUI

struct TitleUnderlineView: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 0)
            .frame(width: 40, height: 3)
            .border(MeiColor.red, width: 1.5)
    }
}

#Preview {
    TitleUnderlineView()
}
