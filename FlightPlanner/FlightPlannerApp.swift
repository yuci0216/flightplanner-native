import SwiftUI

/// FlightPlanner 原生殼：WKWebView 載入公開站 https://flightplanner.yuci0216.workers.dev
/// 功能本體都在網站端，殼只負責原生體驗（啟動畫面、圖示、安全區、離線提示、外部連結）。
/// 之後 Live Activity / 小工具以原生 extension 加入，見 Extensions/ 說明。
@main
struct FlightPlannerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
        }
    }
}
