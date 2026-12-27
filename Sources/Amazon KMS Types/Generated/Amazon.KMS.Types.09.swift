import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientInfo: Hashable, Sendable, JSON.Coded {
        @Named("KeyEncryptionAlgorithm")
        public var keyEncryptionAlgorithm: String?
        @Named("AttestationDocument")
        public var attestationDocument: IETF.RFC.`4648`.Base64.Bytes?

        public init(keyEncryptionAlgorithm: String? = nil, attestationDocument: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.keyEncryptionAlgorithm = keyEncryptionAlgorithm
            self.attestationDocument = attestationDocument
        }
    }
}
