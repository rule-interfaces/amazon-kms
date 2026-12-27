import Amazon_KMS
import Amazon_KMS_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Synchronization
import Testing

@Suite struct `Amazon.KMS.API Tests` {}

extension `Amazon.KMS.API Tests` {
    @Test(arguments: try Example.all())
    func `each request and reply of the model is read and written as Amazon states it`(example: Example) async throws {
        // SAFETY: a Mutex, not an actor: it guards one short write and one read of these bytes, none across an await; no atomic holds them.
        let sent = Mutex<[Byte]>([])
        var reply: [UInt8] = []
        if let output = example.output { try JSON.coder.serialize(output, into: &reply) }
        let answered = reply.map(Byte.init(bitPattern:))
        let kms = Amazon.KMS.API(sending: { (request: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            sent.withLock { $0 = request.content ?? [] }
            return HTTP.Router.Response(status: .ok, headers: [], content: answered)
        })
        var input: [UInt8] = []
        try JSON.coder.serialize(example.input, into: &input)
        var asked = try Amazon.KMS.API.router.request(for: .listKeys(.init()))
        let target = HTTP.Field.Name(unchecked: "X-Amz-Target")
        asked.headers.remove(target)
        asked.headers.append(HTTP.Field(name: target, value: .init(unchecked: "TrentService.\(example.operation)")))
        asked.content = input.map(Byte.init(bitPattern:))

        let answer = await HTTP.answer(asked, with: kms)

        #expect(try Example.members(sent.withLock { $0 }) == Example.flat(example.input).sorted())
        #expect(answer.status == (example.output == Optional<JSON>.none ? .noContent : .ok))
        if let output = example.output { #expect(try Example.members(answer.content) == Example.flat(output).sorted()) }
    }

    @Test
    func `the model gives examples of forty-nine operations`() throws {
        let examples = try Example.all()

        #expect(examples.count == 65)
        #expect(Set(examples.map(\.operation)).count == 49)
    }

    @Test(arguments: ["", "{}"])
    func `a call without a reply succeeds, whether Amazon answers it with nothing or with an empty object`(body: String) async throws {
        let kms = Amazon.KMS.API(sending: { _ in HTTP.Router.Response(status: .ok, headers: [], content: bytes(body)) })

        await #expect(throws: Never.self) { try await kms.enableKey(.init(keyId: "demo")) }
    }

    @Test
    func `bytes are sent as Base64`() throws {
        let call = Amazon.KMS.API.Call.encrypt(.init(keyId: "demo", plaintext: .init(bytes: bytes("fo"))))

        #expect(try Example.members(try Amazon.KMS.API.router.request(for: call).content) == [".KeyId=\"demo\"", ".Plaintext=\"Zm8=\"", "{}"])
        #expect(try Amazon.KMS.API.Laws.reads(call))
    }

    @Test
    func `each address of a region is the one the model's rules give`() {
        #expect(Amazon.KMS.origin(region: "eu-west-1") == "https://kms.eu-west-1.amazonaws.com")
        #expect(Amazon.KMS.dualStackOrigin(region: "eu-west-1") == "https://kms.eu-west-1.api.aws")
        #expect(Amazon.KMS.fipsOrigin(region: "us-east-1") == "https://kms-fips.us-east-1.amazonaws.com")
        #expect(Amazon.KMS.fipsDualStackOrigin(region: "us-east-1") == "https://kms-fips.us-east-1.api.aws")
    }
}
