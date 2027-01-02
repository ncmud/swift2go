public func hmapMapValues() {
    let groups = Dictionary(grouping: [1, 2, 3], by: { [$0 % 2] })
    let sizes = groups.mapValues { $0.count }
    print(sizes[[1]] ?? 0, sizes[[0]] ?? 0)
}
