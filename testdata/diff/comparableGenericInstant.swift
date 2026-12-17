import Foundation

func isGreater<T: Comparable>(_ a: T, than b: T) -> Bool { a > b }

public func comparableGenericInstant() {
    let start = ContinuousClock.now
    let later = start + .seconds(2)
    print(isGreater(later, than: start), isGreater(start, than: later))
    let small = Decimal(string: "1.25")!
    let large = Decimal(string: "10.5")!
    print(isGreater(large, than: small), isGreater(small, than: large))
}
