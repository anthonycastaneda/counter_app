import SwiftUI

struct ContentView: View {
    @State private var startDate: Date = Date()
    @State private var now: Date = Date()
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    private var isFuture: Bool {
        startDate > now
    }

    private var elapsed: DateComponents {
        let calendar = Calendar.current
        if startDate > now {
            return DateComponents()
        }
        return calendar.dateComponents([.day, .hour, .minute, .second], from: startDate, to: now)
    }

    var body: some View {
        ZStack {
            Color(.windowBackgroundColor)
            VStack(spacing: 24) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Elapsed Time Counter")
                        .font(.system(.title2, design: .rounded).weight(.semibold))
                        .foregroundColor(.primary)
                    Text("Pick a start date and watch the count climb in real time.")
                        .font(.system(.subheadline, design: .rounded))
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                VStack(spacing: 16) {
                    DatePicker(
                        "Start date",
                        selection: $startDate,
                        displayedComponents: [.date, .hourAndMinute]
                    )
                    .labelsHidden()
                    .datePickerStyle(.graphical)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(Color(nsColor: NSColor.controlBackgroundColor))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .stroke(Color(nsColor: NSColor.separatorColor), lineWidth: 1)
                    )

                    VStack(spacing: 12) {
                        HStack {
                            Text(isFuture ? "Select a start date in the past" : "Counting from")
                                .font(.system(.callout, design: .rounded))
                                .foregroundColor(isFuture ? .pink : .secondary)
                            Spacer()
                            Text(startDate.formatted(date: .abbreviated, time: .shortened))
                                .font(.system(.callout, design: .rounded))
                                .foregroundColor(.primary)
                        }
                        .frame(maxWidth: .infinity)

                        HStack(spacing: 12) {
                            TimeBlock(label: "Days", value: elapsed.day ?? 0)
                            TimeBlock(label: "Hours", value: elapsed.hour ?? 0)
                            TimeBlock(label: "Minutes", value: elapsed.minute ?? 0)
                            TimeBlock(label: "Seconds", value: elapsed.second ?? 0)
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(Color(nsColor: NSColor.controlBackgroundColor))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(Color(nsColor: NSColor.separatorColor), lineWidth: 1)
                    )
                }
            }
            .padding(28)
        }
        .background(Color(.windowBackgroundColor))
        .onReceive(timer) { input in
            now = input
        }
    }
}

struct TimeBlock: View {
    let label: String
    let value: Int

    var body: some View {
        VStack(spacing: 8) {
            Text("\(value)")
                .font(.system(size: 28, weight: .semibold, design: .rounded))
                .monospacedDigit()
                .foregroundColor(.primary)
            Text(label.uppercased())
                .font(.system(size: 11, weight: .semibold, design: .rounded))
                .foregroundColor(.secondary)
                .kerning(1.1)
        }
        .frame(maxWidth: .infinity, minHeight: 86)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(Color(nsColor: NSColor.textBackgroundColor))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .stroke(Color(nsColor: NSColor.separatorColor), lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 6)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .frame(width: 500, height: 380)
    }
}
