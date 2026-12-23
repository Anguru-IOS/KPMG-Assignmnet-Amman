//
//  UserDTO.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

// Maps the JSONPlaceholder /users payload. We only decode the fields the screens actually need.
struct UserDTO: Decodable {
    let name: String
    let username: String
    let email: String
}
