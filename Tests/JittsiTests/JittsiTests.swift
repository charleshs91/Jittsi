import Foundation
import Testing

@testable import Jittsi

@Test func dateJittsiWrapper() async throws {
    let date = Date()

    #expect(date.jt.base == date)
}
