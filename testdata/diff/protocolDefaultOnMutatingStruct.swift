protocol Behavior {
    mutating func tick() -> Int
    func label(_ n: Int) -> String
}

extension Behavior {
    mutating func tick() -> Int { 0 }
    func label(_ n: Int) -> String { "default \(n)" }
}

struct Talker: Behavior {
    var count = 0
}

struct Counter: Behavior {
    var count = 0
    mutating func tick() -> Int { count += 1; return count }
}

func use(_ b: Behavior) -> String { b.label(7) }

public func protocolDefaultOnMutatingStruct() {
    var t = Talker()
    var c = Counter()
    print(t.tick(), c.tick(), c.tick())
    print(use(t), use(c))
}
