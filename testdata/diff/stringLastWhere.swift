public func stringLastWhere() {
    let s = "Hello world.  "
    print(s.last(where: { !$0.isWhitespace }) as Any)
    print(s.first(where: { $0 == "o" }) as Any)
    print("   ".last(where: { !$0.isWhitespace }) as Any)
}
