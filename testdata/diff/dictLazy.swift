private struct DLItem { let on: Bool }

public func dictLazy() {
    let d: [Int: DLItem] = [1: DLItem(on: true), 2: DLItem(on: false), 3: DLItem(on: true)]
    let keys = Set(d.lazy.filter { $0.value.on }.map { $0.key })
    print(keys.sorted())
    print(d.lazy.map { $0.key * 2 }.sorted())
}
