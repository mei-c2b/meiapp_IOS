////
////  KeychainHelper.swift
////  MEI
////
////  Created by Visions  IOS on 12/03/25.
////
//
//import Foundation
//import Security
//
//class KeychainHelper {
//
//    static func saveToKeychain(value: String, key: String) -> Bool {
//        guard let data = value.data(using: .utf8) else {
//            print("Failed to convert string to data")
//            return false
//        }
//        
//        let query: [String: Any] = [
//            kSecClass as String: kSecClassGenericPassword,
//            kSecAttrAccount as String: key,
//            kSecValueData as String: data
//        ]
//        
//        // Check if the key already exists, and update it if so
//        SecItemDelete(query as CFDictionary)
//        
//        let status = SecItemAdd(query as CFDictionary, nil)
//        
//        return status == errSecSuccess
//    }
//    
//    static func loadFromKeychain(key: String) -> String? {
//        let query: [String: Any] = [
//            kSecClass as String: kSecClassGenericPassword,
//            kSecAttrAccount as String: key,
//            kSecReturnData as String: kCFBooleanTrue!,
//            kSecMatchLimit as String: kSecMatchLimitOne
//        ]
//        
//        var data: AnyObject?
//        let status = SecItemCopyMatching(query as CFDictionary, &data)
//        
//        guard status == errSecSuccess, let data = data as? Data, let value = String(data: data, encoding: .utf8) else {
//            print("Failed to retrieve data from Keychain")
//            return nil
//        }
//        
//        return value
//    }
//    
//    static func deleteFromKeychain(key: String) -> Bool {
//        let query: [String: Any] = [
//            kSecClass as String: kSecClassGenericPassword,
//            kSecAttrAccount as String: key
//        ]
//        
//        let status = SecItemDelete(query as CFDictionary)
//        
//        return status == errSecSuccess
//    }
//}
