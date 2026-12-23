//
//  RemoteCustomerRepository.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import Foundation

final class RemoteCustomerRepository: CustomerRepository {
    // Pulls the public user list and treats the first record as the mock signed-in customer.
    func fetchSignedInCustomer() async throws -> Customer {
        let url = URL(string: "https://jsonplaceholder.typicode.com/users")!
        let (data, response) = try await URLSession.shared.data(from: url)

        // Checks the HTTP status before decoding so a 404/500 does not look like a parse error.
        guard let httpResponse = response as? HTTPURLResponse,
              (200..<300).contains(httpResponse.statusCode) else {
            throw CustomerError.unavailable
        }

        let users: [UserDTO]
        do {
            users = try JSONDecoder().decode([UserDTO].self, from: data)
        } catch {
            throw CustomerError.unavailable
        }

        guard let user = users.first else {
            throw CustomerError.empty
        }

        return Customer(
            name: user.name,
            username: user.username,
            email: user.email,
            accounts: MockAccounts.sample
        )
    }
}
