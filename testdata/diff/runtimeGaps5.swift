import Synchronization

// Dictionary assignment of an `Any?`, removeSubrange with a one-sided range, Atomic add/subtract and
// isEmojiPresentation.
nonisolated(unsafe) private var anyState: [String: Any] = [:]
private let marks = Atomic<Int>(0)

private func setState(_ key: String, _ value: Int?) {
    anyState[key] = value.map { $0 as Any }
}

public func runtimeGaps5() {
    setState("a", 1)
    setState("b", 2)
    setState("a", nil)
    print(anyState.keys.sorted(), anyState["b"] as? Int ?? -1)

    var xs = [0, 1, 2, 3, 4, 5]
    xs.removeSubrange(4...)
    print(xs)
    xs.removeSubrange(1..<2)
    print(xs)
    xs.removeSubrange(...0)
    print(xs)

    marks.add(3, ordering: .relaxed)
    marks.subtract(1, ordering: .relaxed)
    print(marks.load(ordering: .relaxed))

    let scalars: [Unicode.Scalar] = ["a", "\u{1F600}", "\u{2764}", "\u{2705}", "\u{FE0F}"]
    print(scalars.map { $0.properties.isEmojiPresentation })
}
