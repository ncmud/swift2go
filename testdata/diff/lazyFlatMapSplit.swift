private struct LFSRecipe { let name: String; let parts: [Int] }

public func lazyFlatMapSplit() {
    let recipes = [LFSRecipe(name: "a", parts: [1, 2]), LFSRecipe(name: "b", parts: [3]), LFSRecipe(name: "c", parts: [4, 5])]
    let parts = recipes.lazy.filter { $0.name != "b" }.flatMap(\.parts).filter { $0 > 1 }.map { $0 * 10 }
    print(Array(parts))
    let text = "ab12cd,7;;300x"
    var found: Set<Int> = []
    for digits in text.utf8.split(whereSeparator: { !(UInt8(ascii: "0")...UInt8(ascii: "9")).contains($0) }) {
        if let number = Int(Substring(digits)) { found.insert(number) }
    }
    print(found.sorted())
}
