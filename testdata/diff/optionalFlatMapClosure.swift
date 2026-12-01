private enum OfcKind { case fire, ice }

private struct OfcResult { var hp = 0 }

private func ofcPick(_ k: OfcKind) -> ((inout OfcResult) -> Void)? {
    switch k {
    case .fire: return { $0.hp += 5 }
    case .ice: return nil
    }
}

private func ofcLand(_ k: OfcKind?) -> ((inout OfcResult) -> Void)? {
    k.flatMap { ofcPick($0) }
}

public func optionalFlatMapClosure() {
    for k in [OfcKind.fire, .ice, nil] as [OfcKind?] {
        var r = OfcResult()
        if let f = ofcLand(k) { f(&r); print("landed", r.hp) } else { print("none") }
    }
}
