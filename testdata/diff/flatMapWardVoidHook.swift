protocol FmWard: AnyObject {
    func catches(_ n: Int) -> Bool
}

final class FmBig: FmWard {
    func catches(_ n: Int) -> Bool { n > 3 }
}

final class FmEach<A> {
    var handlers: [(A) -> Void] = []
    func install(_ h: @escaping (A) -> Void) { handlers.append(h) }
    func each(_ a: A) { for h in handlers { h(a) } }
}

nonisolated(unsafe) var fmCurrent: (any FmWard)? = FmBig()
nonisolated(unsafe) var fmCount = 0

func fmTick() { fmCount += 1 }

struct FmHolder {
    func catching(_ n: Int) -> (any FmWard)? {
        fmCurrent.flatMap { $0.catches(n) ? $0 : nil }
    }
}

public func flatMapWardVoidHook() {
    let fmHook = FmEach<Void>()
    fmHook.install { fmTick() }
    fmHook.each(())
    fmHook.each(())
    print(fmCount)
    print(FmHolder().catching(5) != nil, FmHolder().catching(1) != nil)
}
