// A finite-only JSONL transport. All computations run in the archived functions.
// An invalid frame terminates the invocation without a result for the failed case.
import Foundation

func dispatch(_ payload: Value) throws -> Value {
    let data = try payload.fields(["op", "input"], required: ["op", "input"])
    let input = data["input"]!
    let budget = Budget()
    switch try data["op"]!.text() {
    case "finite": return try finite(input, budget)
    case "comparison": return try comparison(input, budget)
    case "apply", "applyDecision": return try applyDecision(input, budget)
    case "force_compile": return try compileForce(input, budget)
    case "force_graph": return try forceGraph(input, budget)
    case "word": return try signedWords(input, budget)
    case "frame":
        _ = try input.fields([])
        return Exchange.frame()
    default: throw Rejection("No such operation in this adapter.")
    }
}

do {
    let frames = Frames()
    while let frame = try frames.next() {
        var parser = Parser(frame)
        let result = try dispatch(parser.parse()).json
        try require(result.utf8.count <= outputLimit, "Maximum result size exceeded.")
        FileHandle.standardOutput.write(Data((result + "\n").utf8))
    }
} catch {
    FileHandle.standardError.write(Data("Core frame rejected: \(error)\n".utf8))
    exit(2)
}
