public func zipEnumeratedMap() {
    let cells = ["a", "bb"]
    let widths = [3, 4]
    let rows = zip(cells, widths).enumerated().map { index, cell in "\(index):\(cell.0)\(cell.1)" }
    print(rows.joined(separator: ","))
}
