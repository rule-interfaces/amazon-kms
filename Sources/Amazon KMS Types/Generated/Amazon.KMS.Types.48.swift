import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyListEntry: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String?
        @Named("KeyArn")
        public var keyArn: String?

        public init(keyId: String? = nil, keyArn: String? = nil) {
            self.keyId = keyId
            self.keyArn = keyArn
        }
    }
}
