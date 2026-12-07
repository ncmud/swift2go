public protocol Style {
    func restyle(_ line: String, names: [Range<Int>]) -> String
}

public func apply(_ style: (any Style)?, _ line: String) -> String {
    style?.restyle(line, names: []) ?? line
}
