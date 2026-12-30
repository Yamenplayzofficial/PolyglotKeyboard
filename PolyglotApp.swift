import SwiftUI

@main
struct PolyglotApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 18) {
                Image(systemName: "character.bubble")
                    .font(.system(size: 48, weight: .medium))
                    .foregroundStyle(.blue)

                Text("Polyglot Keyboard")
                    .font(.largeTitle.bold())

                Text("A multilingual keyboard with translation built in.")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 12) {
                    Label("Full typing keyboard", systemImage: "keyboard")
                    Label("English QWERTY starter layout", systemImage: "textformat")
                    Label("Language switching foundation", systemImage: "globe")
                    Label("Hybrid translation integration comes next", systemImage: "arrow.triangle.2.circlepath")
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(.blue.opacity(0.08), in: RoundedRectangle(cornerRadius: 16))

                Text("To enable: Settings → General → Keyboard → Keyboards → Add New Keyboard → Polyglot.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.top, 8)

                Spacer()
            }
            .padding()
            .navigationTitle("Welcome")
        }
    }
}
