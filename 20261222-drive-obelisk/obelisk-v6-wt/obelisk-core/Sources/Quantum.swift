import Foundation

struct PauliSum {
    var coefficients: [SignedWord: G]
    let width: Int

    init(width: Int, coefficients: [SignedWord:G] = [:]) {
        self.width = width
        self.coefficients = coefficients
    }

    init(_ input: Value) throws {
        let data = try input.fields(["width","terms"], required:["width","terms"])
        width = try data["width"]!.integer(0...4096)
        coefficients = [:]
        for term in try data["terms"]!.list(1024) {
            let fields = try term.fields(["word","coefficient"],required:["word","coefficient"])
            try append(SignedWord(fields["word"]!),G(fields["coefficient"]!))
        }
    }

    init(matrix: Matrix, budget: Budget) throws {
        let dimension = matrix.width
        try require(matrix.square && dimension.nonzeroBitCount == 1,
                    "The signed basis needs a square matrix of power-of-two dimension.")
        width = dimension.trailingZeroBitCount
        coefficients = [:]
        // For fixed exchange x, W(x,z) contributes only at (b xor x, b).
        // The conditional sign is the Walsh character of the column b.
        for x in 0..<dimension {
            var coefficientsForX = (0..<dimension).map { b in matrix.rows[b ^ x][b] }
            for bit in 0..<width {
                let stride = 1 << bit
                for b in 0..<dimension where b & stride == 0 {
                    try budget.use()
                    let lo = coefficientsForX[b]
                    let hi = coefficientsForX[b + stride]
                    coefficientsForX[b] = try lo + hi
                    coefficientsForX[b + stride] = try lo - hi
                }
            }
            for (z, weight) in coefficientsForX.enumerated() where weight != .zero {
                let word = SignedWord(x: Bits.index(x, width: width), z: Bits.index(z, width: width), phase: 0)
                try append(word, weight / Q(dimension))
            }
        }
        try require(try self.matrix(budget) == matrix, "Signed basis reconstruction failed.")
    }

    var terms: [(SignedWord,G)] {
        coefficients.sorted { a,b in
            let aX = a.key.x.text
            let bX = b.key.x.text
            return aX != bX ? aX < bX : a.key.z.text < b.key.z.text
        }
    }

    var value: Value {
        .object(["width":.integer(width),"terms":.array(terms.map { word, coefficient in
            .object(["word":word.value,"coefficient":coefficient.value])
        })])
    }

    mutating func append(_ word: SignedWord,_ coefficient: G) throws {
        try require(word.width == width, "Operator term width differs.")
        let normal = SignedWord(x:word.x,z:word.z,phase:0)
        let sum = try (coefficients[normal] ?? .zero) + coefficient.phase(word.phase)
        if sum == .zero { coefficients.removeValue(forKey:normal) }
        else { coefficients[normal] = sum }
        try require(coefficients.count <= 1024, "Operator exceeds the distinct-term limit.")
    }

    func compose(_ b: PauliSum, tensor: Bool,_ budget: Budget) throws -> PauliSum {
        try require(tensor ? width+b.width <= 4096 : width == b.width,"Operator widths are incompatible.")
        let pairs = coefficients.count*b.coefficients.count
        try budget.use(pairs*(max(width,b.width)+1))
        let trailing = b.terms
        var product = PauliSum(width: tensor ? width+b.width : width)
        for (left, weight) in terms {
            for (right, factor) in trailing {
                try product.append(tensor ? left.tensor(right) : left.times(right),weight*factor)
            }
        }
        return product
    }

    func adjoint() throws -> PauliSum {
        var out = PauliSum(width:width)
        for (word,weight) in terms { try out.append(word.inverse(),weight.adjoint) }
        return out
    }

    func matrix(_ budget: Budget) throws -> Matrix {
        try require(width <= 5, "Dense quantum state is limited to five binary cells.")
        let dimension = powerOfTwo(width)
        try budget.use(dimension * max(1,coefficients.count) * max(1,width))
        var rows = Matrix.zero(dimension,dimension).rows
        for (word, coefficient) in terms {
            for col in 0..<dimension {
                let (key,phase) = try word.apply(Bits.index(col,width:width))
                let row = key.index
                rows[row][col] = try rows[row][col]+coefficient.phase(phase)
            }
        }
        return Matrix(rows)
    }
}

func operators(_ input: Value,_ budget: Budget) throws -> Value {
    let data = try input.fields(["factors","mode","matrix"])
    if let raw = data["matrix"] {
        try require(data["mode"] == nil && data["factors"] == nil, "Matrix conversion takes only the matrix.")
        let sum = try PauliSum(matrix:Matrix(input:raw),budget:budget)
        return .object(["operator":sum.value])
    }
    guard let source = data["factors"] else { throw Rejection("Supply factors or a matrix.") }
    let factors = try source.list(64,1).map(PauliSum.init)
    let mode = try (data["mode"] ?? .string("product")).text(10)
    try require(["product","tensor","sum","adjoint"].contains(mode), "Unknown operator composition.")
    var result = factors[0]
    if mode == "adjoint" {
        try require(factors.count == 1,"Adjoint takes one factor.")
        result = try result.adjoint()
    } else if mode == "sum" {
        for factor in factors.dropFirst() {
            try require(factor.width == result.width, "Summed operators must have equal width.")
            try budget.use(factor.coefficients.count*max(1,factor.width))
            for (word,weight) in factor.terms { try result.append(word,weight) }
        }
    } else {
        for factor in factors.dropFirst() { result = try result.compose(factor,tensor:mode == "tensor",budget) }
    }
    return .object(["operator":result.value])
}

