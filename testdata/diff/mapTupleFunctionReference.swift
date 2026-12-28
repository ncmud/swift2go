private func mtfrEntry(_ line: (key: String, text: String)) -> String {
    "\(line.key)=\(line.text)"
}

public func mapTupleFunctionReference() {
    let lines: [(key: String, text: String)] = [("a", "x"), ("b", "y")]
    print(lines.map(mtfrEntry).joined(separator: ";"))
}
