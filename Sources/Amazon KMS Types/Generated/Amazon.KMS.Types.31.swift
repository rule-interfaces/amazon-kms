import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListKeyPoliciesResponse: Hashable, Sendable, JSON.Coded {
        @Named("PolicyNames")
        public var policyNames: [String]?
        @Named("NextMarker")
        public var nextMarker: String?
        @Named("Truncated")
        public var truncated: Bool?

        public init(policyNames: [String]? = nil, nextMarker: String? = nil, truncated: Bool? = nil) {
            self.policyNames = policyNames
            self.nextMarker = nextMarker
            self.truncated = truncated
        }
    }
}
