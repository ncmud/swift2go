import DiffBase
import DiffExt

public func foreignExtensionUse() {
    let lines = FebCommand.Verdict.allCases.map { FebCommand.describe($0) }
    print(lines.joined(separator: ","))
    let one: FebCommand.Verdict = .fail(code: 7)
    print(FebCommand.describe(one))
}
