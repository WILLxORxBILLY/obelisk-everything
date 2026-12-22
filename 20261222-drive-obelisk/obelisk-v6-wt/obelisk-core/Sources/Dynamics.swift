import Foundation

func stochastic(_ input: Value,_ budget: Budget) throws -> Matrix {
    let matrix = try Matrix(input:input)
    try budget.use(matrix.width * matrix.height)
    for j in 0..<matrix.width {
        var mass = Q.zero
        for row in matrix.rows {
            try require(row[j].imag == .zero && row[j].real.sign >= 0,"Stochastic entries must be nonnegative real numbers.")
            mass = try mass+row[j].real
        }
        try require(mass == .one,"Each stochastic column must sum to one exactly.")
    }
    return matrix
}

func dynamics(_ input: Value,_ budget: Budget) throws -> Value {
    let data = try input.fields(["transition","read","lift","times","sandwich","initial"],required:["transition"])
    let t = try stochastic(data["transition"]!,budget)
    try require(t.square,"Hidden transition must be square.")
    try require((data["read"] == nil) == (data["lift"] == nil),"Supply both read and lift or omit both.")
    let read = try data["read"].map { try stochastic($0,budget) } ?? Matrix.identity(t.width)
    let lift = try data["lift"].map { try stochastic($0,budget) } ?? Matrix.identity(t.width)
    try require(read.width == t.width && lift.height == t.width && read.height == lift.width,
                "Read and lift dimensions are incompatible.")
    let section = try read.times(lift,budget)
    try require(section == Matrix.identity(read.height),"Read composed with lift must be identity.")
    var cache: [Int: Matrix] = [:]
    func visible(_ time: Int) throws -> Matrix {
        if let matrix = cache[time] { return matrix }
        let step = try read.times(t.power(time,budget),budget).times(lift,budget)
        cache[time] = step
        return step
    }
    let times = try (data["times"] ?? .array([.integer(1)])).list(24).map { try $0.integer(0...1_000_000) }
    var result: [String:Value] = ["visible": .array(try times.map {
        .object(["time":.integer($0),"matrix":try visible($0).value])
    })]
    let one = try visible(1)
    result["closed_for_all_times"] = .bool(try read.times(t,budget) == one.times(read,budget))
    if let pairs = data["sandwich"] {
        result["sandwich"] = .array(try pairs.list(24).map {
            let parts = try $0.list(2,2).map { try $0.integer(0...1_000_000) }
            let (s,u) = (parts[0],parts[1])
            let defect = try visible(s+u).plus(visible(u).times(visible(s),budget),subtract:true)
            return .object(["times":.ints(parts),"defect":defect.value,
                            "recovers":.bool(defect == Matrix.zero(read.height,read.height))])
        })
    }
    if let state = data["initial"] {
        let distribution = try state.list(t.width,t.width).map { Value.array([$0]) }
        let initial = try stochastic(.array(distribution),budget)
        result["records"] = .array(try times.map {
            try read.times(t.power($0,budget),budget).times(initial,budget).value
        })
    }
    return .object(result)
}

func orthogonality(_ input: Value,_ budget: Budget) throws -> Value {
    let data = try input.fields(["both","test_only","stage_only","different","target_prefix","target_cycle"],
        required:["both","test_only","stage_only","different","target_cycle"])
    let n = try data["both"]!.list(512,1).count
    let both = try indices(data["both"]!,count:n)
    let test = try indices(data["test_only"]!,count:n)
    let stage = try indices(data["stage_only"]!,count:n)
    let different = try data["different"]!.list(n,n).map { try $0.integer(0...1) == 1 }
    let cycle = try data["target_cycle"]!.list(4096,1).map { try $0.integer(0...1) == 1 }
    let prefix = try (data["target_prefix"] ?? .array([])).list(4096).map { try $0.integer(0...1) == 1 }
    func orbit(_ next: [Int],_ start: Int) throws -> ([Int],Int) {
        var seen: [Int:Int] = [:]
        var sequence: [Int] = []
        var state = start
        while seen[state] == nil {
            try budget.use()
            seen[state] = sequence.count
            sequence.append(state)
            state = next[state]
        }
        return (sequence,seen[state]!)
    }
    let (diagonal, repeatAt) = try orbit(both,0)
    var witness: Value = .null
    var largest = -1
    var uniform = true
    var offsets: [Value] = []
    // Every tested state belongs to this unique finite diagonal orbit.
    for (q,state) in diagonal.enumerated() {
        let (tail,periodAt) = try orbit(stage,state)
        let recurring = tail.indices.first { $0 >= periodAt && different[tail[$0]] }
        let last = tail.indices.last { different[tail[$0]] } ?? -1
        if let bad = recurring, witness == .null {
            witness = .object(["test":.integer(q),"stage":.integer(q+bad),
                               "period":.integer(tail.count-periodAt)])
        }
        offsets.append(recurring == nil ? .integer(last+1) : .null)
        if recurring != nil || q >= repeatAt && last >= 0 { uniform = false }
        if last >= 0 { largest = max(largest,q+last) }
    }
    // For n<q, after the nth diagonal step the excess advances the test orbit.
    // A diagonal state that repeats at arbitrarily late n prevents a uniform bound.
    for (n,state) in diagonal.enumerated() {
        let (tail,periodAt) = try orbit(test,test[state])
        if tail.contains(where: { different[$0] }) {
            if n >= repeatAt { uniform = false }
            largest = max(largest,n)
        }
        _ = periodAt
    }
    return .object(["in_annihilator":.bool(witness == .null),"violating_progression":witness,
                    "safe_offsets":.array(offsets),"test_index_period_start":.integer(repeatAt),
                    "test_index_period_length":.integer(diagonal.count-repeatAt),
                    "uniform_threshold":uniform ? .integer(largest+1) : .null,
                    "target_orthogonal":.bool(!cycle.contains(true)),
                    "separates":.bool(witness == .null && cycle.contains(true)),
                    "target_differs_every_stage":.bool(cycle.allSatisfy { $0 } && prefix.allSatisfy { $0 })])
}

