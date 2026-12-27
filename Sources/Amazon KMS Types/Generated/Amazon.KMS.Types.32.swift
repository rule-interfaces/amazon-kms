import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListKeyRotationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("Rotations")
        public var rotations: [Amazon.KMS.RotationsListEntry]?
        @Named("NextMarker")
        public var nextMarker: String?
        @Named("Truncated")
        public var truncated: Bool?

        public init(rotations: [Amazon.KMS.RotationsListEntry]? = nil, nextMarker: String? = nil, truncated: Bool? = nil) {
            self.rotations = rotations
            self.nextMarker = nextMarker
            self.truncated = truncated
        }
    }
}
