import SwiftUI
import WebKit
import Combine

struct ContentView: View {
    @StateObject private var model = KiotWebViewModel()

    var body: some View {
        VStack(spacing: 0) {
            header

            KiotWebView(model: model)
                .frame(maxWidth: .infinity, maxHeight: .infinity)

            toolbar
        }
        .tint(Color(red: 0.08, green: 0.58, blue: 0.34))
        .background(Color(.systemBackground))
    }

    private var header: some View {
        HStack(spacing: 11) {
            Image(systemName: "storefront.fill")
                .font(.system(size: 23, weight: .semibold))
                .foregroundStyle(.green)

            VStack(alignment: .leading, spacing: 2) {
                Text("HI KIOTVIET")
                    .font(.headline.weight(.bold))
                Text("Quản lý cửa hàng")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Button {
                model.goHome()
            } label: {
                Image(systemName: "house.fill")
                    .font(.system(size: 17, weight: .semibold))
            }
            .accessibilityLabel("Trang chủ")

            Button {
                model.reload()
            } label: {
                Image(systemName: "arrow.clockwise")
                    .font(.system(size: 17, weight: .semibold))
            }
            .accessibilityLabel("Tải lại")
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(.bar)
    }

    private var toolbar: some View {
        HStack {
            Button {
                model.goBack()
            } label: {
                Label("Quay lại", systemImage: "chevron.left")
            }
            .disabled(!model.canGoBack)

            Spacer()

            Button {
                model.goForward()
            } label: {
                Label("Tiếp", systemImage: "chevron.right")
            }
            .disabled(!model.canGoForward)

            Spacer()

            Button {
                model.goHome()
            } label: {
                Label("KiotViet", systemImage: "house")
            }
        }
        .font(.subheadline)
        .padding(.horizontal, 16)
        .padding(.vertical, 11)
        .background(.bar)
    }
}

@MainActor
final class KiotWebViewModel: ObservableObject {
    @Published private(set) var canGoBack = false
    @Published private(set) var canGoForward = false

    weak var webView: WKWebView?

    // Mở website KiotViet chính thức; đăng nhập và tính năng phụ thuộc dịch vụ KiotViet.
    private let homeURL = URL(string: "https://www.kiotviet.vn/")!

    func attach(_ view: WKWebView) {
        webView = view
        if view.url == nil {
            view.load(URLRequest(url: homeURL))
        }
        updateNavigationState()
    }

    func goHome() {
        webView?.load(URLRequest(url: homeURL))
    }

    func reload() {
        webView?.reload()
    }

    func goBack() {
        webView?.goBack()
    }

    func goForward() {
        webView?.goForward()
    }

    func updateNavigationState() {
        canGoBack = webView?.canGoBack ?? false
        canGoForward = webView?.canGoForward ?? false
    }
}

struct KiotWebView: UIViewRepresentable {
    @ObservedObject var model: KiotWebViewModel

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.websiteDataStore = .default()

        let view = WKWebView(frame: .zero, configuration: configuration)
        view.navigationDelegate = context.coordinator
        view.allowsBackForwardNavigationGestures = true
        view.scrollView.contentInsetAdjustmentBehavior = .automatic

        model.attach(view)
        return view
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(model: model)
    }

    final class Coordinator: NSObject, WKNavigationDelegate {
        private let model: KiotWebViewModel

        init(model: KiotWebViewModel) {
            self.model = model
        }

        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            model.updateNavigationState()
        }

        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
            model.updateNavigationState()
        }

        func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
            model.updateNavigationState()
        }

        func webView(_ webView: WKWebView,
                     decidePolicyFor navigationAction: WKNavigationAction,
                     decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            guard let url = navigationAction.request.url else {
                decisionHandler(.cancel)
                return
            }

            let scheme = url.scheme?.lowercased() ?? ""
            if scheme == "https" || scheme == "http" {
                decisionHandler(.allow)
            } else {
                decisionHandler(.cancel)
            }
        }
    }
}
