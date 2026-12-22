import Darwin
import Foundation

struct Rejection: Error, CustomStringConvertible {
    let description: String
    init(_ message: String) { description = message }
}

func require(_ condition: Bool, _ message: String) throws {
    if !condition { throw Rejection(message) }
}

indirect enum Value: Equatable {
    case null, bool(Bool), number(String), string(String), array([Value]), object([String: Value])

    static func integer(_ value: Int) -> Value { .number(String(value)) }
    static func ints(_ values: [Int]) -> Value { .array(values.map(integer)) }

    func fields(_ allowed: [String], required: [String] = []) throws -> [String: Value] {
        guard case let .object(result) = self else { throw Rejection("Expected an object.") }
        try require(result.keys.allSatisfy(allowed.contains), "Unexpected object field.")
        try require(required.allSatisfy { result[$0] != nil }, "Required field is missing.")
        return result
    }

    func list(_ max: Int = 4096, _ min: Int = 0) throws -> [Value] {
        guard case let .array(values) = self, (min...max).contains(values.count) else {
            throw Rejection("Array size is outside the supported range.")
        }
        return values
    }

    func text(_ max: Int = 16384) throws -> String {
        guard case let .string(value) = self, value.utf8.count <= max else {
            throw Rejection("Expected a bounded string.")
        }
        return value
    }

    func integer(_ bounds: ClosedRange<Int> = Int.min...Int.max) throws -> Int {
        guard case let .number(token) = self, let value = Int(token), bounds.contains(value) else {
            throw Rejection("Expected an integer in the operation's range.")
        }
        return value
    }

    func flag() throws -> Bool {
        guard case let .bool(value) = self else { throw Rejection("Expected a Boolean.") }
        return value
    }

    var json: String {
        switch self {
        case .null: return "null"
        case let .bool(value): return value ? "true" : "false"
        case let .number(value): return value
        case let .string(value): return quote(value)
        case let .array(values): return "[" + values.map(\.json).joined(separator: ",") + "]"
        case let .object(values):
            return "{" + values.keys.sorted().map { quote($0) + ":" + values[$0]!.json }.joined(separator: ",") + "}"
        }
    }
}

func quote(_ text: String) -> String {
    var out = "\""
    for scalar in text.unicodeScalars {
        switch scalar.value {
        case 34: out += "\\\""
        case 92: out += "\\\\"
        case 0..<32:
            let hex = String(scalar.value, radix: 16)
            out += "\\u" + String(repeating: "0", count: 4 - hex.count) + hex
        default: out.unicodeScalars.append(scalar)
        }
    }
    return out + "\""
}

struct Parser {
    private let bytes: [UInt8]
    private var index = 0
    private var nodes = 0

    init(_ frame: [UInt8]) { bytes = frame }

    private var peek: UInt8? { index < bytes.count ? bytes[index] : nil }

    private mutating func whitespace() {
        while let byte = peek, byte == 32 || byte == 9 || byte == 10 || byte == 13 { index += 1 }
    }

    private mutating func take(_ byte: UInt8) -> Bool {
        if peek != byte { return false }
        index += 1
        return true
    }

    private mutating func string() throws -> String {
        let start = index
        guard take(34) else { throw Rejection("Expected a JSON string.") }
        while let current = peek {
            index += 1
            if current == 34 {
                let raw = Data(bytes[start..<index])
                guard let text = try? JSONSerialization.jsonObject(with: raw, options: .fragmentsAllowed) as? String else {
                    throw Rejection("Invalid JSON string.")
                }
                return text
            }
            if current < 32 { throw Rejection("Unescaped control character.") }
            if current == 92 {
                guard peek != nil else { break }
                index += 1
            }
        }
        throw Rejection("Unterminated JSON string.")
    }

    private mutating func digits() -> Int {
        let start = index
        while let digit = peek, (48...57).contains(digit) { index += 1 }
        return index - start
    }

    private mutating func numeric() throws -> Value {
        let start = index
        _ = take(45)
        if !take(48) { let count = digits(); try require(count > 0, "Invalid JSON number.") }
        if take(46) { let count = digits(); try require(count > 0, "Invalid JSON fraction.") }
        if take(101) || take(69) {
            if !take(43) { _ = take(45) }
            let count = digits()
            try require(count > 0, "Invalid JSON exponent.")
        }
        try require(index - start <= 128, "JSON number exceeds the digit limit.")
        let token = String(decoding: bytes[start..<index], as: UTF8.self)
        if let value = Int128(token) { return .number(String(value)) }
        return .number(token)
    }

    private mutating func literal(_ text: String, _ value: Value) throws -> Value {
        for byte in text.utf8 {
            if !take(byte) { throw Rejection("Invalid JSON literal.") }
        }
        return value
    }

    private mutating func value(_ depth: Int) throws -> Value {
        nodes += 1
        try require(depth <= 28 && nodes <= 50_000, "JSON structural limit exceeded.")
        whitespace()
        switch peek ?? 0 {
        case 34: return .string(try string())
        case 91:
            index += 1
            whitespace()
            var items: [Value] = []
            if take(93) { return .array(items) }
            repeat {
                items.append(try value(depth + 1))
                whitespace()
            } while take(44)
            guard take(93) else { throw Rejection("Invalid JSON array.") }
            return .array(items)
        case 123:
            index += 1
            whitespace()
            var fields: [String: Value] = [:]
            if take(125) { return .object(fields) }
            repeat {
                whitespace()
                let key = try string()
                try require(fields[key] == nil, "Duplicate JSON object key.")
                whitespace()
                guard take(58) else { throw Rejection("Invalid JSON object.") }
                fields[key] = try value(depth + 1)
                whitespace()
            } while take(44)
            guard take(125) else { throw Rejection("Invalid JSON object.") }
            return .object(fields)
        case 102: return try literal("false", .bool(false))
        case 110: return try literal("null", .null)
        case 116: return try literal("true", .bool(true))
        case 45, 48...57: return try numeric()
        default: throw Rejection("Invalid JSON value.")
        }
    }

    mutating func parse() throws -> Value {
        let result = try value(0)
        whitespace()
        try require(index == bytes.count, "Trailing JSON data.")
        return result
    }
}

let frameLimit = 1_048_576
let outputLimit = 1_048_576

final class Frames {
    private var chunk: [UInt8] = Array(repeating: 0, count: 16384)
    private var start = 0
    private var end = 0

    func next() throws -> [UInt8]? {
        var frame = [UInt8]()
        while true {
            if start == end {
                let count = chunk.withUnsafeMutableBytes { Darwin.read(STDIN_FILENO, $0.baseAddress, $0.count) }
                if count == 0 { return frame.isEmpty ? nil : frame }
                if count < 0 {
                    if errno == EINTR { continue }
                    throw Rejection("Could not read local input.")
                }
                start = 0
                end = count
            }
            let stop = chunk[start..<end].firstIndex(of: 10) ?? end
            try require(frame.count + stop - start <= frameLimit, "Maximum request frame exceeded.")
            frame.append(contentsOf: chunk[start..<stop])
            start = stop
            if start != end {
                start += 1
                return frame
            }
        }
    }
}

final class Budget {
    private var units = 4_000_000
    func use(_ cost: Int = 1) throws {
        units -= cost
        try require(units >= 0, "Calculation exceeded the deterministic work limit.")
    }
}

// Values at this interface are small, checked before multiplication of dimensions.
func powerOfTwo(_ width: Int) -> Int { 1 << width }
