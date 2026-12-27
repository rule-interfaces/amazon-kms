import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyLastUsageData: Hashable, Sendable, JSON.Coded {
        @Named("Operation")
        public var operation: Amazon.KMS.KeyLastUsageData.Operation?
        @Named("Timestamp")
        public var timestamp: Double?
        @Named("CloudTrailEventId")
        public var cloudTrailEventId: String?
        @Named("KmsRequestId")
        public var kmsRequestId: String?

        public init(operation: Amazon.KMS.KeyLastUsageData.Operation? = nil, timestamp: Double? = nil, cloudTrailEventId: String? = nil, kmsRequestId: String? = nil) {
            self.operation = operation
            self.timestamp = timestamp
            self.cloudTrailEventId = cloudTrailEventId
            self.kmsRequestId = kmsRequestId
        }
    }
}

extension Amazon.KMS.KeyLastUsageData.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Decrypt": .decrypt
            case "DeriveSharedSecret": .deriveSharedSecret
            case "Encrypt": .encrypt
            case "GenerateDataKey": .generateDataKey
            case "GenerateDataKeyPair": .generateDataKeyPair
            case "GenerateDataKeyPairWithoutPlaintext": .generateDataKeyPairWithoutPlaintext
            case "GenerateDataKeyWithoutPlaintext": .generateDataKeyWithoutPlaintext
            case "GenerateMac": .generateMac
            case "ReEncrypt": .reEncrypt
            case "Sign": .sign
            case "Verify": .verify
            case "VerifyMac": .verifyMac
            case "Encapsulate": .encapsulate
            case "Decapsulate": .decapsulate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .decrypt: "Decrypt"
        case .deriveSharedSecret: "DeriveSharedSecret"
        case .encrypt: "Encrypt"
        case .generateDataKey: "GenerateDataKey"
        case .generateDataKeyPair: "GenerateDataKeyPair"
        case .generateDataKeyPairWithoutPlaintext: "GenerateDataKeyPairWithoutPlaintext"
        case .generateDataKeyWithoutPlaintext: "GenerateDataKeyWithoutPlaintext"
        case .generateMac: "GenerateMac"
        case .reEncrypt: "ReEncrypt"
        case .sign: "Sign"
        case .verify: "Verify"
        case .verifyMac: "VerifyMac"
        case .encapsulate: "Encapsulate"
        case .decapsulate: "Decapsulate"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.KeyLastUsageData {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case decrypt
        case deriveSharedSecret
        case encrypt
        case generateDataKey
        case generateDataKeyPair
        case generateDataKeyPairWithoutPlaintext
        case generateDataKeyWithoutPlaintext
        case generateMac
        case reEncrypt
        case sign
        case verify
        case verifyMac
        case encapsulate
        case decapsulate
        case other(String)
    }
}
