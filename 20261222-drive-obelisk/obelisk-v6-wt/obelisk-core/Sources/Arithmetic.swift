import Foundation

func checked(_ result: (partialValue: Int128, overflow: Bool)) throws -> Int128 {
    try require(!result.overflow && result.partialValue != .min, "Exact rational coefficient exceeded 127 bits.")
    return result.partialValue
}

func gcd(_ a: Int128, _ b: Int128) -> Int128 {
    var x = a < 0 ? -a : a
    var y = b < 0 ? -b : b
    while y != 0 { (x,y) = (y,x%y) }
    return x
}

struct Q: Equatable, Comparable {
    let n: Int128
    let d: Int128
    static let zero = Q(0)
    static let one = Q(1)
    init(_ integer: Int) { n = Int128(integer); d = 1 }
    init(_ num: Int128, _ den: Int128) throws {
        try require(den != 0 && num != .min && den != .min, "Invalid exact rational.")
        let common = gcd(num,den) * (den < 0 ? -1 : 1)
        n = num/common
        d = den/common
    }

    init(_ input: Value) throws {
        let literal: String
        switch input {
        case let .string(s), let .number(s): literal = s
        default: throw Rejection("Expected an integer or rational string.")
        }
        let parts = literal.split(separator:"/",omittingEmptySubsequences:false)
        guard (1...2).contains(parts.count), let numerator = Int128(parts[0]),
              let denominator = parts.count == 1 ? Int128(1) : Int128(parts[1]) else {
            throw Rejection("Use integer or numerator/denominator rational syntax.")
        }
        try self.init(numerator,denominator)
    }

    var value: Value { .string(d == 1 ? String(n) : "\(n)/\(d)") }
    var neg: Q { try! Q(-n,d) }
    var sign: Int { n < 0 ? -1 : n > 0 ? 1 : 0 }

    static func < (lhs: Q,rhs: Q) -> Bool {
        if lhs.sign != rhs.sign { return lhs.sign < rhs.sign }
        if lhs.sign == 0 { return false }
        // Euclid compares positive ratios without cross-products or overflow.
        var (a,b,c,d) = (abs(lhs.n),lhs.d,abs(rhs.n),rhs.d)
        var reverse = lhs.sign < 0
        while true {
            let (x,y) = (a/b,c/d)
            if x != y { return reverse ? x > y : x < y }
            let (r,s) = (a%b,c%d)
            if r == 0 || s == 0 {
                if r == s { return false }
                return reverse ? s == 0 : r == 0
            }
            (a,b,c,d) = (b,r,d,s)
            reverse.toggle()
        }
    }

    static func + (a: Q,b: Q) throws -> Q {
        let common = gcd(a.d,b.d)
        let x = try checked(a.n.multipliedReportingOverflow(by:b.d/common))
        let y = try checked(b.n.multipliedReportingOverflow(by:a.d/common))
        let total = try checked(x.addingReportingOverflow(y))
        let reduction = gcd(total, common)
        let denominator = try checked((a.d/common).multipliedReportingOverflow(by: b.d/reduction))
        return try Q(total/reduction,denominator)
    }

    static func - (a: Q,b: Q) throws -> Q { try a+b.neg }

    static func * (a: Q,b: Q) throws -> Q {
        let p = gcd(a.n,b.d)
        let q = gcd(b.n,a.d)
        let num = try checked((a.n/p).multipliedReportingOverflow(by:b.n/q))
        let denominator = try checked((a.d/q).multipliedReportingOverflow(by:b.d/p))
        return try Q(num,denominator)
    }

    static func / (a: Q,b: Q) throws -> Q { try a * Q(b.d,b.n) }

    static func counts(_ code: Value) throws -> Q {
        let bits = try Bits(text: code.text(),max:4096)
        guard let negative = bits.values.first else { return .zero }
        let ones = bits.values.dropFirst().filter { $0 }.count
        let zeros = bits.count - 1 - ones
        return try Q(Int128(negative ? -zeros : zeros),Int128(ones+1))
    }
}

struct G: Equatable {
    let real: Q
    let imag: Q
    static let zero = G(.zero)
    static let one = G(.one)
    init(_ real: Q,_ imag: Q = .zero) { self.real = real; self.imag = imag }
    init(_ input: Value) throws {
        if case let .array(pair) = input {
            try require(pair.count == 2, "Complex numbers require real and imaginary components.")
            self.init(try Q(pair[0]),try Q(pair[1]))
        } else { self.init(try Q(input)) }
    }

    var value: Value { .array([real.value,imag.value]) }
    var adjoint: G { G(real,imag.neg) }
    var neg: G { G(real.neg,imag.neg) }

