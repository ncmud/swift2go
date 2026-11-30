import DiffBase

protocol NotedConstant: CaseIterable, RawRepresentable<String> {
    var note: String { get }
}

enum ConstantTravel: String, CaseIterable, NotedConstant {
    case walked, flew
    var note: String { self == .walked ? "on foot" : "by air" }
}

extension ConstantFallOutcome: NotedConstant {
    var note: String {
        switch self {
        case .landed: "safe"
        case .splattered: "ouch"
        }
    }
}

enum ConstantShape: CaseIterable, Equatable {
    case bigCircle, smallSquare
}

enum ConstantPlain: String, CaseIterable {
    case one, two
}

struct ConstantField<Value> {
    let name: String
    let get: (Value) -> String
}

enum ConstantValueClass<Value: Equatable> {
    case own(String, fields: [ConstantField<Value>] = [])
    case shared(String)

    var label: String {
        switch self {
        case .own(let name, let fields): name + "+" + fields.map(\.name).joined(separator: ",")
        case .shared(let name): name
        }
    }

    func tagged<T>(_ tag: T) -> String { "\(label)/\(tag)" }
}

struct ConstantAlias {
    let name: String
    let values: [String]

    init<Value: CaseIterable & RawRepresentable<String>>(_ name: String, _: Value.Type) {
        self.name = name
        values = Value.allCases.map(\.rawValue)
    }
}

struct ConstantsTable {
    let name: String
    let entries: [String]

    static func cases<Value: CaseIterable & Equatable>(
        _ name: String, _: Value.Type, named key: (Value) -> String = snake, valueClass: ConstantValueClass<Value>
    ) -> ConstantsTable {
        ConstantsTable(name: name + ":" + valueClass.label, entries: Value.allCases.map(key))
    }

    static func strings<Value: NotedConstant>(_ name: String, _: Value.Type) -> ConstantsTable {
        strings(name, Value.self, note: \.note)
    }

    static func strings<Value: CaseIterable & RawRepresentable<String>>(_ name: String, _: Value.Type) -> ConstantsTable {
        strings(name, Value.self) { _ in nil }
    }

    private static func strings<Value: CaseIterable & RawRepresentable<String>>(
        _ name: String, _: Value.Type, note: (Value) -> String?
    ) -> ConstantsTable {
        ConstantsTable(name: name, entries: Value.allCases.map { $0.rawValue + "=" + (note($0) ?? "-") })
    }

    static func snake(_ value: some Any) -> String {
        String(describing: value).lowercased()
    }
}

public func constantTable() {
    let tables = [
        ConstantsTable.cases("shape", ConstantShape.self, valueClass: .own("SHAPE")),
        ConstantsTable.cases("shape2", ConstantShape.self, named: { "\($0)!" }, valueClass: .shared("S")),
        ConstantsTable.strings("travel", ConstantTravel.self),
        ConstantsTable.strings("fall", ConstantFallOutcome.self),
        ConstantsTable.strings("plain", ConstantPlain.self),
    ]
    for table in tables {
        print(table.name, table.entries)
    }
    let alias = ConstantAlias("PLAIN", ConstantPlain.self)
    print(alias.name, alias.values)
    let shared: ConstantValueClass<Int> = .shared("X")
    print(shared.tagged(3))
    print(ConstantFallOutcome.landed.note)
}
