import Foundation

public func caseInsensitiveCompareSubstringArg() {
    let names = ["Warrior", "mage"]
    let words = "WARRIOR Cleric".split(separator: " ")
    for word in words {
        let hit = names.first { $0.caseInsensitiveCompare(word) == .orderedSame }
        print(word, hit ?? "none")
    }
}
