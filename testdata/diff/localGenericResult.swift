private struct LgrBox {
    var a = 0
    var b = ""
    init(values: [String: Any]) {
        func read<Value>(_ key: String) -> Value {
            values[key]! as! Value
        }
        a = read("a")
        b = read("b")
    }
}

public func localGenericResult() {
    let box = LgrBox(values: ["a": 42, "b": "hi"])
    print(box.a, box.b)
}
