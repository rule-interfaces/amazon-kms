import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListGrantsResponse: Hashable, Sendable, JSON.Coded {
        @Named("Grants")
        public var grants: [Amazon.KMS.GrantListEntry]?
        @Named("NextMarker")
        public var nextMarker: String?
        @Named("Truncated")
        public var truncated: Bool?

        public init(grants: [Amazon.KMS.GrantListEntry]? = nil, nextMarker: String? = nil, truncated: Bool? = nil) {
            self.grants = grants
            self.nextMarker = nextMarker
            self.truncated = truncated
        }
    }
}
