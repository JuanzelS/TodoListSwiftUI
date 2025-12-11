import SwiftUI

struct TodoDetailView: View {
    @Binding var todo: TodoItem
    
    var body: some View {
        Form {
            Section("Task") {
                TextField("Title", text: $todo.title)
                Toggle("Completed", isOn: $todo.isDone)
            }
        }
        .navigationTitle("Edit Task")
    }
}

#Preview {
    NavigationStack {
        TodoDetailView(todo: .constant(TodoItem(title: "Get Boba!")))
    }
}
