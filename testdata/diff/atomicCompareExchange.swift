import Synchronization

private final class AtomicWatch: Sendable {
    let running = Atomic<Bool>(false)
    let count = Atomic<Int>(3)
}

public func atomicCompareExchange() {
    let watch = AtomicWatch()
    print(watch.running.compareExchange(expected: false, desired: true, ordering: .acquiringAndReleasing).exchanged)
    let again = watch.running.compareExchange(expected: false, desired: true, ordering: .acquiringAndReleasing)
    print(again.exchanged, again.original)
    watch.running.store(false, ordering: .releasing)
    print(watch.running.load(ordering: .acquiring))
    let miss = watch.count.compareExchange(expected: 4, desired: 9, ordering: .sequentiallyConsistent)
    print(miss.exchanged, miss.original, watch.count.load(ordering: .sequentiallyConsistent))
    let hit = watch.count.compareExchange(expected: 3, desired: 9, ordering: .releasing)
    print(hit.exchanged, hit.original, watch.count.load(ordering: .relaxed))
}
