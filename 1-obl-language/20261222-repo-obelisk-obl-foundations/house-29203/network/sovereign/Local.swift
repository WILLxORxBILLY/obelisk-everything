import Foundation
import FoundationModels

@main struct Local {
    static func main() async throws {
        guard SystemLanguageModel.default.isAvailable else {
            print("unavailable"); return
        }
        if CommandLine.arguments.count == 1 { print("available"); return }
        let root = URL(fileURLWithPath:CommandLine.arguments[1])
        let path = root.appendingPathComponent("transcript")
        let engine: LanguageModelSession
        if FileManager.default.fileExists(atPath:path.path) {
            engine = LanguageModelSession(transcript:try JSONDecoder().decode(Transcript.self,from:Data(contentsOf:path)))
        } else {
            engine = LanguageModelSession(instructions:"You are an independent Boolean reasoner. Predict a missing bit for the requested rule. You may output only one character, 0 or 1.")
        }
        guard let prompt=readLine(), prompt.utf8.count<=512 else { return }
        let response=try await engine.respond(to:prompt,options:GenerationOptions(sampling:.greedy,maximumResponseTokens:16))
        let answer=response.content.trimmingCharacters(in:.whitespacesAndNewlines)
        guard answer=="0" || answer=="1" else { print("refuse"); return }
        try JSONEncoder().encode(engine.transcript).write(to:root.appendingPathComponent("proposal"),options:.atomic)
        print(answer)
    }
}
