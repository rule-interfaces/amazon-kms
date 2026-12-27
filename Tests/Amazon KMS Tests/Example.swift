import Byte
import File_System
import JSON

struct Example: Sendable, CustomStringConvertible {
    let operation: String
    let title: String
    let input: JSON
    let output: JSON?

    var description: String { "\(operation): \(title)" }
}

extension Example {
    static func all() throws -> [Self] {
        let folder = #filePath.split(separator: "/", omittingEmptySubsequences: false).dropLast(2).joined(separator: "/")
        let file = try File(File.Path("\(folder)/Fixtures/smithy.json")).read.bytes()
        var written = text(file).replacing("Hello World", with: "Zm9vYmFy")
        written = written.replacing(
            "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAvH3Yj0wbkLEpUl95Cv1cJVjsVNSjwGq3tCLnzXfhVwVvmzGN8pYj3U8nKwgouaHbBWNJYjP5VutbbkKS4Kv4GojwZBJyHN17kmxo8yTjRmjR15SKIQ8cqRA2uaERMLnpztIXdZp232PQPbWGxDyXYJ0aJ5EFSag",
            with: "Zm9vYmFy"
        )
        for placeholder in ["<binary data>", "<HMAC_TAG>", "<message digest to be signed>", "<message to be signed>", "<message to be verified>", "<message digest to be verified>"] {
            written = written.replacing(placeholder, with: "Zm9vYmFy")
        }
        let content = bytes(written)
        let model = try JSON.coder.parse(content.span)
        var examples: [Self] = []
        for (name, shape) in model["shapes"].object ?? [] {
            for example in shape["traits"]["smithy.api#examples"].array ?? [] {
                examples.append(
                    Self(
                        operation: String(name.split(separator: "#").last ?? ""),
                        title: example["title"].value.string ?? "",
                        input: example["input"].isNull ? JSON.object([]) : example["input"],
                        output: Self.answers(shape, in: model) ? (example["output"].isNull ? JSON.object([]) : example["output"]) : Optional<JSON>.none
                    )
                )
            }
        }
        return examples
    }

    static func answers(_ operation: JSON, in model: JSON) -> Bool {
        let output = operation["output"]["target"].value.string ?? ""
        return model["shapes"][output]["members"].object?.isEmpty == false
    }

    static func flat(_ json: JSON, at path: String = "") -> [String] {
        if let object = json.object { return ["\(path){}"] + object.flatMap { flat($0.value, at: "\(path).\($0.key)") } }
        if let array = json.array { return ["\(path)[]"] + array.enumerated().flatMap { flat($0.element, at: "\(path)[\($0.offset)]") } }
        return ["\(path)=" + (json.value.string.map { "\"\($0)\"" } ?? "\(json.value)")]
    }

    static func members(_ content: [Byte]?) throws -> [String] {
        let content = content ?? []
        return flat(try JSON.coder.parse(content.span)).sorted()
    }
}
