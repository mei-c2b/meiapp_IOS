//
//  CongratulationsView.swift
//  MEI
//
//  Created by Visions  IOS on 30/07/24.
//

import SwiftUI

struct CongratulationsView: View {
    @EnvironmentObject var appRootManager: AppRootManager
    @State private var isActiveDashboardView: Bool = false
    @Binding var orderNumber: String
    @Binding var orderId: String
    
    @State var doctstr: String = ""
    
    var body: some View {
        VStack {
            NavigationLink(destination: DashboardView(), isActive: $isActiveDashboardView) {
                EmptyView()
            }
            Spacer().frame(height: 88)
            HStack {
                Image(.placeholderCongratulations)
                    .aspectRatio(contentMode: .fit)
            }
            .frame(height: 176)
            Spacer().frame(height: 86)
            Text(LocalizedText.congratulations_.localized())
                .font(MeiFontMontserrat.bold(size: 27))
                .foregroundColor(MeiColor.black)
            Spacer().frame(height: 16)
//            Text(LocalizedText.your_order_id_has_been_placed__.localized())
//            Text("Your order \(orderNumber) has been placed.".localized())
            Text("\(LocalizedText.your_order.localized()) \(orderNumber) \(LocalizedText.has_been_placed.localized())")
                .font(MeiFontMontserrat.medium(size: 17))
                .foregroundColor(MeiColor.gray)
                .padding(.horizontal,30)
                .multilineTextAlignment(.center)
//            Text(doctstr)
//            Button(action: {
//                doctstr = documentTypeResponse() ?? ""
//            }, label: {
//                Text("Doc type")
//            })
            Spacer()
            doneBottomButton
        }
        .navigationBarHidden(true)
    }
    
    var doneBottomButton: some View {
        Button {
            actionDoneButton()
        } label: {
            Text(LocalizedText.done.localized().uppercased())
                .font(MeiFontMontserrat.extraBold(size: 16.0))
                .foregroundColor(MeiColor.white)
                .frame(maxWidth: .infinity)
                .contentShape(Rectangle())
        }
        .frame(maxWidth: .infinity)
        .frame(height: 50)
        .background(LinearGradient.buttonGradient)
        .clipShape(RoundedRectangle(cornerRadius: 7.0))
        .padding(20.0)
    }
    
    //MARK: Action
    
    func actionDoneButton() {
        //navigate to
        print("action done button")
//        self.isActiveDashboardView = true
        APIManager.shared.cancelAllRequests()
        if  appRootManager.currentRoot == .showDashboard {
            appRootManager.currentRoot = .dashboard
        } else {
            appRootManager.currentRoot = .showDashboard
        }
    }
    
