import DiffBase

// An opaque sequence result a package declares, chained in another package and read as an array.
private func osList(_ watcher: OsbWatcher, maxCount: Int) -> String {
    watcher.sightings()
        .filter { $0.kind == 1 }
        .prefix(maxCount)
        .map { "<\($0.name)>" }
        .joined()
}

public func opaqueSequenceAcrossPackages() {
    let watcher = OsbWatcher()
    print(osList(watcher, maxCount: 2), osList(watcher, maxCount: 9))
    print(Array(watcher.sightings()).count)
}
