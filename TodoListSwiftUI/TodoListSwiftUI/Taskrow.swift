import SwiftUI
struct TaskRow: View {
    let todo: TodoItem
    @EnvironmentObject var vm: TodoViewModel

    var body: some View {
        HStack {
            Image(systemName: todo.isDone ? "checkmark.circle.fill" : "circle")
                .foregroundColor(todo.isDone ? .green : .secondary)
                .onTapGesture { vm.toggle(todo) }

            Text(todo.title)
                .strikethrough(todo.isDone)
                .foregroundColor(todo.isDone ? .secondary : .primary)
        }
    }
}
