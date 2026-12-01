private func grbBit<Flag: OptionSet>(_ flags: [Flag]) -> [Int] where Flag.RawValue: FixedWidthInteger {
    var bits: [Int] = []
    for flag in flags where flag.rawValue != 0 {
        bits.append(flag.rawValue.trailingZeroBitCount)
    }
    return bits
}

private struct GrbFlags: OptionSet {
    let rawValue: UInt32
    static let a = GrbFlags(rawValue: 1)
    static let b = GrbFlags(rawValue: 1 << 5)
    static let c = GrbFlags(rawValue: 1 << 24)
}

public func genericRawValueBitCount() {
    print(grbBit([GrbFlags.a, .b, .c]))
}
