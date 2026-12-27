import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelKeyDeletionResponse: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String?

        public init(keyId: String? = nil) {
            self.keyId = keyId
        }
    }
}
