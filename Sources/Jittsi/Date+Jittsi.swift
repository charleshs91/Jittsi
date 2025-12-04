import Foundation

extension Date {
    /**
     * A wrapper which contains helper functions and properties for the primitive `Date` type.
     */
    public var jt: JittsiDateWrapper {
        JittsiDateWrapper(base: self)
    }
}
