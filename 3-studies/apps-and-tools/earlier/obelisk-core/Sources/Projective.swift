import Foundation

// Projective points use [1,t] for finite slope t and [0,1] for infinity.
typealias Port = Q?

struct Rational2 {
    let a: Q, b: Q, c: Q, d: Q

    init(_ a: Q,_ b: Q,_ c: Q,_ d: Q) { (self.a,self.b,self.c,self.d) = (a,b,c,d) }
    static let identity = Rational2(.one,.zero,.zero,.one)
    static let z = Rational2(.one,.zero,.zero,Q(-1))

    static func pair(_ point: Port) -> (Q,Q) {
        if let slope = point { return (.one,slope) }
        return (.zero,.one)
    }

    func apply(_ point: Port) throws -> Port {
        let (x,y) = Self.pair(point)
        let p = try a*x+b*y
        let q = try c*x+d*y
        try require(p.sign != 0 || q.sign != 0, "Projective map produced a zero coordinate.")
        return p == .zero ? nil : try q/p
    }

    func det() throws -> Q { try a*d-b*c }
    func times(_ z: Rational2) throws -> Rational2 {
        try Rational2(a*z.a+b*z.c,a*z.b+b*z.d,c*z.a+d*z.c,c*z.b+d*z.d)
    }
    func divided(_ scalar: Q) throws -> Rational2 {
        try Rational2(a/scalar,b/scalar,c/scalar,d/scalar)
    }
    func inverse() throws -> Rational2 {
        try Rational2(d,b.neg,c.neg,a).divided(det())
    }

    static func chart(_ x: Port,_ y: Port) -> Rational2 {
        let (p,q) = pair(x)
        let (r,s) = pair(y)
        return Rational2(q.neg,p,s.neg,r)
    }

    static func reflect(_ a: Port,_ b: Port,_ probe: Port) throws -> Port {
        if a == b { return probe }
        let chart = Self.chart(a,b)
        return try chart.inverse().times(z).times(chart).apply(probe)
    }

    func fixedAnchors() throws -> (Port,Port) {
        try require(try a+d == .zero && det() == Q(-1),"Expected a real involution with determinant minus one.")
        func eigenline(_ sign: Q) throws -> Port {
            if b != .zero || sign != a { return b == .zero ? nil : try (sign-a)/b }
            let x = try sign-d
            return x == .zero ? nil : try c/x
        }
        let positive = try eigenline(.one)
        let negative = try eigenline(Q(-1))
        try require(try positive != negative && apply(positive) == positive && apply(negative) == negative,
                    "Projective anchor certificate failed.")
        return (positive,negative)
    }

    func twoReflections() throws -> [(Port,Port)] {
        try require(try det() == .one,"Final projective correction must have determinant one.")
        let r: Rational2
        if b != .zero { r = try Rational2(.one,.zero,(d-a)/b,Q(-1)) }
        else if c != .zero { r = try Rational2(.one,(d-a)/c,.zero,Q(-1)) }
        else { r = Rational2(.zero,.one,.one,.zero) }
        return try [r.fixedAnchors(),times(r).fixedAnchors()]
    }
}

func port(_ input: Value) throws -> Port { input == .null ? nil : try Q(input) }
func portValue(_ point: Port) -> Value { point?.value ?? .null }

