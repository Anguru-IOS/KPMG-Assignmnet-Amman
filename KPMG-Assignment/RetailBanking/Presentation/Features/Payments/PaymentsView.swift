//
//  PaymentsView.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import SwiftUI

struct PaymentsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Payments",
                systemImage: "arrow.left.arrow.right",
                description: Text("You don't have any recent transactions.")
            )
            .navigationTitle("Payments")
        }
    }
}
