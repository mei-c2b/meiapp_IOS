//
//  SplashView.swift
//  MEI
//
//  Created by Visions  IOS on 05/07/24.
//

import SwiftUI

struct SplashView: View {
    @EnvironmentObject var appRootManager: AppRootManager
    
    //    @State private var isActiveSelectAppLanguage : Bool = false
    //    @State private var isActiveHomeView : Bool = false
    //    @State private var isActiveLoginView : Bool = false
    //    @State private var isActiveOnboardingView : Bool = false
    @State private var showContentView = true
    @State private var isAppUpdateAvailable: (Bool,String?) = (false, nil)
    @State private var showVersionAlert: Bool = false
    @State private var appStoreURL: String = "https://apps.apple.com/us/app/mei-app/id6738125988"
    @Environment(\.scenePhase) var scenePhase
    
    @EnvironmentObject var networkMonitor: NetworkMonitor
    
    var body: some View {
        if networkMonitor.isConnected {
        if #available(iOS 16.0, *) {
            NavigationStack {
                mainView
//                    .navigationDestination(isPresented: $isActiveSelectAppLanguage) {
//                        SelectAppLanguage()
//                    }
//                    .navigationDestination(isPresented: $isActiveHomeView) {
//                        DashboardView()
//                    }
//                    .navigationDestination(isPresented: $isActiveLoginView) {
//                        LoginView()
//                    }
//                    .navigationDestination(isPresented: $isActiveOnboardingView) {
//                        OnboardingView()
//                    }
            }
        } else {
            NavigationView {
//                NavigationLink(destination: SelectAppLanguage(), isActive: $isActiveSelectAppLanguage){
//                    EmptyView()
//                }
//                NavigationLink(destination: DashboardView(), isActive: $isActiveHomeView){
//                    EmptyView()
//                }
//                NavigationLink(destination: LoginView(), isActive: $isActiveLoginView){
//                    EmptyView()
//                }
//                NavigationLink(destination: OnboardingView(), isActive: $isActiveOnboardingView){
//                    EmptyView()
//                }
                mainView
            }
        }
        } else {
            NoNetworkView()
                .onAppear {
                    self.enableLightStatusBar(viewName: .None)
                }
        }
    }
    
    var mainView: some View {
        VStack {
            ZStack {
                Image(.splashBg)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .clipShape(RoundedRectangle(cornerRadius: 0))
                    .padding(0)
                Image(.splashAppicon)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
//                    .clipShape(RoundedRectangle(cornerRadius: 25))
                    .padding()
                    .frame(width: 200, height: 200)
            }
//            .onAppear {
//                setRootView()
////                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
////                    if (Prefs.shared.isAccessToken.isEmpty == true) {
////                        if (Prefs.shared.isLanguageScreen == false) {
////                            isActiveSelectAppLanguage = true
////                        } else if (Prefs.shared.isOnboardingScreen == false) {
////                            isActiveOnboardingView = true
////                        } else {
////                            isActiveLoginView = true
////                        }
////                    } else {
////                        isActiveHomeView = true
////                    }
////                }
//            }
        }
        .onOpenURL { url in
            if Utility().matchesUserShareProfilePattern(url.absoluteString) == true {
                if let supplierID: Int = Utility().extractUserID(from: url.absoluteString) {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                        NotificationCenter.default.post(name: Notification.Name.taskOpenSharedProfile, object: ["supplier_id": supplierID, "type": "user/ /info"])
                    }
                }
            }
        }
        .alert(isPresented: $showVersionAlert) {
            Alert(title: Text("App Update Available"), message: Text("A new version (\(isAppUpdateAvailable.1 ?? "")) is available. Please update the app."), dismissButton: .default(Text(LocalizedText.update.localized().uppercased())) {
                print("user tapped on version alert")
                if let url = URL(string: appStoreURL ?? "") {
                    UIApplication.shared.open(url)
                }
            })
        }