func interpolation(_ input: Value,_ budget: Budget) throws -> Value {
    let data = try input.fields(["table","gates","ports"])
    try require((data["table"] == nil) != (data["gates"] == nil), "Supply an injective table or a gate sequence.")
    var gates: [(Port,Port)] = []
    var matching: [(Port,Port)] = []
    func pairs(_ raw: Value,_ max: Int) throws -> [(Port,Port)] {
        try raw.list(max,2).map { entry in
            let values = try entry.list(2,2)
            return try (port(values[0]),port(values[1]))
        }
    }
    if let table = data["table"] {
        matching = try pairs(table,24)
        let xs = matching.map(\.0)
        let ys = matching.map(\.1)
        for i in xs.indices {
            try require(!xs.prefix(i).contains(xs[i]) && !ys.prefix(i).contains(ys[i]),"Projective table inputs and outputs must each be distinct.")
        }
        let a = Rational2.chart(xs[0],xs[1])
        let b = Rational2.chart(ys[0],ys[1])
        let k = xs.count-2
        var forbidden: [Q] = []
        for x in xs.dropFirst(2) {
            guard let denominator = try a.apply(x) else {
                throw Rejection("An interpolation point collided with its chart anchor.")
            }
            for y in ys.dropFirst(2) {
                guard let numerator = try b.apply(y) else {
                    throw Rejection("An interpolation target collided with its chart anchor.")
                }
                forbidden.append(try numerator/denominator)
            }
        }
        let scale = try Q(1 << k)*b.det()/a.det()
        var (adjustment,g) = (Q.one,Rational2.identity)
        var found = false
        let inverseB = try b.inverse()
        for step in 1...(k*k+1) {
            try budget.use(forbidden.count+1)
            let t = try Q(step*step)*scale
            if !forbidden.contains(t) {
                adjustment = Q(step)
                g = try inverseB.times(Rational2(.one,.zero,.zero,t)).times(a)
                found = true
                break
            }
        }
        try require(found,"Projective scale selection failed.")
        let inverseG = try g.inverse()
        var p = Rational2.identity
        for (x,y) in matching.dropFirst(2) {
            let z = try inverseG.apply(y)
            try require(!xs.contains(z),"Projective correction preimage overlaps the source.")
            gates.append(try (p.apply(x),p.apply(z)))
            let c = Rational2.chart(x,z)
            let double = Rational2(.one,.zero,.zero,Q(2))
            p = try p.times(c.inverse().times(double).times(c))
        }
        let final = try g.times(p.inverse()).divided(adjustment)
        gates += try final.twoReflections()
    } else { gates = try pairs(data["gates"]!,24) }
    func run(_ input: Port) throws -> Port {
        var value = input
        for (index,(a,b)) in gates.enumerated() {
            try budget.use()
            if index < gates.count-2 { value = try Rational2.reflect(a,value,b) }
            else { value = try Rational2.reflect(a,b,value) }
        }
        return value
    }
    for (x,y) in matching { try require(try run(x) == y,"Compiled gates failed an original table entry.") }
    let output = try (data["ports"] ?? .array([])).list(512).map { try portValue(run(port($0))) }
    return .object(["gates":.array(gates.map { .array([portValue($0.0),portValue($0.1)]) }),
                    "outputs":.array(output),"checked_rows":.integer(matching.count)])
}

func projective(_ input: Value,_ budget: Budget) throws -> Value {
    let data = try input.fields(["anchors","ports"],required:["anchors","ports"])
    let anchors = try data["anchors"]!.list(512).map { row in
        let values = try row.list(2,2)
        return try (port(values[0]),port(values[1]))
    }
    let observations = try data["ports"]!.list(512).map(port)
    try budget.use(observations.count * anchors.count)
    let output = try observations.map { initial in
        try anchors.reduce(initial) { try Rational2.reflect($1.0,$1.1,$0) }
    }
    return .object(["outputs":.array(output.map(portValue))])
}

func links(_ input: Value,_ budget: Budget) throws -> Value {
    let data = try input.fields(["links","record"],required:["links"])
    let j = try PauliSum(.object(["width":.integer(1), "terms":.array([.object([
        "word":.string("J"), "coefficient":.integer(1)])])])).matrix(budget)
    func determinant(_ m: Matrix) throws -> G { try m.rows[0][0]*m.rows[1][1]-m.rows[0][1]*m.rows[1][0] }
    func scale(_ m: Matrix,_ d: G) throws -> Matrix {
        Matrix(try m.rows.map { try $0.map { try $0/d } })
    }
    func dual(_ m: Matrix) throws -> Matrix {
        let det = try determinant(m)
        try require(det != .zero,"Determinant-phase links must be invertible.")
        return try scale(m,det)
    }
    let record = try data["record"].map { try readMatrix($0,budget) } ?? Matrix.identity(2)
    try require(record.height == 2 && record.width == 2 && record == record.adjoint,"Expected a two-position Hermitian record.")
    var forward = Matrix.identity(2)
    var reverse = forward
    var conjugate = forward
    for value in try data["links"]!.list(24) {
        let matrix = try readMatrix(value,budget)
        try require(matrix.height == 2 && matrix.width == 2,"Links use two positions.")
        let conjugateLink = try dual(matrix)
        let inverseTranspose = try scale(Matrix([[matrix.rows[1][1],matrix.rows[1][0].neg],
                                                 [matrix.rows[0][1].neg,matrix.rows[0][0]]]),determinant(matrix))
        let checked = try j.times(inverseTranspose,budget).times(j.adjoint,budget)
        try require(conjugateLink == checked,"Link failed the J conjugation identity.")
        forward = try matrix.times(forward,budget)
        reverse = try reverse.times(matrix,budget)
        conjugate = try conjugateLink.times(conjugate,budget)
    }
    try require(try dual(forward) == conjugate && determinant(forward) == determinant(reverse),"Determinant link verification failed.")
    let primary = try forward.times(record,budget).times(forward.adjoint,budget)
    let paired = try conjugate.times(record,budget).times(conjugate.adjoint,budget)
    return .object(["product":forward.value,"reverse_product":reverse.value,"dual":conjugate.value,
                    "determinant":try determinant(forward).value,"record":primary.value,
                    "dual_record":paired.value,"same_record":.bool(primary == paired)])
}
