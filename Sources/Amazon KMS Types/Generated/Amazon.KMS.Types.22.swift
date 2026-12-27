import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateRandomResponse: Hashable, Sendable, JSON.Coded {
        @Named("Plaintext")
        public var plaintext: IETF.RFC.`4648`.Base64.Bytes?
        @Named("CiphertextForRecipient")
        public var ciphertextForRecipient: IETF.RFC.`4648`.Base64.Bytes?

        public init(plaintext: IETF.RFC.`4648`.Base64.Bytes? = nil, ciphertextForRecipient: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.plaintext = plaintext
            self.ciphertextForRecipient = ciphertextForRecipient
        }
    }
}

extension Amazon.KMS.GenerateRandomResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "plaintext": plaintext.map { _ in "hidden" } as Any,
                "ciphertextForRecipient": ciphertextForRecipient as Any,
            ],
            displayStyle: .struct
        )
    }
}
