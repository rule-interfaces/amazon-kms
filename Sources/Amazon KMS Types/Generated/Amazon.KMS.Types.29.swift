import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAliasesResponse: Hashable, Sendable, JSON.Coded {
        @Named("Aliases")
        public var aliases: [Amazon.KMS.AliasListEntry]?
        @Named("NextMarker")
        public var nextMarker: String?
        @Named("Truncated")
        public var truncated: Bool?

        public init(aliases: [Amazon.KMS.AliasListEntry]? = nil, nextMarker: String? = nil, truncated: Bool? = nil) {
            self.aliases = aliases
            self.nextMarker = nextMarker
            self.truncated = truncated
        }
    }
}
