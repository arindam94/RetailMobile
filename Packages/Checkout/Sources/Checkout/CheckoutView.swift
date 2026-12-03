import SwiftUI

public struct CheckoutProcessor: Sendable {
    public init() {}

    public func processOrder(itemCount: Int, total: Double) -> Bool {
        guard itemCount > 0, total > 0 else { return false }
        return true
    }
}

public struct CheckoutView: View {
    private let itemCount: Int
    private let total: Double
    private let onOrderConfirmed: () -> Void
    @State private var orderComplete = false

    public init(itemCount: Int, total: Double, onOrderConfirmed: @escaping () -> Void) {
        self.itemCount = itemCount
        self.total = total
        self.onOrderConfirmed = onOrderConfirmed
    }

    public var body: some View {
        VStack(spacing: 20) {
            if orderComplete {
                Label("Order Confirmed!", systemImage: "checkmark.circle.fill")
                    .font(.title2)
                    .foregroundStyle(.green)
                    .accessibilityIdentifier("order_confirmed_label")
            } else {
                Text("Items: \(itemCount)")
                Text(String(format: "Total: $%.2f", total))
                    .font(.title3.bold())
                Button("Place Mock Order") {
                    if CheckoutProcessor().processOrder(itemCount: itemCount, total: total) {
                        orderComplete = true
                        onOrderConfirmed()
                    }
                }
                .buttonStyle(.borderedProminent)
                .accessibilityIdentifier("place_mock_order")
            }
        }
        .padding()
        .navigationTitle("Checkout")
    }
}
