import Foundation

private func npgSkill(_ skill: Int, _ roll: Int, _ intel: Int) -> Bool {
    if skill > 20, skill < 60,
       Double(roll) < Double(intel) * (1.2 - Double(skill) / 100.0) {
        return true
    }
    return false
}

private struct NpgSighting { let name: String; let kind: Int }

private func npgSightings() -> some Sequence<NpgSighting> {
    (1...6).lazy.compactMap { i -> NpgSighting? in i == 3 ? nil : NpgSighting(name: "n\(i)", kind: i % 2) }
}

private func npgList(maxCount: Int, skip: Bool) -> String {
    npgSightings()
        .filter { skip || $0.kind == 1 }
        .prefix(maxCount)
        .map { "<\($0.name)>" }
        .joined()
}

public func ncmudPublishGaps() {
    print(npgList(maxCount: 2, skip: false), npgList(maxCount: 3, skip: true))

    print(npgSkill(40, 10, 50), npgSkill(40, 90, 50), npgSkill(10, 1, 50))

    var lines = ["a", "b", "c"]
    let section = ["x", "y", "z"]
    lines.insert(contentsOf: section.dropFirst() + [""], at: 1)
    print(lines)

    let base: String? = ["p", "q"].first
    print(base?.appending("\n") ?? "none", "end")
    print("abc".appending("def"))

    let re = try! NSRegularExpression(pattern: #"a(.*)b"#, options: [.dotMatchesLineSeparators])
    let s = "a1\n2b"
    print(re.matches(in: s, range: NSRange(s.startIndex..., in: s)).count)
    let plain = try! NSRegularExpression(pattern: #"a(.*)b"#)
    print(plain.matches(in: s, range: NSRange(s.startIndex..., in: s)).count)
    let ci = try! NSRegularExpression(pattern: "^abc$", options: [.caseInsensitive, .anchorsMatchLines])
    let t = "x\nABC\ny"
    print(ci.matches(in: t, range: NSRange(t.startIndex..., in: t)).count)
}
