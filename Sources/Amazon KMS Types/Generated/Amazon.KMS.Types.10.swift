import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecryptResponse: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String?
        @Named("Plaintext")
        public var plaintext: IETF.RFC.`4648`.Base64.Bytes?
        @Named("EncryptionAlgorithm")
        public var encryptionAlgorithm: Amazon.KMS.DecryptResponse.EncryptionAlgorithm?
        @Named("CiphertextForRecipient")
        public var ciphertextForRecipient: IETF.RFC.`4648`.Base64.Bytes?
        @Named("KeyMaterialId")
        public var keyMaterialId: String?

        public init(
            keyId: String? = nil,
            plaintext: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionAlgorithm: Amazon.KMS.DecryptResponse.EncryptionAlgorithm? = nil,
            ciphertextForRecipient: IETF.RFC.`4648`.Base64.Bytes? = nil,
            keyMaterialId: String? = nil
        ) {
            self.keyId = keyId
            self.plaintext = plaintext
            self.encryptionAlgorithm = encryptionAlgorithm
            self.ciphertextForRecipient = ciphertextForRecipient
            self.keyMaterialId = keyMaterialId
        }
    }
}

extension Amazon.KMS.DecryptResponse.EncryptionAlgorithm {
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

extension Amazon.KMS.DecryptResponse {
    public enum EncryptionAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case symmetricDefault
        case rsaesOaepSha1
        case rsaesOaepSha256
        case sm2pke
        case other(String)
    }
}

extension Amazon.KMS.DecryptResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "keyId": keyId as Any,
                "plaintext": plaintext.map { _ in "hidden" } as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "ciphertextForRecipient": ciphertextForRecipient as Any,
                "keyMaterialId": keyMaterialId as Any,
            ],
            displayStyle: .struct
        )
    }
}
