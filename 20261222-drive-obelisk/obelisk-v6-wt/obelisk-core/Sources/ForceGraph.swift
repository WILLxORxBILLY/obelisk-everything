// Original singleton propagation and first-unassigned branching from
// inevitability/switch.py. The tested inequality is an actual extra edge.
func forceGraph(_ input: Value, _ budget: Budget) throws -> Value {
    let data = try input.fields(["n", "edges", "palette", "pair"], required: ["n", "edges"])
    let n = try data["n"]!.integer(1...2048)
    var neighbors = Array(repeating: Set<Int>(), count: n)
    for edge in try data["edges"]!.list(4096) {
        let ends = try edge.list(2, 2).map { try $0.integer(0...(n - 1)) }
        let (a, b) = (ends[0], ends[1])
        try require(a != b && neighbors[a].insert(b).inserted, "Self-loop or repeated graph edge.")
        neighbors[b].insert(a)
    }
    let palette = try data["palette"]?.list(3, 3).map { try $0.integer(0...(n - 1)) } ?? []
    if !palette.isEmpty {
        let (a, b, c) = (palette[0], palette[1], palette[2])
        try require(neighbors[a].contains(b) && neighbors[a].contains(c) && neighbors[b].contains(c),
                    "The fixed palette must be an edge triangle.")
    }
    let pair = try data["pair"]?.list(2, 2).map { try $0.integer(0...(n - 1)) }
    let graph = neighbors.map { $0.sorted() }
    var branches = 0

    func coloring(_ adjacent: [[Int]]) throws -> [Int]? {
        func force(_ vertex: Int, _ bit: UInt8, _ domains: inout [UInt8]) throws -> Bool {
            guard domains[vertex] & bit != 0 else { return false }
            domains[vertex] = bit
            var todo = [vertex]
            while let u = todo.popLast() {
                try budget.use(adjacent[u].count + 1)
                for v in adjacent[u] where domains[v] & domains[u] != 0 {
                    domains[v] &= ~domains[u]
                    if domains[v] == 0 { return false }
                    if domains[v].nonzeroBitCount == 1 { todo.append(v) }
                }
            }
            return true
        }

        func search(_ domains: [UInt8]) throws -> [UInt8]? {
            try budget.use(n + 1)
            guard let vertex = domains.firstIndex(where: { $0.nonzeroBitCount > 1 }) else {
                return domains
            }
            for bit: UInt8 in [1, 2, 4] where domains[vertex] & bit != 0 {
                branches += 1
                var trial = domains
                if try force(vertex, bit, &trial), let found = try search(trial) { return found }
            }
            return nil
        }

        var domains = Array(repeating: UInt8(7), count: n)
        for (color, vertex) in palette.enumerated() {
            if try !force(vertex, UInt8(1) << color, &domains) { return nil }
        }
        guard let bits = try search(domains) else { return nil }
        for u in adjacent.indices {
            try budget.use(adjacent[u].count + 1)
            try require(adjacent[u].allSatisfy { bits[u] != bits[$0] },
                        "Graph witness failed a source edge.")
        }
        return bits.map { 1 + $0.trailingZeroBitCount }
    }

    let base = try coloring(graph)
    var result: [String: Value] = ["feasible": .bool(base != nil), "example": base.map(Value.ints) ?? .null]
    if let pair, let base {
        let (a, b) = (pair[0], pair[1])
        var separating: [Int]?
        if base[a] != base[b] {
            separating = base
        } else if a != b {
            var strengthened = graph
            strengthened[a] = (strengthened[a] + [b]).sorted()
            strengthened[b] = (strengthened[b] + [a]).sorted()
            separating = try coloring(strengthened)
        }
        result["forced"] = .bool(separating == nil)
        result["separating_witness"] = separating.map(Value.ints) ?? .null
    }
    result["branches"] = .integer(branches)
    return .object(result)
}
