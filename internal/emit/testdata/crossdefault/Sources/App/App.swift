import Lib

public final class Grouped: Content {
    public var lines: [String] = ["a"]
    public init() {}
}

public func App() -> String { Grouped().closingBorder ?? "none" }
