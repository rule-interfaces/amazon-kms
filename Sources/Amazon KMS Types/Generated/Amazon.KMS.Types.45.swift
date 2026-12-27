import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasListEntry: Hashable, Sendable, JSON.Coded {
        @Named("AliasName")
        public var aliasName: String?
        @Named("AliasArn")
        public var aliasArn: String?
        @Named("TargetKeyId")
        public var targetKeyId: String?
        @Named("CreationDate")
        public var creationDate: Double?
        @Named("LastUpdatedDate")
        public var lastUpdatedDate: Double?

        public init(aliasName: String? = nil, aliasArn: String? = nil, targetKeyId: String? = nil, creationDate: Double? = nil, lastUpdatedDate: Double? = nil) {
            self.aliasName = aliasName
            self.aliasArn = aliasArn
            self.targetKeyId = targetKeyId
            self.creationDate = creationDate
            self.lastUpdatedDate = lastUpdatedDate
        }
    }
}
