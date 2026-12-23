//
//  SessionRepository.swift
//  RetailBanking
//
//  Created by apple on 23/12/26.
//

// Stores only a mock login flag. Username and password are never persisted.
protocol SessionRepository {
    var isLoggedIn: Bool { get }
    func markLoggedIn()
    func logout()
}
