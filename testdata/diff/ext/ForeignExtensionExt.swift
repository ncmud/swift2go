import DiffBase

extension FebCommand {
    public enum Verdict: CaseIterable, Sendable {
        case pass, fail(code: Int)

        public static let allCases: [Verdict] = [.pass, .fail(code: 1), .fail(code: 2)]
    }

    public static func describe(_ verdict: Verdict) -> String {
        switch verdict {
        case .pass: "pass"
        case .fail(let code): "fail \(code)"
        }
    }
}
