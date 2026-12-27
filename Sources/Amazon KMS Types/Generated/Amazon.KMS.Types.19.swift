import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateDataKeyPairWithoutPlaintextResponse: Hashable, Sendable, JSON.Coded {
        @Named("PrivateKeyCiphertextBlob")
        public var privateKeyCiphertextBlob: IETF.RFC.`4648`.Base64.Bytes?
        @Named("PublicKey")
        public var publicKey: IETF.RFC.`4648`.Base64.Bytes?
        @Named("KeyId")
        public var keyId: String?
        @Named("KeyPairSpec")
        public var keyPairSpec: Amazon.KMS.GenerateDataKeyPairWithoutPlaintextResponse.KeyPairSpec?
        @Named("KeyMaterialId")
        public var keyMaterialId: String?

        public init(
            privateKeyCiphertextBlob: IETF.RFC.`4648`.Base64.Bytes? = nil,
            publicKey: IETF.RFC.`4648`.Base64.Bytes? = nil,
            keyId: String? = nil,
            keyPairSpec: Amazon.KMS.GenerateDataKeyPairWithoutPlaintextResponse.KeyPairSpec? = nil,
            keyMaterialId: String? = nil
        ) {
            self.privateKeyCiphertextBlob = privateKeyCiphertextBlob
            self.publicKey = publicKey
            self.keyId = keyId
            self.keyPairSpec = keyPairSpec
            self.keyMaterialId = keyMaterialId
        }
    }
}

extension Amazon.KMS.GenerateDataKeyPairWithoutPlaintextResponse.KeyPairSpec {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA_2048": .rsa2048
            case "RSA_3072": .rsa3072
            case "RSA_4096": .rsa4096
            case "ECC_NIST_P256": .eccNistP256
            case "ECC_NIST_P384": .eccNistP384
            case "ECC_NIST_P521": .eccNistP521
            case "ECC_SECG_P256K1": .eccSecgP256k1
            case "SM2": .sm2
            case "ECC_NIST_EDWARDS25519": .eccNistEdwards25519
            case "ML_KEM_512": .mlKem512
            case "ML_KEM_768": .mlKem768
            case "ML_KEM_1024": .mlKem1024
            case "ML_DSA_44": .mlDsa44
            case "ML_DSA_65": .mlDsa65
            case "ML_DSA_87": .mlDsa87
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsa2048: "RSA_2048"
        case .rsa3072: "RSA_3072"
        case .rsa4096: "RSA_4096"
        case .eccNistP256: "ECC_NIST_P256"
        case .eccNistP384: "ECC_NIST_P384"
        case .eccNistP521: "ECC_NIST_P521"
        case .eccSecgP256k1: "ECC_SECG_P256K1"
        case .sm2: "SM2"
        case .eccNistEdwards25519: "ECC_NIST_EDWARDS25519"
        case .mlKem512: "ML_KEM_512"
        case .mlKem768: "ML_KEM_768"
        case .mlKem1024: "ML_KEM_1024"
        case .mlDsa44: "ML_DSA_44"
        case .mlDsa65: "ML_DSA_65"
        case .mlDsa87: "ML_DSA_87"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.GenerateDataKeyPairWithoutPlaintextResponse {
    public enum KeyPairSpec: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsa2048
        case rsa3072
        case rsa4096
        case eccNistP256
        case eccNistP384
        case eccNistP521
        case eccSecgP256k1
        case sm2
        case eccNistEdwards25519
        case mlKem512
        case mlKem768
        case mlKem1024
        case mlDsa44
        case mlDsa65
        case mlDsa87
        case other(String)
    }
}
