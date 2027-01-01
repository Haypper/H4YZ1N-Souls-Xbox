import SwiftUI
import WebKit
struct WV: UIViewRepresentable {
  func makeUIView(context: Context) -> WKWebView {
    let c = WKWebViewConfiguration()
    c.allowsInlineMediaPlayback = true
    c.mediaTypesRequiringUserActionForPlayback = []
    let w = WKWebView(frame: .zero, configuration: c)
    w.isOpaque = false
    w.backgroundColor = .black
    w.scrollView.isScrollEnabled = false
    w.scrollView.bounces = false
    if let u = Bundle.main.url(forResource: "index", withExtension: "html") {
      w.loadFileURL(u, allowingReadAccessTo: u.deletingLastPathComponent())
    }
    return w
  }
  func updateUIView(_ v: WKWebView, context: Context) {}
}
@main struct H4SoulsApp: App { var body: some Scene { WindowGroup { WV().ignoresSafeArea() } } }
