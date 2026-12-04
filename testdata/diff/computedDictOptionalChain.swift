struct Entry {
    var target: Int? = nil
    var wait = 0
    var tags: Set<Int> = []
}

final class Store {
    private var box: [Int: Entry]?
    var log: [String] = []

    var entries: [Int: Entry] {
        get { log.append("get"); return box ?? [:] }
        set { log.append("set"); box = newValue }
    }
}

nonisolated(unsafe) var stash: [ObjectIdentifier: [String: Entry]] = [:]

extension Store {
    var extra: [String: Entry] {
        get { stash[ObjectIdentifier(self)] ?? [:] }
        set { stash[ObjectIdentifier(self)] = newValue }
    }
}

func key(_ k: Int, _ store: Store) -> Int {
    store.log.append("key")
    return k
}

public func computedDictOptionalChain() {
    let store = Store()
    store.entries[1] = Entry()
    store.log = []
    store.entries[key(1, store)]?.target = 7
    print(store.log)
    store.log = []
    store.entries[1]?.wait += 2
    store.entries[2]?.target = 9
    print(store.log)
    print(store.entries[1]?.target as Any, store.entries[1]?.wait as Any, store.entries[2] as Any)
    store.extra["a"] = Entry()
    store.extra["a"]?.wait = 5
    print(store.extra["a"]?.wait as Any)
    store.entries[1]?.tags.insert(3)
    _ = store.entries[1]?.tags.insert(4)
    store.entries[2]?.tags.insert(5)
    print(store.entries[1]?.tags.sorted() as Any, store.entries[2]?.tags as Any)
}
