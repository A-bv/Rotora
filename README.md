# Rotora

**An iOS app that helps you choose a helicopter flight or tour, in Europe, the United States and beyond.**

[![CI](https://github.com/A-bv/Rotora/actions/workflows/ci.yml/badge.svg)](https://github.com/A-bv/Rotora/actions/workflows/ci.yml)
[![UI tests](https://github.com/A-bv/Rotora/actions/workflows/ui-tests.yml/badge.svg)](https://github.com/A-bv/Rotora/actions/workflows/ui-tests.yml)
![Swift 6](https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white)
![iOS 26.5+](https://img.shields.io/badge/iOS-26.5%2B-007AFF?logo=apple&logoColor=white)
![SwiftUI](https://img.shields.io/badge/UI-SwiftUI-8E44AD)
[![ParallaxKit](https://img.shields.io/badge/ParallaxKit-2.3-8250DF)](https://github.com/A-bv/ParallaxKit)
[![License: MIT](https://img.shields.io/badge/License-MIT-lightgrey)](LICENSE)

<p align="center">
  <img src="docs/screenshots/home.png" width="160" alt="Home screen with a view from the cockpit, the title Above it all, and trips to Monaco and Capri with their flight times">
  <img src="docs/screenshots/book.png" width="160" alt="Book screen with a choice of regions and a card for the flight from Nice to Monaco, showing 7 minutes in large and its price">
  <img src="docs/screenshots/trip.png" width="160" alt="Trip page from Nice to Monaco with a photo, a dial showing 7 minutes, the price and how it is booked">
  <img src="docs/screenshots/news.png" width="160" alt="News screen with four short articles, each with a photo: quieter flight paths, tours of Lake Como, the pilots and skiing in Chamonix">
  <img src="docs/screenshots/gifts.png" width="160" alt="Gifts screen with a photo from a cockpit, a flight voucher, a pilot's cap and a print, each with its price">
</p>

## About

Nice to Monaco can take an hour by road, or seven minutes by helicopter. That is the idea behind Rotora: on the cards, the minutes stand out in large numbers.

The app borrows from the cockpit. It opens on the view from the front seats, and a dial shows the length of a flight.

## Features

- **Home:** start with a few trips, then see what Rotora offers in the United States, Europe or Canada.
- **Book:** swipe through flights and tours, and open one for its price, its flight time and the details.
- **News:** read about new destinations and the pilots.
- **Gifts:** find an idea for someone who loves flying, e.g. a flight voucher.

## Architecture

MVVM stands for **Model** (the data), **View** (what the user sees) and **ViewModel** (the logic behind a screen).

<p align="center">
  <a href="docs/architecture-dark.png">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="docs/architecture-dark.png">
      <img src="docs/architecture-light.png" width="100%" alt="MVVM architecture diagram: when the app starts, the App starts the Views. Views reuse the Design system, read the Catalog and send actions to their ViewModel. The ViewModel maps data with the Transformer and asks the Service for data. The Service sends requests through the Session, which reaches the Web API over HTTPS.">
    </picture>
  </a>
  <br>
  <sub>Full size: <a href="docs/architecture-light.png">light</a> · <a href="docs/architecture-dark.png">dark</a></sub>
</p>

<details>
<summary><b>Built with</b></summary>

**Library:** imported code the app calls. **Framework:** imported code that calls the app. **External:** a service outside the app.

<table>
  <tr><th>From</th><th>Kind</th><th>Part</th><th>Name</th><th>Used for</th></tr>
  <tr>
    <th><a href="https://github.com/A-bv"><img src="https://github.com/A-bv.png?size=96" width="48" height="48" alt=""><br>A&#8209;bv</a></th>
    <td><picture><source media="(prefers-color-scheme: dark)" srcset="docs/tags/library-dark.svg"><img src="docs/tags/library-light.svg" alt="Library"></picture></td>
    <td>Design system</td>
    <td><a href="https://github.com/A-bv/ParallaxKit">ParallaxKit</a></td>
    <td>Moves the pictures with the scroll.</td>
  </tr>
  <tr>
    <th>Apple</th>
    <td><picture><source media="(prefers-color-scheme: dark)" srcset="docs/tags/framework-dark.svg"><img src="docs/tags/framework-light.svg" alt="Framework"></picture></td>
    <td>App</td>
    <td><a href="https://developer.apple.com/documentation/uikit">UIKit</a></td>
    <td>Sets the font of the titles.</td>
  </tr>
  <tr>
    <th>GitHub</th>
    <td><picture><source media="(prefers-color-scheme: dark)" srcset="docs/tags/external-dark.svg"><img src="docs/tags/external-light.svg" alt="External"></picture></td>
    <td>Web API</td>
    <td><a href="https://gist.github.com">GitHub Gist</a></td>
    <td>Provides the services and the news.</td>
  </tr>
</table>

</details>

<details>
<summary><b>Architecture alternatives</b></summary>

- **MVC:** made for view controllers, which SwiftUI doesn't have.
- **Views without ViewModels:** enough for the screens with fixed data, but loading couldn't be tested without the screen.
- **MVVM-C:** adds Coordinators for the navigation, but few screens lead to another one.
- **TCA** (The Composable Architecture): one store for the whole app, but the screens share no data that changes.
- **VIPER:** five parts for every screen, most of them nearly empty here.
- **Clean Architecture:** an extra layer between the ViewModels and the data, which would mostly pass calls along.

</details>

<details>
<summary><b>Example workflow: changing the region</b></summary>

1. The **App** opens the home **View**.
2. The user picks a region. The **View** tells its **ViewModel**.
3. The **ViewModel** asks the **Service** what Rotora offers there.
4. The **Service** sends the request through the **Session**, which reaches the **Web API**.
5. The **Transformer** turns the answer into the app's own data.
6. The **View** shows the services of the region.

</details>

## Technical choices

### Two languages

The app's own text and what it loads from the internet are in the same language.

- **How:** the app's own text is translated inside the app, e.g. the trips. For the services and the news, the app asks the server for the version in that language.
- **Why:** a screen never mixes the two languages.

### Concurrency

- **`async/await`:** the app stays responsive during a long task, e.g. loading the news.
- **`@MainActor` by default (Xcode 26):** the app's code stays on the main thread, where screens update.
- **Swift 6:** the compiler rejects code where two threads could change the same data at once.

### Dependency injection

An object receives what it needs, instead of creating it.

- **How:** the **App** passes the service to the **Views**, which hand it to their **ViewModels**.
- **Why:** thanks to protocols, tests can replace the real service with a fake one.

## Tests

- **Unit tests (Swift Testing):** loading, errors, regions, languages, and the price and flight time of a trip.
- **UI tests (XCTest):** the main actions, e.g. changing region or opening a trip.
- **Accessibility tests (XCTest):** Apple's audit on every tab and a trip's page, in light and dark mode.
- **CI:** GitHub Actions runs the unit tests and the UI tests when the code changes.

## What's real and what isn't

- **Real:** the app loads its services and news from the internet, in English or French.
- **Invented:** the brand and everything it offers, from the trips and prices to the news and gifts. Nothing can be booked or bought, so "My trips" stays empty.

## Accessibility

**Grade: 2/3.** Every WCAG 2.1 AA criterion reviewed on December 28, 2026, with no known problem left.

**To reach 3/3:** listen to the app with VoiceOver.

## Build & run

Requires Xcode 26.5 or later.

```sh
git clone https://github.com/A-bv/Rotora.git
cd Rotora
open Rotora.xcodeproj
```

Press **⌘R** to run the app and **⌘U** to run the tests, or from the terminal:

```sh
xcodebuild test -project Rotora.xcodeproj -scheme Rotora \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro'
```

Replace `iPhone 17 Pro` with any iPhone simulator on iOS 26.5 or later listed by `xcrun simctl list devices available`.

## Author

Built and maintained by [A-bv](https://github.com/A-bv) · [LinkedIn](https://www.linkedin.com/in/bba4).

## License

MIT. See [LICENSE](LICENSE). The photos come from Unsplash and keep [their own license](docs/CREDITS.md).
