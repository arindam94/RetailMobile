// The Swift Programming Language
// https://docs.swift.org/swift-book
import SwiftUI

public struct Product: Identifiable, Equatable, Sendable {
    public let id: String
    public let name: String
    public let price: Double

    public init(id: String, name: String, price: Double) {
        self.id = id
        self.name = name
        self.price = price
    }
}

public struct CatalogService: Sendable {
    public init() {}

    public func fetchProducts() -> [Product] {
        [
            Product(id: "SKU-001", name: "Wireless Headphones", price: 149.99),
            Product(id: "SKU-002", name: "Mechanical Keyboard", price: 119.50),
            Product(id: "SKU-003", name: "USB-C Dock", price: 89.00)
        ]
    }
}

public struct CatalogView: View {
    private let products: [Product]
    private let onAddToCart: (Product) -> Void

    public init(
        products: [Product] = CatalogService().fetchProducts(),
        onAddToCart: @escaping (Product) -> Void
    ) {
        self.products = products
        self.onAddToCart = onAddToCart
    }

    public var body: some View {
        List(products) { product in
            HStack {
                VStack(alignment: .leading) {
                    Text(product.name)
                        .font(.headline)
                    Text(String(format: "$%.2f", product.price))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Button("Add") {
                    onAddToCart(product)
                }
                .buttonStyle(.borderedProminent)
                .accessibilityIdentifier("add_\(product.id)")
            }
        }
        .navigationTitle("Catalog")
    }
}
