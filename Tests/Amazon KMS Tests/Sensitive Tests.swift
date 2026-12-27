import Amazon_KMS
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `Sensitive Tests` {}

extension `Sensitive Tests` {
    static let secret = "hunter2"
    static let encoded = "aHVudGVyMg=="

    static func answered(_ body: String) -> Amazon.KMS.API {
        Amazon.KMS.API(sending: { _ in HTTP.Router.Response(status: .ok, headers: [], content: bytes(body)) })
    }

    static func expectHidden(_ value: Any, _ location: SourceLocation = #_sourceLocation) {
        for text in printed(value) {
            #expect(!text.contains(secret) && !text.contains(encoded) && !text.contains("104"), sourceLocation: location)
            #expect(text.contains("hidden"), sourceLocation: location)
        }
    }

    @Test
    func `a request that holds a plaintext or a password prints none of it`() {
        let plaintext = bytes(Self.secret)
        let calls: [Amazon.KMS.API.Call] = [
            .encrypt(.init(keyId: "demo", plaintext: .init(bytes: plaintext))),
            .createCustomKeyStore(.init(customKeyStoreName: "demo", keyStorePassword: Self.secret)),
            .updateCustomKeyStore(.init(customKeyStoreId: "demo", keyStorePassword: Self.secret)),
            .createCustomKeyStore(.init(customKeyStoreName: "demo", xksProxyAuthenticationCredential: .init(accessKeyId: Self.secret, rawSecretAccessKey: Self.secret))),
        ]
        for call in calls {
            Self.expectHidden(call)
            #expect(String(describing: call).contains("demo"))
        }
    }

    @Test
    func `a reply that holds a plaintext or a shared secret gives it, and prints none of it`() async throws {
        let body = "{\"KeyId\":\"demo\",\"Plaintext\":\"\(Self.encoded)\",\"SharedSecret\":\"\(Self.encoded)\"}"

        let opened = try await Self.answered(body).decrypt(.init(ciphertextBlob: .init(bytes: bytes("fo")), keyId: "demo"))
        #expect(opened.plaintext?.bytes == bytes(Self.secret))
        Self.expectHidden(opened)

        let key = try await Self.answered(body).generateDataKey(.init(keyId: "demo"))
        #expect(key.plaintext?.bytes == bytes(Self.secret))
        Self.expectHidden(key)

        let random = try await Self.answered(body).generateRandom(.init(numberOfBytes: 7))
        #expect(random.plaintext?.bytes == bytes(Self.secret))
        Self.expectHidden(random)

        let derived = try await Self.answered(body).deriveSharedSecret(.init(keyId: "demo", publicKey: .init(bytes: bytes("fo"))))
        #expect(derived.sharedSecret?.bytes == bytes(Self.secret))
        Self.expectHidden(derived)
    }

    @Test
    func `a reply that cannot be read throws a failure without its words`() async throws {
        let kms = Self.answered("{\"KeyId\":4,\"Plaintext\":\"\(Self.encoded)\"}")
        do throws(Amazon.KMS.Failure) {
            _ = try await kms.decrypt(.init(ciphertextBlob: .init(bytes: bytes("fo")), keyId: "demo"))
            Issue.record("the reply was read")
        } catch {
            #expect(error == .unreadable)
            for text in printed(error) { #expect(!text.contains(Self.encoded)) }
        }
    }
}
