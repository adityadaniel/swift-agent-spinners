import SwiftUI
import AgentSpinners

struct SpinnerCell: View {
    let style: SpinnerStyle

    var body: some View {
        VStack(spacing: 10) {
            Text(style.rawValue)
                .font(.system(size: 10, weight: .medium))
                .foregroundColor(.white.opacity(0.4))
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.8)
            Spinner(style: style, size: 32, color: Color(white: 0.83))
                .frame(height: 32)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .padding(.horizontal, 12)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.white.opacity(0.04))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.white.opacity(0.07), lineWidth: 0.5)
                )
        )
    }
}
