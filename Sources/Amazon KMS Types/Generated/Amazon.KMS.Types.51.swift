import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XksProxyConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("Connectivity")
        public var connectivity: Amazon.KMS.XksProxyConfiguration.Connectivity?
        @Named("AccessKeyId")
        public var accessKeyId: String?
        @Named("UriEndpoint")
        public var uriEndpoint: String?
        @Named("UriPath")
        public var uriPath: String?
        @Named("VpcEndpointServiceName")
        public var vpcEndpointServiceName: String?
        @Named("VpcEndpointServiceOwner")
        public var vpcEndpointServiceOwner: String?

        public init(
            connectivity: Amazon.KMS.XksProxyConfiguration.Connectivity? = nil,
            accessKeyId: String? = nil,
            uriEndpoint: String? = nil,
            uriPath: String? = nil,
            vpcEndpointServiceName: String? = nil,
            vpcEndpointServiceOwner: String? = nil
        ) {
            self.connectivity = connectivity
            self.accessKeyId = accessKeyId
            self.uriEndpoint = uriEndpoint
            self.uriPath = uriPath
            self.vpcEndpointServiceName = vpcEndpointServiceName
            self.vpcEndpointServiceOwner = vpcEndpointServiceOwner
        }
    }
}

extension Amazon.KMS.XksProxyConfiguration.Connectivity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PUBLIC_ENDPOINT": .publicEndpoint
            case "VPC_ENDPOINT_SERVICE": .vpcEndpointService
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .publicEndpoint: "PUBLIC_ENDPOINT"
        case .vpcEndpointService: "VPC_ENDPOINT_SERVICE"
        case .other(let value): value
        }
    }
}

extension Amazon.KMS.XksProxyConfiguration {
    public enum Connectivity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case publicEndpoint
        case vpcEndpointService
        case other(String)
    }
}

extension Amazon.KMS.XksProxyConfiguration: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "connectivity": connectivity as Any,
                "accessKeyId": accessKeyId.map { _ in "hidden" } as Any,
                "uriEndpoint": uriEndpoint as Any,
                "uriPath": uriPath as Any,
                "vpcEndpointServiceName": vpcEndpointServiceName as Any,
                "vpcEndpointServiceOwner": vpcEndpointServiceOwner as Any,
            ],
            displayStyle: .struct
        )
    }
}
