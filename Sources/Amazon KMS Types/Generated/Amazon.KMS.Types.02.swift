import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XksProxyAuthenticationCredential: Hashable, Sendable, JSON.Coded {
        @Named("AccessKeyId")
        public var accessKeyId: String
        @Named("RawSecretAccessKey")
        public var rawSecretAccessKey: String

        public init(accessKeyId: String, rawSecretAccessKey: String) {
            self.accessKeyId = accessKeyId
            self.rawSecretAccessKey = rawSecretAccessKey
        }
    }
}

extension Amazon.KMS.XksProxyAuthenticationCredential: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accessKeyId": "hidden",
                "rawSecretAccessKey": "hidden",
            ],
            displayStyle: .struct
        )
    }
}
