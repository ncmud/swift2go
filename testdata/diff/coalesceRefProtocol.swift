private protocol CRPRepo: AnyObject { var name: String { get } }
private final class CRPMemory: CRPRepo { var name: String { "memory" } }
private final class CRPOther: CRPRepo { var name: String { "other" } }

private func crpPick(_ r: (any CRPRepo)?, _ fallback: CRPMemory) -> any CRPRepo { r ?? fallback }

public func coalesceRefProtocol() {
    let mem = CRPMemory()
    print(crpPick(nil, mem).name)
    print(crpPick(CRPOther(), mem).name)
    let lazy: any CRPRepo = (nil as (any CRPRepo)?) ?? CRPMemory()
    print(lazy.name)
}
