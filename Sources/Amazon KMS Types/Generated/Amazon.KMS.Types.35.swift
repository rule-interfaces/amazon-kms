import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReEncryptResponse: Hashable, Sendable, JSON.Coded {
        @Named("CiphertextBlob")
        public var ciphertextBlob: IETF.RFC.`4648`.Base64.Bytes?
        @Named("SourceKeyId")
        public var sourceKeyId: String?
        @Named("KeyId")
        public var keyId: String?
        @Named("SourceEncryptionAlgorithm")
        public var sourceEncryptionAlgorithm: Amazon.KMS.ReEncryptResponse.SourceEncryptionAlgorithm?
        @Named("DestinationEncryptionAlgorithm")
        public var destinationEncryptionAlgorithm: Amazon.KMS.ReEncryptResponse.DestinationEncryptionAlgorithm?
        @Named("SourceKeyMaterialId")
        public var sourceKeyMaterialId: String?
        @Named("DestinationKeyMaterialId")
        public var destinationKeyMaterialId: String?

        public init(
            ciphertextBlob: IETF.RFC.`4648`.Base64.Bytes? = nil,
            sourceKeyId: String? = nil,
            keyId: String? = nil,
            sourceEncryptionAlgorithm: Amazon.KMS.ReEncryptResponse.SourceEncryptionAlgorithm? = nil,
            destinationEncryptionAlgorithm: Amazon.KMS.ReEncryptResponse.DestinationEncryptionAlgorithm? = nil,
            sourceKeyMaterialId: String? = nil,
            destinationKeyMaterialId: String? = nil
        ) {
            self.ciphertextBlob = ciphertextBlob
            self.sourceKeyId = sourceKeyId
            self.keyId = keyId
            self.sourceEncryptionAlgorithm = sourceEncryptionAlgorithm
            self.destinationEncryptionAlgorithm = destinationEncryptionAlgorithm
            self.sourceKeyMaterialId = sourceKeyMaterialId
            self.destinationKeyMaterialId = destinationKeyMaterialId
        }
    }
}

extension Amazon.KMS.ReEncryptResponse.SourceEncryptionAlgorithm {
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

extension Amazon.KMS.ReEncryptResponse.DestinationEncryptionAlgorithm {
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

extension Amazon.KMS.ReEncryptResponse {
    public enum SourceEncryptionAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case symmetricDefault
        case rsaesOaepSha1
        case rsaesOaepSha256
        case sm2pke
        case other(String)
    }
}

extension Amazon.KMS.ReEncryptResponse {
    public enum DestinationEncryptionAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case symmetricDefault
        case rsaesOaepSha1
        case rsaesOaepSha256
        case sm2pke
        case other(String)
    }
}
