//
//  APIError.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import Foundation

enum APIError: LocalizedError, Equatable {
    case invalidResponse
    case emptyUsers

    // User-facing copy for the Home error state. Raw status codes are not useful on screen.
    var errorDescription: String? {
        switch self {
        case .invalidResponse:
            return "Unable to load customer details. Please try again."
        case .emptyUsers:
            return "No customer record was returned."
        }
    }
}
