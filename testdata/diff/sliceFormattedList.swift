import Foundation

public func sliceFormattedList() {
    for titles in [[], ["A"], ["A", "B"], ["A", "B", "C"], ["A", "B", "C", "D"]] as [[String]] {
        print("[\(titles.formatted())]")
    }
}
