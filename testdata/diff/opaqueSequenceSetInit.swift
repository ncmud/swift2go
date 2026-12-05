struct OssTag: Hashable { let n: Int }

struct OssScope {
    private let members: Set<OssTag>
    init(_ tags: some Sequence<OssTag>) { members = Set(tags) }
    var count: Int { members.count }
    var sorted: [Int] { members.map { $0.n }.sorted() }
}

struct OssList {
    let items: [Int]
    init(_ xs: some Sequence<Int>) { items = Array(xs) }
}

public func opaqueSequenceSetInit() {
    let s = OssScope([OssTag(n: 3), OssTag(n: 1), OssTag(n: 3)])
    print(s.count, s.sorted)
    print(OssScope([]).count)
    print(OssScope((1...4).map { OssTag(n: $0 % 2) }).sorted)
    print(OssList(1...3).items, OssList([7, 8]).items)
}
