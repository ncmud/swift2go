final class Registry {
    private var box: [Int64: Set<String>]?
    var log: [String] = []

    var struck: [Int64: Set<String>] {
        get { log.append("get"); return box ?? [:] }
        set { log.append("set"); box = newValue }
    }
}

public func computedDictDefaultMutatingCall() {
    let registry = Registry()
    for id in [Int64(1), 2, 1] {
        registry.struck[id, default: []].insert("caller")
    }
    let fresh = registry.struck[Int64(3), default: []].insert("x")
    print(fresh.inserted, registry.struck[Int64(3)]?.count ?? 0)
    print(registry.struck.keys.sorted(), registry.log.count)
}
