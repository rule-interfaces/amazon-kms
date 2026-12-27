import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetKeyRotationStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("KeyRotationEnabled")
        public var keyRotationEnabled: Bool?
        @Named("KeyId")
        public var keyId: String?
        @Named("RotationPeriodInDays")
        public var rotationPeriodInDays: Int32?
        @Named("NextRotationDate")
        public var nextRotationDate: Double?
        @Named("OnDemandRotationStartDate")
        public var onDemandRotationStartDate: Double?

        public init(keyRotationEnabled: Bool? = nil, keyId: String? = nil, rotationPeriodInDays: Int32? = nil, nextRotationDate: Double? = nil, onDemandRotationStartDate: Double? = nil) {
            self.keyRotationEnabled = keyRotationEnabled
            self.keyId = keyId
            self.rotationPeriodInDays = rotationPeriodInDays
            self.nextRotationDate = nextRotationDate
            self.onDemandRotationStartDate = onDemandRotationStartDate
        }
    }
}
