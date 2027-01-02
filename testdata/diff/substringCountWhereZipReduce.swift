public func substringCountWhereZipReduce() {
    let word = "ab1c2"[...]
    print(word.count(where: { $0.isLetter }))
    let line = zip(["a", "b"], [1, 2]).reduce("") { acc, cell in acc + "\(cell.0)\(cell.1)," }
    print(line)
}
