public enum FebCommand {}

public class FebCharacter {
    public var hp = 1
    public init() {}
    public var slots: [Int: AnyObject] = [:]
    public subscript<T: AnyObject>(slot: Int, as type: T.Type) -> T? {
        get { slots[slot] as? T }
        set { slots[slot] = newValue }
    }
}

public final class FebPlayer: FebCharacter {}

public final class FebHook<Args> {
    public init() {}
    var fns: [(Args) -> Void] = []
    public func install(_ fn: @escaping (Args) -> Void) { fns.append(fn) }
    public func fire(_ args: Args) { for fn in fns { fn(args) } }
}
