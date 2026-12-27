import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XksKeyConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
