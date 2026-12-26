public func setPopFirstClamped() {
    var s: Set<Int> = [4]
    if let x = s.popFirst() { print(x) }
    print(s.popFirst() == nil)
    let r = (-9...9).clamped(to: -5...5)
    print(r.lowerBound, r.upperBound)
    let q = (7...9).clamped(to: -5...5)
    print(q.lowerBound, q.upperBound)
}
