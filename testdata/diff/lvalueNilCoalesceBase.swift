final class LNBox { var credit = 0 }

struct LNHolder {
    var box: LNBox?
    func make() -> LNBox { LNBox() }
    var credit: Int {
        get { box?.credit ?? 0 }
        set { (box ?? make()).credit = newValue }
    }
}

public func lvalueNilCoalesceBase() {
    let shared = LNBox()
    var h = LNHolder(box: shared)
    h.credit = 5
    print(shared.credit, h.credit)
    var empty = LNHolder(box: nil)
    empty.credit = 7
    print(empty.credit)
}
