// An ArraySlice whose start index is computed at run time keeps its parent's indices.

enum ASRStep {
    case roll
    case read
    case other
}

func asrStart(_ log: inout [String], _ i: Int) -> Int {
    log.append("start \(i)")
    return i
}

func asrReadsAfterRoll(_ steps: [ASRStep], skippedThrough: ClosedRange<Int>) -> Bool {
    let after = steps[(skippedThrough.upperBound + 1)...]
    let next = after.firstIndex { if case .roll = $0 { true } else { false } }
    return after[..<(next ?? steps.count)].contains { if case .read = $0 { true } else { false } }
}

public func arraySliceRuntimeStart() {
    var out: [String] = []
    let steps: [ASRStep] = [.other, .roll, .other, .read, .roll, .read]
    out.append("\(asrReadsAfterRoll(steps, skippedThrough: 0...1)) \(asrReadsAfterRoll(steps, skippedThrough: 1...3))")
    out.append("\(asrReadsAfterRoll(steps, skippedThrough: 3...4)) \(asrReadsAfterRoll(steps, skippedThrough: 0...0))")

    let words = ["zero", "one", "two", "three", "four", "five", "six", "seven"]
    var log: [String] = []
    let tail = words[asrStart(&log, 2)...]
    out.append("\(log) \(tail.startIndex) \(tail.endIndex) \(tail[2]) \(tail[7]) \(Array(tail.indices))")
    let first = tail.firstIndex(of: "four")!
    let last = tail.lastIndex { $0.count == 3 }!
    out.append("\(first) \(last) \(tail[first]) \(tail[last]) \(tail.index(after: first)) \(tail.index(before: last))")
    out.append("\(tail.index(first, offsetBy: 2)) \(tail[tail.index(after: first)]) \(Array(tail[first...])) \(Array(tail[..<first]))")
    out.append("\(Array(tail[first..<last])) \(Array(tail[first...last])) \(Array(tail[...first]))")

    let inner = tail[(first - 1)..<(last + 1)]
    out.append("\(inner.startIndex) \(inner.endIndex) \(inner[first]) \(inner.firstIndex(of: "five")!) \(Array(inner[first...]))")
    let innermost = inner[inner.index(after: inner.startIndex)...]
    out.append("\(innermost.startIndex) \(innermost[4]) \(innermost.lastIndex(of: "six")!) \(Array(innermost[...5]))")

    var rest = words[...]
    var picked: [String] = []
    var calls: [String] = []
    while let i = rest.firstIndex(where: { $0.count == 4 }) {
        picked.append("\(i):\(rest[i])")
        rest = rest[asrStart(&calls, i + 1)...]
    }
    out.append("\(picked) \(calls.count) \(rest.startIndex) \(rest.endIndex) \(rest.isEmpty)")

    var dropped = words[...]
    var counts: [Int] = []
    for n in [1, 2, 3] {
        dropped = dropped.dropFirst(asrStart(&calls, n))
        counts.append(dropped.startIndex)
    }
    out.append("\(counts) \(dropped[6]) \(dropped.firstIndex(of: "seven")!)")
    let lastTwo = words.suffix(asrStart(&log, 2))
    out.append("\(lastTwo.startIndex) \(lastTwo[7]) \(lastTwo.firstIndex(of: "six")!) \(log.count)")
    print(out.joined(separator: "\n"))
}
