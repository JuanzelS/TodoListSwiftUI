import Foundation

private let kTasksKey = "tasks.v2"

extension UserDefaults {
    var savedTodos: [TodoItem] {
        get {
            if let data = data(forKey: kTasksKey),
               let decoded = try? JSONDecoder().decode([TodoItem].self, from: data) {
                return decoded
            }
            return []
        }
        set {
            let data = try? JSONEncoder().encode(newValue)
            set(data, forKey: kTasksKey)
        }
    }
}
