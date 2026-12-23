//
//  Account.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import Foundation

// Local account model. JSONPlaceholder does not return balances, so these values stay in the app.
struct Account: Identifiable, Equatable, Hashable {
    let id: String
    let type: String
    let maskedNumber: String
    let balance: Decimal
}
