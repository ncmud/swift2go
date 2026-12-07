import Foundation

protocol PEPStyle {
    func restyle(_ line: String, names: [Range<Int>]) -> String
    func label() -> String
}

enum PEPTint: PEPStyle, Equatable {
    case upper
    case wrap(String)

    func restyle(_ line: String, names: [Range<Int>]) -> String {
        switch self {
        case .upper: return line.uppercased()
        case .wrap(let mark): return mark + line + mark
        }
    }

    func label() -> String {
        switch self {
        case .upper: return "upper"
        case .wrap(let mark): return "wrap" + mark
        }
    }
}

func pepApply(_ style: PEPStyle?, _ line: String) -> String {
    style?.restyle(line, names: []) ?? line
}

public func payloadEnumProtocolMethods() {
    print(pepApply(PEPTint.upper, "abc"), pepApply(PEPTint.wrap("*"), "abc"), pepApply(nil, "abc"))
    let styles: [PEPStyle] = [PEPTint.upper, PEPTint.wrap("-")]
    print(styles.map { $0.label() })
    let c: Character = "é"
    print(c.utf8.count)
    let text = "a1 b22 c333"
    let re = try! NSRegularExpression(pattern: "[0-9]+")
    print(re.numberOfMatches(in: text, range: NSRange(text.startIndex..., in: text)))
    print(re.stringByReplacingMatches(in: text, range: NSRange(text.startIndex..., in: text), withTemplate: "#"))
}
