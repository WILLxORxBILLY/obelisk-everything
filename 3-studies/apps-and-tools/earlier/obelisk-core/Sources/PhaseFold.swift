// The incidence fold in obelisk-native/solver/fold.py, using two binary
// markings per color. Row vectors and assignments are kept in separate spaces.
private struct FoldBits: Hashable {
    var words: [UInt64]

    init(_ size: Int) { words = Array(repeating: 0, count: (size + 63) / 64) }
    private init(words: [UInt64]) { self.words = words }

    mutating func mark(_ bit: Int) { words[bit / 64] |= UInt64(1) << (bit % 64) }
    func has(_ bit: Int) -> Bool { words[bit / 64] & (UInt64(1) << (bit % 64)) != 0 }

    var highest: Int? {
        guard let index = words.lastIndex(where: { $0 != 0 }) else { return nil }
        return 64 * index + 63 - words[index].leadingZeroBitCount
    }
    var weight: Int { words.reduce(0) { $0 + $1.nonzeroBitCount } }

    func xor(_ right: Self) -> Self { Self(words: zip(words, right.words).map(^)) }
    func union(_ right: Self) -> Self { Self(words: zip(words, right.words).map(|)) }
    func intersection(_ right: Self) -> Self { Self(words: zip(words, right.words).map(&)) }
    func subtract(_ right: Self) -> Self { Self(words: zip(words, right.words).map { $0 & ~$1 }) }
    func joined(_ right: Self) -> Self { Self(words: words + right.words) }
}

private struct FoldBasis {
    private var pivots: [Int: FoldBits] = [:]
    private(set) var rows: [FoldBits] = []

    func reduced(_ vector: FoldBits, _ budget: Budget) throws -> FoldBits {
        var rest = vector
        while let pivot = rest.highest, let row = pivots[pivot] {
            try budget.use(rest.words.count + 1)
            rest = rest.xor(row)
        }
        return rest
    }

    mutating func insert(_ vector: FoldBits, _ budget: Budget) throws -> Bool {
        try budget.use(vector.words.count + 1)
        let row = try reduced(vector, budget)
        guard let pivot = row.highest else { return false }
        pivots[pivot] = row
        rows.append(row)
        return true
    }

    func union(_ other: Self, _ budget: Budget) throws -> Self {
        if rows.count < other.rows.count { return try other.union(self, budget) }
        var result = self
        for row in other.rows { _ = try result.insert(row, budget) }
        return result
    }
}

private struct FoldPair: Hashable {
    let low: FoldBits
    let high: FoldBits

    func xor(_ other: Self) -> Self { Self(low: low.xor(other.low), high: high.xor(other.high)) }
    func intersect(_ mask: FoldBits) -> Self {
        Self(low: low.intersection(mask), high: high.intersection(mask))
    }
    func color(_ label: Int) -> Int { (low.has(label) ? 1 : 0) + (high.has(label) ? 2 : 0) }
}

// A coloring count can exceed a machine integer even at width one.
private struct FoldCount {
    private static let radix: UInt64 = 1_000_000_000
    private var digits: [UInt64]
    init(_ digit: UInt64) { digits = [digit] }

    mutating func addProduct(_ a: Self, _ b: Self, _ budget: Budget) throws {
        try budget.use(a.digits.count * b.digits.count)
        let capacity = max(digits.count, a.digits.count + b.digits.count) + 1
        digits += Array(repeating: 0, count: capacity - digits.count)
        for (i, x) in a.digits.enumerated() {
            var carry: UInt64 = 0
            for (j, y) in b.digits.enumerated() {
                let sum = digits[i + j] + x * y + carry
                digits[i + j] = sum % Self.radix
                carry = sum / Self.radix
            }
            var index = i + b.digits.count
            while carry != 0 {
                let sum = digits[index] + carry
                digits[index] = sum % Self.radix
                carry = sum / Self.radix
                index += 1
            }
        }
        while digits.count > 1, digits.last == 0 { digits.removeLast() }
    }

    var text: String {
        String(digits.last!) + digits.dropLast().reversed().map {
            let piece = String($0)
            return String(repeating: "0", count: 9 - piece.count) + piece
        }.joined()
    }
}

