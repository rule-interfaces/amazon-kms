import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateDataKeyWithoutPlaintextResponse: Hashable, Sendable, JSON.Coded {
        @Named("CiphertextBlob")
        public var ciphertextBlob: IETF.RFC.`4648`.Base64.Bytes?
        @Named("KeyId")
        public var keyId: String?
        @Named("KeyMaterialId")
        public var keyMaterialId: String?

        public init(ciphertextBlob: IETF.RFC.`4648`.Base64.Bytes? = nil, keyId: String? = nil, keyMaterialId: String? = nil) {
            self.ciphertextBlob = ciphertextBlob
            self.keyId = keyId
            self.keyMaterialId = keyMaterialId
        }
    }
}
