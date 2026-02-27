import SwiftUI

struct PremiumUpgradeView: View {
    @ObservedObject var storeManager: StoreManager
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            Color.deepNavy.ignoresSafeArea()

            ScrollView {
                VStack(spacing: FTSpacing.md) {
                    Spacer().frame(height: FTSpacing.lg)

                    Image(systemName: "crown.fill")
                        .font(.system(size: 48))
                        .foregroundStyle(Color.accentGold)
                        .shadow(color: Color.accentGold.opacity(0.5), radius: 15)

                    Text("Focus Tilt Premium")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)

                    Text("Unlock the full experience")
                        .font(FTFont.bodyText)
                        .foregroundStyle(.white.opacity(0.6))

                    VStack(alignment: .leading, spacing: FTSpacing.sm) {
                        featureRow(icon: "paintpalette.fill", text: "All 6 premium themes")
                        featureRow(icon: "slider.horizontal.3", text: "Custom timer durations")
                        featureRow(icon: "chart.bar.fill", text: "Weekly stats & insights")
                        featureRow(icon: "speaker.wave.3.fill", text: "All alarm sounds")
                        featureRow(icon: "square.grid.2x2.fill", text: "Home screen widgets")
                        featureRow(icon: "sparkles", text: "Priority support")
                    }
                    .padding(.vertical, FTSpacing.sm)

                    if let product = storeManager.products.first {
                        Button(action: {
                            Task { try? await storeManager.purchase() }
                        }) {
                            HStack {
                                if storeManager.purchaseInProgress {
                                    ProgressView()
                                        .tint(.white)
                                } else {
                                    Text("Unlock for \(product.displayPrice)")
                                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                                }
                            }
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                Capsule()
                                    .fill(Color.focusOrange)
                                    .shadow(color: Color.focusOrange.opacity(0.4), radius: 10)
                            )
                        }
                        .disabled(storeManager.purchaseInProgress)
                        .padding(.horizontal, FTSpacing.md)

                        Text("One-time purchase. No subscription.")
                            .font(FTFont.caption)
                            .foregroundStyle(.white.opacity(0.4))
                    }

                    Button("Restore Purchase") {
                        Task { await storeManager.restorePurchases() }
                    }
                    .font(FTFont.bodyText)
                    .foregroundStyle(.white.opacity(0.5))
                    .padding(.top, FTSpacing.xxs)

                    Spacer()
                }
                .frame(maxWidth: FTLayout.maxContentWidth)
                .frame(maxWidth: .infinity)
            }
        }
        .overlay(alignment: .topTrailing) {
            Button(action: { dismiss() }) {
                Image(systemName: "xmark.circle.fill")
                    .font(.title2)
                    .foregroundStyle(.white.opacity(0.5))
                    .padding()
            }
        }
        .task { await storeManager.loadProducts() }
    }

    private func featureRow(icon: String, text: String) -> some View {
        HStack(spacing: FTSpacing.xs) {
            Image(systemName: icon)
                .font(.body)
                .foregroundStyle(Color.accentGold)
                .frame(width: 28)
            Text(text)
                .font(FTFont.bodyText)
                .foregroundStyle(.white)
        }
        .padding(.horizontal, FTSpacing.lg)
    }
}
