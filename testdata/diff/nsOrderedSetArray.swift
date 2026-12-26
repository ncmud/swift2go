import Foundation

public func nsOrderedSetArray() {
    let names = ["b", "a", "b"]
    let unique = Array(NSOrderedSet(array: names)) as? [String] ?? names
    print(unique)
}
