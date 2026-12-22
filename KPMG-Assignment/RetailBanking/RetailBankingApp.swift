//
//  RetailBankingApp.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import SwiftUI

@main
struct RetailBankingApp: App {
    @State private var dependencies = AppDependencies()

    var body: some Scene {
        WindowGroup {
            RootView(dependencies: dependencies)
        }
    }
}
