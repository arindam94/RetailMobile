import Testing
@testable import Cart

@Test @MainActor func cartCalculatesTotalCorrectly() {
    let manager = CartManager()
    manager.add(CartItem(id: "1", name: "Item A", price: 10.0))
    manager.add(CartItem(id: "2", name: "Item B", price: 15.5))
    #expect(manager.items.count == 2)
    #expect(manager.totalAmount == 25.5)
}
