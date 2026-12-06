// zip accepts an integer range, such as a collection's indices, as either sequence.

public func zipIndicesRange() {
    var out: [String] = []
    let names = ["a", "b", "c"]
    for (i, n) in zip(names.indices, names) {
        out.append("\(i)\(n)")
    }
    for (i, n) in zip(0..<2, names) {
        out.append("\(i)\(n)")
    }
    for (n, i) in zip(names, 1...5) {
        out.append("\(n)\(i)")
    }
    print(out.joined(separator: " "))
}
