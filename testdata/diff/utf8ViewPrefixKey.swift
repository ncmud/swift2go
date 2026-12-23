private func utf8Key(_ json: String, from marker: String) -> String? {
    guard let label = json.firstRange(of: marker) else { return nil }
    let start = label.upperBound
    let key = json.utf8[start...].prefix(4)
    return key.count == 4 ? String(key) : nil
}

public func utf8ViewPrefixKey() {
    print(utf8Key("{\"key\":\"abcdef\"}", from: "\"key\":\"") ?? "nil")
    print(utf8Key("{\"key\":\"ab", from: "\"key\":\"") ?? "nil")
    print(utf8Key("none", from: "\"key\":\"") ?? "nil")
}
