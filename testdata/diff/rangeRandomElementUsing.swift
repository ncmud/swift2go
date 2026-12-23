private struct StepGenerator: RandomNumberGenerator {
    var state: UInt64
    mutating func next() -> UInt64 {
        state = state &* 6364136223846793005 &+ 1442695040888963407
        return state
    }
}

public func rangeRandomElementUsing() {
    var generator = StepGenerator(state: 7)
    let items = ["a", "b", "c", "d", "e"]
    print((0..<8).map { _ in items.indices.randomElement(using: &generator)! })
    print((10..<20).randomElement(using: &generator) ?? -1)
    let none: [String] = []
    print(none.indices.randomElement(using: &generator) == nil)
    print(generator.next())
}
