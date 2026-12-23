//
//  CustomerError.swift
//  RetailBanking
//
//  Created by apple on 23/12/26.
//

import Foundation

enum CustomerError: LocalizedError, Equatable {
    case unavailable
    case empty

    // User-facing copy for the Home error state. Raw status codes are not useful on screen.
    var errorDescription: String? {
        switch self {
        case .unavailable:
            return "Unable to load customer details. Please try again."
        case .empty:
            return "No customer record was returned."
        }
    }
}
