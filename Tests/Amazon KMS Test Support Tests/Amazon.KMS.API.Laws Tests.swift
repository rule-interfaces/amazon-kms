import Amazon_KMS
import Amazon_KMS_Test_Support
import Testing

@Suite struct `Amazon.KMS.API.Laws Tests` {}

extension `Amazon.KMS.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let request = Amazon.KMS.API.Request.DescribeKey(keyId: "demo")
        let call: Amazon.KMS.API.Call = .describeKey(request)
        let sent = try Amazon.KMS.API.router.request(for: call).content
        let kms = Amazon.KMS.API(sending: { (asked: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            guard asked.content == sent else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: "{\"KeyMetadata\":{\"KeyId\":\"value\"}}".utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Amazon.KMS.API.Laws.reads(call))
        #expect(try await kms.describeKey(request).keyMetadata?.keyId == "value")
    }
}
