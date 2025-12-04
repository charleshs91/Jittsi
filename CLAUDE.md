# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Jittsi is a Swift package library that provides wrapper utilities for Swift Foundation types. The package follows a wrapper pattern design where native Swift types are extended with a `.jt` property that provides access to additional helper functionality through dedicated wrapper structs.

## Architecture Pattern

The codebase implements a consistent wrapper pattern:

1. **Extension Pattern**: Native types (e.g., `Date`) are extended with a computed property `jt` that returns a wrapper struct
2. **Wrapper Structs**: Each wrapper struct (e.g., `JittsiDateWrapper`) contains a `base` property holding the original value
3. **Namespacing**: The `.jt` property acts as a namespace for Jittsi-specific utilities, keeping them separate from the standard library

Example:
```swift
extension Date {
    public var jt: JittsiDateWrapper {
        JittsiDateWrapper(base: self)
    }
}
```

This pattern allows adding functionality to Foundation types without polluting their namespace, similar to how RxSwift uses `.rx` or SnapKit uses `.snp`.

## Development Commands

### Building
```bash
swift build
```

### Running Tests
```bash
# Run all tests
swift test

# Run tests with filtering (Swift Testing framework)
swift test --filter JittsiTests
```

### Running Single Test
The project uses Swift's native Testing framework (not XCTest). To run a specific test:
```bash
swift test --filter <testFunctionName>
# Example: swift test --filter dateJittsiWrapper
```

## Package Structure

- **Sources/Jittsi/**: Main library code
  - Type extensions (e.g., `Date+Jittsi.swift`)
  - Wrapper implementations (e.g., `JittsiWrapper.swift`)
- **Tests/JittsiTests/**: Test suite using Swift Testing framework
- **Package.swift**: Swift Package Manager configuration (requires Swift 6.2+)

## Testing Conventions

- Tests use the Swift Testing framework (`import Testing`) with `@Test` attribute
- All tests use `@testable import Jittsi` to access internal implementation
- Test functions follow async/throws signature: `func testName() async throws`
- Assertions use `#expect()` macro from Swift Testing
