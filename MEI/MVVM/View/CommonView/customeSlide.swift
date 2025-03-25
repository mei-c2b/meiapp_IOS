import SwiftUI
import UserNotifications

struct DownloadView: View {
    @StateObject private var downloadManager = DownloadManager()

    let fileURL = URL(string: "https://meiapp-api.visionsdemo.com/api/static/chats/chat_file_e40d38c6-06a9-4f9f-b916-b0e4b409cb07.png")!
    var destinationURL: URL {
        // Save the file in the Documents directory
        let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        return documentsDirectory.appendingPathComponent("downloadedFile\(Date().description).png")
    }
    

    var body: some View {
        VStack(spacing: 20) {
            if downloadManager.isDownloading {
                Text("Downloading...")
                    .font(.title)
                ProgressView(value: downloadManager.progress, total: 1.0)
                    .progressViewStyle(LinearProgressViewStyle())
                    .frame(width: 200)
                Text("\(Int(downloadManager.progress * 100))%")
                    .font(.body)
            } else if downloadManager.downloadComplete {
                Text("Download Complete!")
                    .font(.title)
                    .foregroundColor(.green)
//                    .onAppear {
//                        // Schedule a notification 5 seconds after pressing the button
//                        NotificationManager.shared.scheduleNotification(in: 1, title: "Hello", body: "This is a local notification!", userInfo: [:])
//                    }
            } else {
                Text("Tap to download the file")
                    .font(.title)
            }
            
            Button(action: {
                downloadManager.downloadFile(from: fileURL, to: destinationURL)
            }) {
                Text("Start Download")
                    .font(.title2)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .disabled(downloadManager.isDownloading)
            
            if let errorMessage = downloadManager.errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .padding()
            }
        }
        .onAppear(){
            // 1 checking for permission
            UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { success, error in
                if success {
                    print("Permission approved!")
                } else if let error = error {
                    print(error.localizedDescription)
                }
            }
        }
        .padding()
    }
}
//
//import SwiftUI
//import UserNotifications
//struct ScheduleNotification: View {
//
//
//    var body: some View {
//        VStack {
//            Button("Schedule a notification") {
//                // Schedule a notification 5 seconds after pressing the button
//                    NotificationManager.shared.scheduleNotification(in: 1, title: "Hello", body: "This is a local notification!")
//            }.font(.title)
//        }
//        .padding()
//        .onAppear(){
//            // 1 checking for permission
//            UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { success, error in
//                if success {
//                    print("Permission approved!")
//                } else if let error = error {
//                    print(error.localizedDescription)
//                }
//            }
//        }
//    }
//}
