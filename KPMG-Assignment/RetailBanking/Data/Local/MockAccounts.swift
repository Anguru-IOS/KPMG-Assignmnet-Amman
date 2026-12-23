//
//  MockAccounts.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import Foundation

enum MockAccounts {
    // Assessment sample accounts. Kept in one place so Home and tests use the same dummy data.
    static let sample: [Account] = [
        Account(id: "current", type: "Current Account", maskedNumber: "**** 1234", balance: 5250),
        Account(id: "savings", type: "Savings Account", maskedNumber: "**** 5678", balance: 12750),
        Account(id: "credit", type: "Credit Card", maskedNumber: "**** 9012", balance: 1200)
    ]
}
