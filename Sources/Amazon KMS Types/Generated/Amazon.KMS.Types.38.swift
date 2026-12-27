import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleKeyDeletionResponse: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String?
        @Named("DeletionDate")
        public var deletionDate: Double?
        @Named("KeyState")
        public var keyState: Amazon.KMS.ScheduleKeyDeletionResponse.KeyState?
        @Named("PendingWindowInDays")
        public var pendingWindowInDays: Int32?

        public init(keyId: String? = nil, deletionDate: Double? = nil, keyState: Amazon.KMS.ScheduleKeyDeletionResponse.KeyState? = nil, pendingWindowInDays: Int32? = nil) {
            self.keyId = keyId
            self.deletionDate = deletionDate
            self.keyState = keyState
            self.pendingWindowInDays = pendingWindowInDays
        }
    }
}

extension Amazon.KMS.ScheduleKeyDeletionResponse.KeyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Creating": .creating
            case "Enabled": .enabled
            case "Disabled": .disabled
            case "PendingDeletion": .pendingDeletion
            case "PendingImport": .pendingImport
            case "PendingReplicaDeletion": .pendingReplicaDeletion
            case "Unavailable": .unavailable
            case "Updating": .updating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creating: "Creating"
        case .enabled: "Enabled"
        case .disabled: "Disabled"
        case .pendingDeletion: "PendingDeletion"
        case .pendingImport: "PendingImport"
        case .pendingReplicaDeletion: "PendingReplicaDeletion"
        case .unavailable: "Unavailable"
        case .updating: "Updating"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.ScheduleKeyDeletionResponse {
    public enum KeyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case enabled
        case disabled
        case pendingDeletion
        case pendingImport
        case pendingReplicaDeletion
        case unavailable
        case updating
        case other(String)
    }
}
