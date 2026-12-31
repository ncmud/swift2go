import Foundation

private final class DCStrength: Codable, Equatable {
    var power: Int
    init(power: Int) { self.power = power }
    static func == (a: DCStrength, b: DCStrength) -> Bool { a.power == b.power }
}

private final class DCCorpse: Codable {
    var strength: DCStrength?
    init(strength: DCStrength?) { self.strength = strength }
}

private func dcSame<T: Equatable>(_ a: T, _ b: T) -> Bool { a == b }

public func decodedClassOptionalField() {
    let corpse = DCCorpse(strength: DCStrength(power: 7))
    let kept = corpse.strength!
    let saved = try! JSONEncoder().encode(corpse)
    let back = try! JSONDecoder().decode(DCCorpse.self, from: saved)
    print(dcSame(try! JSONDecoder().decode(DCCorpse.self, from: saved).strength, kept))
    print(back.strength?.power ?? -1)
}
