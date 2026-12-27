import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignResponse: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String?
        @Named("Signature")
        public var signature: IETF.RFC.`4648`.Base64.Bytes?
        @Named("SigningAlgorithm")
        public var signingAlgorithm: Amazon.KMS.SignResponse.SigningAlgorithm?

        public init(keyId: String? = nil, signature: IETF.RFC.`4648`.Base64.Bytes? = nil, signingAlgorithm: Amazon.KMS.SignResponse.SigningAlgorithm? = nil) {
            self.keyId = keyId
            self.signature = signature
            self.signingAlgorithm = signingAlgorithm
        }
    }
}

extension Amazon.KMS.SignResponse.SigningAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSASSA_PSS_SHA_256": .rsassaPssSha256
            case "RSASSA_PSS_SHA_384": .rsassaPssSha384
            case "RSASSA_PSS_SHA_512": .rsassaPssSha512
            case "RSASSA_PKCS1_V1_5_SHA_256": .rsassaPkcs1V15Sha256
            case "RSASSA_PKCS1_V1_5_SHA_384": .rsassaPkcs1V15Sha384
            case "RSASSA_PKCS1_V1_5_SHA_512": .rsassaPkcs1V15Sha512
            case "ECDSA_SHA_256": .ecdsaSha256
            case "ECDSA_SHA_384": .ecdsaSha384
            case "ECDSA_SHA_512": .ecdsaSha512
            case "SM2DSA": .sm2dsa
            case "ML_DSA_SHAKE_256": .mlDsaShake256
            case "ED25519_SHA_512": .ed25519Sha512
            case "ED25519_PH_SHA_512": .ed25519PhSha512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsassaPssSha256: "RSASSA_PSS_SHA_256"
        case .rsassaPssSha384: "RSASSA_PSS_SHA_384"
        case .rsassaPssSha512: "RSASSA_PSS_SHA_512"
        case .rsassaPkcs1V15Sha256: "RSASSA_PKCS1_V1_5_SHA_256"
        case .rsassaPkcs1V15Sha384: "RSASSA_PKCS1_V1_5_SHA_384"
        case .rsassaPkcs1V15Sha512: "RSASSA_PKCS1_V1_5_SHA_512"
        case .ecdsaSha256: "ECDSA_SHA_256"
        case .ecdsaSha384: "ECDSA_SHA_384"
        case .ecdsaSha512: "ECDSA_SHA_512"
        case .sm2dsa: "SM2DSA"
        case .mlDsaShake256: "ML_DSA_SHAKE_256"
        case .ed25519Sha512: "ED25519_SHA_512"
        case .ed25519PhSha512: "ED25519_PH_SHA_512"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.SignResponse {
    public enum SigningAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsassaPssSha256
        case rsassaPssSha384
        case rsassaPssSha512
        case rsassaPkcs1V15Sha256
        case rsassaPkcs1V15Sha384
        case rsassaPkcs1V15Sha512
        case ecdsaSha256
        case ecdsaSha384
        case ecdsaSha512
        case sm2dsa
        case mlDsaShake256
        case ed25519Sha512
        case ed25519PhSha512
        case other(String)
    }
}
