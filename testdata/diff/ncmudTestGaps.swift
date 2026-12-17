import DiffBase
import Foundation

private struct NtgOutcome { var failure: WtbError? }

private struct NtgSuite {
    private static let gate = 9_400
    private static let names = ["gate", "hall"]
    private let gate = NtgKey(vnum: Self.gate)
    private let label = "suite"
    func show() { print(gate.vnum, Self.gate, Self.names, label) }
}

private struct NtgKey: Equatable { let vnum: Int }

public func ncmudTestGaps() {
    let outcomes = [NtgOutcome(failure: .refused("no")), NtgOutcome(failure: nil), NtgOutcome(failure: .timedOut)]
    print(outcomes.compactMap(\.failure).map(String.init(describing:)))
    print([3, 4].map(String.init(describing:)))
    print(["a-b", "c"].map("x-a-b".components(separatedBy:)))

    let heard = ["one\ntwo\r\n", "one line\r\n"]
    print(heard.map { $0.dropLast(2).wtbContainsBytes(of: "\n") })

    let text = "first\r\nsecond\r\n\r\nthird"
    print(text.unicodeScalars.split(separator: "\n", omittingEmptySubsequences: false)
        .map { String(String.UnicodeScalarView($0)).trimmingCharacters(in: ["\r"]) })
    print("--x--".trimmingCharacters(in: ["-", " "]))

    let file = URL(fileURLWithPath: "/srv/game/Tests/Kit/Case.swift").deletingLastPathComponent()
        .appendingPathComponent("../../Sources/Data").standardized
    print(file.path)
    print(URL(string: "https://example.com/a/./b/../c")!.standardized.absoluteString)

    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(identifier: "America/Los_Angeles")!
    let at = calendar.date(from: DateComponents(year: 2026, month: 11, day: 2, hour: 0, minute: 30))!
    print(at.timeIntervalSince1970)
    print(TimeZone(identifier: "GMT")!.secondsFromGMT(), TimeZone(secondsFromGMT: 3600)!.secondsFromGMT())

    NtgSuite().show()
}
