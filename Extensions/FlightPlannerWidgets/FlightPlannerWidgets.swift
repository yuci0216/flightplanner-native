// 骨架（尚未加入 build target）：Widget bundle 入口（小工具 + Live Activity）。
// 啟用方式見 ../README-LiveActivity-Widget.md。
// 注意：免費 Apple ID 無 APNs 推播，Live Activity 僅能本地更新。
import ActivityKit
import SwiftUI
import WidgetKit

@main
struct FlightPlannerWidgets: WidgetBundle {
    var body: some Widget {
        FlightLiveActivity()
        // 之後再加：NextFlightWidget()（下一班航班小工具）
    }
}

struct FlightLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: FlightActivityAttributes.self) { context in
            // 鎖定畫面呈現（骨架）
            VStack(alignment: .leading, spacing: 4) {
                Text("\(context.attributes.flightNumber)  \(context.attributes.origin) → \(context.attributes.destination)")
                    .font(.headline)
                Text(context.state.status)
                    .font(.subheadline)
            }
            .padding()
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Text(context.attributes.flightNumber).font(.headline)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text(context.state.gate ?? "—").font(.headline)
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text(context.state.status).font(.subheadline)
                }
            } compactLeading: {
                Image(systemName: "airplane")
            } compactTrailing: {
                Text(context.attributes.destination)
            } minimal: {
                Image(systemName: "airplane")
            }
        }
    }
}
