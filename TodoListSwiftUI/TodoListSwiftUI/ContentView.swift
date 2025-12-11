import SwiftUI



// MARK: - Views
struct ContentView: View {
    @EnvironmentObject var vm: TodoViewModel
    @State private var newTask = ""
    @FocusState private var inputFocused: Bool
    @State private var editMode: EditMode = .inactive

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                inputBar

                List {
                    ForEach($vm.todos) { $todo in
                        
                        
//                        NavigationLink {
//                            TodoDetailView(todo: todo) // push detail
//                        } label: {
//                            TaskRow(todo: todo)
//                        }
                        
                        NavigationLink{
                            TodoDetailView(todo: $todo)
                        } label:{
            
                            TaskRow(todo: todo)
                                .swipeActions {
                                    Button(role: .destructive) {
                                        if let index = vm.todos.firstIndex(of: todo) {
                                            vm.delete(at: IndexSet(integer: index))
                                        }
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
                                    
                                }
                        }
                   }
                   .onMove(perform: vm.move)
                        
                }
                .listStyle(.plain)
            }
            .navigationTitle("My Tasks")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    EditButton()
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: pasteSample) {
                        Image(systemName: "square.and.pencil")
                    }
                    .help("Add sample task")
                }
            }
//            .environment(\.editMode, $editMode)
//            .navigationDestination(for: TodoItem.self) { todo in
//                TodoDetailView(todo: todo, vm: vm)
//            }
        }
    }

    private var inputBar: some View {
        HStack {
            TextField("Add a task…", text: $newTask)
                .textFieldStyle(.roundedBorder)
                .submitLabel(.done)
                .focused($inputFocused)
                .onSubmit(addTask)

            Button(action: addTask) {
                Image(systemName: "plus.circle.fill")
                    .font(.title2)
            }
            .disabled(newTask.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
        .padding(.horizontal)
    }

    private func addTask() {
        guard !newTask.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        vm.add(newTask)
        newTask = ""
        inputFocused = false
    }

    private func pasteSample() {
        vm.add("Sample Task")
    }
}



// MARK: - Preview
#Preview {
    ContentView().environmentObject(TodoViewModel())
}

