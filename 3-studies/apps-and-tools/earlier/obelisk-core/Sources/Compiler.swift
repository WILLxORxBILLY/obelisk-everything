import CryptoKit
import Foundation

let release = "obelisk.binary-sign/1.0.0"
typealias Operation = (Value,Budget) throws -> Value

struct Entry {
    let description: String
    let fields: String
    let run: Operation
    init(_ description: String,_ fields: String,_ run: @escaping Operation) {
        self.description = description
        self.fields = fields
        self.run = run
    }
    var value: Value { .object(["meaning":.string(description),"input":.string(fields)]) }
}

let operations: [String:Entry] = [
    "frame": Entry("Derive the four moves and their crossing table.","{}", { input,_ in
        _ = try input.fields([])
        return Exchange.frame()
    }),
    "word": Entry("Compose signed words. J=XZ. Y=iXZ. Leftmost cell is bit zero; rightmost factor acts first.",
                   #"{"words":["XZ",{"x":"10","z":"01","p":1}],"mode":"product|tensor|inverse","positions":["10"]}"#,signedWords),
    "operator": Entry("Collect Gaussian-rational coefficients and compose, tensor, sum or take adjoints in the signed word basis.",
                       #"{"factors":[{"width":1,"terms":[{"word":"X","coefficient":["1/2","1/2"]}]}],"mode":"product|tensor|sum|adjoint"} or {"matrix":[[1,0],[0,-1]]}"#,operators),
    "comparison": Entry("Compile a symmetric alternating comparison and recursively constructed otherness terms. Terms are atom indices or pairs of earlier term indices.",
                         #"{"comparison":["01","10"],"terms":[0,1,[0,1]],"probes":[0,1]}"#,comparison),
    "boolean": Entry("Evaluate a bounded Boolean circuit using otherness, the crossing sign and the signed selector. Gate IDs follow the input columns.",
                      #"{"cases":[[true,false]],"gates":[{"op":"xor","args":[0,1]}],"outputs":[2]}. Gates: 0, 1, not, xor, and, or, if."#,boolCircuit),
    "finite": Entry("Compile a finite decoder or return a collision. Optional probes give minimum repair. Actions and both slots of a composition table give the stable observation quotient.",
                     #"{"records":[0,0],"targets":[0,1],"probes":[[1,0]],"actions":[[1,0]],"table":[[0,1],[1,0]]}"#,finite),
    "apply": Entry("Evaluate compiled decisions on record IDs. Binary composition also takes right operand IDs.",
                    #"{"program":{...},"ids":[0],"right":[0]}"#,applyDecision),
    "quantum": Entry("Build or tensor normalized Gram records. Apply trace-preserving Kraus channels, exact trace readout and invariant-share removal. Gaussian values are pairs. Operators accept dense matrices or signed expansions.",
                      #"One of {"columns":[[1,0]]}, {"signed_counts":[["00",""]]}, {"state":[[1,0],[0,0]]}, {"tensor":[...]} plus optional weights, channels (array of Kraus-operator arrays), effects (operators), share."#,quantum),
    "dynamics": Entry("Exact column-stochastic evolution and lumpability. Supply a read and lift with R L=I for a compressed model.",
                      #"{"transition":[[0,1],[1,0]],"read":[...],"lift":[...],"times":[0,1,2],"sandwich":[[1,1]],"initial":[1,0]}"#,dynamics),
    "links": Entry("Compose two-position Gaussian-rational links, preserve the determinant dual, and carry a Hermitian record.",
                   #"{"links":[[[1,1],[0,1]]],"record":[[1,0],[0,1]]}"#,links),
    "projective": Entry("Apply rational fixed-anchor exchange along a sequence. Null is the point at infinity.",
                        #"{"anchors":[[0,null]],"ports":["2/3",null]}"#,projective),
    "interpolate": Entry("Compile arbitrary injective slope tables to reusable moving-anchor and fixed-anchor exchanges. Null denotes infinity.",
                         #"{"table":[[null,0],[0,1]],"ports":[1,0,null]} or {"gates":[...],"ports":[...]}"#,interpolation),
    "orthogonality": Entry("Exact eventual agreement on every test index for a finite-state presentation of the infinite comparison sequence.",
                           #"{"both":[0,1],"test_only":[1,1],"stage_only":[1,1],"different":[1,0],"target_prefix":[],"target_cycle":[1]}"#,orthogonality),
    "force_compile": Entry("Compile signed 3-CNF into the original force-switch graph and its binary incidence rows. Pass graph to force_graph or fold to phase_fold.",
                           #"{"clauses":[[1,-2,3]]}. Literals may repeat. Names are signed one-based integers."#,compileForce),
    "force_graph": Entry("Apply the original singleton propagation and branching to a three-phase graph. An optional pair asks whether an added inequality is feasible.",
                         #"{"n":3,"edges":[[0,1],[0,2],[1,2]],"palette":[0,1,2],"pair":[0,1]}. Palette and pair are optional."#,forceGraph),
    "phase_fold": Entry("Compute exact three-phase counts, forced equalities and verified witnesses by gluing the original two binary markings across cuts.",
                       #"{"n":3,"triples":[[0,1,2]],"tree":[0,[1,2]],"pair":[0,1]}. Tree and pair are optional."#,phaseFold),
    "group_curvature": Entry("Recognize a group isotope and decide the exact curvature support by Hall–Paige. Handles sparse deletions and can recover a parent from sufficiently few blanks.",
                            #"{"table":[[0,1],[1,0]],"origin":[0,0],"removed":[]}. Use null for blanks when the parent is unknown. Origin and removed are optional."#,groupCurvature),
    "sat": Entry("Exact bounded CNF count and verified witness by sharing equal residual problems. Clauses use signed one-based literals.",
                 #"{"variables":2,"clauses":[[1,-2],[2]],"order":[0,1]}"#,sat)
]

func sha256(_ text: String) -> String {
    SHA256.hash(data:Data(text.utf8)).map { String(format:"%02x",$0) }.joined()
}

func help(_ input: Value) throws -> Value {
    let fields = try input.fields(["operation"])
    if let value = fields["operation"] {
        let name = try value.text(32)
        guard let entry = operations[name] else { throw Rejection("Unknown operation.") }
        return entry.value
    }
    return .object(operations.mapValues(\.value))
}

func execute(_ request: Value) throws -> Value {
    let fields = try request.fields(["steps","outputs","expected"],required:["steps"])
    let steps = try fields["steps"]!.list(64,1)
    let selected = try fields["outputs"]?.list(64,1).map { try $0.integer(0...(steps.count-1)) }
        ?? [steps.count-1]
    let expected = try fields["expected"]?.text(64)
    if let expected {
        try require(expected.utf8.count == 64 && expected.utf8.allSatisfy {
            (48...57).contains($0) || (97...102).contains($0)
        },"Expected a lowercase SHA-256 receipt.")
    }

    func run() throws -> Value {
        let budget = Budget()
        var results: [Value] = []
        // Expand references to earlier values only. Reused subtrees count against limits.
        func measure(_ value: Value,_ depth: Int) throws {
            try require(depth <= 30,"Expanded data exceeds depth limit.")
            try budget.use()
            switch value {
            case let .object(fields):
                for key in fields.keys.sorted() {
                    try budget.use(key.utf8.count/16)
                    try measure(fields[key]!,depth+1)
                }
            case let .array(items):
                for item in items { try measure(item,depth+1) }
            case let .string(text): try budget.use(text.utf8.count/16)
            default: break
            }
        }
        func readRefs(_ raw: Value,_ depth: Int) throws -> Value {
            try require(depth <= 30,"Expanded input exceeds depth limit.")
            try budget.use()
            switch raw {
            case let .object(fields):
                if fields.count == 1, let literal = fields["literal"] {
                    try measure(literal,depth)
                    return literal
                }
                if let ref = fields["ref"] {
                    _ = try raw.fields(["ref","path"],required:["ref"])
                    try require(!results.isEmpty,"References require an earlier step.")
                    let step = try ref.integer(0...(results.count-1))
                    var value = results[step]
                    for key in try (fields["path"] ?? .array([])).list(20) {
                        if case let .object(items) = value, let found = items[try key.text(256)] {
                            value = found
                        } else if case let .array(items) = value, !items.isEmpty {
                            value = items[try key.integer(0...(items.count-1))]
                        } else { throw Rejection("Reference path does not exist.") }
                    }
                    try measure(value,depth)
                    return value
                }
                var object: [String:Value] = [:]
                for key in fields.keys.sorted() { object[key] = try readRefs(fields[key]!,depth+1) }
                return .object(object)
            case let .array(items): return .array(try items.map { try readRefs($0,depth+1) })
            default: return raw
            }
        }
        for (index,implicitStep) in steps.enumerated() {
            let step = try implicitStep.fields(["op","input"],required:["op"])
            let name = try step["op"]!.text(32)
            guard let entry = operations[name] else { throw Rejection("Unknown operation at step \(index).") }
            do {
                let ready = try readRefs(step["input"] ?? .object([:]),0)
                let result = try entry.run(ready,budget)
                try measure(result,0)
                try require(result.json.utf8.count <= outputLimit, "Step result exceeds the frame limit.")
                results.append(result)
            } catch let error as Rejection { throw Rejection("Step \(index). \(error.description)") }
        }
        return .array(selected.map { .object(["step":.integer($0),"value":results[$0]]) })
    }

    let first = try run()
    let second = try run()
    try require(first.json == second.json, "Replay disagreed. No answer issued.")
    let proof = sha256(Value.array([.string(release),.array(steps),.ints(selected),first]).json)
    try require(expected == nil || expected == proof, "Stored replay receipt differs.")
    return .object(["release":.string(release),"sha256":.string(proof),"results":first])
}
