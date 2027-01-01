import Foundation

// Interpret a cell as a position and a mark, with bit zero as the reference.
enum Exchange {
    static func x(_ position: Bool, _ mark: Bool) -> (Bool, Bool) { (!position, mark) }
    static func z(_ position: Bool, _ mark: Bool) -> (Bool, Bool) {
        (position, position ? !mark : mark)
    }
    static func crossing(_ conditional: Bool, _ exchange: Bool) -> Bool {
        let afterExchange = exchange ? x(false, false) : (false, false)
        let left = conditional ? z(afterExchange.0, afterExchange.1) : afterExchange
        let afterSign = conditional ? z(false, false) : (false, false)
        let right = exchange ? x(afterSign.0, afterSign.1) : afterSign
        return left.1 != right.1
    }
    static func other(_ a: Bool, _ b: Bool) -> Bool { a != b }
    static func choose(_ probe: Bool, _ yes: Bool, _ no: Bool) -> Bool {
        other(no, crossing(probe, other(yes, no)))
    }

    static func frame() -> Value {
        var points = [Value.ints([0, 0])]
        var position = false
        var mark = false
        for op in [z, x, z, x] {
            (position, mark) = op(position, mark)
            points.append(.ints([position ? 1 : 0, mark ? 1 : 0]))
        }
        let results = [false, true].flatMap { x in
            [false, true].map { crossing(x, $0) ? 1 : 0 }
        }
        let lines = [[0,1], [1,0], [1,1], [-1,1]]
        func permute(_ word: SignedWord) -> [Int] {
            lines.map { line in
                var next = [0,0]
                for (column, value) in line.enumerated() {
                    let index = word.x.values[0] ? 1-column : column
                    let sign = word.z.values[0] && column == 1 ? -1 : 1
                    next[index] = sign*value
                }
                return lines.firstIndex { $0[0]*next[1] == $0[1]*next[0] }!
            }
        }
        return .object([
            "position_mark": .array(points), "crossings": .ints(results),
            "lines": .array(lines.map(Value.ints)),
            "names": .array(["is", "is not", "both", "neither"].map(Value.string)),
            "X_on_lines": .ints(permute(SignedWord.sites(["X"]))), "Z_on_lines": .ints(permute(SignedWord.sites(["Z"]))),
            "J": SignedWord.sites(["J"]).value, "Y": SignedWord.sites(["Y"]).value
        ])
    }
}

struct Bits: Hashable {
    let values: [Bool]
    init(_ values: [Bool]) { self.values = values }
    init(text: String, max: Int = 4096) throws {
        let bytes = Array(text.utf8)
        try require(bytes.count <= max && bytes.allSatisfy { $0 == 48 || $0 == 49 }, "Expected a binary word.")
        values = bytes.map { $0 == 49 }
    }
    var text: String { String(decoding: values.map { $0 ? 49 : 48 }, as: UTF8.self) }
    var count: Int { values.count }
    func xor(_ other: Bits) -> Bits { Bits(zip(values, other.values).map(!=)) }
    func dot(_ other: Bits) -> Bool {
        zip(values, other.values).reduce(false) { $0 != Exchange.crossing($1.0, $1.1) }
    }
    func joined(_ other: Bits) -> Bits { Bits(values + other.values) }
    var index: Int { values.enumerated().reduce(0) { $0 | ($1.element ? 1 << $1.offset : 0) } }

    static func index(_ integer: Int, width: Int) -> Bits {
        Bits((0..<width).map { (integer >> $0) & 1 == 1 })
    }
}

struct SignedWord: Equatable, Hashable {
    let x: Bits
    let z: Bits
    let phase: Int
    var width: Int { x.count }
    var value: Value {
        .object(["x": .string(x.text), "z": .string(z.text), "p": .integer(phase)])
    }

    static func identity(_ width: Int) -> SignedWord {
        let zero = Bits(Array(repeating: false, count: width))
        return SignedWord(x: zero, z: zero, phase: 0)
    }

    static func sites(_ chars: [Character]) -> SignedWord {
        SignedWord(x: Bits(chars.map { "XJY".contains($0) }),
                   z: Bits(chars.map { "ZJY".contains($0) }),
                   phase: chars.filter { $0 == "Y" }.count % 4)
    }

    init(x: Bits, z: Bits, phase: Int) {
        self.x = x
        self.z = z
        self.phase = phase
    }

    init(_ input: Value) throws {
        if case let .string(s) = input {
            try require(s.utf8.count <= 4096 && s.allSatisfy("IXZJY".contains), "Expected a word in I, X, Z, J, Y.")
            self = Self.sites(Array(s))
        } else {
            let data = try input.fields(["x","z","p"], required: ["x","z","p"])
            x = try Bits(text: data["x"]!.text())
            z = try Bits(text: data["z"]!.text())
            try require(x.count == z.count, "Word mask dimensions differ.")
            phase = try data["p"]!.integer(0...3)
        }
    }

    func times(_ right: SignedWord) throws -> SignedWord {
        try require(width == right.width, "Product words must have the same width.")
        return SignedWord(x: x.xor(right.x), z: z.xor(right.z),
                          phase: (phase + right.phase + (z.dot(right.x) ? 2 : 0)) % 4)
    }

    func tensor(_ right: SignedWord) throws -> SignedWord {
        try require(width + right.width <= 4096, "Tensor word exceeds the cell limit.")
        return SignedWord(x: x.joined(right.x), z: z.joined(right.z), phase: (phase + right.phase) % 4)
    }

    func inverse() -> SignedWord {
        SignedWord(x: x, z: z, phase: (4 - phase + (z.dot(x) ? 2 : 0)) % 4)
    }

    func apply(_ basis: Bits) throws -> (Bits, Int) {
        try require(width == basis.count, "Word and position must have the same width.")
        return (x.xor(basis), (phase + (z.dot(basis) ? 2 : 0)) % 4)
    }
}

func signedWords(_ input: Value, _ budget: Budget) throws -> Value {
    let data = try input.fields(["words", "mode", "positions"], required: ["words"])
    let words = try data["words"]!.list(1024, 1).map(SignedWord.init)
    let mode = try (data["mode"] ?? .string("product")).text(12)
    let result: SignedWord
    switch mode {
    case "product":
        var acc = SignedWord.identity(words[0].width)
        for word in words {
            try budget.use(word.width + 1)
            acc = try acc.times(word)
        }
        result = acc
    case "tensor":
        var acc = SignedWord.identity(0)
        for word in words {
            try budget.use(acc.width + word.width + 1)
            acc = try acc.tensor(word)
        }
        result = acc
    case "inverse":
        try require(words.count == 1, "Inverse takes one word.")
        result = words[0].inverse()
    default: throw Rejection("Use product, tensor or inverse.")
    }
    let readings: [Value] = try (data["positions"] ?? .array([])).list(512).map {
        try budget.use(result.width + 1)
        let (position, phase) = try result.apply(Bits(text: $0.text()))
        return .object(["position": .string(position.text), "p": .integer(phase)])
    }
    return .object(["word": result.value, "readings": .array(readings)])
}
