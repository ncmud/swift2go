private final class OcsKey<Value>: Sendable {}

private final class OcsStore {
    var storage: [ObjectIdentifier: Any] = [:]
    var sets = 0

    subscript<Value>(state key: OcsKey<Value>) -> Value? {
        get { storage[ObjectIdentifier(key)] as? Value }
        set {
            sets += 1
            storage[ObjectIdentifier(key)] = newValue.map { $0 as Any }
        }
    }
}

private struct OcsHold {
    var left: Int
}

private let ocsHolds = OcsKey<[Int: OcsHold]>()

public func optionalChainSubscriptSetter() {
    let store = OcsStore()
    store[state: ocsHolds] = [1: OcsHold(left: 1), 2: OcsHold(left: 5)]
    store[state: ocsHolds]?[1] = nil
    print(store[state: ocsHolds]?.keys.sorted() ?? [])
    store[state: ocsHolds]?[2]?.left -= 1
    print(store[state: ocsHolds]?[2]?.left ?? -1)
    store[state: ocsHolds]?[3] = OcsHold(left: 9)
    print(store[state: ocsHolds]?.keys.sorted() ?? [])
    store[state: ocsHolds]?[7]?.left -= 1
    print("sets", store.sets)
}
