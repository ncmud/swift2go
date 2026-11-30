private protocol OmiCommand {
    init(word: String)
    func run() -> String
}

private struct OmiLook: OmiCommand {
    let word: String
    init(word: String) { self.word = word }
    func run() -> String { "look " + word }
}

private struct OmiSay: OmiCommand {
    let word: String
    init(word: String) { self.word = word }
    func run() -> String { "say " + word }
}

private enum OmiHandler {
    static func invoke(_ type: any OmiCommand.Type, _ word: String) -> String {
        execute(type, word)
    }

    private static func execute<C: OmiCommand>(_ type: C.Type, _ word: String) -> String {
        C(word: word).run()
    }
}

public func openedMetatypeInit() {
    let table: [any OmiCommand.Type] = [OmiLook.self, OmiSay.self]
    for type in table {
        print(OmiHandler.invoke(type, "hello"))
    }
}
