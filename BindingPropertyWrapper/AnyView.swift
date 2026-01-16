import SwiftUI

struct AnyViewExample: View {

    @State private var isLoggedIn = false

    var body: some View {
        VStack(spacing: 20) {
            headerView()       // returns AnyView
            Button(isLoggedIn ? "Logout" : "Login") {
                isLoggedIn.toggle()
            }
        }
        .padding()
    }

    // Function returning different views → wrapped in AnyView
    func headerView() -> AnyView {
        if isLoggedIn {
            return AnyView(
                Text("Welcome Back 👋")
                    .font(.title)
                    .foregroundColor(.green)
            )
        } else {
            return AnyView(
                Image(systemName: "lock.fill")
                    .font(.system(size: 40))
                    .foregroundColor(.red)
            )
        }
    }
}
#Preview {
    AnyViewExample()
}