func boolCircuit(_ input: Value,_ budget: Budget) throws -> Value {
    let data = try input.fields(["cases","gates","outputs"],required:["cases","gates","outputs"])
    let names = try data["cases"]!.list(512,1).map { try $0.list(2048).map { try $0.flag() } }
    let width = names[0].count
    try require(names.allSatisfy { $0.count == width },"Cases must be indexed by the same inputs.")
    struct Gate { let op: String; let arguments: [Int] }
    let gates = try data["gates"]!.list(4096).enumerated().map { position,value in
        let gate = try value.fields(["op","args"],required:["op","args"])
        let op = try gate["op"]!.text(8)
        guard let arity = ["0":0,"1":0,"not":1,"xor":2,"and":2,"or":2,"if":3][op] else {
            throw Rejection("Unknown Boolean gate.")
        }
        let previous = width + position
        try require(previous > 0 || arity == 0, "A gate may only read earlier values.")
        let args = try gate["args"]!.list(arity,arity).map { try $0.integer(0...(previous-1)) }
        return Gate(op:op,arguments:args)
    }
    try require(width+gates.count > 0, "There are no inputs or gates.")
    let outputs = try data["outputs"]!.list(512,1).map { try $0.integer(0...(width+gates.count-1)) }
    try budget.use(names.count*(width+gates.count+outputs.count))
    let rows = names.map { row in
        var values = row
        for gate in gates {
            let a = gate.arguments.map { values[$0] }
            let value: Bool
            switch gate.op {
            case "0": value = false
            case "1": value = true
            case "not": value = Exchange.other(a[0],true)
            case "xor": value = Exchange.other(a[0],a[1])
            case "and": value = Exchange.crossing(a[0],a[1])
            case "or": value = Exchange.choose(a[0],true,a[1])
            default: value = Exchange.choose(a[0],a[1],a[2])
            }
            values.append(value)
        }
        return Value.array(outputs.map { .bool(values[$0]) })
    }
    return .object(["records":.array(rows)])
}

func sat(_ input: Value,_ budget: Budget) throws -> Value {
    let data = try input.fields(["variables","clauses","order"],required:["variables","clauses"])
    let n = try data["variables"]!.integer(0...62)
    let rows = try data["clauses"]!.list(512)
    var initial: [UInt64] = []
    // A single pair of masks per clause avoids floating/symbolic cost estimates.
    struct Clause: Hashable, Comparable {
        let yes: UInt64
        let no: UInt64
        static func < (lhs: Clause,rhs: Clause) -> Bool {
            lhs.yes != rhs.yes ? lhs.yes < rhs.yes : lhs.no < rhs.no
        }
    }
    var clauses: [Clause] = []
    for row in rows {
        var plus: UInt64 = 0
        var minus: UInt64 = 0
        for value in try row.list(124) {
            try require(n > 0, "Literal outside the declared variables.")
            let literal = try value.integer(-n...n)
            try require(literal != 0,"Clause literals use signed one-based indices.")
            let bit: UInt64 = 1 << (abs(literal)-1)
            if literal > 0 { plus |= bit }
            else { minus |= bit }
        }
        if plus & minus == 0 { clauses.append(Clause(yes:plus,no:minus)) }
    }
    let order: [Int]
    if let supplied = data["order"] {
        order = try indices(supplied,count:n)
        try require(Set(order).count == n, "The variable order must be a permutation.")
    } else { order = Array(0..<n) }
    struct Residual: Hashable {
        let depth: Int
        let clauses: [Clause]
    }
    struct Answer { let count: UInt64; let model: UInt64? }
    var cache: [Residual:Answer] = [:]
    func solve(_ depth: Int,_ remaining: [Clause]) throws -> Answer {
        if remaining.contains(Clause(yes:0,no:0)) { return Answer(count:0,model:nil) }
        if remaining.isEmpty { return Answer(count:UInt64(1) << (n-depth),model:0) }
        try require(depth<n, "Residual clauses must retain a variable.")
        let key = Residual(depth:depth,clauses:remaining)
        if let entry = cache[key] { return entry }
        try budget.use(remaining.count + 1)
        let bit: UInt64 = 1 << order[depth]
        func restrict(_ yes: Bool) -> [Clause] {
            let residual = remaining.compactMap { c -> Clause? in
                if (yes ? c.yes : c.no) & bit != 0 { return nil }
                return Clause(yes:c.yes & ~bit,no:c.no & ~bit)
            }
            return Array(Set(residual)).sorted()
        }
        let a = try solve(depth+1,restrict(false))
        let b = try solve(depth+1,restrict(true))
        let out = Answer(count:a.count+b.count,model:a.model ?? b.model.map { $0 | bit })
        try require(cache.count < 50_000, "SAT residual-state limit exceeded.")
        cache[key] = out
        return out
    }
    let canonical = Array(Set(clauses)).sorted()
    let out = try solve(0,canonical)
    if let model = out.model {
        try require(canonical.allSatisfy { ($0.yes & model) != 0 || ($0.no & ~model) != 0 },
                    "The SAT witness failed an original clause.")
        initial = (0..<n).map { (model >> $0) & 1 }
    }
    return .object(["count":.string(String(out.count)),"satisfiable":.bool(out.model != nil),
                    "model":out.model == nil ? .null : .ints(initial.map(Int.init)),
                    "residual_states":.integer(cache.count)])
}
