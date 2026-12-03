import Testing
@testable import Checkout

@Test func checkoutRejectsEmptyOrder() {
    let processor = CheckoutProcessor()
    #expect(processor.processOrder(itemCount: 0, total: 0.0) == false)
    #expect(processor.processOrder(itemCount: 2, total: 50.0) == true)
}
