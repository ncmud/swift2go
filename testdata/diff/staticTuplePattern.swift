struct Rooms {
    private static let hall = 1
    private static let (chasm, vault, trainers) = (9_982, 9_983, 9_987)
    static let (name, size): (String, Int) = ("rooms", 6)
    static func total() -> Int { hall + chasm + vault + trainers }
}

public func staticTuplePattern() {
    print(Rooms.total(), Rooms.name, Rooms.size)
}
