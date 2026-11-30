private struct KpnaColumn { var delay = 1; var reroll = false }
private struct KpnaTuning { var ordinary = KpnaColumn(); var elite = KpnaColumn() }
private final class KpnaBox { var tuning = KpnaTuning() }

public func keyPathNestedAssign() {
    var tuning = KpnaTuning()
    for column in [\KpnaTuning.ordinary, \.elite] {
        tuning[keyPath: column].reroll = true
        tuning[keyPath: column].delay += 2
    }
    print(tuning.ordinary.delay, tuning.ordinary.reroll, tuning.elite.delay, tuning.elite.reroll)
    let box = KpnaBox()
    let path = \KpnaBox.tuning
    box[keyPath: path].elite.delay = 9
    print(box.tuning.elite.delay, box.tuning.ordinary.delay)
}
