import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateGrantResponse: Hashable, Sendable, JSON.Coded {
        @Named("GrantToken")
        public var grantToken: String?
        @Named("GrantId")
        public var grantId: String?

        public init(grantToken: String? = nil, grantId: String? = nil) {
            self.grantToken = grantToken
            self.grantId = grantId
        }
    }
}
