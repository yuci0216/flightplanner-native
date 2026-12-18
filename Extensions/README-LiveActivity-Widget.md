# Live Activity / 小工具擴充（預留結構，尚未啟用）

目前原生殼只有主 app target。之後要加鎖定畫面即時動態（Live Activity）與桌面小工具時，
在這個資料夾放 WidgetKit extension 原始碼，並在 `project.yml` 新增 extension target。

## 預留檔案

- `FlightPlannerWidgets/FlightActivityAttributes.swift` — Live Activity 資料模型骨架
- `FlightPlannerWidgets/FlightPlannerWidgets.swift` — Widget bundle 入口骨架（小工具 + Live Activity UI）

這兩個檔案目前**不在任何 build target 內**，不會影響現在的 IPA。

## 啟用步驟（之後做）

1. `project.yml` 新增 target `FlightPlannerWidgets`（type: app-extension，
   platform: iOS，sources: Extensions/FlightPlannerWidgets），主 app 以
   `dependencies: [{ target: FlightPlannerWidgets }]` 嵌入。
2. 主 app `Info.plist` 取消註解 `NSSupportsLiveActivities`。
3. 資料共享：主 app 與 extension 用 App Group（`group.dev.yuci0216.flightplanner`）
   共享追蹤航班快取；殼透過 WKScriptMessageHandler 從網站接收航班狀態後，
   由原生端 `Activity.request(...)` 啟動/更新 Live Activity。
4. 小工具資料來源：extension 直接打公開站 API（需登入的資料改走 App Group 快取）。

## 免費 Apple ID 限制（重要）

- **無推播**：免費個人團隊不能用 APNs。Live Activity 只能靠 app 本地更新
  （app 開著或背景短暫執行時），無法像 Flighty 那樣遠端即時推延誤/登機門變更。
  延誤通知改用既有的 Email 通道（Gmail 寄信）代替。
- **7 天重簽**：側載 app 簽名 7 天到期，AltStore 需在到期前重新整理
  （手機與裝 AltServer 的電腦同 Wi-Fi、AltServer 執行中）。
- **3 app 上限**：免費 Apple ID 每台裝置同時最多 3 個側載 app，
  **AltStore 本身佔 1 個**，只剩 2 個名額；Widget/Live Activity extension
  會再消耗 App ID 配額（每週 10 個 App ID 上限），啟用前要評估名額。
- 付費 Apple Developer（US$99/年）可解除以上限制（1 年簽名、推播、TestFlight），
  之後想升級再說，專案結構不用改。
