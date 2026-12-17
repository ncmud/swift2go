import Foundation

public enum WtbError: Error, Equatable, CustomStringConvertible {
    case refused(String)
    case timedOut
    public var description: String {
        switch self {
        case .refused(let why): return "refused: \(why)"
        case .timedOut: return "timed out"
        }
    }
}

extension StringProtocol {
    public func wtbContainsBytes(of other: some StringProtocol) -> Bool {
        range(of: other, options: .literal) != nil
    }
}