private struct FoldFiber {
    var count: FoldCount
    let base: FoldPair
    var witnesses: [FoldPair] = []
    private var directions = FoldBasis()

    init(_ base: FoldPair, count: UInt64 = 0) {
        self.base = base
        self.count = FoldCount(count)
    }

    mutating func include(_ sample: FoldPair, _ budget: Budget) throws {
        let direction = sample.xor(base)
        if try directions.insert(direction.low.joined(direction.high), budget) { witnesses.append(sample) }
    }

    mutating func addProduct(_ left: Self, _ right: Self, _ budget: Budget) throws {
        try count.addProduct(left.count, right.count, budget)
        try include(left.base.xor(right.base), budget)
        for sample in left.witnesses { try include(sample.xor(right.base), budget) }
        for sample in right.witnesses { try include(left.base.xor(sample), budget) }
    }
}

private indirect enum FoldTree {
    case leaf(Int)
    case branch(FoldTree, FoldTree)

    static func balanced(_ range: Range<Int>) -> Self {
        if range.count == 1 { return .leaf(range.lowerBound) }
        let middle = range.lowerBound + range.count / 2
        return .branch(balanced(range.lowerBound..<middle), balanced(middle..<range.upperBound))
    }

    static func read(_ input: Value, _ n: Int, _ seen: inout Set<Int>) throws -> Self {
        if case .number = input {
            let label = try input.integer(0...(n - 1))
            try require(seen.insert(label).inserted, "A label appears twice in the fold.")
            return .leaf(label)
        }
        let children = try input.list(2, 2)
        let left = try read(children[0], n, &seen)
        let right = try read(children[1], n, &seen)
        return .branch(left, right)
    }
}

private final class FoldNode {
    let rows: FoldBits
    let basis: FoldBasis
    let label: Int?
    let children: (FoldNode, FoldNode)?

    init(_ tree: FoldTree, _ columns: [FoldBits], _ budget: Budget) throws {
        switch tree {
        case let .leaf(index):
            label = index
            rows = columns[index]
            var singleton = FoldBasis()
            _ = try singleton.insert(rows, budget)
            basis = singleton
            children = nil
        case let .branch(left, right):
            let a = try FoldNode(left, columns, budget)
            let b = try FoldNode(right, columns, budget)
            label = nil
            rows = a.rows.union(b.rows)
            basis = try a.basis.union(b.basis, budget)
            children = (a, b)
        }
    }
}

private let foldLabelLimit = 2048
private let foldRowLimit = 4096

