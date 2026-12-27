import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListResourceTagsResponse: Hashable, Sendable, JSON.Coded {
        @Named("Tags")
        public var tags: [Amazon.KMS.Tag]?
        @Named("NextMarker")
        public var nextMarker: String?
        @Named("Truncated")
        public var truncated: Bool?

        public init(tags: [Amazon.KMS.Tag]? = nil, nextMarker: String? = nil, truncated: Bool? = nil) {
            self.tags = tags
            self.nextMarker = nextMarker
            self.truncated = truncated
        }
    }
}
