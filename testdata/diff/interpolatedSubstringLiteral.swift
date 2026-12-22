public func interpolatedSubstringLiteral() {
    for level in [3, 12] {
        let words = "\(level)  Bash".split(separator: " ", maxSplits: 1)
        let match = words.first == "\(level)" && words.last.map { $0.drop { $0 == " " } } == "Bash"[...]
        let other: Substring? = words.first
        print(match, other == "\(level + 1)")
    }
}
