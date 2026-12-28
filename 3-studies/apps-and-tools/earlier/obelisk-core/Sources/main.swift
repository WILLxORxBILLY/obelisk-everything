import Darwin
import Foundation

let toolList: Value = .array([
    .object(["name":.string("obelisk_compile"),
        "description":.string("Compile and evaluate a deterministic Obelisk graph from the binary exchange and sign. Each step has an op and input; previous output values may be referenced with {ref:0,path:[...]}. See obelisk_schema for operations."),
        "inputSchema":.object(["type":.string("object"),"additionalProperties":.bool(false),
            "required":.array([.string("steps")]),
            "properties":.object([
                "steps":.object(["type":.string("array"),"minItems":.integer(1),"maxItems":.integer(64),
                    "items":.object(["type":.string("object"),"additionalProperties":.bool(false),
                        "required":.array([.string("op")]),"properties":.object([
                            "op":.object(["enum":.array(operations.keys.sorted().map(Value.string))]),
                            "input":.object(["type":.string("object")])
                        ])])]),
                "outputs":.object(["type":.string("array"),"maxItems":.integer(64),
                                   "items":.object(["type":.string("integer"),"minimum":.integer(0),"maximum":.integer(63)])]),
                "expected":.object(["type":.string("string"),"pattern":.string("^[a-f0-9]{64}$")])
            ])]),
        "annotations":.object(["readOnlyHint":.bool(true),"destructiveHint":.bool(false),
                                "idempotentHint":.bool(true),"openWorldHint":.bool(false)])]),
    .object(["name":.string("obelisk_schema"),"description":.string("Show mathematical operation signatures, or describe one named operation."),
        "inputSchema":.object(["type":.string("object"),"additionalProperties":.bool(false),
            "properties":.object(["operation":.object(["enum":.array(operations.keys.sorted().map(Value.string))])])]),
        "annotations":.object(["readOnlyHint":.bool(true),"openWorldHint":.bool(false)])])
])

func success(_ id: Value,_ response: Value) -> Value {
    .object(["jsonrpc":.string("2.0"),"id":id,"result":response])
}

func failure(_ id: Value,_ code: Int,_ text: String) -> Value {
    .object(["jsonrpc":.string("2.0"),"id":id,"error":.object(["code":.integer(code),"message":.string(text)])])
}

struct MCP {
    var ready = false
    var opened = false
    var version = "2025-11-25"

    mutating func respond(_ value: Value) -> Value? {
        guard case let .object(message) = value, message["jsonrpc"] == .string("2.0"),
              let method = try? message["method"]?.text(90) else {
            return failure(.null,-32600,"Invalid request.")
        }
        let id = message["id"] ?? .null
        switch id {
        case .number, .string, .null: break
        default: return failure(.null,-32600,"Invalid request ID.")
        }
        if message["id"] == nil {
            if method == "notifications/initialized" && opened { ready = true }
            return nil
        }
        switch method {
        case "initialize":
            guard !opened else { return failure(id,-32600,"Session already initialized.") }
            guard case let .object(params) = message["params"],
                case let .string(protocolVersion) = params["protocolVersion"] else {
                return failure(id,-32602,"Expected an MCP protocol version.")
            }
            if ["2025-11-25","2025-06-18","2025-03-26","2024-11-05"].contains(protocolVersion) {
                version = protocolVersion
            }
            opened = true
            return success(id,.object(["protocolVersion":.string(version),
                    "capabilities":.object(["tools":.object([:])]),
                    "serverInfo":.object(["name":.string("obelisk-core"),"version":.string("1.0.0")]),
                    "instructions":.string("Use obelisk_schema for the closed set of operations. Supply concrete mathematical input and compose steps by references. Keep assumptions explicit and use the receipt to replay.")]))
        case "ping":
            return success(id,.object([:]))
        default: break
        }
        if !ready { return failure(id,-32000,"Session is not initialized.") }
        if method == "tools/list" {
            return success(id,.object(["tools":toolList]))
        }
        if method == "tools/call" {
            do {
                let params = try (message["params"] ?? .null).fields(["name","arguments","_meta"],required:["name"])
                let name = try params["name"]!.text(32)
                let arguments = params["arguments"] ?? .object([:])
                let result: Value
                switch name {
                case "obelisk_compile": result = try execute(arguments)
                case "obelisk_schema": result = try help(arguments)
                default: return failure(id,-32602,"Unknown tool.")
                }
                var response: [String:Value] = [
                    "isError":.bool(false),
                    "content":.array([.object(["type":.string("text"),"text":.string(result.json)])])
                ]
                if version != "2024-11-05" && version != "2025-03-26" { response["structuredContent"] = result }
                return success(id,.object(response))
            } catch {
                let text = (error as? Rejection)?.description ?? "Calculation failed."
                return success(id,.object(["isError":.bool(true),
                    "content":.array([.object(["type":.string("text"),"text":.string(text)])])]))
            }
        }
        return failure(id,-32601,"Method unavailable.")
    }
}

func output(_ value: Value,_ max: Int = outputLimit) throws {
    let text = value.json
    try require(text.utf8.count <= max,"Output exceeds the local response limit.")
    try FileHandle.standardOutput.write(contentsOf:Data((text+"\n").utf8))
}

func main() throws {
    let commands = Array(CommandLine.arguments.dropFirst())
    let frames = Frames()
    if commands == ["serve"] {
        var session = MCP()
        while let bytes = try frames.next() {
            var parser = Parser(bytes)
            guard let request = try? parser.parse() else {
                try output(failure(.null,-32700,"Invalid JSON frame."))
                continue
            }
            if let result = session.respond(request) {
                do { try output(result,3*outputLimit) }
                catch {
                    let id = (try? request.fields(["id","jsonrpc","params","method"]))?["id"] ?? .null
                    try output(failure(id,-32000,"Response exceeded the frame limit."))
                }
            }
        }
    } else if commands == ["run"] {
        var bytes: [UInt8] = []
        // CLI accepts one JSON value, including pretty-printed documents.
        while let line = try frames.next() {
            try require(bytes.count+line.count+1 <= frameLimit,"Maximum request frame exceeded.")
            bytes += line
            bytes.append(10)
        }
        var parser = Parser(bytes)
        try output(execute(parser.parse()))
    } else if commands == ["schema"] {
        try output(help(.object([:])))
    } else if commands.count == 2 && commands[0] == "config" {
        try output(.object(["mcpServers":.object(["obelisk":.object([
            "command":.string(commands[1]),"args":.array([.string("serve")])
        ])])]))
    } else {
        throw Rejection("Use serve, run or schema.")
    }
}

do { try main() }
catch {
    let text = (error as? Rejection)?.description ?? "Obelisk process failed."
    try? FileHandle.standardError.write(contentsOf:Data((text+"\n").utf8))
    exit(2)
}
