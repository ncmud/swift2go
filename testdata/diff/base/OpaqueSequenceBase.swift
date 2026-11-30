public struct OsbSighting {
    public let name: String
    public let kind: Int
    public init(name: String, kind: Int) { self.name = name; self.kind = kind }
}

public struct OsbWatcher {
    public init() {}

    public func sightings() -> some Sequence<OsbSighting> {
        (1...6).lazy.compactMap { i -> OsbSighting? in i == 3 ? nil : OsbSighting(name: "n\(i)", kind: i % 2) }
    }
}
