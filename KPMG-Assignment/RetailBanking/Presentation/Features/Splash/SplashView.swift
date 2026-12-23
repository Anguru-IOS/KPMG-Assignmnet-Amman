//
//  SplashView.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import SwiftUI

struct SplashView: View {
    var body: some View {
        ZStack {
            Color("LaunchBackground")
                .ignoresSafeArea()

            VStack(spacing: 16) {
                Image("BankLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 96, height: 96)
                    .accessibilityHidden(true)

                Text("Private Bank")
                    .font(.title.bold())
                    .foregroundStyle(.white)

                Text("Retail Banking")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.85))
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Private Bank")
    }
}
