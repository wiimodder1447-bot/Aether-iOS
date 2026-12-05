
import SwiftUI

struct HomeCard: Identifiable, Codable, Equatable {
    var id: String
    var title: String
    var symbol: String
    var isVisible: Bool

    static let defaults: [HomeCard] = [
        HomeCard(
            id: "workspace",
            title: "Your Space",
            symbol: "square.grid.2x2",
            isVisible: true
        ),
        HomeCard(
            id: "intelligence",
            title: "Intelligence",
            symbol: "sparkles",
            isVisible: true
        ),
        HomeCard(
            id: "control",
            title: "Control",
            symbol: "slider.horizontal.3",
            isVisible: true
        ),
        HomeCard(
            id: "creator",
            title: "Creator",
            symbol: "square.and.pencil",
            isVisible: true
        ),
        HomeCard(
            id: "adaptive",
            title: "Adaptive Space",
            symbol: "square.stack.3d.up",
            isVisible: true
        )
    ]
}

@MainActor
final class HomeLayoutStore: ObservableObject {

    @Published private(set) var cards: [HomeCard] = []

    private let storageKey = "aether.home.layout"

    init() {
        load()
    }

    var visibleCards: [HomeCard] {
        cards.filter { $0.isVisible }
    }

    var hiddenCards: [HomeCard] {
        cards.filter { !$0.isVisible }
    }

    func add(_ card: HomeCard) {
        guard !cards.contains(where: { $0.id == card.id }) else {
            return
        }

        cards.append(card)
        save()
    }

    func toggleVisibility(for id: String) {
        guard let index = cards.firstIndex(
            where: { $0.id == id }
        ) else {
            return
        }

        cards[index].isVisible.toggle()
        save()
    }

    func move(from source: IndexSet, to destination: Int) {
        cards.move(
            fromOffsets: source,
            toOffset: destination
        )
        save()
    }

    func reset() {
        cards = HomeCard.defaults
        save()
    }

    private func load() {
        guard let data = UserDefaults.standard.data(
            forKey: storageKey
        ),
        let savedCards = try? JSONDecoder().decode(
            [HomeCard].self,
            from: data
        ) else {
            cards = HomeCard.defaults
            return
        }

        cards = savedCards
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(cards) else {
            return
        }

        UserDefaults.standard.set(data, forKey: storageKey)
    }
}
