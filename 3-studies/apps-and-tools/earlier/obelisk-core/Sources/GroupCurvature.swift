// Hall–Paige decides flat attainability for the group tables recognized below.
// The curvature and entropy values are those of the three-register reduction.
func groupCurvature(_ input: Value, _ budget: Budget) throws -> Value {
    let data = try input.fields(["table", "origin", "removed"], required: ["table"])
    let rows = try data["table"]!.list(128, 1)
    let n = rows.count
    let symbols = 0..<n
    let table = try rows.map { row in
        try row.list(n, n).map { $0 == .null ? -1 : try $0.integer(0...(n - 1)) }
    }
    let blanks = table.reduce(0) { $0 + $1.filter { $0 < 0 }.count }
    let removed = try data["removed"]?.list(n * n).map {
        try $0.list(2, 2).map { try $0.integer(0...(n - 1)) }
    } ?? []
    try require(Set(removed).count == removed.count, "A removed cell occurs more than once.")
    try require(blanks == 0 || removed.isEmpty, "Specify missing cells as null, or provide a complete table and removed cells.")
    let origin = try data["origin"]?.list(2, 2).map { try $0.integer(0...(n - 1)) }
    func latin(_ square: [[Int]]) -> Bool {
        func distinctKnown(_ values: [Int]) -> Bool {
            let known = values.filter { $0 >= 0 }
            return Set(known).count == known.count
        }
        return square.allSatisfy(distinctKnown) &&
            symbols.allSatisfy { column in distinctKnown(square.map { $0[column] }) }
    }
    try budget.use(n * n)
    guard latin(table) else {
        return .object(["applicable": .bool(false), "reason": .string("not_latin")])
    }
    if 2 * blanks >= n {
        return .object(["applicable": .bool(false), "reason": .string("parent_recovery_bound")])
    }
    let completeRows = symbols.filter { row in table[row].allSatisfy { $0 >= 0 } }
    let completeColumns = symbols.filter { column in table.allSatisfy { $0[column] >= 0 } }

    // Label rows by their value in the origin column, and columns by their
    // value in the origin row. The resulting loop has identity table[r0][c0].
    let (r0, c0) = (origin?[0] ?? completeRows[0], origin?[1] ?? completeColumns[0])
    try require(completeRows.contains(r0) && completeColumns.contains(c0),
                "The origin must use a complete row and column.")
    var rowFor = Array(repeating: 0, count: n)
    var columnFor = rowFor
    for i in symbols {
        rowFor[table[i][c0]] = i
        columnFor[table[r0][i]] = i
    }
    let identity = table[r0][c0]
    let partial = rowFor.map { row in columnFor.map { table[row][$0] } }
    var product = partial
    if blanks > 0 {
        let known = symbols.filter { completeColumns.contains(columnFor[$0]) }
        for a in symbols {
            for b in symbols where partial[a][b] < 0 {
                try budget.use(2 * n)
                // In a group, (a*b)*t = a*(b*t). A complete column t
                // gives a unique value for a*b wherever the right side is known.
                guard let t = known.first(where: { partial[a][partial[b][$0]] >= 0 }),
                      let fill = symbols.first(where: { partial[$0][t] == partial[a][partial[b][t]] }) else {
                    throw Rejection("No complete column can test a missing product.")
                }
                product[a][b] = fill
            }
        }
        guard latin(product) else {
            return .object(["applicable": .bool(false), "reason": .string("not_group_isotope")])
        }
    }
    for a in symbols {
        for b in symbols {
            try budget.use(n)
            for c in symbols where product[product[a][b]][c] != product[a][product[b][c]] {
                return .object([
                    "applicable": .bool(false), "reason": .string("not_group_isotope"),
                    "associativity_witness": .ints([a, b, c])
                ])
            }
        }
    }

    let twoExponent = n.trailingZeroBitCount
    let sylowOrder = 1 << twoExponent
    var generator: Int?
    if sylowOrder > 1 {
        for g in symbols {
            try budget.use(twoExponent)
            var halfPower = g
            for _ in 1..<twoExponent { halfPower = product[halfPower][halfPower] }
            if halfPower != identity && product[halfPower][halfPower] == identity {
                generator = g
                break
            }
        }
    }
    var rowLoss = Array(repeating: 0, count: n)
    var columnLoss = rowLoss
    var symbolLoss = rowLoss
    for pair in removed {
        rowLoss[pair[0]] += 1
        columnLoss[pair[1]] += 1
        symbolLoss[table[pair[0]][pair[1]]] += 1
    }
    let missingLabel = [rowLoss, columnLoss, symbolLoss].contains { $0.contains(n) }
    if generator == nil && !missingLabel && removed.count >= n {
        return .object(["applicable": .bool(false), "reason": .string("deletion_bound")])
    }
    let flat = generator == nil && !missingLabel
    return .object([
        "applicable": .bool(true),
        "identity_symbol": .integer(identity),
        "deleted_cells": .integer(blanks + removed.count),
        "inferred_parent": .bool(blanks > 0),
        "sylow_2_order": .integer(sylowOrder),
        "cyclic_sylow_2_generator": generator.map(Value.integer) ?? .null,
        "flat_possible": .bool(flat),
        "curvature_support": .array((flat ? ["0", "16/3"] : ["16/3"]).map(Value.string)),
        "probabilities": .array((flat ? ["1/2", "1/2"] : ["0", "1"]).map(Value.string)),
        "entropy_bits": .integer(flat ? 1 : 0),
        "support_hessian": .string(flat ? "1/4" : "0")
    ])
}
