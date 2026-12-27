import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiRegionConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("MultiRegionKeyType")
        public var multiRegionKeyType: Amazon.KMS.MultiRegionConfiguration.MultiRegionKeyType?
        @Named("PrimaryKey")
        public var primaryKey: Amazon.KMS.MultiRegionKey?
        @Named("ReplicaKeys")
        public var replicaKeys: [Amazon.KMS.MultiRegionKey]?

        public init(multiRegionKeyType: Amazon.KMS.MultiRegionConfiguration.MultiRegionKeyType? = nil, primaryKey: Amazon.KMS.MultiRegionKey? = nil, replicaKeys: [Amazon.KMS.MultiRegionKey]? = nil) {
            self.multiRegionKeyType = multiRegionKeyType
            self.primaryKey = primaryKey
            self.replicaKeys = replicaKeys
        }
    }
}

extension Amazon.KMS.MultiRegionConfiguration.MultiRegionKeyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRIMARY": .primary
            case "REPLICA": .replica
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .primary: "PRIMARY"
        case .replica: "REPLICA"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.MultiRegionConfiguration {
    public enum MultiRegionKeyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case primary
        case replica
        case other(String)
    }
}
