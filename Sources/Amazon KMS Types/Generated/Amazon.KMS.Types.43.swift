import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomKeyStoresListEntry: Hashable, Sendable, JSON.Coded {
        @Named("CustomKeyStoreId")
        public var customKeyStoreId: String?
        @Named("CustomKeyStoreName")
        public var customKeyStoreName: String?
        @Named("CloudHsmClusterId")
        public var cloudHsmClusterId: String?
        @Named("TrustAnchorCertificate")
        public var trustAnchorCertificate: String?
        @Named("ConnectionState")
        public var connectionState: Amazon.KMS.CustomKeyStoresListEntry.ConnectionState?
        @Named("ConnectionErrorCode")
        public var connectionErrorCode: Amazon.KMS.CustomKeyStoresListEntry.ConnectionErrorCode?
        @Named("CreationDate")
        public var creationDate: Double?
        @Named("CustomKeyStoreType")
        public var customKeyStoreType: Amazon.KMS.CustomKeyStoresListEntry.CustomKeyStoreType?
        @Named("XksProxyConfiguration")
        public var xksProxyConfiguration: Amazon.KMS.XksProxyConfiguration?

        public init(
            customKeyStoreId: String? = nil,
            customKeyStoreName: String? = nil,
            cloudHsmClusterId: String? = nil,
            trustAnchorCertificate: String? = nil,
            connectionState: Amazon.KMS.CustomKeyStoresListEntry.ConnectionState? = nil,
            connectionErrorCode: Amazon.KMS.CustomKeyStoresListEntry.ConnectionErrorCode? = nil,
            creationDate: Double? = nil,
            customKeyStoreType: Amazon.KMS.CustomKeyStoresListEntry.CustomKeyStoreType? = nil,
            xksProxyConfiguration: Amazon.KMS.XksProxyConfiguration? = nil
        ) {
            self.customKeyStoreId = customKeyStoreId
            self.customKeyStoreName = customKeyStoreName
            self.cloudHsmClusterId = cloudHsmClusterId
            self.trustAnchorCertificate = trustAnchorCertificate
            self.connectionState = connectionState
            self.connectionErrorCode = connectionErrorCode
            self.creationDate = creationDate
            self.customKeyStoreType = customKeyStoreType
            self.xksProxyConfiguration = xksProxyConfiguration
        }
    }
}

extension Amazon.KMS.CustomKeyStoresListEntry.ConnectionState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONNECTED": .connected
            case "CONNECTING": .connecting
            case "FAILED": .failed
            case "DISCONNECTED": .disconnected
            case "DISCONNECTING": .disconnecting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connected: "CONNECTED"
        case .connecting: "CONNECTING"
        case .failed: "FAILED"
        case .disconnected: "DISCONNECTED"
        case .disconnecting: "DISCONNECTING"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.CustomKeyStoresListEntry.ConnectionErrorCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INVALID_CREDENTIALS": .invalidCredentials
            case "CLUSTER_NOT_FOUND": .clusterNotFound
            case "NETWORK_ERRORS": .networkErrors
            case "INTERNAL_ERROR": .internalError
            case "INSUFFICIENT_CLOUDHSM_HSMS": .insufficientCloudhsmHsms
            case "USER_LOCKED_OUT": .userLockedOut
            case "USER_NOT_FOUND": .userNotFound
            case "USER_LOGGED_IN": .userLoggedIn
            case "SUBNET_NOT_FOUND": .subnetNotFound
            case "INSUFFICIENT_FREE_ADDRESSES_IN_SUBNET": .insufficientFreeAddressesInSubnet
            case "XKS_PROXY_ACCESS_DENIED": .xksProxyAccessDenied
            case "XKS_PROXY_NOT_REACHABLE": .xksProxyNotReachable
            case "XKS_VPC_ENDPOINT_SERVICE_NOT_FOUND": .xksVpcEndpointServiceNotFound
            case "XKS_PROXY_INVALID_RESPONSE": .xksProxyInvalidResponse
            case "XKS_PROXY_INVALID_CONFIGURATION": .xksProxyInvalidConfiguration
            case "XKS_VPC_ENDPOINT_SERVICE_INVALID_CONFIGURATION": .xksVpcEndpointServiceInvalidConfiguration
            case "XKS_PROXY_TIMED_OUT": .xksProxyTimedOut
            case "XKS_PROXY_INVALID_TLS_CONFIGURATION": .xksProxyInvalidTlsConfiguration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalidCredentials: "INVALID_CREDENTIALS"
        case .clusterNotFound: "CLUSTER_NOT_FOUND"
        case .networkErrors: "NETWORK_ERRORS"
        case .internalError: "INTERNAL_ERROR"
        case .insufficientCloudhsmHsms: "INSUFFICIENT_CLOUDHSM_HSMS"
        case .userLockedOut: "USER_LOCKED_OUT"
        case .userNotFound: "USER_NOT_FOUND"
        case .userLoggedIn: "USER_LOGGED_IN"
        case .subnetNotFound: "SUBNET_NOT_FOUND"
        case .insufficientFreeAddressesInSubnet: "INSUFFICIENT_FREE_ADDRESSES_IN_SUBNET"
        case .xksProxyAccessDenied: "XKS_PROXY_ACCESS_DENIED"
        case .xksProxyNotReachable: "XKS_PROXY_NOT_REACHABLE"
        case .xksVpcEndpointServiceNotFound: "XKS_VPC_ENDPOINT_SERVICE_NOT_FOUND"
        case .xksProxyInvalidResponse: "XKS_PROXY_INVALID_RESPONSE"
        case .xksProxyInvalidConfiguration: "XKS_PROXY_INVALID_CONFIGURATION"
        case .xksVpcEndpointServiceInvalidConfiguration: "XKS_VPC_ENDPOINT_SERVICE_INVALID_CONFIGURATION"
        case .xksProxyTimedOut: "XKS_PROXY_TIMED_OUT"
        case .xksProxyInvalidTlsConfiguration: "XKS_PROXY_INVALID_TLS_CONFIGURATION"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.CustomKeyStoresListEntry.CustomKeyStoreType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWS_CLOUDHSM": .awsCloudhsm
            case "EXTERNAL_KEY_STORE": .externalKeyStore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awsCloudhsm: "AWS_CLOUDHSM"
        case .externalKeyStore: "EXTERNAL_KEY_STORE"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.CustomKeyStoresListEntry {
    public enum ConnectionState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connected
        case connecting
        case failed
        case disconnected
        case disconnecting
        case other(String)
    }
}

extension Amazon.KMS.CustomKeyStoresListEntry {
    public enum ConnectionErrorCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidCredentials
        case clusterNotFound
        case networkErrors
        case internalError
        case insufficientCloudhsmHsms
        case userLockedOut
        case userNotFound
        case userLoggedIn
        case subnetNotFound
        case insufficientFreeAddressesInSubnet
        case xksProxyAccessDenied
        case xksProxyNotReachable
        case xksVpcEndpointServiceNotFound
        case xksProxyInvalidResponse
        case xksProxyInvalidConfiguration
        case xksVpcEndpointServiceInvalidConfiguration
        case xksProxyTimedOut
        case xksProxyInvalidTlsConfiguration
        case other(String)
    }
}

extension Amazon.KMS.CustomKeyStoresListEntry {
    public enum CustomKeyStoreType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awsCloudhsm
        case externalKeyStore
        case other(String)
    }
}
