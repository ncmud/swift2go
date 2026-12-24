private struct LFVItem { let name: String; let rank: Int }

public func lazyFilterVar() {
    let items = [LFVItem(name: "a", rank: 3), LFVItem(name: "b", rank: 0), LFVItem(name: "c", rank: 2), LFVItem(name: "d", rank: 5)]
    let kept = items.lazy.filter { $0.rank > 0 }
    let names = kept.prefix(2).map { $0.name }
    print(names)
    print(Array(kept.map { $0.rank }))
}
