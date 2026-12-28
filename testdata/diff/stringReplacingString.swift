public func stringReplacingString() {
    let row = "ab.cd.ef"
    print(row.replacing(".", with: "-"))
    print(row.replacing("cd.", with: ""))
}