//        .onChange(of: isAppUpdateAvailable.0) { newValue in
//            if newValue == true {
//                showVersionAlert = true
//            }
//        }
        .task {
            print("appUpdateAvailable")
            appUpdateAvailable { status, version in
                isAppUpdateAvailable = (status, version)
                if status {
                    showVersionAlert = true
                } else {
                    setRootView()
                }
            }
        }
        .onChange(of: scenePhase) { newPhase in
            if newPhase == .active {
                print("Active")
                if isAppUpdateAvailable.0 == true {
                    showVersionAlert = true
                }
            } else if newPhase == .inactive {
                print("Inactive")
            } else if newPhase == .background {
                print("Background")
            }
        }
    }
    
    
    func setRootView() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            if (Prefs.shared.isAccessToken.isEmpty == true) {
                if (Prefs.shared.isLanguageScreen == false) {
                    appRootManager.currentRoot = .firstTimeFlow
                } else if (Prefs.shared.isOnboardingScreen == false) {
                    appRootManager.currentRoot = .firstTimeFlow
                } else {
                    appRootManager.currentRoot = .authentication
                }
            } else {
                appRootManager.currentRoot = .dashboard
            }
        }
    }
    
//    var body: some View {
//        if showContentView {
//            NavigationStack {
//                NavigationLink(destination: SelectAppLanguage(), isActive: $isActiveSelectAppLanguage){
//                    EmptyView()
//                }
//                NavigationLink(destination: DashboardView(), isActive: $isActiveHomeView){
//                    EmptyView()
//                }
//                ZStack {
//                    Image(.splashBg)
//                        .resizable()
//                        .aspectRatio(contentMode: .fill)
//                        .clipShape(RoundedRectangle(cornerRadius: 0))
//                        .padding(0)
//                    Image(.splashAppicon)
//                        .resizable()
//                        .aspectRatio(contentMode: .fit)
//                        .clipShape(RoundedRectangle(cornerRadius: 25))
//                        .padding()
//                        .frame(width: 200, height: 200)
//                }
//                .onAppear {
//                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
//                        if (Prefs.shared.isDeviceToken.isEmpty == true) {
//                            isActiveSelectAppLanguage = true
//                        } else {
//                            isActiveHomeView = true
//                        }
//                    }
//                }
//                .onReceive(NotificationCenter.default.publisher(for: .languageChanged)) { _ in
//                           // Refresh the UI when the language changes
//                           // SwiftUI will automatically update the view when the observed object changes
//                    print("languageChanged true")
////                    showContentView.toggle()
//                       }
//            }
//        } else {
//            NavigationStack {
//                NavigationLink(destination: SelectAppLanguage(), isActive: $isActiveSelectAppLanguage){
//                    EmptyView()
//                }
//                NavigationLink(destination: DashboardView(), isActive: $isActiveHomeView){
//                    EmptyView()
//                }
//                ZStack {
//                    Image(.splashBg)
//                        .resizable()
//                        .aspectRatio(contentMode: .fill)
//                        .clipShape(RoundedRectangle(cornerRadius: 0))
//                        .padding(0)
//                    Image(.splashAppicon)
//                        .resizable()
//                        .aspectRatio(contentMode: .fit)
//                        .clipShape(RoundedRectangle(cornerRadius: 25))
//                        .padding()
//                        .frame(width: 200, height: 200)
//                }
//                .onAppear {
//                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
//                        if (Prefs.shared.isDeviceToken.isEmpty == true) {
//                            isActiveSelectAppLanguage = true
//                        } else {
//                            isActiveHomeView = true
//                        }
//                    }
//                }
//                .onReceive(NotificationCenter.default.publisher(for: .languageChanged)) { _ in
//                           // Refresh the UI when the language changes
//                           // SwiftUI will automatically update the view when the observed object changes
//                    print("languageChanged true")
////                    showContentView.toggle()
//                       }
//            }
//        }
//    }
    
    
    //Handling the app version

    func appUpdateAvailable(completion: @escaping (Bool, String?) -> Void) {
        guard let info = Bundle.main.infoDictionary,
              let identifier = info["CFBundleIdentifier"] as? String else {
            completion(false, nil)
            return
        }
        
        let storeInfoURL = "https://itunes.apple.com/IN/lookup?bundleId=\(identifier)"
        
        // Get the current app version
        guard let currentVersion = info["CFBundleShortVersionString"] as? String else {
            completion(false, nil)
            return
        }
        
        // Create the URL
        guard let url = URL(string: storeInfoURL) else {
            completion(false, nil)
            return
        }
        
        // Perform the network request asynchronously using URLSession
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                print("Error fetching data: \(error.localizedDescription)")
                completion(false, nil)
                return
            }
            
            guard let data = data else {
                completion(false, nil)
                return
            }
            
            do {
                // Deserialize the JSON data
                if let dict = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any],
                   let results = dict["results"] as? [[String: Any]],
                   let appStoreVersion = results.first?["version"] as? String {
                    
                    // Compare versions
                    if appStoreVersion > currentVersion {
                        completion(true, appStoreVersion)
                    } else {
                        completion(false, nil)
                    }
                } else {
                    completion(false, nil)
                }
            } catch {
                print("Error parsing JSON: \(error.localizedDescription)")
                completion(false, nil)
            }
        }.resume()
    }

    
