struct SbEntry {
    var target: Int? = nil
}

final class SbStore {
    private var box: [Int: SbEntry]?

    var entries: [Int: SbEntry] {
        get { box ?? [:] }
        _modify {
            if box == nil { box = [:] }
            yield &box!
        }
    }
}

final class SbHolder {
    nonisolated(unsafe) static let shared = SbHolder()
    var store = SbStore()
}

final class SbSwitcher {
    var stores = [SbStore(), SbStore()]
    var index = 0
    var gets = 0
    var store: SbStore {
        gets += 1
        return stores[index]
    }
}

enum SbUser {
    private static var holder: SbHolder { .shared }

    static func run() {
        holder.store.entries[1] = SbEntry()
        holder.store.entries[1]?.target = 4
        holder.store.entries[3]?.target = 5
        print(holder.store.entries[1]?.target as Any, holder.store.entries[3] as Any)
    }
}

public func computedDictOptionalChainStaticBase() {
    SbUser.run()
    // The base is evaluated once, before the right-hand side runs.
    let s = SbSwitcher()
    s.stores[0].entries[1] = SbEntry()
    s.stores[1].entries[1] = SbEntry()
    s.gets = 0
    s.store.entries[1]?.target = { s.index = 1; return 7 }()
    print(s.gets, s.stores[0].entries[1]?.target as Any, s.stores[1].entries[1]?.target as Any)
}
