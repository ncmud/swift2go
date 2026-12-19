public func prefixMatchSubstringMatches() {
    let line = "Mana: 5 {red} x {blue}"
    if let m = line.prefixMatch(of: #/Mana:\s*\d+/#) {
        print(m.output, line.distance(from: line.startIndex, to: m.range.upperBound))
        let rest = line[m.range.upperBound...]
        print(rest.matches(of: #/\{[^}]*\}/#).map(\.output).joined())
        print(rest.matches(of: #/\{([^}]*)\}/#).map { line.distance(from: line.startIndex, to: $0.range.lowerBound) })
    }
    print(line.prefixMatch(of: #/\d+/#) == nil, "abc".prefixMatch(of: #/b/#) == nil, "ab cd".prefixMatch(of: #/ab\b/#) != nil)
    print(line[line.index(line.startIndex, offsetBy: 6)...].matches(of: #/\d/#).count)
}
