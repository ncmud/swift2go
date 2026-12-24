import Foundation

public func dateNowStatic() {
    let a: Date = .now
    let b = Date()
    print(abs(b.timeIntervalSince(a)) < 5)
}
