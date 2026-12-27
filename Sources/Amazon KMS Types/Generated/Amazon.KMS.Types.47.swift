import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotationsListEntry: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String?
        @Named("KeyMaterialId")
        public var keyMaterialId: String?
        @Named("KeyMaterialDescription")
        public var keyMaterialDescription: String?
        @Named("ImportState")
        public var importState: Amazon.KMS.RotationsListEntry.ImportState?
        @Named("KeyMaterialState")
        public var keyMaterialState: Amazon.KMS.RotationsListEntry.KeyMaterialState?
        @Named("ExpirationModel")
        public var expirationModel: Amazon.KMS.RotationsListEntry.ExpirationModel?
        @Named("ValidTo")
        public var validTo: Double?
        @Named("RotationDate")
        public var rotationDate: Double?
        @Named("RotationType")
        public var rotationType: Amazon.KMS.RotationsListEntry.RotationType?

        public init(
            keyId: String? = nil,
            keyMaterialId: String? = nil,
            keyMaterialDescription: String? = nil,
            importState: Amazon.KMS.RotationsListEntry.ImportState? = nil,
            keyMaterialState: Amazon.KMS.RotationsListEntry.KeyMaterialState? = nil,
            expirationModel: Amazon.KMS.RotationsListEntry.ExpirationModel? = nil,
            validTo: Double? = nil,
            rotationDate: Double? = nil,
            rotationType: Amazon.KMS.RotationsListEntry.RotationType? = nil
        ) {
            self.keyId = keyId
            self.keyMaterialId = keyMaterialId
            self.keyMaterialDescription = keyMaterialDescription
            self.importState = importState
            self.keyMaterialState = keyMaterialState
            self.expirationModel = expirationModel
            self.validTo = validTo
            self.rotationDate = rotationDate
            self.rotationType = rotationType
        }
    }
}

extension Amazon.KMS.RotationsListEntry.ImportState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IMPORTED": .imported
            case "PENDING_IMPORT": .pendingImport
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imported: "IMPORTED"
        case .pendingImport: "PENDING_IMPORT"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.RotationsListEntry.KeyMaterialState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NON_CURRENT": .nonCurrent
            case "CURRENT": .current
            case "PENDING_ROTATION": .pendingRotation
            case "PENDING_MULTI_REGION_IMPORT_AND_ROTATION": .pendingMultiRegionImportAndRotation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nonCurrent: "NON_CURRENT"
        case .current: "CURRENT"
        case .pendingRotation: "PENDING_ROTATION"
        case .pendingMultiRegionImportAndRotation: "PENDING_MULTI_REGION_IMPORT_AND_ROTATION"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.RotationsListEntry.ExpirationModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEY_MATERIAL_EXPIRES": .keyMaterialExpires
            case "KEY_MATERIAL_DOES_NOT_EXPIRE": .keyMaterialDoesNotExpire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keyMaterialExpires: "KEY_MATERIAL_EXPIRES"
        case .keyMaterialDoesNotExpire: "KEY_MATERIAL_DOES_NOT_EXPIRE"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.RotationsListEntry.RotationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTOMATIC": .automatic
            case "ON_DEMAND": .onDemand
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "AUTOMATIC"
        case .onDemand: "ON_DEMAND"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.RotationsListEntry {
    public enum ImportState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imported
        case pendingImport
        case other(String)
    }
}

extension Amazon.KMS.RotationsListEntry {
    public enum KeyMaterialState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nonCurrent
        case current
        case pendingRotation
        case pendingMultiRegionImportAndRotation
        case other(String)
    }
}

extension Amazon.KMS.RotationsListEntry {
    public enum ExpirationModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyMaterialExpires
        case keyMaterialDoesNotExpire
        case other(String)
    }
}

extension Amazon.KMS.RotationsListEntry {
    public enum RotationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case onDemand
        case other(String)
    }
}