//    func appUpdateAvailable() -> (Bool,String?) {
//        
//        guard let info = Bundle.main.infoDictionary,
//              let identifier = info["CFBundleIdentifier"] as? String else {
//            return (false,nil)
//        }
//        
//        //        let storeInfoURL: String = "http://itunes.apple.com/lookupbundleId=\(identifier)&country=IN"
//        let storeInfoURL:String = "https://itunes.apple.com/IN/lookup?bundleId=\(identifier)"
//        var upgradeAvailable = false
//        var versionAvailable = ""
//        
//        // Get the main bundle of the app so that we can determine the app's version number
//        let bundle = Bundle.main
//        if let infoDictionary = bundle.infoDictionary {
//            // The URL for this app on the iTunes store uses the Apple ID for the  This never changes, so it is a constant
//            let urlOnAppStore = NSURL(string: storeInfoURL)
//            if let dataInJSON = NSData(contentsOf: urlOnAppStore! as URL) {
//                // Try to deserialize the JSON that we got
//                if let dict: NSDictionary = try?
//                    JSONSerialization.jsonObject(with: dataInJSON as Data, options: JSONSerialization.ReadingOptions.allowFragments) as! [String: AnyObject] as NSDictionary? {
//                    if let results:NSArray = dict["results"] as? NSArray {
//                        let versionDict = NSMutableDictionary(dictionary: results[0] as! [String:Any])
//                        
//                        if let appStoreversion = versionDict.object(forKey: "version") as? String {
//                            
//                            // Get the version number of the current version installed on device
//                            if let currentVersion = infoDictionary["CFBundleShortVersionString"] as? String {
//                                // Check if they are the same. If not, an upgrade is available.
//                                print("\(appStoreversion)")
//                                print("\(currentVersion)")
//
////                                if appStoreversion > currentVersion{
////                                    // show alert here force update
////                                    upgradeAvailable = true
////                                    versionAvailable = appStoreversion
////                                }
//    //                            else
//                                if appStoreversion != currentVersion {
//                                    upgradeAvailable = true
//                                    versionAvailable = appStoreversion
//                                }
//                            }
//                        }
//                    }
//                }
//            }
//        }
//        return (upgradeAvailable,versionAvailable)
//    }

//    func checkAppVersion(controller: UIViewController){
//        
//        let appVersion = appUpdateAvailable()
//        
//        if appVersion.0 {
//            alertController(controller: controller, title: "New Update", message: "New version \(appVersion.1 ?? "") is available")
//        }
//    }


//    func  alertController(controller:UIViewController,title: String,message: String){
//        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
//        alertController.addAction(UIAlertAction(title: "Update", style: .default, handler: { alert in
//                        
//            //itms-apps://itunes.apple.com/app/ewap/id1536714073
//            guard let url = URL(string: "https://apps.apple.com/us/app/cdoc-see-your-doctor-anytime/id1133534055") else { return }
//            if #available(iOS 10.0, *) {
//                UIApplication.shared.open(url, options: [:], completionHandler: nil)
//            } else {
//                UIApplication.shared.openURL(url)
//            }
//        }))
//        DispatchQueue.main.async {
//            controller.present(alertController, animated: true)
//        }
//        
//    }

}

#Preview {
    SplashView()
}
