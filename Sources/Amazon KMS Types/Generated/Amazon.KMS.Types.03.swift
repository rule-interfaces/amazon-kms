import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCustomKeyStoreResponse: Hashable, Sendable, JSON.Coded {
        @Named("CustomKeyStoreId")
        public var customKeyStoreId: String?

        public init(customKeyStoreId: String? = nil) {
            self.customKeyStoreId = customKeyStoreId
        }
    }
}
