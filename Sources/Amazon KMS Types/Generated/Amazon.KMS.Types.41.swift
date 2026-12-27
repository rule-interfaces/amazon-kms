import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifyMacResponse: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String?
        @Named("MacValid")
        public var macValid: Bool?
        @Named("MacAlgorithm")
        public var macAlgorithm: Amazon.KMS.VerifyMacResponse.MacAlgorithm?

        public init(keyId: String? = nil, macValid: Bool? = nil, macAlgorithm: Amazon.KMS.VerifyMacResponse.MacAlgorithm? = nil) {
            self.keyId = keyId
            self.macValid = macValid
            self.macAlgorithm = macAlgorithm
        }
    }
}

extension Amazon.KMS.VerifyMacResponse.MacAlgorithm {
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

extension Amazon.KMS.VerifyMacResponse {
    public enum MacAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hmacSha224
        case hmacSha256
        case hmacSha384
        case hmacSha512
        case other(String)
    }
}
