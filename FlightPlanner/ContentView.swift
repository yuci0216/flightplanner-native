import SwiftUI

struct ContentView: View {
    @StateObject private var model = WebViewModel()

    private let background = Color(red: 0.043, green: 0.071, blue: 0.125) // #0b1220

    var body: some View {
        ZStack {
            background.ignoresSafeArea()

            // WebView 尊重安全區（瀏海 / Dynamic Island / Home 指示條不遮內容），
            // 外圍由深色背景填滿，狀態列為淺色文字（Info.plist 設定）。
            WebView(model: model)

            if model.isLoading && !model.hasLoadedOnce {
                splash
            }

            if model.isOffline {
                offlineView
            }
        }
    }

    private var splash: some View {
        ZStack {
            background.ignoresSafeArea()
            VStack(spacing: 16) {
                Image(systemName: "airplane")
                    .font(.system(size: 56))
                    .foregroundColor(Color(red: 0.30, green: 0.64, blue: 1.0))
                Text("FlightPlanner")
                    .font(.title2.bold())
                    .foregroundColor(.white)
                Text("飛行計畫 · 航班追蹤")
                    .font(.subheadline)
                    .foregroundColor(Color(red: 0.56, green: 0.64, blue: 0.75))
                ProgressView()
                    .tint(.white)
                    .padding(.top, 8)
            }
        }
        .transition(.opacity)
    }

    private var offlineView: some View {
        ZStack {
            background.ignoresSafeArea()
            VStack(spacing: 16) {
                Image(systemName: "wifi.slash")
                    .font(.system(size: 48))
                    .foregroundColor(Color(red: 0.56, green: 0.64, blue: 0.75))
                Text("目前離線")
                    .font(.title3.bold())
                    .foregroundColor(.white)
                Text("FlightPlanner 需要網路連線載入航班與天氣資料。\n請確認 Wi-Fi 或行動數據後再試一次。")
                    .font(.subheadline)
                    .multilineTextAlignment(.center)
                    .foregroundColor(Color(red: 0.56, green: 0.64, blue: 0.75))
                Button("重新載入") { model.reload() }
                    .buttonStyle(.borderedProminent)
                    .padding(.top, 8)
            }
            .padding(32)
        }
    }
}
