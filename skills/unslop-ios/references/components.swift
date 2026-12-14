// Starting parts for a flat, quiet iOS layout. Copy what you need, then change colours, type and shape to fit the
// app's own direction. Colours are parameters or semantic styles on purpose.
import SwiftUI

/// The mark at the start of a row: it shows state, not decoration.
struct StateMark: View {
    enum Kind: Equatable { case todo, progress(Double), done }
    let kind: Kind
    @ScaledMetric(relativeTo: .body) private var size: CGFloat = 22

    var body: some View {
        ZStack {
            switch kind {
            case .todo:
                Circle().stroke(.secondary, style: StrokeStyle(lineWidth: 2, lineCap: .round, dash: [0, 4.6]))
            case .progress(let share):
                Circle().stroke(.quaternary, lineWidth: 2.4)
                Circle().trim(from: 0, to: min(max(share, 0), 1))
                    .stroke(.primary, style: StrokeStyle(lineWidth: 2.4, lineCap: .round))
                    .rotationEffect(.degrees(-90))
            case .done:
                Image(systemName: "checkmark.circle.fill").resizable().foregroundStyle(.secondary)
            }
        }
        .frame(width: size, height: size)
        .accessibilityHidden(true) // The row says the state in words.
    }
}

/// A section's label: quieter than what it labels. `To do · 3`.
struct QuietLabel: View {
    let title: LocalizedStringKey
    var count: Int?

    var body: some View {
        HStack(spacing: 0) {
            Text(title)
            if let count { Text(verbatim: " · \(count)").contentTransition(.numericText()) }
        }
        .font(.body.weight(.medium))
        .foregroundStyle(.secondary)
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isHeader)
    }
}

/// A row on the background: mark, title, one line, trailing. No card, no tile, no separator.
struct FlatRow<Mark: View, Trailing: View>: View {
    let title: Text
    let detail: Text
    @ViewBuilder var mark: Mark
    @ViewBuilder var trailing: Trailing
    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        let large = typeSize.isAccessibilitySize
        let layout = large ? AnyLayout(VStackLayout(alignment: .leading, spacing: 8)) : AnyLayout(HStackLayout(spacing: 16))
        layout {
            mark
            VStack(alignment: .leading, spacing: 3) {
                title.font(.body.weight(.medium)).foregroundStyle(.primary)
                detail.font(.subheadline).foregroundStyle(.secondary)
            }
            .lineLimit(large ? nil : 1)
            .frame(maxWidth: .infinity, alignment: .leading)
            trailing
        }
        .frame(minHeight: 60)
        .contentShape(.rect)
    }
}

/// The verb at the end of a row. It is drawn inside the row's button, so the whole row is one target.
struct VerbPill: View {
    let verb: LocalizedStringKey

    var body: some View {
        Text(verb)
            .font(.subheadline.weight(.semibold))
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .overlay(Capsule().strokeBorder(.quaternary))
    }
}

/// The content sinks a little while held and springs back.
struct FlatRowPress: ButtonStyle {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func makeBody(configuration: Configuration) -> some View {
        let pressed = configuration.isPressed
        configuration.label
            .scaleEffect(pressed && !reduceMotion ? 0.98 : 1)
            .opacity(pressed ? 0.65 : 1)
            .animation(pressed ? .easeOut(duration: 0.12) : .spring(response: 0.42, dampingFraction: 0.72), value: pressed)
    }
}

/// The one big thing on a screen.
struct HeroFigure: View {
    let value: String
    let unit: LocalizedStringKey
    @ScaledMetric(relativeTo: .largeTitle) private var size: CGFloat = 42

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 10) {
            Text(value)
                .font(.system(size: size, weight: .semibold))
                .monospacedDigit()
                .lineLimit(1)
                .minimumScaleFactor(0.6)
                .contentTransition(.numericText())
            Text(unit).font(.body).foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    ScrollView {
        VStack(alignment: .leading, spacing: 30) {
            HeroFigure(value: "1,196", unit: "kcal left")
            VStack(alignment: .leading, spacing: 4) {
                QuietLabel(title: "To do", count: 1)
                Button {} label: {
                    FlatRow(title: Text("Posture routine"), detail: Text("Follow the timers")) {
                        StateMark(kind: .todo)
                    } trailing: {
                        VerbPill(verb: "Start")
                    }
                }
                .buttonStyle(FlatRowPress())
            }
            VStack(alignment: .leading, spacing: 4) {
                QuietLabel(title: "So far")
                FlatRow(title: Text("Steps"), detail: Text("3,800 to go")) {
                    StateMark(kind: .progress(0.58))
                } trailing: {
                    Text("5,200").monospacedDigit()
                }
            }
        }
        .padding(.horizontal, 20)
    }
}
