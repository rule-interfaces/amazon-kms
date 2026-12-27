import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeriveSharedSecretResponse: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String?
        @Named("SharedSecret")
        public var sharedSecret: IETF.RFC.`4648`.Base64.Bytes?
        @Named("CiphertextForRecipient")
        public var ciphertextForRecipient: IETF.RFC.`4648`.Base64.Bytes?
        @Named("KeyAgreementAlgorithm")
        public var keyAgreementAlgorithm: String?
        @Named("KeyOrigin")
        public var keyOrigin: Amazon.KMS.DeriveSharedSecretResponse.KeyOrigin?

        public init(
            keyId: String? = nil,
            sharedSecret: IETF.RFC.`4648`.Base64.Bytes? = nil,
            ciphertextForRecipient: IETF.RFC.`4648`.Base64.Bytes? = nil,
            keyAgreementAlgorithm: String? = nil,
            keyOrigin: Amazon.KMS.DeriveSharedSecretResponse.KeyOrigin? = nil
        ) {
            self.keyId = keyId
            self.sharedSecret = sharedSecret
            self.ciphertextForRecipient = ciphertextForRecipient
            self.keyAgreementAlgorithm = keyAgreementAlgorithm
            self.keyOrigin = keyOrigin
        }
    }
}

extension Amazon.KMS.DeriveSharedSecretResponse.KeyOrigin {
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

extension Amazon.KMS.DeriveSharedSecretResponse {
    public enum KeyOrigin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awsKms
        case external
        case awsCloudhsm
        case externalKeyStore
        case other(String)
    }
}

extension Amazon.KMS.DeriveSharedSecretResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "keyId": keyId as Any,
                "sharedSecret": sharedSecret.map { _ in "hidden" } as Any,
                "ciphertextForRecipient": ciphertextForRecipient as Any,
                "keyAgreementAlgorithm": keyAgreementAlgorithm as Any,
                "keyOrigin": keyOrigin as Any,
            ],
            displayStyle: .struct
        )
    }
}
