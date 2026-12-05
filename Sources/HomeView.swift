
import SwiftUI

struct HomeView: View {
    @StateObject private var store = HomeLayoutStore()
    @State private var showingCustomization = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 26) {

                    VStack(alignment: .leading, spacing: 8) {
                        Text("AETHER")
                            .font(.caption.weight(.bold))
                            .tracking(3)
                            .foregroundStyle(.secondary)

                        Text("Welcome.")
                            .font(.system(size: 34, weight: .semibold))

                        Text("One platform. Multiple Possibilities.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    ForEach(store.visibleCards) { card in
                        HomeCardView(card: card)
                    }
                }
                .padding(22)
            }
            .background(Color(uiColor: .systemBackground))
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingCustomization = true
                    } label: {
                        Image(systemName: "slider.horizontal.3")
                            .font(.title3)
                            .foregroundStyle(.primary)
                    }
                    .accessibilityLabel("Customize Home")
                }
            }
            .navigationTitle("")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $showingCustomization) {
                HomeCustomizationView(store: store)
            }
        }
    }
}

struct HomeCardView: View {
    let card: HomeCard

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: card.symbol)
                    .font(.title2)

                Spacer()

                Image(systemName: "arrow.up.right")
                    .foregroundStyle(.secondary)
            }

            Text(card.title)
                .font(.title3.weight(.semibold))

            if card.id == "workspace" {
                Text("Everything starts here.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            if card.id == "adaptive" {
                Text("Your workspace evolves with the way you use Aether.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(22)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 22))
    }
}

struct HomeCustomizationView: View {
    @ObservedObject var store: HomeLayoutStore
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(store.cards) { card in
                        Button {
                            store.toggleVisibility(for: card.id)
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: card.symbol)
                                    .frame(width: 28)

                                Text(card.title)
                                    .foregroundStyle(.primary)

                                Spacer()

                                Image(systemName:
                                    card.isVisible ? "eye" : "eye.slash"
                                )
                                .foregroundStyle(
                                    card.isVisible ? .primary : .secondary
                                )
                            }
                        }
                    }
                    .onMove(perform: store.move)
                } header: {
                    Text("Home Cards")
                } footer: {
                    Text("Tap a card to show or hide it. Use Edit to change the order.")
                }

                Section {
                    Button("Restore Default Layout", role: .destructive) {
                        store.reset()
                    }
                }
            }
            .navigationTitle("Customize Home")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Done") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .topBarTrailing) {
                    EditButton()
                }
            }
        }
    }
}
