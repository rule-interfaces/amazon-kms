import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiRegionKey: Hashable, Sendable, JSON.Coded {
        @Named("Arn")
        public var arn: String?
        @Named("Region")
        public var region: String?

        public init(arn: String? = nil, region: String? = nil) {
            self.arn = arn
            self.region = region
        }
    }
}
