//
//  CardsView.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import SwiftUI

struct CardsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Cards",
                systemImage: "creditcard",
                description: Text("You don't have any Transactions")
            )
            .navigationTitle("Cards")
        }
    }
}
