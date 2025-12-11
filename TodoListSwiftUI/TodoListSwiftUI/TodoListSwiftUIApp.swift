import SwiftUI

@main
struct TodoListSwiftUIApp: App {
    @StateObject private var vm = TodoViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(vm)
        }
    }
}