    private func documentTypeResponse() -> String? {

       
        var mutableArray: [[String:Any]] = []
        
     
            
            var dict: [String:Any] = [:]
//            dict.setValue(field.icaoCode, forKey: "ICAOCode")
//            dict.setValue(field.dCountryName, forKey: "dCountryName")
//            dict.setValue(field.dDescription, forKey: "dDescription")
//            dict.setValue(field.dFormat, forKey: "dFormat")
//            dict.setValue(field.dMRZ, forKey: "dMRZ")
//            dict.setValue(field.dType, forKey: "dType")
//            dict.setValue(field.dYear, forKey: "dYear")
//            dict.setValue(field.documentID, forKey: "documentID")
//            dict.setValue(field.isDeprecated, forKey: "isDeprecated")
//            dict.setValue(field.name, forKey: "name")
//            dict.setValue(field.pageIndex, forKey: "pageIndex")
            
            dict["FDSID"] = [ 22123 ]
            dict["ICAOCode"] = 52
            dict["dCountryName"] = "VFDVFD"
            dict["dDescription"] = "TS"
            dict["dFormat"] = 1
            dict["dMRZ"] = 0
            dict["dType"] = 5
            dict["dYear"] = "2025"
            dict["documentID"] = 0
            dict["isDeprecated"] = false
            dict["name"] = "daf"
            dict["pageIndex"] = 0
            
//            mutableArray.add(dict)
//            mutableArray.append(dict)
            mutableArray.append(dict)
        
        let statusDAta: [String:Any] = [
            "detailsOptical": [
                "docType": 1,
                "expiry": 1,
                "imageQA": 0,
                "mrz": 1,
                "overallStatus": 0,
                "pagesCount": 2,
                "security": 2,
                "text": 0,
                "vds": 2
            ],
            "detailsRFID": [
                "aa": 2,
                "bac": 2,
                "ca": 2,
                "overallStatus": 2,
                "pa": 2,
                "pace": 2,
                "ta": 2
            ],
            "optical": 0,
            "overallStatus": 0,
            "portrait": 2,
            "rfid": 2,
            "stopList": 2
        ]
            
        

        print("mutableArray",mutableArray)
        
        let json = #"{"name":"John Doe","age":30,"employers":["Apple","Facebook","Google"]}"#
        
        do {
            let jsonData = try JSONSerialization.data(withJSONObject:statusDAta,options: .prettyPrinted)
            let jsonString = String(data: jsonData, encoding: .utf8)
            return jsonString
        } catch {
            print(error.localizedDescription)
            return nil
        }
        
//        let swiftyArray : [String : Any] = [String : Any]()
//        swiftyArray.
//        do {
//            let data = try JSONSerialization.data(withJSONObject: mutableArray)
//            let prettyPrintedString = NSString(data: data, encoding: NSUTF8StringEncoding)
//            print(prettyPrintedString)
//        } catch {
//
//        }

//        do {
//            //Convert to Data
//            let jsonData = try JSONSerialization.data(withJSONObject: mutableArray, options: JSONSerialization.WritingOptions.prettyPrinted)
//            //Convert back to string. Usually only do this for debugging
//            if let JSONString = try String(data: jsonData, encoding: String.Encoding.utf8) {
//               print("HIMANSHU HERE \(JSONString)")
//            }
//            //In production, you usually want to try and cast as the root data structure. Here we are casting as a dictionary. If the root object is an array cast as [Any].
//            var json = try JSONSerialization.jsonObject(with: jsonData, options: JSONSerialization.ReadingOptions.mutableContainers) as? [String: Any]
//        } catch {
////            print(error.description)
//        }


     
//
//        // Convert the dictionary to JSON data
//        if let data = try? JSONSerialization.data(withJSONObject: mutableArray, options: .prettyPrinted) {
//            // Convert the data to a string
//            let jsonString = String(data: data, encoding: .utf8)
//            return jsonString
//        } else {
//            return nil
//        }
        
//        do {
//             // Convert NSMutableArray to JSON Data
//             let jsonData = try JSONSerialization.data(withJSONObject: mutableArray, options: .prettyPrinted)
//
//             // Convert JSON Data to String
//             if let jsonString = String(data: jsonData, encoding: .utf8) {
//                 print("doc type string: ", jsonData)
//                 return jsonString
//             } else {
//                 return nil
//             }
//         } catch {
//             print("Error serializing NSMutableArray to JSON: \(error)")
//             return nil
//         }
        
//        [
//            {
//                "FDSID": [
//                    22123
//                ],
//                "ICAOCode": "CHE",
//                "dCountryName": "Switzerland",
//                "dDescription": "Identity Card",
//                "dFormat": 0,
//                "dMRZ": false,
//                "dType": 12,
//                "dYear": "2023",
//                "documentID": 1416598337,
//                "isDeprecated": false,
//                "name": "Switzerland - Id Card (2023)",
//                "pageIndex": 0
//            },
//            {
//                "FDSID": [
//                    22123
//                ],
//                "ICAOCode": "CHE",
//                "dCountryName": "Switzerland",
//                "dDescription": "Identity Card",
//                "dFormat": 0,
//                "dMRZ": true,
//                "dType": 12,
//                "dYear": "2023",
//                "documentID": 1416611778,
//                "isDeprecated": false,
//                "name": "Switzerland - Id Card (2023) Side B",
//                "pageIndex": 1
//            }
//        ]

        
        
        
    }
}

#Preview {
    CongratulationsView(orderNumber: .constant("256-632"), orderId: .constant("22"))
}
