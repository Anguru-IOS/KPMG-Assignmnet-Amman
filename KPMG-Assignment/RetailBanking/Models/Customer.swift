//
//  Customer.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

// Signed-in customer shown on Home and Profile. Built from the Users API plus mock accounts.
struct Customer: Equatable {
    let name: String
    let username: String
    let email: String
    let accounts: [Account]
}
