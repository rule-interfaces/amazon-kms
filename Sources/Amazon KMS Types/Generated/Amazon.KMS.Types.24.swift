import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetKeyPolicyResponse: Hashable, Sendable, JSON.Coded {
        @Named("Policy")
        public var policy: String?
        @Named("PolicyName")
        public var policyName: String?

        public init(policy: String? = nil, policyName: String? = nil) {
            self.policy = policy
            self.policyName = policyName
        }
    }
}
