private struct UniqueItem {
    let id: Int?
    let flag: Bool
}

public func dictUniqueKeysOptionalKey() {
    let items = [UniqueItem(id: 3, flag: true), UniqueItem(id: nil, flag: false), UniqueItem(id: 5, flag: true)]
    let byID = Dictionary(uniqueKeysWithValues: items.map { ($0.id, $0.flag) })
    print(byID.count)
    for (key, flag) in byID.sorted(by: { ($0.key ?? 0) < ($1.key ?? 0) }) {
        print(key ?? -1, flag)
    }
}
