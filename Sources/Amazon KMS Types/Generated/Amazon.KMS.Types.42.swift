import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyMetadata: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("AWSAccountId")
        public var awsAccountId: String?
        @Named("Arn")
        public var arn: String?
        @Named("CreationDate")
        public var creationDate: Double?
        @Named("Enabled")
        public var enabled: Bool?
        @Named("Description")
        public var description: String?
        @Named("KeyUsage")
        public var keyUsage: Amazon.KMS.KeyMetadata.KeyUsage?
        @Named("KeyState")
        public var keyState: Amazon.KMS.KeyMetadata.KeyState?
        @Named("DeletionDate")
        public var deletionDate: Double?
        @Named("ValidTo")
        public var validTo: Double?
        @Named("Origin")
        public var origin: Amazon.KMS.KeyMetadata.Origin?
        @Named("CustomKeyStoreId")
        public var customKeyStoreId: String?
        @Named("CloudHsmClusterId")
        public var cloudHsmClusterId: String?
        @Named("ExpirationModel")
        public var expirationModel: Amazon.KMS.KeyMetadata.ExpirationModel?
        @Named("KeyManager")
        public var keyManager: Amazon.KMS.KeyMetadata.KeyManager?
        @Named("CustomerMasterKeySpec")
        public var customerMasterKeySpec: Amazon.KMS.KeyMetadata.CustomerMasterKeySpec?
        @Named("KeySpec")
        public var keySpec: Amazon.KMS.KeyMetadata.KeySpec?
        @Named("EncryptionAlgorithms")
        public var encryptionAlgorithms: [Amazon.KMS.KeyMetadata.EncryptionAlgorithms]?
        @Named("SigningAlgorithms")
        public var signingAlgorithms: [Amazon.KMS.KeyMetadata.SigningAlgorithms]?
        @Named("KeyAgreementAlgorithms")
        public var keyAgreementAlgorithms: [String]?
        @Named("EncapsulationAlgorithms")
        public var encapsulationAlgorithms: [String]?
        @Named("MultiRegion")
        public var multiRegion: Bool?
        @Named("MultiRegionConfiguration")
        public var multiRegionConfiguration: Amazon.KMS.MultiRegionConfiguration?
        @Named("PendingDeletionWindowInDays")
        public var pendingDeletionWindowInDays: Int32?
        @Named("MacAlgorithms")
        public var macAlgorithms: [Amazon.KMS.KeyMetadata.MacAlgorithms]?
        @Named("XksKeyConfiguration")
        public var xksKeyConfiguration: Amazon.KMS.XksKeyConfiguration?
        @Named("CurrentKeyMaterialId")
        public var currentKeyMaterialId: String?

        public init(
            keyId: String,
            awsAccountId: String? = nil,
            arn: String? = nil,
            creationDate: Double? = nil,
            enabled: Bool? = nil,
            description: String? = nil,
            keyUsage: Amazon.KMS.KeyMetadata.KeyUsage? = nil,
            keyState: Amazon.KMS.KeyMetadata.KeyState? = nil,
            deletionDate: Double? = nil,
            validTo: Double? = nil,
            origin: Amazon.KMS.KeyMetadata.Origin? = nil,
            customKeyStoreId: String? = nil,
            cloudHsmClusterId: String? = nil,
            expirationModel: Amazon.KMS.KeyMetadata.ExpirationModel? = nil,
            keyManager: Amazon.KMS.KeyMetadata.KeyManager? = nil,
            customerMasterKeySpec: Amazon.KMS.KeyMetadata.CustomerMasterKeySpec? = nil,
            keySpec: Amazon.KMS.KeyMetadata.KeySpec? = nil,
            encryptionAlgorithms: [Amazon.KMS.KeyMetadata.EncryptionAlgorithms]? = nil,
            signingAlgorithms: [Amazon.KMS.KeyMetadata.SigningAlgorithms]? = nil,
            keyAgreementAlgorithms: [String]? = nil,
            encapsulationAlgorithms: [String]? = nil,
            multiRegion: Bool? = nil,
            multiRegionConfiguration: Amazon.KMS.MultiRegionConfiguration? = nil,
            pendingDeletionWindowInDays: Int32? = nil,
            macAlgorithms: [Amazon.KMS.KeyMetadata.MacAlgorithms]? = nil,
            xksKeyConfiguration: Amazon.KMS.XksKeyConfiguration? = nil,
            currentKeyMaterialId: String? = nil
        ) {
            self.keyId = keyId
            self.awsAccountId = awsAccountId
            self.arn = arn
            self.creationDate = creationDate
            self.enabled = enabled
            self.description = description
            self.keyUsage = keyUsage
            self.keyState = keyState
            self.deletionDate = deletionDate
            self.validTo = validTo
            self.origin = origin
            self.customKeyStoreId = customKeyStoreId
            self.cloudHsmClusterId = cloudHsmClusterId
            self.expirationModel = expirationModel
            self.keyManager = keyManager
            self.customerMasterKeySpec = customerMasterKeySpec
            self.keySpec = keySpec
            self.encryptionAlgorithms = encryptionAlgorithms
            self.signingAlgorithms = signingAlgorithms
            self.keyAgreementAlgorithms = keyAgreementAlgorithms
            self.encapsulationAlgorithms = encapsulationAlgorithms
            self.multiRegion = multiRegion
            self.multiRegionConfiguration = multiRegionConfiguration
            self.pendingDeletionWindowInDays = pendingDeletionWindowInDays
            self.macAlgorithms = macAlgorithms
            self.xksKeyConfiguration = xksKeyConfiguration
            self.currentKeyMaterialId = currentKeyMaterialId
        }
    }
}

