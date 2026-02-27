import StoreKit
import SwiftUI

@MainActor
class StoreManager: ObservableObject {
    static let shared = StoreManager()
    static let premiumProductID = "com.jesserodriguez.focustilt.premium"

    @Published var isPremium = false
    @Published var products: [Product] = []
    @Published var purchaseInProgress = false

    private var updateListenerTask: Task<Void, Error>?

    init() {
        updateListenerTask = listenForTransactions()
        Task { await checkEntitlements() }
    }

    deinit {
        updateListenerTask?.cancel()
    }

    func loadProducts() async {
        do {
            products = try await Product.products(for: [Self.premiumProductID])
        } catch {
            products = []
        }
    }

    func purchase() async throws {
        guard let product = products.first else { return }
        purchaseInProgress = true
        defer { purchaseInProgress = false }

        let result = try await product.purchase()
        switch result {
        case .success(let verification):
            let transaction = try checkVerified(verification)
            isPremium = true
            await transaction.finish()
        case .userCancelled, .pending:
            break
        @unknown default:
            break
        }
    }

    func restorePurchases() async {
        try? await AppStore.sync()
        await checkEntitlements()
    }

    private func checkEntitlements() async {
        for await result in Transaction.currentEntitlements {
            if let transaction = try? checkVerified(result),
               transaction.productID == Self.premiumProductID {
                isPremium = true
                return
            }
        }
        isPremium = false
    }

    private func listenForTransactions() -> Task<Void, Error> {
        Task.detached {
            for await result in Transaction.updates {
                if let transaction = try? self.checkVerified(result) {
                    await MainActor.run {
                        if transaction.productID == Self.premiumProductID {
                            self.isPremium = true
                        }
                    }
                    await transaction.finish()
                }
            }
        }
    }

    nonisolated private func checkVerified<T>(_ result: VerificationResult<T>) throws -> T {
        switch result {
        case .unverified:
            throw StoreError.failedVerification
        case .verified(let safe):
            return safe
        }
    }

    enum StoreError: Error {
        case failedVerification
    }
}

// MARK: - Premium Feature Checks

extension StoreManager {
    var canUseCustomDurations: Bool { isPremium }
    var canUseAllThemes: Bool { isPremium }
    var canUseAdvancedStats: Bool { isPremium }
    var canUseCustomSounds: Bool { isPremium }
    var canUseWidgets: Bool { isPremium }

    static let freeThemes: Set<TimerViewModel.AppTheme> = [.auto, .dark]
}
