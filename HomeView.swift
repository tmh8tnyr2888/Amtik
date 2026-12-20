import SwiftUI
import WebKit

struct HomeView: View {
    @State private var selectedURL: String? = nil
    @State private var pageTitle = ""

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.035, green: 0.045, blue: 0.12),
                    Color(red: 0.12, green: 0.045, blue: 0.25)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            if let url = selectedURL {
                VStack(spacing: 0) {
                    HStack {
                        Button {
                            selectedURL = nil
                        } label: {
                            Label("الرئيسية", systemImage: "chevron.right")
                                .foregroundColor(.white)
                        }
                        Spacer()
                        Text(pageTitle)
                            .foregroundColor(.white)
                            .font(.headline)
                    }
                    .padding()

                    DesktopWebView(urlString: url)
                }
            } else {
                VStack(spacing: 28) {
                    Spacer()

                    Image(systemName: "sparkles.tv")
                        .font(.system(size: 65))
                        .foregroundStyle(.cyan)

                    Text("AM VIDEO HD")
                        .font(.system(size: 34, weight: .black))
                        .foregroundColor(.white)

                    Text("تجربة مشاهدة وتحميل بجودة عالية")
                        .foregroundColor(.white.opacity(0.7))

                    VStack(spacing: 18) {
                        actionButton(
                            title: "تعديل جودة الفيديو",
                            subtitle: "تحسين جودة الفيديو عبر الأداة",
                            icon: "4k.tv",
                            color: .cyan
                        ) {
                            pageTitle = "تعديل جودة الفيديو"
                            selectedURL = "https://micheal-plus.com/hd/"
                        }

                        actionButton(
                            title: "الدخول إلى تيك توك",
                            subtitle: "تصفح تيك توك بوضع سطح المكتب",
                            icon: "play.rectangle.fill",
                            color: .purple
                        ) {
                            pageTitle = "TikTok"
                            selectedURL = "https://www.tiktok.com/"
                        }
                    }
                    .padding(.horizontal, 25)

                    Spacer()

                    Text("AM VIDEO HD • 2026")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.4))
                        .padding(.bottom, 25)
                }
            }
        }
        .environment(\.layoutDirection, .rightToLeft)
    }

    func actionButton(
        title: String,
        subtitle: String,
        icon: String,
        color: Color,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            HStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.system(size: 30))
                    .foregroundColor(color)
                    .frame(width: 55)

                VStack(alignment: .leading, spacing: 7) {
                    Text(title)
                        .font(.headline)
                        .foregroundColor(.white)

                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.65))
                }

                Spacer()

                Image(systemName: "arrow.left.circle.fill")
                    .foregroundColor(color)
                    .font(.title2)
            }
            .padding(20)
            .background(.white.opacity(0.09))
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(color.opacity(0.35), lineWidth: 1)
            )
        }
    }
}

struct DesktopWebView: UIViewRepresentable {
    let urlString: String

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        let webView = WKWebView(
            frame: .zero,
            configuration: configuration
        )

        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.customUserAgent = "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Safari/605.1.15"

        if let url = URL(string: urlString) {
            webView.load(URLRequest(url: url))
        }

        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}
}
