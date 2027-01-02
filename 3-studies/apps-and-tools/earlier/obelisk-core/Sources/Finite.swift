import Foundation

// Assign class IDs by first occurrence. Canonical JSON keys preserve type and array order.
func classes<T: Hashable>(_ values: [T]) -> [Int] {
    var ids: [T: Int] = [:]
    return values.map {
        if let id = ids[$0] { return id }
        let id = ids.count
        ids[$0] = id
        return id
    }
}

func representatives(_ ids: [Int]) -> [Int] {
    var result: [Int] = []
    for (row, id) in ids.enumerated() where id == result.count { result.append(row) }
    return result
}

func collision(_ ids: [Int], _ targets: [Int]) -> [Int]? {
    var first: [Int: Int] = [:]
    for (row, id) in ids.enumerated() {
        if let prior = first[id] {
            if targets[row] != targets[prior] { return [prior, row] }
        } else { first[id] = row }
    }
    return nil
}

func indices(_ input: Value, count: Int, max: Int? = nil) throws -> [Int] {
    try input.list(count, count).map { try $0.integer(0...(max ?? count - 1)) }
}

struct Node: Hashable {
    let bit: Int
    let yes: Int
    let no: Int
}

func bitsNeeded(_ max: Int) -> Int { Int.bitWidth - max.leadingZeroBitCount }

struct Decision {
    let domain: Int
    let rightShift: Int?
    let nodes: [Node]
    let roots: [Int]

    var value: Value {
        var fields: [String: Value] = ["domain": .integer(domain), "roots": .ints(roots),
                                         "nodes": .array(nodes.map { .ints([$0.bit,$0.yes,$0.no]) })]
        if let shift = rightShift { fields["right_shift"] = .integer(shift) }
        return .object(fields)
    }

    init(domain: Int, rightShift: Int?, nodes: [Node], roots: [Int]) {
        self.domain = domain
        self.rightShift = rightShift
        self.nodes = nodes
        self.roots = roots
    }

    init(_ input: Value) throws {
        let data = try input.fields(["domain","roots","nodes","right_shift"], required: ["domain","roots","nodes"])
        domain = try data["domain"]!.integer(1...1024)
        rightShift = try data["right_shift"]?.integer(0...10)
        let width = bitsNeeded(domain - 1)
        try require(rightShift == nil || rightShift == width, "Incorrect binary operand packing.")
        let keys = width * (rightShift == nil ? 1 : 2)
        var valid: [Node] = []
        var depths = [0,0]
        for (row, item) in try data["nodes"]!.list(45_000).enumerated() {
            try require(keys > 0, "A singleton domain has no decision bits.")
            let fields = try item.list(3,3)
            let bit = try fields[0].integer(0...(keys - 1))
            let yes = try fields[1].integer(0...(row+1))
            let no = try fields[2].integer(0...(row+1))
            let depth = max(depths[yes], depths[no]) + 1
            try require(depth <= keys, "Excessive decision depth.")
            depths.append(depth)
            valid.append(Node(bit: bit, yes: yes, no: no))
        }
        nodes = valid
        roots = try data["roots"]!.list(10,1).map { try $0.integer(0...(valid.count+1)) }
    }

    func run(_ key: Int, _ budget: Budget) throws -> Int {
        func evaluate(_ node: Int) throws -> Bool {
            try budget.use()
            if node < 2 { return node == 1 }
            let n = nodes[node - 2]
            let bit = (key >> n.bit) & 1 == 1
            // The branch expression is no XOR (test AND (yes XOR no)).
            // The unselected branch is immaterial at this input.
            let chosen = try evaluate(bit ? n.yes : n.no)
            return Exchange.choose(bit, bit ? chosen : false, bit ? false : chosen)
        }
        var out = 0
        for (bit, root) in roots.enumerated() where try evaluate(root) { out |= 1 << bit }
        return out
    }

