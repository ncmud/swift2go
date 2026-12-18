public func setCountWhere() {
    let s: Set<Int> = [1, 2, 3, 4, 5, 6]
    print(s.count(where: { $0 % 2 == 0 }))
    print(s.count(where: { $0 > 10 }))
}
