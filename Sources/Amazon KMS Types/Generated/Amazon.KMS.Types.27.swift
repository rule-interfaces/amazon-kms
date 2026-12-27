import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPublicKeyResponse: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String?
        @Named("PublicKey")
        public var publicKey: IETF.RFC.`4648`.Base64.Bytes?
        @Named("CustomerMasterKeySpec")
        public var customerMasterKeySpec: Amazon.KMS.GetPublicKeyResponse.CustomerMasterKeySpec?
        @Named("KeySpec")
        public var keySpec: Amazon.KMS.GetPublicKeyResponse.KeySpec?
        @Named("KeyUsage")
        public var keyUsage: Amazon.KMS.GetPublicKeyResponse.KeyUsage?
        @Named("EncryptionAlgorithms")
        public var encryptionAlgorithms: [Amazon.KMS.GetPublicKeyResponse.EncryptionAlgorithms]?
        @Named("SigningAlgorithms")
        public var signingAlgorithms: [Amazon.KMS.GetPublicKeyResponse.SigningAlgorithms]?
        @Named("KeyAgreementAlgorithms")
        public var keyAgreementAlgorithms: [String]?
        @Named("EncapsulationAlgorithms")
        public var encapsulationAlgorithms: [String]?

        public init(
            keyId: String? = nil,
            publicKey: IETF.RFC.`4648`.Base64.Bytes? = nil,
            customerMasterKeySpec: Amazon.KMS.GetPublicKeyResponse.CustomerMasterKeySpec? = nil,
            keySpec: Amazon.KMS.GetPublicKeyResponse.KeySpec? = nil,
            keyUsage: Amazon.KMS.GetPublicKeyResponse.KeyUsage? = nil,
            encryptionAlgorithms: [Amazon.KMS.GetPublicKeyResponse.EncryptionAlgorithms]? = nil,
            signingAlgorithms: [Amazon.KMS.GetPublicKeyResponse.SigningAlgorithms]? = nil,
            keyAgreementAlgorithms: [String]? = nil,
            encapsulationAlgorithms: [String]? = nil
        ) {
            self.keyId = keyId
            self.publicKey = publicKey
            self.customerMasterKeySpec = customerMasterKeySpec
            self.keySpec = keySpec
            self.keyUsage = keyUsage
            self.encryptionAlgorithms = encryptionAlgorithms
            self.signingAlgorithms = signingAlgorithms
            self.keyAgreementAlgorithms = keyAgreementAlgorithms
            self.encapsulationAlgorithms = encapsulationAlgorithms
        }
    }
}

extension Amazon.KMS.GetPublicKeyResponse.CustomerMasterKeySpec {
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
            case "SYMMETRIC_DEFAULT": .symmetricDefault
            case "HMAC_224": .hmac224
            case "HMAC_256": .hmac256
            case "HMAC_384": .hmac384
            case "HMAC_512": .hmac512
            case "SM2": .sm2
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
        case .symmetricDefault: "SYMMETRIC_DEFAULT"
        case .hmac224: "HMAC_224"
        case .hmac256: "HMAC_256"
        case .hmac384: "HMAC_384"
        case .hmac512: "HMAC_512"
        case .sm2: "SM2"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.GetPublicKeyResponse.KeySpec {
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
            case "SYMMETRIC_DEFAULT": .symmetricDefault
            case "HMAC_224": .hmac224
            case "HMAC_256": .hmac256
            case "HMAC_384": .hmac384
            case "HMAC_512": .hmac512
            case "SM2": .sm2
            case "ML_DSA_44": .mlDsa44
            case "ML_DSA_65": .mlDsa65
            case "ML_DSA_87": .mlDsa87
            case "ECC_NIST_EDWARDS25519": .eccNistEdwards25519
            case "ML_KEM_512": .mlKem512
            case "ML_KEM_768": .mlKem768
            case "ML_KEM_1024": .mlKem1024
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
        case .symmetricDefault: "SYMMETRIC_DEFAULT"
        case .hmac224: "HMAC_224"
        case .hmac256: "HMAC_256"
        case .hmac384: "HMAC_384"
        case .hmac512: "HMAC_512"
        case .sm2: "SM2"
        case .mlDsa44: "ML_DSA_44"
        case .mlDsa65: "ML_DSA_65"
        case .mlDsa87: "ML_DSA_87"
        case .eccNistEdwards25519: "ECC_NIST_EDWARDS25519"
        case .mlKem512: "ML_KEM_512"
        case .mlKem768: "ML_KEM_768"
        case .mlKem1024: "ML_KEM_1024"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.GetPublicKeyResponse.KeyUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SIGN_VERIFY": .signVerify
            case "ENCRYPT_DECRYPT": .encryptDecrypt
            case "GENERATE_VERIFY_MAC": .generateVerifyMac
            case "KEY_AGREEMENT": .keyAgreement
            case "ENCAPSULATE_DECAPSULATE": .encapsulateDecapsulate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signVerify: "SIGN_VERIFY"
        case .encryptDecrypt: "ENCRYPT_DECRYPT"
        case .generateVerifyMac: "GENERATE_VERIFY_MAC"
        case .keyAgreement: "KEY_AGREEMENT"
        case .encapsulateDecapsulate: "ENCAPSULATE_DECAPSULATE"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.GetPublicKeyResponse.EncryptionAlgorithms {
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

extension Amazon.KMS.GetPublicKeyResponse.SigningAlgorithms {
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

extension Amazon.KMS.GetPublicKeyResponse {
    public enum CustomerMasterKeySpec: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsa2048
        case rsa3072
        case rsa4096
        case eccNistP256
        case eccNistP384
        case eccNistP521
        case eccSecgP256k1
        case symmetricDefault
        case hmac224
        case hmac256
        case hmac384
        case hmac512
        case sm2
        case other(String)
    }
}

extension Amazon.KMS.GetPublicKeyResponse {
    public enum KeySpec: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsa2048
        case rsa3072
        case rsa4096
        case eccNistP256
        case eccNistP384
        case eccNistP521
        case eccSecgP256k1
        case symmetricDefault
        case hmac224
        case hmac256
        case hmac384
        case hmac512
        case sm2
        case mlDsa44
        case mlDsa65
        case mlDsa87
        case eccNistEdwards25519
        case mlKem512
        case mlKem768
        case mlKem1024
        case other(String)
    }
}

extension Amazon.KMS.GetPublicKeyResponse {
    public enum KeyUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signVerify
        case encryptDecrypt
        case generateVerifyMac
        case keyAgreement
        case encapsulateDecapsulate
        case other(String)
    }
}

extension Amazon.KMS.GetPublicKeyResponse {
    public enum EncryptionAlgorithms: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case symmetricDefault
        case rsaesOaepSha1
        case rsaesOaepSha256
        case sm2pke
        case other(String)
    }
}

extension Amazon.KMS.GetPublicKeyResponse {
    public enum SigningAlgorithms: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
