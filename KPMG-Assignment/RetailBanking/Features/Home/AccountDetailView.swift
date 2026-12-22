//
//  AccountDetailView.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import SwiftUI

struct AccountDetailView: View {
    let account: Account

    var body: some View {
        List {
            Section("Account") {
                LabeledContent("Type", value: account.type)
                LabeledContent("Number", value: account.maskedNumber)
                LabeledContent("Available balance", value: account.formattedBalance)
            }
        }
        .navigationTitle(account.type)
        .navigationBarTitleDisplayMode(.inline)
    }
}