    static func compile(_ keys: [Int], _ values: [Int], domain: Int, paired: Bool, budget: Budget) throws -> Decision {
        let width = bitsNeeded(domain - 1)
        var nodes: [Node] = []
        var unique: [Node: Int] = [:]
        // Compile over distinct keys. Every original row is verified after compaction.
        var mapping: [Int: Int] = [:]
        for (key, value) in zip(keys, values) {
            if let old = mapping[key] { try require(old == value, "Conflicting outputs for a compiled key.") }
            mapping[key] = value
        }
        func tree(_ rows: [Int], _ bit: Int, _ digit: Int) throws -> Int {
            try budget.use(rows.count)
            let initial = (mapping[rows[0]]! >> digit) & 1
            if rows.allSatisfy({ (mapping[$0]! >> digit) & 1 == initial }) { return initial }
            try require(bit < width * (paired ? 2 : 1), "The supplied observations leave a collision.")
            let yes = rows.filter { ($0 >> bit) & 1 == 1 }
            let no = rows.filter { ($0 >> bit) & 1 == 0 }
            if yes.isEmpty { return try tree(no, bit+1, digit) }
            if no.isEmpty { return try tree(yes, bit+1, digit) }
            let high = try tree(yes, bit+1, digit)
            let low = try tree(no, bit+1, digit)
            if high == low { return high }
            let node = Node(bit: bit, yes: high, no: low)
            if let known = unique[node] { return known }
            try require(nodes.count < 45_000, "Compiled decision exceeds the node limit.")
            let id = nodes.count + 2
            unique[node] = id
            nodes.append(node)
            return id
        }
        let ordered = mapping.keys.sorted()
        let roots = try (0..<max(1, bitsNeeded(values.max()!))).map { try tree(ordered, 0, $0) }
        let result = Decision(domain: domain, rightShift: paired ? width : nil, nodes: nodes, roots: roots)
        for (key, value) in zip(keys, values) {
            let checked = try result.run(key, budget)
            try require(checked == value, "Compiled decision failed a source row.")
        }
        return result
    }
}

func applyDecision(_ input: Value, _ budget: Budget) throws -> Value {
    let data = try input.fields(["program","ids","right"], required: ["program","ids"])
    let program = try Decision(data["program"]!)
    let ids = try data["ids"]!.list(4096).map { try $0.integer(0...(program.domain - 1)) }
    let right = try data["right"]?.list(4096).map { try $0.integer(0...(program.domain - 1)) }
    try require((right == nil) == (program.rightShift == nil), "Operand count does not match the compiled program.")
    if let right, let shift = program.rightShift {
        try require(ids.count == right.count, "Supply a right operand for each left operand.")
        return .object(["outputs": .ints(try zip(ids,right).map { try program.run($0 + ($1 << shift), budget) })])
    }
    return .object(["outputs": .ints(try ids.map { try program.run($0, budget) })])
}

func protection(_ record: [Int], _ answer: [Int], _ columns: [[Value]], _ budget: Budget) throws -> Value {
    let n = record.count
    try require(columns.allSatisfy { $0.count == n }, "Each probe needs one reading per case.")
    let readings = columns.map { classes($0.map(\.json)) }
    let m = columns.count
    let full = (1 << m) - 1
    var failures = Array<[Int]?>(repeating: nil, count: full+1)
    for i in 0..<n {
        for j in (i+1)..<n where record[i] == record[j] && answer[i] != answer[j] {
            try budget.use(m+1)
            var agree = 0
            for k in 0..<m where readings[k][i] == readings[k][j] { agree |= 1 << k }
            if failures[agree] == nil { failures[agree] = [i,j] }
        }
    }
    for bit in 0..<m {
        let b = 1 << bit
        try budget.use(full+1)
        for mask in 0...full where mask & b == 0 && failures[mask] == nil {
            failures[mask] = failures[mask | b]
        }
    }
    if let pair = failures[full] {
        return .object(["sufficient": .bool(false), "collision": .ints(pair)])
    }
    var best = full
    var count = 0
    for mask in 0...full where failures[mask] == nil {
        if mask.nonzeroBitCount < best.nonzeroBitCount { best = mask; count = 0 }
        if mask.nonzeroBitCount == best.nonzeroBitCount { count += 1 }
    }
    let support = (0..<m).filter { best & (1 << $0) != 0 }
    let ids = classes((0..<n).map { row in [record[row]] + support.map { readings[$0][row] } })
    let decoder = try Decision.compile(ids,answer,domain: representatives(ids).count,paired: false,budget: budget)
    return .object(["sufficient": .bool(true), "minimum": .integer(support.count),
                    "optimal_count": .integer(count), "probes": .ints(support),
                    "record_ids": .ints(ids), "decoder": decoder.value])
}

func closePartition(_ observations: [Int], _ contexts: [[Int]], _ budget: Budget) throws -> [Int] {
    var ids = observations
    while true {
        try budget.use(ids.count * (contexts.count+1))
        let next = classes(ids.indices.map { row in [ids[row]] + contexts.map { ids[$0[row]] } })
        if next == ids { return ids }
        ids = next
    }
}

