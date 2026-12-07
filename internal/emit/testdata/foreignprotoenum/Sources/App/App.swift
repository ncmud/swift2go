import Lib

enum Tint: Style, Equatable {
    case upper
    case wrap(String)

    func restyle(_ line: String, names: [Range<Int>]) -> String {
        var random = SystemRandomNumberGenerator()
        return restyle(line, names: names, using: &random)
    }

    func restyle<R: RandomNumberGenerator>(_ line: String, names: [Range<Int>], using random: inout R) -> String {
        switch self {
        case .upper: return line.uppercased()
        case .wrap(let mark): return mark + line + mark
        }
    }
}

func App() -> [String] {
    [apply(Tint.upper, "abc"), apply(Tint.wrap("*"), "abc"), apply(nil, "abc")]
}
