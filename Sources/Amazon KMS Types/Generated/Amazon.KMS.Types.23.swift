import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetKeyLastUsageResponse: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String?
        @Named("KeyLastUsage")
        public var keyLastUsage: Amazon.KMS.KeyLastUsageData?
        @Named("TrackingStartDate")
        public var trackingStartDate: Double?
        @Named("KeyCreationDate")
        public var keyCreationDate: Double?

        public init(keyId: String? = nil, keyLastUsage: Amazon.KMS.KeyLastUsageData? = nil, trackingStartDate: Double? = nil, keyCreationDate: Double? = nil) {
            self.keyId = keyId
            self.keyLastUsage = keyLastUsage
            self.trackingStartDate = trackingStartDate
            self.keyCreationDate = keyCreationDate
        }
    }
}
