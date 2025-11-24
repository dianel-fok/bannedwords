import SwiftUI

struct ContentView: View {
    // In a real app, a state variable would determine whether to show
    // the LoginView or the MainTabView. For now, we'll show the main view.
    @State private var isLoggedIn = true

    var body: some View {
        if isLoggedIn {
            MainTabView()
        } else {
            LoginView()
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
