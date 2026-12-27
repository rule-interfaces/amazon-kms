import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeKeyResponse: Hashable, Sendable, JSON.Coded {
        @Named("KeyMetadata")
        public var keyMetadata: Amazon.KMS.KeyMetadata?

        public init(keyMetadata: Amazon.KMS.KeyMetadata? = nil) {
            self.keyMetadata = keyMetadata
        }
    }
}
