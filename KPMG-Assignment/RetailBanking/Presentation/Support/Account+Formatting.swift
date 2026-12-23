//
//  Account+Formatting.swift
//  RetailBanking
//
//  Created by apple on 23/12/26.
//

import Foundation

extension Account {
    // Used on Home and Account Details so we don't repeat currency formatting in every view.
    var formattedBalance: String {
        balance.formatted(.currency(code: "GBP"))
    }
}
