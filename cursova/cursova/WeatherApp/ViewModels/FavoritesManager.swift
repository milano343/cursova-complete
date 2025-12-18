import Foundation
import Combine

class FavoritesManager: ObservableObject {
    @Published var favorites: [String] {
        didSet {
            UserDefaults.standard.set(favorites, forKey: "favorites")
        }
    }

    init() {
        self.favorites = UserDefaults.standard.stringArray(forKey: "favorites") ?? []
    }

    func add(city: String) {
        if !favorites.contains(city) {
            favorites.append(city)
        }
    }
    
    func remove(city: String) {
        favorites.removeAll { $0 == city }
    }
    
    func remove(at indices: IndexSet) {
        for index in indices.sorted(by: >) {
            favorites.remove(at: index)
        }
    }
}