func readMatrix(_ value: Value,_ budget: Budget) throws -> Matrix {
    if case .object = value { return try PauliSum(value).matrix(budget) }
    return try Matrix(input:value)
}

func quantum(_ input: Value,_ budget: Budget) throws -> Value {
    let data = try input.fields(["columns","signed_counts","weights","state","tensor","channels","effects","share"])
    let preparations = ["columns","signed_counts","state","tensor"].filter { data[$0] != nil }
    try require(preparations.count == 1, "Supply one way to prepare a quantum record.")
    var density: Matrix
    var normalization: Q = .one
    if let state = data["state"] {
        try require(data["weights"] == nil, "Weights require Gram columns.")
        density = try readMatrix(state,budget)
        try require(density.square, "Density must be square.")
        try require(try density.positive(budget), "Density must be positive semidefinite.")
        let trace = try density.trace().real
        try require(trace.sign > 0,"Density must have positive trace.")
        normalization = trace
        density = try density.divided(trace)
    } else if let tensor = data["tensor"] {
        try require(data["weights"] == nil, "Weights require Gram columns.")
        let factors = try tensor.list(16,1)
        density = Matrix.identity(1)
        for factor in factors {
            let next = try readMatrix(factor,budget)
            try require(next.square, "Tensor density factors must be square.")
            try require(try next.positive(budget) && next.trace() == .one, "Tensor factors require trace-one positive records.")
            density = try density.tensor(next)
        }
    } else {
        let countMode = data["signed_counts"] != nil
        let rows = try (data["signed_counts"] ?? data["columns"])!.list(128,1)
        let columns = try rows.map {
            try $0.list(32,1).map { item -> G in
                if !countMode { return try G(item) }
                if case let .array(parts) = item {
                    try require(parts.count == 2, "A Gaussian signed count needs two strings.")
                    return try G(Q.counts(parts[0]),Q.counts(parts[1]))
                }
                return try G(Q.counts(item))
            }
        }
        let n = columns[0].count
        try require(columns.allSatisfy { $0.count == n }, "Gram columns must have equal length.")
        let weights = try data["weights"]?.list(columns.count,columns.count).map(Q.init)
            ?? Array(repeating:Q.one,count:columns.count)
        try require(weights.allSatisfy { $0.sign >= 0 }, "Gram weights must be nonnegative.")
        var gram = Matrix.zero(n,n).rows
        try budget.use(n*n*columns.count)
        for (column,weight) in zip(columns,weights) {
            for i in 0..<n {
                for j in 0..<n { gram[i][j] = try gram[i][j]+G(weight)*column[i]*column[j].adjoint }
            }
        }
        let matrix = Matrix(gram)
        normalization = try matrix.trace().real
        try require(normalization.sign > 0, "Zero Gram record cannot be normalized.")
        density = try matrix.divided(normalization)
    }
    let n = density.width
    try require(n.nonzeroBitCount == 1, "A binary-word Hilbert dimension must be a power of two.")
    let identity = Matrix.identity(n)
    let channels = try (data["channels"] ?? .array([])).list(24)
    for channel in channels {
        var completeness = Matrix.zero(n,n)
        var next = Matrix.zero(n,n)
        for value in try channel.list(32,1) {
            let k = try readMatrix(value,budget)
            try require(k.height == n && k.width == n,"Channel matrices must match the state dimension.")
            completeness = try completeness.plus(k.adjoint.times(k,budget))
            next = try next.plus(k.times(density,budget).times(k.adjoint,budget))
        }
        try require(completeness == identity, "Kraus operators fail the exact trace-preservation check.")
        try require(try next.trace() == .one, "Channel failed the density trace check.")
        density = next
    }
    var response: [String:Value] = ["state":density.value,"input_trace":normalization.value]
    if let effects = data["effects"] {
        let records = try effects.list(64).map { value -> Value in
            let effect = try readMatrix(value,budget)
            try require(effect.height == n && effect.width == n,"Effect must match the state dimension.")
            try require(try effect.positive(budget) && identity.plus(effect,subtract:true).positive(budget),
                        "Effect must lie between zero and identity.")
            let readout = try effect.times(density,budget).trace()
            try require(readout.imag == .zero && readout.real >= .zero && readout.real <= .one,
                        "Exact trace readout is outside the probability range.")
            return readout.real.value
        }
        response["records"] = .array(records)
    }
    if let value = data["share"] {
        let share = try Q(value)
        try require(share >= .zero && share <= .one, "Invariant share must be between zero and one.")
        let scaled = try identity.divided(Q(n))
        let omega = Matrix(try scaled.rows.map { try $0.map { try $0*G(share) } })
        let residual = try density.plus(omega,subtract:true)
        let admissible = try residual.positive(budget)
        var interior = false
        if admissible {
            // Positive definite iff the elimination rank equals n. A zero
            // pivot in a PSD Schur complement makes the remainder singular.
            var m = residual.rows
            interior = true
            for k in 0..<n {
                let pivot = m[k][k].real
                if pivot == .zero { interior = false; break }
                for i in (k+1)..<n {
                    let multiplier = try m[i][k]/pivot
                    for j in (k+1)..<n { m[i][j] = try m[i][j]-multiplier*m[k][j] }
                }
            }
        }
        response["removal"] = .object(["state":residual.value,
            "region":.string(!admissible ? "exterior" : interior ? "interior" : residual == Matrix.zero(n,n) ? "apex" : "boundary")])
    }
    return .object(response)
}
