import SwiftUI

struct FilterBadge: View {
    let text: String
    let onRemove: () -> Void

    enum Content {
        static let removeIcon = HomeView.Content.removeFilterIcon
    }

    var body: some View {
        HStack {
            Text(text)
            Button {
                onRemove()
            } label: {
                Image(systemName: Content.removeIcon)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(
            Capsule()
                .fill(.secondary.opacity(0.2))
        )
    }
}
