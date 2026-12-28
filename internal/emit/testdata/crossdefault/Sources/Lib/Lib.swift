public protocol Content: AnyObject {
    var lines: [String] { get }
    var closingBorder: String? { get }
}

extension Content {
    public var closingBorder: String? { lines.isEmpty ? nil : "-" }
}
