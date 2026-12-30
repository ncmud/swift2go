private protocol METMech {}
private struct METMechA: METMech {}
private struct METMechB: METMech {}

public func metatypeExistentialTuple() {
    let rows: [(name: String, mechanic: any METMech.Type)] = [("a", METMechA.self), ("b", METMechB.self)]
    let made: [any METMech] = [METMechA(), METMechA()]
    for row in rows {
        print(row.name, type(of: made[0]) == row.mechanic)
    }
}
