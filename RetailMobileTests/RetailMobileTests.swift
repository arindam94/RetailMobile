//
//  RetailMobileTests.swift
//  RetailMobileTests
//
//  Created by Arindam Santra on 03/12/26.
//

import Testing
import Catalog
import Cart
import Checkout
@testable import RetailMobile

@Test @MainActor func fullPurchaseFlowIntegration() {
    let products = CatalogService().fetchProducts()
    let cart = CartManager()
    let checkout = CheckoutProcessor()

    cart.add(CartItem(id: products[0].id, name: products[0].name, price: products[0].price))
    let success = checkout.processOrder(itemCount: cart.items.count, total: cart.totalAmount)

    #expect(success == true)
}
