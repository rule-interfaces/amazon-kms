import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeCustomKeyStoresResponse: Hashable, Sendable, JSON.Coded {
        @Named("CustomKeyStores")
        public var customKeyStores: [Amazon.KMS.CustomKeyStoresListEntry]?
        @Named("NextMarker")
        public var nextMarker: String?
        @Named("Truncated")
        public var truncated: Bool?

        public init(customKeyStores: [Amazon.KMS.CustomKeyStoresListEntry]? = nil, nextMarker: String? = nil, truncated: Bool? = nil) {
            self.customKeyStores = customKeyStores
            self.nextMarker = nextMarker
            self.truncated = truncated
        }
    }
}