func phaseFold(_ input: Value, _ budget: Budget) throws -> Value {
    let data = try input.fields(["n", "triples", "tree", "pair"], required: ["n", "triples"])
    let n = try data["n"]!.integer(3...foldLabelLimit)
    let triples = try data["triples"]!.list(foldRowLimit, 1).map {
        let row = try $0.list(3, 3).map { try $0.integer(0...(n - 1)) }
        try require(Set(row).count == 3, "A phase row needs three distinct labels.")
        return row
    }
    let pair = try data["pair"]?.list(2, 2).map { try $0.integer(0...(n - 1)) }
    var columns = Array(repeating: FoldBits(triples.count), count: n)
    for (row, labels) in triples.enumerated() {
        for label in labels { columns[label].mark(row) }
    }
    try require(columns.allSatisfy { $0.highest != nil }, "Every fold label must occur in a row.")
    let tree: FoldTree
    if let supplied = data["tree"] {
        var seen: Set<Int> = []
        tree = try FoldTree.read(supplied, n, &seen)
        try require(seen.count == n, "The fold does not cover every label.")
    } else {
        tree = FoldTree.balanced(0..<n)
    }
    let root = try FoldNode(tree, columns, budget)
    let rank = root.basis.rows.count
    let zeroRows = FoldBits(triples.count)
    let zeroLabels = FoldBits(n)
    var width = 0
    var maxCrossing = 0
    var maxStates = 0
    var pairsInspected = 0

    // The separate ordered array fixes traversal and witness choice independent
    // of dictionary hashing. Only equivalent boundary signatures are merged.
    typealias Cell = (signature: FoldPair, fiber: FoldFiber)
    func visit(_ node: FoldNode, _ outside: FoldBasis, _ outsideRows: FoldBits) throws -> [Cell] {
        try budget.use(node.rows.words.count + 1)
        let crossing = node.rows.intersection(outsideRows)
        width = max(width, node.basis.rows.count + outside.rows.count - rank)
        maxCrossing = max(maxCrossing, crossing.weight)
        var table: [Cell] = []
        if let i = node.label {
            if node.rows == crossing, try outside.reduced(node.rows, budget) == zeroRows {
                var mark = zeroLabels
                mark.mark(i)
                table = [
                    (FoldPair(low: crossing, high: zeroRows), FoldFiber(FoldPair(low: mark, high: zeroLabels), count: 1)),
                    (FoldPair(low: zeroRows, high: crossing), FoldFiber(FoldPair(low: zeroLabels, high: mark), count: 1)),
                    (FoldPair(low: crossing, high: crossing), FoldFiber(FoldPair(low: mark, high: mark), count: 1))
                ]
            }
        } else if let (a, b) = node.children {
            let left = try visit(a, outside.union(b.basis, budget), outsideRows.union(b.rows))
            let right = try visit(b, outside.union(a.basis, budget), outsideRows.union(a.rows))
            // Rows wholly inside the parent must cancel. Index that exact
            // equality before inspecting pairs; all remaining guards still apply.
            let internalRows = a.rows.intersection(b.rows).subtract(outsideRows)
            var matching: [FoldPair: [Cell]] = [:]
            for cell in right {
                try budget.use(1 + 2 * node.rows.words.count)
                matching[cell.signature.intersect(internalRows), default: []].append(cell)
            }
            var positions: [FoldPair: Int] = [:]
            for first in left {
                try budget.use(1 + 2 * node.rows.words.count)
                for second in matching[first.signature.intersect(internalRows)] ?? [] {
                    try budget.use(1 + 4 * node.rows.words.count)
                    pairsInspected += 1
                    let merged = first.signature.xor(second.signature)
                    guard merged.low.union(merged.high) == crossing,
                          try outside.reduced(merged.low, budget) == zeroRows,
                          try outside.reduced(merged.high, budget) == zeroRows else { continue }
                    let index = positions[merged] ?? table.count
                    if index == table.count {
                        try require(index < 12_000, "Phase fold boundary-state limit exceeded.")
                        positions[merged] = index
                        table.append((merged, FoldFiber(first.fiber.base.xor(second.fiber.base))))
                    }
                    try table[index].fiber.addProduct(first.fiber, second.fiber, budget)
                }
            }
        }
        maxStates = max(maxStates, table.count)
        return table
    }

    let table = try visit(root, FoldBasis(), zeroRows)
    let answer = table.first { $0.signature == FoldPair(low: zeroRows, high: zeroRows) }?.fiber
    var result: [String: Value] = [
        "count": .string(answer?.count.text ?? "0"),
        "binary_rank": .integer(rank), "width": .integer(width),
        "max_crossing": .integer(maxCrossing), "max_states": .integer(maxStates),
        "pairs_inspected": .integer(pairsInspected)
    ]
    guard let answer else {
        result["covering_span_rank"] = .integer(0)
        return .object(result)
    }
    let samples = [answer.base] + answer.witnesses
    var span = FoldBasis()
    for sample in samples {
        _ = try span.insert(sample.low, budget)
        _ = try span.insert(sample.high, budget)
    }
    let signatures = (0..<n).map { label in Bits(span.rows.map { $0.has(label) }) }
    let groups = Dictionary(grouping: 0..<n, by: { signatures[$0] })
    result["covering_span_rank"] = .integer(span.rows.count)
    result["classes"] = .array(groups.values.sorted { $0[0] < $1[0] }.map(Value.ints))
    func checkedColoring(_ sample: FoldPair) throws -> Value {
        let colors = (0..<n).map { sample.color($0) }
        try budget.use(n + triples.count)
        try require(colors.allSatisfy { $0 != 0 } && triples.allSatisfy {
            Set($0.map { colors[$0] }).count == 3
        }, "Fold witness failed a source constraint.")
        return .ints(colors)
    }
    result["example"] = try checkedColoring(answer.base)
    if let pair {
        let witness = samples.first { $0.color(pair[0]) != $0.color(pair[1]) }
        result["forced"] = .bool(witness == nil)
        result["separating_witness"] = try witness.map(checkedColoring) ?? .null
    }
    return .object(result)
}