    func phase(_ exponent: Int) -> G {
        switch exponent % 4 {
        case 1: return G(imag.neg,real)
        case 2: return neg
        case 3: return G(imag,real.neg)
        default: return self
        }
    }

    static func + (a: G,b: G) throws -> G { try G(a.real+b.real,a.imag+b.imag) }
    static func - (a: G,b: G) throws -> G { try a+b.neg }
    static func * (a: G,b: G) throws -> G {
        if a == zero || b == zero { return zero }
        return try G(a.real*b.real-a.imag*b.imag,a.real*b.imag+a.imag*b.real)
    }
    static func / (a: G,b: Q) throws -> G { try G(a.real/b,a.imag/b) }
    static func / (a: G,b: G) throws -> G {
        let norm = try b.real*b.real+b.imag*b.imag
        return try (a*b.adjoint)/norm
    }
}

struct Matrix: Equatable {
    let rows: [[G]]
    var height: Int { rows.count }
    var width: Int { rows[0].count }
    var square: Bool { height == width }
    var value: Value { .array(rows.map { .array($0.map(\.value)) }) }

    init(_ rows: [[G]]) { self.rows = rows }
    init(input: Value, bound: Int = 32) throws {
        rows = try input.list(bound,1).map { try $0.list(bound,1).map(G.init) }
        try require(rows.allSatisfy { $0.count == rows[0].count }, "Matrix rows must have equal length.")
    }

    static func identity(_ size: Int) -> Matrix {
        Matrix((0..<size).map { row in (0..<size).map { $0 == row ? .one : .zero } })
    }

    static func zero(_ rows: Int,_ cols: Int) -> Matrix {
        Matrix(Array(repeating:Array(repeating:.zero,count:cols),count:rows))
    }

    var adjoint: Matrix {
        Matrix((0..<width).map { col in rows.map { $0[col].adjoint } })
    }

    func trace() throws -> G {
        try require(square, "Trace requires a square matrix.")
        return try rows.indices.reduce(G.zero) { try $0 + rows[$1][$1] }
    }

    func plus(_ b: Matrix, subtract: Bool = false) throws -> Matrix {
        try require(height == b.height && width == b.width, "Matrix dimensions differ.")
        return Matrix(try zip(rows,b.rows).map { left,right in
            try zip(left,right).map { try subtract ? $0-$1 : $0+$1 }
        })
    }

    func times(_ b: Matrix,_ budget: Budget) throws -> Matrix {
        try require(width == b.height, "Matrix factors have incompatible dimensions.")
        try budget.use(height*width*b.width)
        var result = Self.zero(height,b.width).rows
        for i in rows.indices {
            for k in 0..<width where rows[i][k] != .zero {
                for j in 0..<b.width where b.rows[k][j] != .zero {
                    result[i][j] = try result[i][j]+rows[i][k]*b.rows[k][j]
                }
            }
        }
        return Matrix(result)
    }

    func divided(_ scale: Q) throws -> Matrix {
        Matrix(try rows.map { try $0.map { try $0/scale } })
    }

    func tensor(_ b: Matrix) throws -> Matrix {
        // The left cell is the low-order bit, just as in SignedWord.tensor.
        try require(height*b.height <= 32 && width*b.width <= 32, "Quantum tensor exceeds the matrix limit.")
        return Matrix(try b.rows.flatMap { right in
            try rows.map { left in try right.flatMap { r in try left.map { try $0*r } } }
        })
    }

    func power(_ exponent: Int,_ budget: Budget) throws -> Matrix {
        try require(square, "Matrix power requires a square matrix.")
        var base = self
        var result = Matrix.identity(width)
        var remaining = exponent
        while remaining > 0 {
            if remaining & 1 == 1 { result = try result.times(base,budget) }
            remaining >>= 1
            if remaining > 0 { base = try base.times(base,budget) }
        }
        return result
    }

    func positive(_ budget: Budget) throws -> Bool {
        if !square || self != adjoint { return false }
        var residual = rows
        for k in rows.indices {
            try budget.use((width-k)*(width-k))
            let pivot = residual[k][k].real
            if pivot.sign < 0 { return false }
            if pivot == .zero {
                if (k..<width).contains(where: { residual[k][$0] != .zero }) { return false }
            } else {
                for i in (k+1)..<width where residual[i][k] != .zero {
                    let multiplier = try residual[i][k]/pivot
                    for j in (k+1)..<width {
                        residual[i][j] = try residual[i][j]-multiplier*residual[k][j]
                    }
                }
            }
        }
        return true
    }
}
