final class ModifyBox { var owed: [Int] = [] }
final class ModifyMgr {
    var box: ModifyBox?
    var owed: [Int] {
        get { box?.owed ?? [] }
        _modify {
            if let b = box {
                yield &b.owed
            } else {
                var value: [Int] = []
                yield &value
                if !value.isEmpty {
                    let n = ModifyBox()
                    n.owed = value
                    box = n
                }
            }
        }
    }
}

public func modifyAccessor() {
    let m = ModifyMgr()
    m.owed.append(3)
    m.owed.append(4)
    print(m.owed, m.box != nil)
    m.owed = []
    print(m.owed, m.box!.owed)
    m.owed = [9]
    print(m.owed)
}
