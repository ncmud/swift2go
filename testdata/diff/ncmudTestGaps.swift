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
    print([Int64(2), 5].map(Double.init), ["x", "7"].map(Int.init))
    print(Optional(URL(fileURLWithPath: "/ntg/missing/bundle")).flatMap(Bundle.init(url:)) == nil)

    let heard = ["one\ntwo\r\n", "one line\r\n"]
    print(heard.map { $0.dropLast(2).wtbContainsBytes(of: "\n") })

    let text = "first\r\nsecond\r\n\r\nthird"
    print(text.unicodeScalars.split(separator: "\n", omittingEmptySubsequences: false)
        .map { String(String.UnicodeScalarView($0)).trimmingCharacters(in: ["\r"]) })
    print("--x--".trimmingCharacters(in: ["-", " "]))

    let file = URL(fileURLWithPath: "/srv/game/Tests/Kit/Case.swift").deletingLastPathComponent()
        .appendingPathComponent("../../Sources/Data").standardized
    print(file.path)
    for raw in ["https://example.com/a/./b/../c", "https://example.com/a/b%2Fc/../d", "https://example.com/a/b/..",
                "https://example.com/a/b/../", "https://example.com/a//b/./c/", "https://example.com/a/%2E%2E/b",
                "https://example.com/../a", "https://example.com/a/b?x=/../y#f", "file:///srv/a/b/../c/",
                "file:///srv/a//b/./c", "file:///srv/a%2Fb/../c", "file:///srv/a/b%2F../c"] {
        print(raw, URL(string: raw)!.standardized.absoluteString)
    }

    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(identifier: "America/Los_Angeles")!
    let at = calendar.date(from: DateComponents(year: 2026, month: 11, day: 2, hour: 0, minute: 30))!
    print(at.timeIntervalSince1970)
    print(TimeZone(identifier: "GMT")!.secondsFromGMT(), TimeZone(secondsFromGMT: 3600)!.secondsFromGMT())

    NtgSuite().show()
}
