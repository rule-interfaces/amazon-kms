import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EncryptResponse: Hashable, Sendable, JSON.Coded {
        @Named("CiphertextBlob")
        public var ciphertextBlob: IETF.RFC.`4648`.Base64.Bytes?
        @Named("KeyId")
        public var keyId: String?
        @Named("EncryptionAlgorithm")
        public var encryptionAlgorithm: Amazon.KMS.EncryptResponse.EncryptionAlgorithm?

        public init(ciphertextBlob: IETF.RFC.`4648`.Base64.Bytes? = nil, keyId: String? = nil, encryptionAlgorithm: Amazon.KMS.EncryptResponse.EncryptionAlgorithm? = nil) {
            self.ciphertextBlob = ciphertextBlob
            self.keyId = keyId
            self.encryptionAlgorithm = encryptionAlgorithm
        }
    }
}

extension Amazon.KMS.EncryptResponse.EncryptionAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SYMMETRIC_DEFAULT": .symmetricDefault
            case "RSAES_OAEP_SHA_1": .rsaesOaepSha1
            case "RSAES_OAEP_SHA_256": .rsaesOaepSha256
            case "SM2PKE": .sm2pke
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .symmetricDefault: "SYMMETRIC_DEFAULT"
        case .rsaesOaepSha1: "RSAES_OAEP_SHA_1"
        case .rsaesOaepSha256: "RSAES_OAEP_SHA_256"
        case .sm2pke: "SM2PKE"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.EncryptResponse {
    public enum EncryptionAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case symmetricDefault
        case rsaesOaepSha1
        case rsaesOaepSha256
        case sm2pke
        case other(String)
    }
}
