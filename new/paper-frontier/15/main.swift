// Thin newline-delimited adapter. The finite and comparison procedures are the pinned Swift source.
import Foundation
let frames = Frames()
while let bytes = try frames.next() {
    var parser = Parser(bytes)
    let req = try parser.parse().fields(["op","input"], required:["op","input"])
    let data = req["input"]!
    switch try req["op"]!.text() {
    case "comparison": print(try comparison(data,Budget()).json)
    case "finite": print(try finite(data,Budget()).json)
    default: throw Rejection("Unknown operation.")
    }
    fflush(stdout)
}
