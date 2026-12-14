# Senior iOS E-Commerce Portfolio

An offline-first iOS product catalog built with Swift 6, Clean Architecture, and a two-tier caching layer.

## Architecture
```text
SwiftUI / UIKit
      |
      v
Presentation (MVVM + Combine)
      |
      v
Domain (Product, Use Cases, Repository contracts)
      ^
      |
Data (URLSession, Repository, Actor cache, Core Data)
      |
      v
DummyJSON products API
```

## Included
- Swift 6 package structure
- Domain entities and use case
- URLSession client using async/await
- Actor-backed in-memory cache
- Actor-isolated Core Data persistent cache
- Offline fallback to last-known cached page
- SwiftUI MVVM product list and Combine search
- UIKit collection-view foundation
- XCTest cases for domain, cache, and pagination

## API
Uses the public sample endpoint:
`https://dummyjson.com/products?limit=20&skip=0`

## Build and test
On macOS with Xcode:
1. Open `Package.swift` in Xcode.
2. Resolve package dependencies.
3. Select an iOS Simulator.
4. Build and run tests.
