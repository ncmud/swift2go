public func stringRemoveAt() {
    var s = "an apple"
    let i = s.index(after: s.startIndex)
    s.remove(at: i)
    print(s)
    let c = s.remove(at: s.startIndex)
    print(c, s)
}
