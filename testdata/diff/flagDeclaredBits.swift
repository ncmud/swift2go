import DiffBase

private struct FdbLocal: FlagBits {
    let rawValue: Int64
    static let one = FdbLocal(rawValue: 1 << 0)
    static let high = FdbLocal(rawValue: 1 << 40)
    static let allFlags: [FdbLocal] = [.one, .high]
    var name: String { self == .one ? "ONE" : self == .high ? "HIGH" : "" }
}

private enum FdbValidation {
    static let word32: Int64 = 0xFFFF_FFFF

    struct Field {
        let name: String
        let allowed: Int64

        static func flags<F: FlagBits>(_ name: String, _ type: F.Type) -> Field where F.RawValue == Int64 {
            Field(name: name, allowed: word32 | declaredBits(type))
        }
    }

    static func declaredBits<F: FlagBits>(_ type: F.Type) -> Int64 where F.RawValue == Int64 {
        F(F.allFlags).rawValue
    }
}

public func flagDeclaredBits() {
    print(FdbValidation.declaredBits(BaseColors.self), FdbValidation.declaredBits(FdbLocal.self))
    for field in [FdbValidation.Field.flags("colors", BaseColors.self), .flags("local", FdbLocal.self)] {
        print(field.name, field.allowed)
    }
    print(BaseColors(BaseColors.allFlags).rawValue, FdbLocal([FdbLocal.high]).rawValue)
}
