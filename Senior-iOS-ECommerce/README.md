# Senior iOS E-Commerce

An independent portfolio and learning project exploring a layered Swift 6 architecture for an iOS e-commerce application, structured as an iOS Swift Package and backed by the public [DummyJSON](https://dummyjson.com) API.

> **Current Status — Milestone 1 (Architecture & Networking Foundation):** This repository currently establishes the core package structure, domain layer, networking, actor-backed caching, and initial SwiftUI/Combine search flow. It is an in-progress portfolio project and has not yet been built or verified end-to-end in Xcode on macOS as a finished iPhone application.

---

## Architecture

The codebase follows a layered dependency direction where the **Domain** layer stays independent of UI and persistence frameworks:

```text
SwiftUI / UIKit presentation
          |
          v
       Domain
  Entities + use cases
  Repository contracts
          ^
          |
        Data
 URLSession + API mapping
 Actor-backed memory cache
          |
          v
    DummyJSON API