import DiffBase

extension FebCommand {
    static func make(_ n: Int) -> Thrown? { Thrown(n) }

    final class Thrown {
        let n: Int
        init(_ n: Int) { self.n = n }
    }

    enum Outcome: CaseIterable { case hit, miss }
}

private final class FetBox { var value = 0 }

extension FebCharacter {
    private var box: FetBox {
        if let found = self[0, as: FetBox.self] { return found }
        let made = FetBox()
        self[0, as: FetBox.self] = made
        return made
    }

    var fetValue: Int {
        get { box.value }
        set { box.value = newValue }
    }

    func fetBump() { fetValue += 1 }
}

public func foreignExtensionTypes() {
    print(FebCommand.make(4)?.n ?? -1, FebCommand.Outcome.allCases.count)
    let player = FebPlayer()
    player.fetValue = 5
    player.fetBump()
    print(player.fetValue)
    let hook = FebHook<(who: FebCharacter, amount: Int)>()
    hook.install { who, amount in who.hp += amount }
    hook.fire((player, 3))
    print(player.hp)
}
