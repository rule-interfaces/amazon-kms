import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateMacResponse: Hashable, Sendable, JSON.Coded {
        @Named("Mac")
        public var mac: IETF.RFC.`4648`.Base64.Bytes?
        @Named("MacAlgorithm")
        public var macAlgorithm: Amazon.KMS.GenerateMacResponse.MacAlgorithm?
        @Named("KeyId")
        public var keyId: String?

        public init(mac: IETF.RFC.`4648`.Base64.Bytes? = nil, macAlgorithm: Amazon.KMS.GenerateMacResponse.MacAlgorithm? = nil, keyId: String? = nil) {
            self.mac = mac
            self.macAlgorithm = macAlgorithm
            self.keyId = keyId
        }
    }
}

extension Amazon.KMS.GenerateMacResponse.MacAlgorithm {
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

extension Amazon.KMS.GenerateMacResponse {
    public enum MacAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hmacSha224
        case hmacSha256
        case hmacSha384
        case hmacSha512
        case other(String)
    }
}