func compileForce(_ input: Value, _ budget: Budget) throws -> Value {
    let data = try input.fields(["clauses"], required: ["clauses"])
    let clauses = try data["clauses"]!.list(80).map {
        try $0.list(3, 3).map { term in
            let literal = try term.integer(-1_000_000...1_000_000)
            try require(literal != 0, "Use signed one-based variable names.")
            return literal
        }
    }
    let variables = Set(clauses.flatMap { $0 }.map(abs))
    let vertices = 5 + 2 * variables.count + 13 * clauses.count
    let edges = 6 + 3 * variables.count + 24 * clauses.count
    try require(vertices + edges <= foldLabelLimit && edges <= foldRowLimit,
                "The compiled force instance exceeds the fold input limits.")
    try budget.use(vertices + edges)
    var next = 0
    var triples: [[Int]] = []
    func vertex() -> Int {
        defer { next += 1 }
        return next
    }
    func edge(_ a: Int, _ b: Int) { triples.append([a, b, vertices + triples.count]) }
    func triangle() -> (Int, Int, Int) {
        let (a, b, c) = (vertex(), vertex(), vertex())
        edge(a, b)
        edge(a, c)
        edge(b, c)
        return (a, b, c)
    }
    let (r, t, spare) = triangle()
    func oppositePair() -> (Int, Int) {
        let (a, b) = (vertex(), vertex())
        edge(a, spare)
        edge(b, spare)
        edge(a, b)
        return (a, b)
    }
    func exchangeTest(_ a: Int, _ b: Int, _ c: Int) {
        let (x, y, z) = triangle()
        edge(x, a)
        edge(y, b)
        edge(z, c)
    }
    let (s, notS) = oppositePair()
    var ports: [Int: (Int, Int)] = [:]
    for name in variables.sorted() { ports[name] = oppositePair() }
    let firstPrivateVertex = next
    func literal(_ signed: Int) -> Int {
        let (positive, negative) = ports[abs(signed)]!
        return signed > 0 ? positive : negative
    }
    for clause in clauses {
        let (a, b, c) = (literal(clause[0]), literal(clause[1]), literal(clause[2]))
        let (u, notU) = oppositePair()
        let (v, notV) = oppositePair()
        exchangeTest(notS, a, u)
        exchangeTest(notU, b, v)
        exchangeTest(notV, c, r)
    }
    // Keep every clause and its private edge labels together. Crossings
    // between clauses then run only through the shared palette and variables.
    var buckets = (0..<vertices).map { [Value.integer($0)] }
    for row in triples {
        let early = min(row[0], row[1])
        let late = max(row[0], row[1])
        let owner = early < firstPrivateVertex && late >= firstPrivateVertex ? late : early
        buckets[owner].append(.integer(row[2]))
    }
    func join(_ items: ArraySlice<Value>) -> Value {
        if items.count == 1 { return items.first! }
        let middle = items.startIndex + (items.count + 1) / 2
        return .array([join(items[..<middle]), join(items[middle...])])
    }
    let localTrees = buckets.map { join($0[...]) }
    var blocks = [join(localTrees[..<firstPrivateVertex])]
    for start in stride(from: firstPrivateVertex, to: vertices, by: 13) {
        blocks.append(join(localTrees[start..<(start + 13)]))
    }
    let foldInput: Value = .object([
        "n": .integer(vertices + edges), "triples": .array(triples.map(Value.ints)),
        "pair": .ints([r, s]), "tree": join(blocks[...])
    ])
    let graphInput: Value = .object([
        "n": .integer(vertices), "edges": .array(triples.map { .ints(Array($0.prefix(2))) }),
        "palette": .ints([r, t, spare]), "pair": .ints([r, s])
    ])
    return .object([
        "fold": foldInput, "graph": graphInput, "false_port": .integer(r), "true_port": .integer(t),
        "variable_ports": .array(ports.keys.sorted().map { .ints([$0, ports[$0]!.0]) })
    ])
}