extension Amazon.KMS.KeyMetadata.KeyUsage {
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

extension Amazon.KMS.KeyMetadata.KeyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Creating": .creating
            case "Enabled": .enabled
            case "Disabled": .disabled
            case "PendingDeletion": .pendingDeletion
            case "PendingImport": .pendingImport
            case "PendingReplicaDeletion": .pendingReplicaDeletion
            case "Unavailable": .unavailable
            case "Updating": .updating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creating: "Creating"
        case .enabled: "Enabled"
        case .disabled: "Disabled"
        case .pendingDeletion: "PendingDeletion"
        case .pendingImport: "PendingImport"
        case .pendingReplicaDeletion: "PendingReplicaDeletion"
        case .unavailable: "Unavailable"
        case .updating: "Updating"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.KeyMetadata.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWS_KMS": .awsKms
            case "EXTERNAL": .external
            case "AWS_CLOUDHSM": .awsCloudhsm
            case "EXTERNAL_KEY_STORE": .externalKeyStore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awsKms: "AWS_KMS"
        case .external: "EXTERNAL"
        case .awsCloudhsm: "AWS_CLOUDHSM"
        case .externalKeyStore: "EXTERNAL_KEY_STORE"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.KeyMetadata.ExpirationModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEY_MATERIAL_EXPIRES": .keyMaterialExpires
            case "KEY_MATERIAL_DOES_NOT_EXPIRE": .keyMaterialDoesNotExpire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keyMaterialExpires: "KEY_MATERIAL_EXPIRES"
        case .keyMaterialDoesNotExpire: "KEY_MATERIAL_DOES_NOT_EXPIRE"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.KeyMetadata.KeyManager {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWS": .aws
            case "CUSTOMER": .customer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "AWS"
        case .customer: "CUSTOMER"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.KeyMetadata.CustomerMasterKeySpec {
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

extension Amazon.KMS.KeyMetadata.KeySpec {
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

extension Amazon.KMS.KeyMetadata.EncryptionAlgorithms {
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

extension Amazon.KMS.KeyMetadata.SigningAlgorithms {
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

extension Amazon.KMS.KeyMetadata.MacAlgorithms {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HMAC_SHA_224": .hmacSha224
            case "HMAC_SHA_256": .hmacSha256
            case "HMAC_SHA_384": .hmacSha384
            case "HMAC_SHA_512": .hmacSha512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hmacSha224: "HMAC_SHA_224"
        case .hmacSha256: "HMAC_SHA_256"
        case .hmacSha384: "HMAC_SHA_384"
        case .hmacSha512: "HMAC_SHA_512"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.KeyMetadata {
    public enum KeyUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signVerify
        case encryptDecrypt
        case generateVerifyMac
        case keyAgreement
        case encapsulateDecapsulate
        case other(String)
    }
}

extension Amazon.KMS.KeyMetadata {
    public enum KeyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case enabled
        case disabled
        case pendingDeletion
        case pendingImport
        case pendingReplicaDeletion
        case unavailable
        case updating
        case other(String)
    }
}

extension Amazon.KMS.KeyMetadata {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awsKms
        case external
        case awsCloudhsm
        case externalKeyStore
        case other(String)
    }
}

extension Amazon.KMS.KeyMetadata {
    public enum ExpirationModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyMaterialExpires
        case keyMaterialDoesNotExpire
        case other(String)
    }
}

extension Amazon.KMS.KeyMetadata {
    public enum KeyManager: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case customer
        case other(String)
    }
}

extension Amazon.KMS.KeyMetadata {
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

extension Amazon.KMS.KeyMetadata {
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

extension Amazon.KMS.KeyMetadata {
    public enum EncryptionAlgorithms: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case symmetricDefault
        case rsaesOaepSha1
        case rsaesOaepSha256
        case sm2pke
        case other(String)
    }
}

extension Amazon.KMS.KeyMetadata {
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

extension Amazon.KMS.KeyMetadata {
    public enum MacAlgorithms: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hmacSha224
        case hmacSha256
        case hmacSha384
        case hmacSha512
        case other(String)
    }
}
