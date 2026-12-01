import SwiftUI

@main
struct ArabicKeyboardApp: App {
    var body: some Scene {
        WindowGroup {
            VStack(spacing: 18) {
                Image(systemName: "keyboard")
                    .font(.system(size: 52))
                    .foregroundStyle(.blue)
                Text("Arabic iOS Keyboard")
                    .font(.largeTitle.bold())
                Text("فعّل لوحة المفاتيح من الإعدادات، ثم اخترها من زر 🌐 أثناء الكتابة.")
                    .multilineTextAlignment(.center)
                    .environment(\.layoutDirection, .rightToLeft)
                VStack(alignment: .leading, spacing: 10) {
                    Label("Settings → General → Keyboard", systemImage: "gear")
                    Label("Keyboards → Add New Keyboard", systemImage: "plus")
                    Label("Choose Arabic Keyboard", systemImage: "keyboard")
                }
                .font(.callout)
                .padding()
                .background(.secondary.opacity(0.12), in: RoundedRectangle(cornerRadius: 14))
                Text("الخصوصية: لا يطلب التطبيق الوصول الكامل ولا يرسل ما تكتبه إلى أي خادم.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .environment(\.layoutDirection, .rightToLeft)
            }
            .padding(24)
        }
    }
}
