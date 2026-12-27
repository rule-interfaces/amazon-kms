import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EncapsulateResponse: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String?
        @Named("SharedSecret")
        public var sharedSecret: IETF.RFC.`4648`.Base64.Bytes?
        @Named("SharedSecretCiphertextBlob")
        public var sharedSecretCiphertextBlob: IETF.RFC.`4648`.Base64.Bytes?
        @Named("EncapsulationAlgorithm")
        public var encapsulationAlgorithm: String?

        public init(keyId: String? = nil, sharedSecret: IETF.RFC.`4648`.Base64.Bytes? = nil, sharedSecretCiphertextBlob: IETF.RFC.`4648`.Base64.Bytes? = nil, encapsulationAlgorithm: String? = nil) {
            self.keyId = keyId
            self.sharedSecret = sharedSecret
            self.sharedSecretCiphertextBlob = sharedSecretCiphertextBlob
            self.encapsulationAlgorithm = encapsulationAlgorithm
        }
    }
}

extension Amazon.KMS.EncapsulateResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "keyId": keyId as Any,
                "sharedSecret": sharedSecret.map { _ in "hidden" } as Any,
                "sharedSecretCiphertextBlob": sharedSecretCiphertextBlob as Any,
                "encapsulationAlgorithm": encapsulationAlgorithm as Any,
            ],
            displayStyle: .struct
        )
    }
}
