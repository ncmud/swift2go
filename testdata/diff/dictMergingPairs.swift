public func dictMergingPairs() {
    let starting: [String: Int] = ["a": 1, "b": 2]
    let known = ["b", "c"]
    let merged = starting.merging(known.map { ($0, 10) }, uniquingKeysWith: { _, new in new })
    var more = starting
    more.merge([("a", 5), ("a", 6)], uniquingKeysWith: +)
    for k in merged.keys.sorted() { print(k, merged[k]!) }
    for k in more.keys.sorted() { print(k, more[k]!) }
}
