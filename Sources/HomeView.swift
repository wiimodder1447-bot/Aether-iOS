
import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 28) {

                    // Header
                    VStack(alignment: .leading, spacing: 6) {
                        Text("AETHER")
                            .font(.caption)
                            .fontWeight(.bold)
                            .tracking(3)
                            .foregroundStyle(.secondary)

                        Text("Welcome.")
                            .font(.system(size: 34, weight: .semibold))

                        Text("One platform. Multiple Possibilities.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    // Main workspace
                    VStack(alignment: .leading, spacing: 14) {
                        HStack {
                            Text("Your Space")
                                .font(.title3.weight(.semibold))

                            Spacer()

                            Image(systemName: "arrow.up.right")
                                .foregroundStyle(.secondary)
                        }

                        Text("Everything starts here.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        Image(systemName: "square.grid.2x2")
                            .font(.system(size: 38))
                            .padding(.top, 12)
                    }
                    .padding(22)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 24))

                    // Quick access
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Quick Access")
                            .font(.title3.weight(.semibold))

                        HStack(spacing: 12) {
                            QuickAccessCard(
                                title: "Intelligence",
                                icon: "sparkles"
                            )

                            QuickAccessCard(
                                title: "Control",
                                icon: "slider.horizontal.3"
                            )
                        }

                        HStack(spacing: 12) {
                            QuickAccessCard(
                                title: "Creator",
                                icon: "square.and.pencil"
                            )

                            QuickAccessCard(
                                title: "Settings",
                                icon: "gearshape"
                            )
                        }
                    }

                    // Adaptive section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Adaptive Space")
                            .font(.title3.weight(.semibold))

                        Text("Your workspace will evolve with the way you use Aether.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(22)
            }
            .background(Color(.systemBackground))
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}

struct QuickAccessCard: View {
    let title: String
    let icon: String

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Image(systemName: icon)
                .font(.title2)

            Text(title)
                .font(.subheadline.weight(.medium))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}
