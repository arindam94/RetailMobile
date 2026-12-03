//
//  ContentView.swift
//  RetailMobile
//
//  Created by Arindam Santra on 03/12/26.
//

import SwiftUI
import Catalog
import Cart
import Account
import Checkout

struct ContentView: View {
    @State private var cartManager = CartManager()
    @State private var showCheckout = false

    var body: some View {
        TabView {
            NavigationStack {
                CatalogView { product in
                    cartManager.add(
                        CartItem(id: product.id, name: product.name, price: product.price)
                    )
                }
            }
            .tabItem {
                Label("Catalog", systemImage: "bag")
            }

            NavigationStack {
                CartView(manager: cartManager) {
                    showCheckout = true
                }
                .sheet(isPresented: $showCheckout) {
                    NavigationStack {
                        CheckoutView(
                            itemCount: cartManager.items.count,
                            total: cartManager.totalAmount
                        ) {
                            cartManager.clear()
                        }
                    }
                }
            }
            .tabItem {
                Label("Cart (\(cartManager.items.count))", systemImage: "cart")
            }

            NavigationStack {
                AccountView()
            }
            .tabItem {
                Label("Account", systemImage: "person")
            }
        }
    }
}
