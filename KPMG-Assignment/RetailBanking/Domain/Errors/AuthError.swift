//
//  AuthError.swift
//  RetailBanking
//
//  Created by apple on 23/12/26.
//

import Foundation

enum AuthError: LocalizedError, Equatable {
    case emptyUsername
    case emptyPassword
    case invalidCredentials

    var errorDescription: String? {
        switch self {
        case .emptyUsername:
            return "Please enter your username."
        case .emptyPassword:
            return "Please enter your password."
        case .invalidCredentials:
            return "Invalid username or password."
        }
    }
}
