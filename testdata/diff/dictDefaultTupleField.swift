public func dictDefaultTupleField() {
    var counts: [String: (row: [String], count: Int)] = [:]
    for name in ["a", "b", "a"] {
        counts[name, default: ([name], 0)].count += 1
    }
    counts["a", default: (["x"], 0)].row.append("more")
    for key in counts.keys.sorted() {
        print(key, counts[key]!.row, counts[key]!.count)
    }
}
