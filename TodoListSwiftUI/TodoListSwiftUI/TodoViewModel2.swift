//import Foundation
//
//final class TodoViewModel: ObservableObject {
//    var objectWillChange: ObservableObjectPublisher
//    
//  ///  var objectWillChange: ObservableObjectPublisher
//    
//
//    // MARK: - Published State
//    @Published var todos: [TodoItem] = [] {
//        didSet { saveTodos() }
//    }
//
//    private let fileName = "tasks.json"
//
//    // MARK: - Init
//    init() {
//        migrateIfNeeded()
//        loadTodos()
//    }
//
//    // MARK: - CRUD
//    func add(_ title: String) {
//        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
//        guard !trimmed.isEmpty else { return }
//
//        let item = TodoItem(title: trimmed)
//        todos.append(item)
//    }
//
//    func delete(at offsets: IndexSet) {
//        todos.remove(atOffsets: offsets)
//    }
//
//    func toggle(_ item: TodoItem) {
//        guard let index = todos.firstIndex(of: item) else { return }
//        todos[index].isDone.toggle()
//    }
//
//    func move(from source: IndexSet, to destination: Int) {
//        todos.move(fromOffsets: source, toOffset: destination)
//    }
//
//    func update(_ newItem: TodoItem) {
//        guard let idx = todos.firstIndex(where: { $0.id == newItem.id }) else { return }
//        todos[idx] = newItem
//    }
//
//    // MARK: - Migration (UserDefaults → JSON)
//    private func migrateIfNeeded() {
//        let key = "tasks"
//
//        if let old = UserDefaults.standard.stringArray(forKey: key) {
//            let mapped = old.map { TodoItem(title: $0) }
//            todos = mapped
//            UserDefaults.standard.removeObject(forKey: key)
//            saveTodos()
//        }
//    }
//
//    // MARK: - Persistence
//    private func saveTodos() {
//        do {
//            let data = try JSONEncoder().encode(todos)
//            let url = getFileURL()
//            try data.write(to: url, options: [.atomic])
//        } catch {
//            print("Error saving todos:", error)
//        }
//    }
//
//    private func loadTodos() {
//        let url = getFileURL()
//
//        guard FileManager.default.fileExists(atPath: url.path) else {
//            todos = []
//            return
//        }
//
//        do {
//            let data = try Data(contentsOf: url)
//            todos = try JSONDecoder().decode([TodoItem].self, from: data)
//        } catch {
//            print("Error loading todos:", error)
//            todos = []
//        }
//    }
//
//    private func getFileURL() -> URL {
//        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
//            .appendingPathComponent(fileName)
//    }
//}
//
