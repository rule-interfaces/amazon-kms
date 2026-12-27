import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.KMS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteImportedKeyMaterialResponse: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String?
        @Named("KeyMaterialId")
        public var keyMaterialId: String?

        public init(keyId: String? = nil, keyMaterialId: String? = nil) {
            self.keyId = keyId
            self.keyMaterialId = keyMaterialId
        }
    }
}
