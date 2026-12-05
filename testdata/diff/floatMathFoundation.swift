import Foundation

private func round9(_ x: Double) -> Double { (x * 1e9).rounded() / 1e9 }

public func floatMathFoundation() {
    let h = -50.0
    print((h.truncatingRemainder(dividingBy: 360) + 360).truncatingRemainder(dividingBy: 360))
    print(7.5.truncatingRemainder(dividingBy: 2), (-7.5).truncatingRemainder(dividingBy: 2))
    let width = 2.0
    let d = 1.5
    print(round9(exp(-(d * d) / (2 * width * width))))
    print(round9(sin((0.25 * 1.6 + 0.5) * Double.pi * 2)))
}
