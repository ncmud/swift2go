private struct GroupedItem {
    let id: Int
    let key: String?
}

public func dictGroupingOptionalKey() {
    let items = [GroupedItem(id: 1, key: "a"), GroupedItem(id: 2, key: nil), GroupedItem(id: 3, key: "a"), GroupedItem(id: 4, key: "b"), GroupedItem(id: 5, key: nil)]
    let groups = Dictionary(grouping: items, by: { $0.key })
    print(groups.count)
    for (key, matches) in groups.sorted(by: { ($0.key ?? "") < ($1.key ?? "") }) {
        print(key ?? "none", matches.map(\.id))
    }
}
