import Foundation
import Synchronization

private struct NrgTally { var sold = 0; var paid = 0 }

private final class NrgShop: @unchecked Sendable {
    var today: [String: NrgTally] = [:]
    func sell(_ id: String, _ n: Int) {
        today[id, default: NrgTally()].sold += n
        today[id, default: NrgTally()].paid = today[id, default: NrgTally()].sold * 2
    }
}

private struct NrgReach { var at: Int; var rooms: Set<Int> }
private let nrgCache = Mutex<NrgReach?>(nil)

private func nrgCached(_ limit: Int) -> Set<Int>? {
    nrgCache.withLock { cache in
        guard let cache else { return nil }
        if cache.at > limit { return nil }
        return cache.rooms
    }
}

private func nrgOffered(_ xs: [Int], _ target: Int) -> Int {
    func offered(_ k: Int) -> Int { xs.filter { $0 == k }.reduce(0) { $0 + $1 } }
    func offered(item v: Int) -> Int { xs.reduce(0) { $0 + ($1 == v ? 10 : 0) } }
    return offered(target) + offered(item: target)
}

private struct NrgRow { var name: String; var at: Int }

extension [NrgRow] {
    func lasts(offset: Int) -> [Int] { map { $0.at + offset } }
}

public func ncmudRepairGaps() {
    let rows = [NrgRow(name: "a", at: 1), NrgRow(name: "b", at: 4)]
    for (row, last) in zip(rows, rows.lasts(offset: 10)) { print(row.name, last) }

    let cal = Calendar.current
    let when = Date(timeIntervalSince1970: 1_700_000_000)
    let midnight = cal.nextDate(after: when.addingTimeInterval(-1), matching: DateComponents(hour: 0, minute: 0, second: 0), matchingPolicy: .nextTime)!
    let parts = cal.dateComponents([.hour, .minute, .second], from: midnight)
    print(parts.hour ?? -1, parts.minute ?? -1, parts.second ?? -1, midnight >= when, midnight.timeIntervalSince(when) <= 90_000)
    let start = cal.startOfDay(for: when)
    print(cal.component(.hour, from: start), start <= when, when.timeIntervalSince(start) < 90_000)
    let hour = cal.dateInterval(of: .hour, for: when)!
    print(cal.component(.minute, from: hour.start), hour.start <= when, when < hour.end, hour.duration)
    let span = DateInterval(start: when, end: when.addingTimeInterval(60))
    print(span.start.timeIntervalSince1970, span.end.timeIntervalSince1970, span.duration)

    var byRoom: [Int?: Int] = [:]
    for room in [Optional(3), nil, 3, 5, nil, nil] { byRoom[room, default: 0] += 1 }
    let ranked = byRoom.sorted { a, b in a.value != b.value ? a.value > b.value : (a.key ?? 0) < (b.key ?? 0) }
    print(ranked.map { "\($0.key.map(String.init) ?? "nil"):\($0.value)" })

    let shop = NrgShop()
    shop.sell("a", 3)
    shop.sell("a", 4)
    print(shop.today["a"]!.sold, shop.today["a"]!.paid)

    nrgCache.withLock { $0 = NrgReach(at: 5, rooms: [1, 2]) }
    print(nrgCached(9)?.sorted() ?? [], nrgCached(1) == nil)
    print(nrgOffered([1, 1, 2], 1))

    var s = "The Armoury"
    let i = s.startIndex
    s.replaceSubrange(i...i, with: "t")
    print(s)
    let set: Set<Int> = [5, 3, 9]
    print(set.min(by: { $0 > $1 }) ?? -1, set.max(by: { $0 > $1 }) ?? -1)
}
