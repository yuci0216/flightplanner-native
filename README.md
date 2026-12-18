# FlightPlanner 原生 iOS 殼

輕量 WKWebView 殼（SwiftUI），載入 https://flightplanner.yuci0216.workers.dev 。
選原生殼而非 Capacitor：無 npm 相依、維護最簡單，Live Activity/小工具之後以原生 extension 加入。

- 安裝教學（使用者照做）：`README-安裝教學.md`
- 專案規格：`project.yml`（XcodeGen 產生 .xcodeproj）
- 雲端建置：`.github/workflows/build-ipa.yml`（macOS runner 產未簽名 IPA，AltStore 簽名側載）
- 擴充預留：`Extensions/README-LiveActivity-Widget.md`

本機（Windows/Linux）無法編譯 iOS，建置一律走 GitHub Actions。
