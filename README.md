# Private Bank — Retail Banking Assessment

A simplified retail banking iOS app built for the updated coding assessment. The screens and behaviour are the same as the previous version. The architecture now follows **Clean Architecture with MVVM**, which the new brief makes mandatory.

## Architecture

The app is split into three layers. Dependencies point inward: Presentation talks to Domain, Data implements Domain contracts, and Domain does not know about SwiftUI, URLSession, or UserDefaults.

```
Presentation (SwiftUI + MVVM)
        ↓
Domain (entities, repository protocols, use cases)
        ↑
Data (API, DTOs, mock auth, session storage)
```

- **Domain** holds `Customer`, `Account`, repository protocols, and use cases such as `LoginUseCase` and `FetchSignedInCustomerUseCase`.
- **Data** implements those protocols with `RemoteCustomerRepository`, `MockAuthRepository`, and `UserDefaultsSessionRepository`. JSONPlaceholder DTOs stay in this layer and are mapped to domain entities.
- **Presentation** contains SwiftUI views and `@Observable` view models. View models call use cases. They do not create network or persistence code.
- **AppDependencies** is the composition root. It builds the live objects once and injects them.

MVVM is used in Presentation: each main flow has a view model (`LoginViewModel`, `HomeViewModel`, `ProfileViewModel`) that owns screen state and talks to Domain.

## Libraries and technology choices

- Swift and SwiftUI
- URLSession and async/await for `GET /users`
- Observation (`@Observable`) for view-model state
- Swift Testing for unit tests
- No third-party packages

## Key decisions

- Clean Architecture is used because the new assessment requires it, and because login, customer fetch, and session restore are easier to test behind use cases and repository protocols.
- JSONPlaceholder has no banking data, so account type, masked number, and balance are mocked locally in `MockAccounts`.
- The first returned user is treated as the signed-in customer.
- Home keeps one view model and a `CustomerStore` cache so switching tabs does not repeat the network call. Pull to refresh and Retry always fetch again.
- Mock login accepts `testuser` / `Password123`. The password is checked in memory and is never saved. Only a boolean session flag is stored so a relaunch can skip Login.
- Currency formatting lives in Presentation, not on the Domain `Account` entity.

## Build and run

1. Open `KPMG-Assignment/RetailBanking.xcodeproj` in Xcode.
2. Select an iPhone simulator.
3. Run the `RetailBanking` scheme.
4. Sign in with `testuser` / `Password123`.
5. Run unit tests with Product → Test, or the `RetailBankingTests` target.

The Home screen needs network access to load `https://jsonplaceholder.typicode.com/users`.

## Limitations

- Authentication is mocked. There is no real identity provider, token, or Keychain storage.
- Account balances are dummy values, not live banking data.
- Payments and Cards are placeholder screens.
- The Users API is a public demo service and can fail or change independently of this app.
