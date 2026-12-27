import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetParametersForImportResponse: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String?
        @Named("ImportToken")
        public var importToken: IETF.RFC.`4648`.Base64.Bytes?
        @Named("PublicKey")
        public var publicKey: IETF.RFC.`4648`.Base64.Bytes?
        @Named("ParametersValidTo")
        public var parametersValidTo: Double?

        public init(keyId: String? = nil, importToken: IETF.RFC.`4648`.Base64.Bytes? = nil, publicKey: IETF.RFC.`4648`.Base64.Bytes? = nil, parametersValidTo: Double? = nil) {
            self.keyId = keyId
            self.importToken = importToken
            self.publicKey = publicKey
            self.parametersValidTo = parametersValidTo
        }
    }
}

extension Amazon.KMS.GetParametersForImportResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "keyId": keyId as Any,
                "importToken": importToken as Any,
                "publicKey": publicKey.map { _ in "hidden" } as Any,
                "parametersValidTo": parametersValidTo as Any,
            ],
            displayStyle: .struct
        )
    }
}
