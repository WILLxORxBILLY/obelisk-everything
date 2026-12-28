import PDFKit
let url = URL(fileURLWithPath: CommandLine.arguments[1])
if let doc = PDFDocument(url: url) { print(doc.string ?? "") } else { print("FAIL") }
