// 骨架（尚未加入 build target）：Live Activity 資料模型。
// 啟用方式見 ../README-LiveActivity-Widget.md。
import ActivityKit
import Foundation

struct FlightActivityAttributes: ActivityAttributes {
    struct ContentState: Codable, Hashable {
        var status: String          // 例：準時 / 延誤 25 分 / 登機中
        var gate: String?           // 登機門（預測或手動更新）
        var estimatedDeparture: Date?
        var estimatedArrival: Date?
    }

    var flightNumber: String        // 例：TG633
    var origin: String              // 例：TPE
    var destination: String         // 例：BKK
    var scheduledDeparture: Date
    var scheduledArrival: Date
}
