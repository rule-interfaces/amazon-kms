import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantListEntry: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String?
        @Named("GrantId")
        public var grantId: String?
        @Named("Name")
        public var name: String?
        @Named("CreationDate")
        public var creationDate: Double?
        @Named("GranteePrincipal")
        public var granteePrincipal: String?
        @Named("RetiringPrincipal")
        public var retiringPrincipal: String?
        @Named("IssuingAccount")
        public var issuingAccount: String?
        @Named("Operations")
        public var operations: [Amazon.KMS.GrantListEntry.Operations]?
        @Named("Constraints")
        public var constraints: Amazon.KMS.GrantConstraints?
        @Named("GranteeServicePrincipal")
        public var granteeServicePrincipal: String?
        @Named("RetiringServicePrincipal")
        public var retiringServicePrincipal: String?

        public init(
            keyId: String? = nil,
            grantId: String? = nil,
            name: String? = nil,
            creationDate: Double? = nil,
            granteePrincipal: String? = nil,
            retiringPrincipal: String? = nil,
            issuingAccount: String? = nil,
            operations: [Amazon.KMS.GrantListEntry.Operations]? = nil,
            constraints: Amazon.KMS.GrantConstraints? = nil,
            granteeServicePrincipal: String? = nil,
            retiringServicePrincipal: String? = nil
        ) {
            self.keyId = keyId
            self.grantId = grantId
            self.name = name
            self.creationDate = creationDate
            self.granteePrincipal = granteePrincipal
            self.retiringPrincipal = retiringPrincipal
            self.issuingAccount = issuingAccount
            self.operations = operations
            self.constraints = constraints
            self.granteeServicePrincipal = granteeServicePrincipal
            self.retiringServicePrincipal = retiringServicePrincipal
        }
    }
}

extension Amazon.KMS.GrantListEntry.Operations {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Decrypt": .decrypt
            case "Encrypt": .encrypt
            case "GenerateDataKey": .generateDataKey
            case "GenerateDataKeyWithoutPlaintext": .generateDataKeyWithoutPlaintext
            case "ReEncryptFrom": .reEncryptFrom
            case "ReEncryptTo": .reEncryptTo
            case "Sign": .sign
            case "Verify": .verify
            case "GetPublicKey": .getPublicKey
            case "CreateGrant": .createGrant
            case "RetireGrant": .retireGrant
            case "DescribeKey": .describeKey
            case "GenerateDataKeyPair": .generateDataKeyPair
            case "GenerateDataKeyPairWithoutPlaintext": .generateDataKeyPairWithoutPlaintext
            case "GenerateMac": .generateMac
            case "VerifyMac": .verifyMac
            case "DeriveSharedSecret": .deriveSharedSecret
            case "Encapsulate": .encapsulate
            case "Decapsulate": .decapsulate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .decrypt: "Decrypt"
        case .encrypt: "Encrypt"
        case .generateDataKey: "GenerateDataKey"
        case .generateDataKeyWithoutPlaintext: "GenerateDataKeyWithoutPlaintext"
        case .reEncryptFrom: "ReEncryptFrom"
        case .reEncryptTo: "ReEncryptTo"
        case .sign: "Sign"
        case .verify: "Verify"
        case .getPublicKey: "GetPublicKey"
        case .createGrant: "CreateGrant"
        case .retireGrant: "RetireGrant"
        case .describeKey: "DescribeKey"
        case .generateDataKeyPair: "GenerateDataKeyPair"
        case .generateDataKeyPairWithoutPlaintext: "GenerateDataKeyPairWithoutPlaintext"
        case .generateMac: "GenerateMac"
        case .verifyMac: "VerifyMac"
        case .deriveSharedSecret: "DeriveSharedSecret"
        case .encapsulate: "Encapsulate"
        case .decapsulate: "Decapsulate"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.GrantListEntry {
    public enum Operations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case decrypt
        case encrypt
        case generateDataKey
        case generateDataKeyWithoutPlaintext
        case reEncryptFrom
        case reEncryptTo
        case sign
        case verify
        case getPublicKey
        case createGrant
        case retireGrant
        case describeKey
        case generateDataKeyPair
        case generateDataKeyPairWithoutPlaintext
        case generateMac
        case verifyMac
        case deriveSharedSecret
        case encapsulate
        case decapsulate
        case other(String)
    }
}
