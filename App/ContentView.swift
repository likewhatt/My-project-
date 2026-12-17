
import SwiftUI

@main
struct MyProjectApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 25) {
                Image(systemName: "keyboard")
                    .font(.system(size: 65))
                    .foregroundColor(.red)

                Text("MyProject Keyboard")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)

                Text("Your custom alphabet keyboard")
                    .foregroundColor(.gray)

                VStack(alignment: .leading, spacing: 15) {
                    Label("Simple alphabet keyboard",
                          systemImage: "textformat")
                    Label("Auto Alpha mode",
                          systemImage: "bolt.fill")
                    Label("Three-dot settings menu",
                          systemImage: "ellipsis")
                    Label("Works in supported iOS apps",
                          systemImage: "iphone")
                }
                .foregroundColor(.white)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.white.opacity(0.08))
                .cornerRadius(15)

                Text("To activate: Settings → General → Keyboard → Keyboards → Add New Keyboard")
                    .font(.footnote)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
            }
            .padding()
        }
    }
}
