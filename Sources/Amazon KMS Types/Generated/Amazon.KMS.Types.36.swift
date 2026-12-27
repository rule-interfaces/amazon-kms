import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicateKeyResponse: Hashable, Sendable, JSON.Coded {
        @Named("ReplicaKeyMetadata")
        public var replicaKeyMetadata: Amazon.KMS.KeyMetadata?
        @Named("ReplicaPolicy")
        public var replicaPolicy: String?
        @Named("ReplicaTags")
        public var replicaTags: [Amazon.KMS.Tag]?

        public init(replicaKeyMetadata: Amazon.KMS.KeyMetadata? = nil, replicaPolicy: String? = nil, replicaTags: [Amazon.KMS.Tag]? = nil) {
            self.replicaKeyMetadata = replicaKeyMetadata
            self.replicaPolicy = replicaPolicy
            self.replicaTags = replicaTags
        }
    }
}
