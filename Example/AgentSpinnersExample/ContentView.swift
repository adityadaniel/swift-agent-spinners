import SwiftUI
import AgentSpinners

struct ContentView: View {
    @State private var activeTab: Tab = .all

    enum Tab: String, CaseIterable, Identifiable {
        case all = "All"
        case braille = "Braille"
        case ascii = "ASCII"
        case arrows = "Arrows"
        case emoji = "Emoji"
        var id: String { rawValue }
    }

    private var visibleStyles: [SpinnerStyle] {
        switch activeTab {
        case .all: return SpinnerStyle.allCases
        case .braille: return SpinnerStyle.allCases.filter { $0.category == .braille }
        case .ascii: return SpinnerStyle.allCases.filter { $0.category == .ascii }
        case .arrows: return SpinnerStyle.allCases.filter { $0.category == .arrows }
        case .emoji: return SpinnerStyle.allCases.filter { $0.category == .emoji }
        }
    }

    private let columns = Array(
        repeating: GridItem(.flexible(), spacing: 8),
        count: 4
    )

    var body: some View {
        VStack(spacing: 0) {
            header
            tabBar
            grid
        }
        .background(Color(red: 0.04, green: 0.04, blue: 0.04))
        .ignoresSafeArea(edges: .bottom)
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        HStack {
            Text("Agent Spinners — \(SpinnerStyle.allCases.count) spinners")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.white)
            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.top, 8)
        .padding(.bottom, 16)
    }

    private var tabBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 6) {
                ForEach(Tab.allCases) { tab in
                    Button {
                        activeTab = tab
                    } label: {
                        Text(tab.rawValue)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(tab == activeTab ? .white : .white.opacity(0.4))
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(
                                Capsule()
                                    .fill(tab == activeTab
                                          ? Color.white.opacity(0.12)
                                          : Color.white.opacity(0.05))
                            )
                    }
                }
            }
            .padding(.horizontal, 16)
        }
        .frame(height: 44)
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(Color.white.opacity(0.08))
                .frame(height: 0.5)
        }
    }

    private var grid: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 8) {
                ForEach(visibleStyles, id: \.self) { style in
                    SpinnerCell(style: style)
                }
            }
            .padding(16)
            .padding(.bottom, 40)
        }
    }
}

#Preview {
    ContentView()
}