func finite(_ input: Value, _ budget: Budget) throws -> Value {
    let data = try input.fields(["records","targets","probes","actions","table"], required: ["records","targets"])
    let records = try data["records"]!.list(512,1)
    let n = records.count
    let targets = try data["targets"]!.list(n,n)
    let record = classes(records.map(\.json))
    let answer = classes(targets.map(\.json))
    func decode(_ ids: [Int]) throws -> Value {
        if let pair = collision(ids,answer) { return .object(["collision": .ints(pair)]) }
        let program = try Decision.compile(ids,answer,domain: representatives(ids).count,paired:false,budget:budget)
        return .object(["decoder": program.value])
    }
    var result: [String: Value] = ["record_ids": .ints(record), "target_ids": .ints(answer),
                                    "current": try decode(record)]
    if let probes = data["probes"] {
        result["repair"] = try protection(record,answer,probes.list(12).map { try $0.list(n,n) },budget)
    }
    let actions = try (data["actions"] ?? .array([])).list(24).map { try indices($0,count:n) }
    let table = try data["table"]?.list(n,n).map { try indices($0,count:n) }
    if !actions.isEmpty || table != nil {
        var contexts = actions
        if let table {
            contexts += table
            contexts += (0..<n).map { col in table.map { $0[col] } }
        }
        let ids = try closePartition(record,contexts,budget)
        let reps = representatives(ids)
        let domain = reps.count
        let observe = try Decision.compile(ids,record,domain:domain,paired:false,budget:budget)
        var memory: [String: Value] = [
            "states": .integer(domain), "ids": .ints(ids), "representatives": .ints(reps),
            "observe": observe.value, "target": try decode(ids)
        ]
        if !actions.isEmpty {
            memory["actions"] = .array(try actions.map {
                try Decision.compile(ids,$0.map { ids[$0] },domain:domain,paired:false,budget:budget).value
            })
        }
        if let table {
            let shift = bitsNeeded(domain - 1)
            try budget.use(n*n)
            let keys = ids.flatMap { left in ids.map { left + ($0 << shift) } }
            let values = table.flatMap { $0.map { ids[$0] } }
            memory["compose"] = try Decision.compile(keys,values,domain:domain,paired:true,budget:budget).value
        }
        result["memory"] = .object(memory)
    }
    return .object(result)
}

func comparison(_ input: Value, _ budget: Budget) throws -> Value {
    let values = try input.fields(["comparison","terms","probes"],required:["comparison"])
    let form = try values["comparison"]!.list(128,1).map { try Bits(text: $0.text(),max:128) }
    let n = form.count
    try require(form.allSatisfy { $0.count == n }, "Comparison must be square.")
    for i in 0..<n {
        try require(!form[i].values[i], "Comparison must have zero diagonal.")
        for j in 0..<i { try require(form[i].values[j] == form[j].values[i], "Comparison must be symmetric.") }
    }
    let basis = (0..<n).map { i in Bits((0..<n).map { $0 == i }) }
    func profile(_ mask: Bits) -> Bits {
        Bits(form.indices.map { mask.dot(form[$0]) })
    }
    func pair(_ left: Bits, _ right: Bits) -> Bool { profile(left).dot(right) }
    var remaining = basis
    var cells: [(a: Bits,b: Bits)] = []
    while !remaining.isEmpty {
        let a = remaining.removeFirst()
        let aProfile = profile(a)
        guard let j = remaining.firstIndex(where: { aProfile.dot($0) }) else { continue }
        let b = remaining.remove(at: j)
        let bProfile = profile(b)
        cells.append((a,b))
        try budget.use(n * remaining.count)
        remaining = remaining.map { p in
            var q = p
            if bProfile.dot(p) { q = q.xor(a) }
            if aProfile.dot(p) { q = q.xor(b) }
            return q
        }
    }
    let aProfiles = cells.map { profile($0.a) }
    let bProfiles = cells.map { profile($0.b) }
    var terms = basis
    if let declarations = values["terms"] {
        terms = []
        for item in try declarations.list(512,1) {
            if case .number = item {
                terms.append(basis[try item.integer(0...(n-1))])
            } else {
                try require(!terms.isEmpty,"Terms may only refer to earlier expressions.")
                let refs = try indices(item,count:2,max:terms.count-1)
                terms.append(terms[refs[0]].xor(terms[refs[1]]))
            }
        }
    }
    let probes = try values["probes"]?.list(512).map { try $0.integer(0...(terms.count-1)) } ?? Array(terms.indices)
    try budget.use(n * terms.count + terms.count * probes.count)
    let lifted = terms.map { mask in
        SignedWord(x: Bits(bProfiles.map(mask.dot)), z: Bits(aProfiles.map(mask.dot)), phase:0)
    }
    let profiles = terms.map(profile)
    let records = try terms.indices.map { row in
        let bits = try probes.map { col in
            let a = lifted[row]
            let b = lifted[col]
            let cross = a.z.dot(b.x) != b.z.dot(a.x)
            try require(cross == profiles[row].dot(terms[col]), "Signed comparison verification failed.")
            return cross
        }
        return Value.string(Bits(bits).text)
    }
    return .object(["rank":.integer(2*cells.count), "records":.array(records), "probes":.ints(probes),
                    "masks":.array(terms.map { .string($0.text) }), "words":.array(lifted.map(\.value)),
                    "cells":.array(cells.map { .array([.string($0.a.text),.string($0.b.text)]) })])
}
