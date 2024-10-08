//
//  LanguageModel.swift
//  MEI
//
//  Created by Visions  IOS on 23/09/24.
//

import Foundation

struct LanguageModel: Codable, Identifiable {
    let id: Int
    let name: String
    let code: String
    let icon: String?
    let default_language: Bool
}
