# Jittsi

A Swift utility package for handling dates and times with convenient wrapper extensions.

## Overview

Jittsi provides a clean, namespaced approach to extending Swift's Foundation date and time types with additional utility functions and properties. The package uses a `.jt` property pattern to keep utilities organized and separate from the standard library.

## Installation

### Swift Package Manager

Add Jittsi to your `Package.swift` dependencies:

```swift
dependencies: [
    .package(url: "https://github.com/yourusername/Jittsi.git", from: "0.1.0")
]
```

Then add it to your target dependencies:

```swift
targets: [
    .target(
        name: "YourTarget",
        dependencies: ["Jittsi"]
    )
]
```

## Usage

Import Jittsi and access utilities through the `.jt` property on Foundation types:

```swift
import Foundation
import Jittsi

let date = Date()
// Access Jittsi utilities through the .jt namespace
let wrapper = date.jt
```

## Requirements

- Swift 6.2+
- iOS, macOS, watchOS, tvOS, or Linux

## License

[Add your license here]
