enum PayloadSortKey: Comparable {
    case none
    case integer(Int)
    case string(String)
    case other(String)
    case pair(Int, String)
}

public func comparablePayloadEnum() {
    let keys: [PayloadSortKey] = [
        .other("z"), .string("b"), .integer(3), .pair(1, "b"), .none, .string("a"), .integer(-1), .pair(1, "a"), .other("a"),
    ]
    print(keys.sorted().map { "\($0)" }.joined(separator: " "))
    print(PayloadSortKey.integer(9) < .string("a"), PayloadSortKey.string("b") < .string("a"), PayloadSortKey.other("a") <= .other("a"))
    print(PayloadSortKey.none < .integer(0), PayloadSortKey.string("a") > .integer(5), PayloadSortKey.pair(2, "a") >= .pair(1, "z"))
    let entries: [(key: PayloadSortKey, n: Int)] = [(.string("q"), 1), (.integer(2), 2), (.string("a"), 3)]
    print(entries.sorted { $0.key < $1.key }.map(\.n))
    print(keys.max().map { "\($0)" } ?? "-", keys.min().map { "\($0)" } ?? "-")
}
