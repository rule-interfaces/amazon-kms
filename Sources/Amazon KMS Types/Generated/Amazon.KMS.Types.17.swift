import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateDataKeyResponse: Hashable, Sendable, JSON.Coded {
        @Named("CiphertextBlob")
        public var ciphertextBlob: IETF.RFC.`4648`.Base64.Bytes?
        @Named("Plaintext")
        public var plaintext: IETF.RFC.`4648`.Base64.Bytes?
        @Named("KeyId")
        public var keyId: String?
        @Named("CiphertextForRecipient")
        public var ciphertextForRecipient: IETF.RFC.`4648`.Base64.Bytes?
        @Named("KeyMaterialId")
        public var keyMaterialId: String?

        public init(
            ciphertextBlob: IETF.RFC.`4648`.Base64.Bytes? = nil,
            plaintext: IETF.RFC.`4648`.Base64.Bytes? = nil,
            keyId: String? = nil,
            ciphertextForRecipient: IETF.RFC.`4648`.Base64.Bytes? = nil,
            keyMaterialId: String? = nil
        ) {
            self.ciphertextBlob = ciphertextBlob
            self.plaintext = plaintext
            self.keyId = keyId
            self.ciphertextForRecipient = ciphertextForRecipient
            self.keyMaterialId = keyMaterialId
        }
    }
}

extension Amazon.KMS.GenerateDataKeyResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "ciphertextBlob": ciphertextBlob as Any,
                "plaintext": plaintext.map { _ in "hidden" } as Any,
                "keyId": keyId as Any,
                "ciphertextForRecipient": ciphertextForRecipient as Any,
                "keyMaterialId": keyMaterialId as Any,
            ],
            displayStyle: .struct
        )
    }
}
