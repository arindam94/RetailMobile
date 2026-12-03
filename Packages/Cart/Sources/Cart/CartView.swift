// The Swift Programming Language
// https://docs.swift.org/swift-book
import SwiftUI

public struct CartItem: Identifiable, Equatable, Sendable {
    public let id: String
    public let name: String
    public let price: Double

    public init(id: String, name: String, price: Double) {
        self.id = id
        self.name = name
        self.price = price
    }
}

@MainActor
@Observable
public final class CartManager {
    public private(set) var items: [CartItem] = []

    public init() {}

    public var totalAmount: Double {
        items.reduce(0) { $0 + $1.price }
    }

    public func add(_ item: CartItem) {
        items.append(item)
    }

    public func remove(atOffsets offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }

    public func clear() {
        items.removeAll()
    }
}

public struct CartView: View {
    @Bindable private var manager: CartManager
    private let onProceedToCheckout: () -> Void

    public init(manager: CartManager, onProceedToCheckout: @escaping () -> Void) {
        self.manager = manager
        self.onProceedToCheckout = onProceedToCheckout
    }

    public var body: some View {
        VStack {
            if manager.items.isEmpty {
                ContentUnavailableView("Cart is Empty", systemImage: "cart")
            } else {
                List {
                    ForEach(manager.items) { item in
                        HStack {
                            Text(item.name)
                            Spacer()
                            Text(String(format: "$%.2f", item.price))
                        }
                    }
                    .onDelete { manager.remove(atOffsets: $0) }
                }
                Button("Checkout ($\(String(format: "%.2f", manager.totalAmount)))") {
                    onProceedToCheckout()
                }
                .buttonStyle(.borderedProminent)
                .padding()
                .accessibilityIdentifier("proceed_to_checkout")
            }
        }
        .navigationTitle("Cart (\(manager.items.count))")
    }
}
