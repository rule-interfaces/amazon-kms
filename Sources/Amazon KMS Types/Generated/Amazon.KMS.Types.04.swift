import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantConstraints: Hashable, Sendable, JSON.Coded {
        @Named("EncryptionContextSubset")
        public var encryptionContextSubset: [String: String]?
        @Named("EncryptionContextEquals")
        public var encryptionContextEquals: [String: String]?
        @Named("SourceArn")
        public var sourceArn: String?

        public init(encryptionContextSubset: [String: String]? = nil, encryptionContextEquals: [String: String]? = nil, sourceArn: String? = nil) {
            self.encryptionContextSubset = encryptionContextSubset
            self.encryptionContextEquals = encryptionContextEquals
            self.sourceArn = sourceArn
        }
    }
}
