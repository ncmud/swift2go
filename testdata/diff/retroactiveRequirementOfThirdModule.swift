import DiffBase
import DiffExt

protocol RrLeveled {
    var level: RrbLevel { get }
}

extension RreGauge: RrLeveled {}

func rrDescribe<T: RrLeveled>(_ value: T) -> String {
    value.level == .high ? "high" : "low"
}

public func retroactiveRequirementOfThirdModule() {
    print(rrDescribe(RreGauge(level: .low)), rrDescribe(RreGauge(level: .high)))
    let gauges: [any RrLeveled] = [RreGauge(level: .high), RreGauge(level: .low)]
    print(gauges.map { $0.level.rawValue })
}
