//
//  MockAccAccountRowViewounts.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import SwiftUI

struct AccountRowView: View {
    let account: Account

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(account.type)
                    .font(.headline)
                Text(account.maskedNumber)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text(account.formattedBalance)
                .font(.body.weight(.semibold))
        }
        .padding(.vertical, 4)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(account.type), \(account.maskedNumber), balance \(account.formattedBalance)")
    }
}
