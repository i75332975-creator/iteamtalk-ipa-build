import SwiftUI

struct ContentView: View {
    @StateObject private var model = BrowserModel()

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                WebView(webView: model.webView)

                if model.isLoading {
                    HStack(spacing: 8) {
                        ProgressView()
                        Text("불러오는 중")
                            .font(.footnote)
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .background(Color(UIColor.secondarySystemBackground))
                    .cornerRadius(14)
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("페이지를 불러오는 중입니다")
                }
            }

            Divider()

            HStack(spacing: 0) {
                barButton(title: "뒤로", systemImage: "chevron.backward", enabled: model.canGoBack) {
                    model.goBack()
                }
                barButton(title: "앞으로", systemImage: "chevron.forward", enabled: model.canGoForward) {
                    model.goForward()
                }
                barButton(title: "홈", systemImage: "house", enabled: true) {
                    model.loadHome()
                }
                barButton(title: "새로고침", systemImage: "arrow.clockwise", enabled: true) {
                    model.reload()
                }
            }
            .padding(.vertical, 4)
            .background(Color(UIColor.systemBackground))
        }
    }

    @ViewBuilder
    private func barButton(title: String,
                           systemImage: String,
                           enabled: Bool,
                           action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(spacing: 2) {
                Image(systemName: systemImage)
                    .font(.system(size: 20, weight: .semibold))
                Text(title)
                    .font(.caption2)
            }
            .frame(maxWidth: .infinity, minHeight: 46)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(!enabled)
        .opacity(enabled ? 1.0 : 0.35)
        .accessibilityLabel(title)
        .accessibilityAddTraits(.isButton)
    }
}
