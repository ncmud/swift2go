public func rangeReduceInto() {
    let evens = (1...6).reduce(into: Set<Int>()) { acc, n in
        if n % 2 == 0 { acc.insert(n) }
    }
    print(evens.sorted())
    let squares = (1..<4).reduce(into: [Int]()) { acc, n in acc.append(n * n) }
    print(squares)
    var seen: [Int] = []
    (1...3).forEach { seen.append($0 * 10) }
    print(seen)
}
