public import Amazon_KMS_Types
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension AmazonKMSContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            func cancelKeyDeletion(_ request: AmazonKMSContracts.API.Request.CancelKeyDeletion) async throws(Amazon.KMS.Failure) -> Amazon.KMS.CancelKeyDeletionResponse
            func connectCustomKeyStore(_ request: AmazonKMSContracts.API.Request.ConnectCustomKeyStore) async throws(Amazon.KMS.Failure)
            func createAlias(_ request: AmazonKMSContracts.API.Request.CreateAlias) async throws(Amazon.KMS.Failure)
            func createCustomKeyStore(_ request: AmazonKMSContracts.API.Request.CreateCustomKeyStore) async throws(Amazon.KMS.Failure) -> Amazon.KMS.CreateCustomKeyStoreResponse
            func createGrant(_ request: AmazonKMSContracts.API.Request.CreateGrant) async throws(Amazon.KMS.Failure) -> Amazon.KMS.CreateGrantResponse
            func createKey(_ request: AmazonKMSContracts.API.Request.CreateKey) async throws(Amazon.KMS.Failure) -> Amazon.KMS.CreateKeyResponse
            func decapsulate(_ request: AmazonKMSContracts.API.Request.Decapsulate) async throws(Amazon.KMS.Failure) -> Amazon.KMS.DecapsulateResponse
            func decrypt(_ request: AmazonKMSContracts.API.Request.Decrypt) async throws(Amazon.KMS.Failure) -> Amazon.KMS.DecryptResponse
            func deleteAlias(_ request: AmazonKMSContracts.API.Request.DeleteAlias) async throws(Amazon.KMS.Failure)
            func deleteCustomKeyStore(_ request: AmazonKMSContracts.API.Request.DeleteCustomKeyStore) async throws(Amazon.KMS.Failure)
            func deleteImportedKeyMaterial(_ request: AmazonKMSContracts.API.Request.DeleteImportedKeyMaterial) async throws(Amazon.KMS.Failure) -> Amazon.KMS.DeleteImportedKeyMaterialResponse
            func deriveSharedSecret(_ request: AmazonKMSContracts.API.Request.DeriveSharedSecret) async throws(Amazon.KMS.Failure) -> Amazon.KMS.DeriveSharedSecretResponse
            func describeCustomKeyStores(_ request: AmazonKMSContracts.API.Request.DescribeCustomKeyStores) async throws(Amazon.KMS.Failure) -> Amazon.KMS.DescribeCustomKeyStoresResponse
            func describeKey(_ request: AmazonKMSContracts.API.Request.DescribeKey) async throws(Amazon.KMS.Failure) -> Amazon.KMS.DescribeKeyResponse
            func disableKey(_ request: AmazonKMSContracts.API.Request.DisableKey) async throws(Amazon.KMS.Failure)
            func disableKeyRotation(_ request: AmazonKMSContracts.API.Request.DisableKeyRotation) async throws(Amazon.KMS.Failure)
            func disconnectCustomKeyStore(_ request: AmazonKMSContracts.API.Request.DisconnectCustomKeyStore) async throws(Amazon.KMS.Failure)
            func enableKey(_ request: AmazonKMSContracts.API.Request.EnableKey) async throws(Amazon.KMS.Failure)
            func enableKeyRotation(_ request: AmazonKMSContracts.API.Request.EnableKeyRotation) async throws(Amazon.KMS.Failure)
            func encapsulate(_ request: AmazonKMSContracts.API.Request.Encapsulate) async throws(Amazon.KMS.Failure) -> Amazon.KMS.EncapsulateResponse
            func encrypt(_ request: AmazonKMSContracts.API.Request.Encrypt) async throws(Amazon.KMS.Failure) -> Amazon.KMS.EncryptResponse
            func generateDataKey(_ request: AmazonKMSContracts.API.Request.GenerateDataKey) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GenerateDataKeyResponse
            func generateDataKeyPair(_ request: AmazonKMSContracts.API.Request.GenerateDataKeyPair) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GenerateDataKeyPairResponse
            func generateDataKeyPairWithoutPlaintext(
                _ request: AmazonKMSContracts.API.Request.GenerateDataKeyPairWithoutPlaintext
            ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GenerateDataKeyPairWithoutPlaintextResponse
            func generateDataKeyWithoutPlaintext(
                _ request: AmazonKMSContracts.API.Request.GenerateDataKeyWithoutPlaintext
            ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GenerateDataKeyWithoutPlaintextResponse
            func generateMac(_ request: AmazonKMSContracts.API.Request.GenerateMac) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GenerateMacResponse
            func generateRandom(_ request: AmazonKMSContracts.API.Request.GenerateRandom) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GenerateRandomResponse
            func getKeyLastUsage(_ request: AmazonKMSContracts.API.Request.GetKeyLastUsage) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GetKeyLastUsageResponse
            func getKeyPolicy(_ request: AmazonKMSContracts.API.Request.GetKeyPolicy) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GetKeyPolicyResponse
            func getKeyRotationStatus(_ request: AmazonKMSContracts.API.Request.GetKeyRotationStatus) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GetKeyRotationStatusResponse
            func getParametersForImport(_ request: AmazonKMSContracts.API.Request.GetParametersForImport) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GetParametersForImportResponse
            func getPublicKey(_ request: AmazonKMSContracts.API.Request.GetPublicKey) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GetPublicKeyResponse
            func importKeyMaterial(_ request: AmazonKMSContracts.API.Request.ImportKeyMaterial) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ImportKeyMaterialResponse
            func listAliases(_ request: AmazonKMSContracts.API.Request.ListAliases) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ListAliasesResponse
            func listGrants(_ request: AmazonKMSContracts.API.Request.ListGrants) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ListGrantsResponse
            func listKeyPolicies(_ request: AmazonKMSContracts.API.Request.ListKeyPolicies) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ListKeyPoliciesResponse
            func listKeyRotations(_ request: AmazonKMSContracts.API.Request.ListKeyRotations) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ListKeyRotationsResponse
            func listKeys(_ request: AmazonKMSContracts.API.Request.ListKeys) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ListKeysResponse
            func listResourceTags(_ request: AmazonKMSContracts.API.Request.ListResourceTags) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ListResourceTagsResponse
            func listRetirableGrants(_ request: AmazonKMSContracts.API.Request.ListRetirableGrants) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ListGrantsResponse
            func putKeyPolicy(_ request: AmazonKMSContracts.API.Request.PutKeyPolicy) async throws(Amazon.KMS.Failure)
            func reEncrypt(_ request: AmazonKMSContracts.API.Request.ReEncrypt) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ReEncryptResponse
            func replicateKey(_ request: AmazonKMSContracts.API.Request.ReplicateKey) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ReplicateKeyResponse
            func retireGrant(_ request: AmazonKMSContracts.API.Request.RetireGrant) async throws(Amazon.KMS.Failure)
            func revokeGrant(_ request: AmazonKMSContracts.API.Request.RevokeGrant) async throws(Amazon.KMS.Failure)
            func rotateKeyOnDemand(_ request: AmazonKMSContracts.API.Request.RotateKeyOnDemand) async throws(Amazon.KMS.Failure) -> Amazon.KMS.RotateKeyOnDemandResponse
            func scheduleKeyDeletion(_ request: AmazonKMSContracts.API.Request.ScheduleKeyDeletion) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ScheduleKeyDeletionResponse
            func sign(_ request: AmazonKMSContracts.API.Request.Sign) async throws(Amazon.KMS.Failure) -> Amazon.KMS.SignResponse
            func tagResource(_ request: AmazonKMSContracts.API.Request.TagResource) async throws(Amazon.KMS.Failure)
            func untagResource(_ request: AmazonKMSContracts.API.Request.UntagResource) async throws(Amazon.KMS.Failure)
            func updateAlias(_ request: AmazonKMSContracts.API.Request.UpdateAlias) async throws(Amazon.KMS.Failure)
            func updateCustomKeyStore(_ request: AmazonKMSContracts.API.Request.UpdateCustomKeyStore) async throws(Amazon.KMS.Failure)
            func updateKeyDescription(_ request: AmazonKMSContracts.API.Request.UpdateKeyDescription) async throws(Amazon.KMS.Failure)
            func updatePrimaryRegion(_ request: AmazonKMSContracts.API.Request.UpdatePrimaryRegion) async throws(Amazon.KMS.Failure)
            func verify(_ request: AmazonKMSContracts.API.Request.Verify) async throws(Amazon.KMS.Failure) -> Amazon.KMS.VerifyResponse
            func verifyMac(_ request: AmazonKMSContracts.API.Request.VerifyMac) async throws(Amazon.KMS.Failure) -> Amazon.KMS.VerifyMacResponse
        }
    }
}

extension AmazonKMSContracts.API: HTTP.Interface {}

extension AmazonKMSContracts.API.CancelKeyDeletion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.CancelKeyDeletion"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.CancelKeyDeletion.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.ConnectCustomKeyStore: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.ConnectCustomKeyStore"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.ConnectCustomKeyStore.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.CreateAlias: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.CreateAlias"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.CreateAlias.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.CreateCustomKeyStore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.CreateCustomKeyStore"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.CreateCustomKeyStore.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.CreateGrant: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.CreateGrant"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.CreateGrant.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.CreateKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.CreateKey"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.CreateKey.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.Decapsulate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.Decapsulate"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.Decapsulate.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.Decrypt: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.Decrypt"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.Decrypt.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.DeleteAlias: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.DeleteAlias"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.DeleteAlias.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.DeleteCustomKeyStore: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.DeleteCustomKeyStore"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.DeleteCustomKeyStore.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.DeleteImportedKeyMaterial: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.DeleteImportedKeyMaterial"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.DeleteImportedKeyMaterial.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.DeriveSharedSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.DeriveSharedSecret"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.DeriveSharedSecret.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.DescribeCustomKeyStores: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.DescribeCustomKeyStores"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.DescribeCustomKeyStores.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.DescribeKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.DescribeKey"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.DescribeKey.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.DisableKey: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.DisableKey"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.DisableKey.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.DisableKeyRotation: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.DisableKeyRotation"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.DisableKeyRotation.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.DisconnectCustomKeyStore: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.DisconnectCustomKeyStore"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.DisconnectCustomKeyStore.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.EnableKey: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.EnableKey"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.EnableKey.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.EnableKeyRotation: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.EnableKeyRotation"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.EnableKeyRotation.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.Encapsulate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.Encapsulate"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.Encapsulate.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.Encrypt: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.Encrypt"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.Encrypt.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.GenerateDataKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.GenerateDataKey"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.GenerateDataKey.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.GenerateDataKeyPair: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.GenerateDataKeyPair"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.GenerateDataKeyPair.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.GenerateDataKeyPairWithoutPlaintext: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.GenerateDataKeyPairWithoutPlaintext"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.GenerateDataKeyPairWithoutPlaintext.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.GenerateDataKeyWithoutPlaintext: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.GenerateDataKeyWithoutPlaintext"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.GenerateDataKeyWithoutPlaintext.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.GenerateMac: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.GenerateMac"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.GenerateMac.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.GenerateRandom: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.GenerateRandom"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.GenerateRandom.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.GetKeyLastUsage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.GetKeyLastUsage"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.GetKeyLastUsage.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.GetKeyPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.GetKeyPolicy"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.GetKeyPolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.GetKeyRotationStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.GetKeyRotationStatus"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.GetKeyRotationStatus.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.GetParametersForImport: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.GetParametersForImport"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.GetParametersForImport.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.GetPublicKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.GetPublicKey"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.GetPublicKey.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.ImportKeyMaterial: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.ImportKeyMaterial"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.ImportKeyMaterial.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.ListAliases: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.ListAliases"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.ListAliases.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.ListGrants: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.ListGrants"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.ListGrants.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.ListKeyPolicies: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.ListKeyPolicies"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.ListKeyPolicies.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.ListKeyRotations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.ListKeyRotations"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.ListKeyRotations.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.ListKeys: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.ListKeys"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.ListKeys.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.ListResourceTags: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.ListResourceTags"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.ListResourceTags.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.ListRetirableGrants: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.ListRetirableGrants"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.ListRetirableGrants.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.PutKeyPolicy: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.PutKeyPolicy"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.PutKeyPolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.ReEncrypt: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.ReEncrypt"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.ReEncrypt.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.ReplicateKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.ReplicateKey"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.ReplicateKey.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.RetireGrant: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.RetireGrant"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.RetireGrant.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.RevokeGrant: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.RevokeGrant"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.RevokeGrant.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.RotateKeyOnDemand: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.RotateKeyOnDemand"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.RotateKeyOnDemand.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.ScheduleKeyDeletion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.ScheduleKeyDeletion"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.ScheduleKeyDeletion.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.Sign: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.Sign"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.Sign.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.TagResource: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.TagResource"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.TagResource.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.UntagResource: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.UntagResource"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.UntagResource.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.UpdateAlias: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.UpdateAlias"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.UpdateAlias.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.UpdateCustomKeyStore: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.UpdateCustomKeyStore"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.UpdateCustomKeyStore.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.UpdateKeyDescription: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.UpdateKeyDescription"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.UpdateKeyDescription.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.UpdatePrimaryRegion: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.UpdatePrimaryRegion"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.UpdatePrimaryRegion.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.Verify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.Verify"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.Verify.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API.VerifyMac: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "TrentService.VerifyMac"))
        HTTP.Body.json(AmazonKMSContracts.API.Request.VerifyMac.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonKMSContracts.API {
    public enum Request {}
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelKeyDeletion: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String

        public init(keyId: String) {
            self.keyId = keyId
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectCustomKeyStore: Hashable, Sendable, JSON.Coded {
        @Named("CustomKeyStoreId")
        public var customKeyStoreId: String

        public init(customKeyStoreId: String) {
            self.customKeyStoreId = customKeyStoreId
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAlias: Hashable, Sendable, JSON.Coded {
        @Named("AliasName")
        public var aliasName: String
        @Named("TargetKeyId")
        public var targetKeyId: String

        public init(aliasName: String, targetKeyId: String) {
            self.aliasName = aliasName
            self.targetKeyId = targetKeyId
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCustomKeyStore: Hashable, Sendable, JSON.Coded {
        @Named("CustomKeyStoreName")
        public var customKeyStoreName: String
        @Named("CloudHsmClusterId")
        public var cloudHsmClusterId: String?
        @Named("TrustAnchorCertificate")
        public var trustAnchorCertificate: String?
        @Named("KeyStorePassword")
        public var keyStorePassword: String?
        @Named("CustomKeyStoreType")
        public var customKeyStoreType: AmazonKMSContracts.API.Request.CreateCustomKeyStore.CustomKeyStoreType?
        @Named("XksProxyUriEndpoint")
        public var xksProxyUriEndpoint: String?
        @Named("XksProxyUriPath")
        public var xksProxyUriPath: String?
        @Named("XksProxyVpcEndpointServiceName")
        public var xksProxyVpcEndpointServiceName: String?
        @Named("XksProxyVpcEndpointServiceOwner")
        public var xksProxyVpcEndpointServiceOwner: String?
        @Named("XksProxyAuthenticationCredential")
        public var xksProxyAuthenticationCredential: Amazon.KMS.XksProxyAuthenticationCredential?
        @Named("XksProxyConnectivity")
        public var xksProxyConnectivity: AmazonKMSContracts.API.Request.CreateCustomKeyStore.XksProxyConnectivity?

        public init(
            customKeyStoreName: String,
            cloudHsmClusterId: String? = nil,
            trustAnchorCertificate: String? = nil,
            keyStorePassword: String? = nil,
            customKeyStoreType: AmazonKMSContracts.API.Request.CreateCustomKeyStore.CustomKeyStoreType? = nil,
            xksProxyUriEndpoint: String? = nil,
            xksProxyUriPath: String? = nil,
            xksProxyVpcEndpointServiceName: String? = nil,
            xksProxyVpcEndpointServiceOwner: String? = nil,
            xksProxyAuthenticationCredential: Amazon.KMS.XksProxyAuthenticationCredential? = nil,
            xksProxyConnectivity: AmazonKMSContracts.API.Request.CreateCustomKeyStore.XksProxyConnectivity? = nil
        ) {
            self.customKeyStoreName = customKeyStoreName
            self.cloudHsmClusterId = cloudHsmClusterId
            self.trustAnchorCertificate = trustAnchorCertificate
            self.keyStorePassword = keyStorePassword
            self.customKeyStoreType = customKeyStoreType
            self.xksProxyUriEndpoint = xksProxyUriEndpoint
            self.xksProxyUriPath = xksProxyUriPath
            self.xksProxyVpcEndpointServiceName = xksProxyVpcEndpointServiceName
            self.xksProxyVpcEndpointServiceOwner = xksProxyVpcEndpointServiceOwner
            self.xksProxyAuthenticationCredential = xksProxyAuthenticationCredential
            self.xksProxyConnectivity = xksProxyConnectivity
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateGrant: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("Operations")
        public var operations: [AmazonKMSContracts.API.Request.CreateGrant.Operations]
        @Named("GranteePrincipal")
        public var granteePrincipal: String?
        @Named("RetiringPrincipal")
        public var retiringPrincipal: String?
        @Named("Constraints")
        public var constraints: Amazon.KMS.GrantConstraints?
        @Named("GrantTokens")
        public var grantTokens: [String]?
        @Named("Name")
        public var name: String?
        @Named("DryRun")
        public var dryRun: Bool?
        @Named("GranteeServicePrincipal")
        public var granteeServicePrincipal: String?
        @Named("RetiringServicePrincipal")
        public var retiringServicePrincipal: String?

        public init(
            keyId: String,
            operations: [AmazonKMSContracts.API.Request.CreateGrant.Operations],
            granteePrincipal: String? = nil,
            retiringPrincipal: String? = nil,
            constraints: Amazon.KMS.GrantConstraints? = nil,
            grantTokens: [String]? = nil,
            name: String? = nil,
            dryRun: Bool? = nil,
            granteeServicePrincipal: String? = nil,
            retiringServicePrincipal: String? = nil
        ) {
            self.keyId = keyId
            self.operations = operations
            self.granteePrincipal = granteePrincipal
            self.retiringPrincipal = retiringPrincipal
            self.constraints = constraints
            self.grantTokens = grantTokens
            self.name = name
            self.dryRun = dryRun
            self.granteeServicePrincipal = granteeServicePrincipal
            self.retiringServicePrincipal = retiringServicePrincipal
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateKey: Hashable, Sendable, JSON.Coded {
        @Named("Policy")
        public var policy: String?
        @Named("Description")
        public var description: String?
        @Named("KeyUsage")
        public var keyUsage: AmazonKMSContracts.API.Request.CreateKey.KeyUsage?
        @Named("CustomerMasterKeySpec")
        public var customerMasterKeySpec: AmazonKMSContracts.API.Request.CreateKey.CustomerMasterKeySpec?
        @Named("KeySpec")
        public var keySpec: AmazonKMSContracts.API.Request.CreateKey.KeySpec?
        @Named("Origin")
        public var origin: AmazonKMSContracts.API.Request.CreateKey.Origin?
        @Named("CustomKeyStoreId")
        public var customKeyStoreId: String?
        @Named("BypassPolicyLockoutSafetyCheck")
        public var bypassPolicyLockoutSafetyCheck: Bool?
        @Named("Tags")
        public var tags: [Amazon.KMS.Tag]?
        @Named("MultiRegion")
        public var multiRegion: Bool?
        @Named("XksKeyId")
        public var xksKeyId: String?

        public init(
            policy: String? = nil,
            description: String? = nil,
            keyUsage: AmazonKMSContracts.API.Request.CreateKey.KeyUsage? = nil,
            customerMasterKeySpec: AmazonKMSContracts.API.Request.CreateKey.CustomerMasterKeySpec? = nil,
            keySpec: AmazonKMSContracts.API.Request.CreateKey.KeySpec? = nil,
            origin: AmazonKMSContracts.API.Request.CreateKey.Origin? = nil,
            customKeyStoreId: String? = nil,
            bypassPolicyLockoutSafetyCheck: Bool? = nil,
            tags: [Amazon.KMS.Tag]? = nil,
            multiRegion: Bool? = nil,
            xksKeyId: String? = nil
        ) {
            self.policy = policy
            self.description = description
            self.keyUsage = keyUsage
            self.customerMasterKeySpec = customerMasterKeySpec
            self.keySpec = keySpec
            self.origin = origin
            self.customKeyStoreId = customKeyStoreId
            self.bypassPolicyLockoutSafetyCheck = bypassPolicyLockoutSafetyCheck
            self.tags = tags
            self.multiRegion = multiRegion
            self.xksKeyId = xksKeyId
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Decapsulate: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("SharedSecretCiphertextBlob")
        public var sharedSecretCiphertextBlob: IETF.RFC.`4648`.Base64.Bytes
        @Named("EncapsulationAlgorithm")
        public let encapsulationAlgorithm: AmazonKMSContracts.API.Request.Decapsulate.EncapsulationAlgorithm
        @Named("GrantTokens")
        public var grantTokens: [String]?
        @Named("DryRun")
        public var dryRun: Bool?

        public init(keyId: String, sharedSecretCiphertextBlob: IETF.RFC.`4648`.Base64.Bytes, grantTokens: [String]? = nil, dryRun: Bool? = nil) {
            self.keyId = keyId
            self.sharedSecretCiphertextBlob = sharedSecretCiphertextBlob
            self.grantTokens = grantTokens
            self.dryRun = dryRun
            self.encapsulationAlgorithm = .mlKem
        }

        private init(
            keyId: String,
            sharedSecretCiphertextBlob: IETF.RFC.`4648`.Base64.Bytes,
            encapsulationAlgorithm: AmazonKMSContracts.API.Request.Decapsulate.EncapsulationAlgorithm,
            grantTokens: [String]?,
            dryRun: Bool?
        ) {
            self.keyId = keyId
            self.sharedSecretCiphertextBlob = sharedSecretCiphertextBlob
            self.encapsulationAlgorithm = encapsulationAlgorithm
            self.grantTokens = grantTokens
            self.dryRun = dryRun
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Decrypt: Hashable, Sendable, JSON.Coded {
        @Named("CiphertextBlob")
        public var ciphertextBlob: IETF.RFC.`4648`.Base64.Bytes?
        @Named("EncryptionContext")
        public var encryptionContext: [String: String]?
        @Named("GrantTokens")
        public var grantTokens: [String]?
        @Named("KeyId")
        public var keyId: String?
        @Named("EncryptionAlgorithm")
        public var encryptionAlgorithm: AmazonKMSContracts.API.Request.Decrypt.EncryptionAlgorithm?
        @Named("Recipient")
        public var recipient: Amazon.KMS.RecipientInfo?
        @Named("DryRun")
        public var dryRun: Bool?
        @Named("DryRunModifiers")
        public var dryRunModifiers: [String]?

        public init(
            ciphertextBlob: IETF.RFC.`4648`.Base64.Bytes? = nil,
            encryptionContext: [String: String]? = nil,
            grantTokens: [String]? = nil,
            keyId: String? = nil,
            encryptionAlgorithm: AmazonKMSContracts.API.Request.Decrypt.EncryptionAlgorithm? = nil,
            recipient: Amazon.KMS.RecipientInfo? = nil,
            dryRun: Bool? = nil,
            dryRunModifiers: [String]? = nil
        ) {
            self.ciphertextBlob = ciphertextBlob
            self.encryptionContext = encryptionContext
            self.grantTokens = grantTokens
            self.keyId = keyId
            self.encryptionAlgorithm = encryptionAlgorithm
            self.recipient = recipient
            self.dryRun = dryRun
            self.dryRunModifiers = dryRunModifiers
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAlias: Hashable, Sendable, JSON.Coded {
        @Named("AliasName")
        public var aliasName: String

        public init(aliasName: String) {
            self.aliasName = aliasName
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteCustomKeyStore: Hashable, Sendable, JSON.Coded {
        @Named("CustomKeyStoreId")
        public var customKeyStoreId: String

        public init(customKeyStoreId: String) {
            self.customKeyStoreId = customKeyStoreId
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteImportedKeyMaterial: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("KeyMaterialId")
        public var keyMaterialId: String?

        public init(keyId: String, keyMaterialId: String? = nil) {
            self.keyId = keyId
            self.keyMaterialId = keyMaterialId
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeriveSharedSecret: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("KeyAgreementAlgorithm")
        public let keyAgreementAlgorithm: AmazonKMSContracts.API.Request.DeriveSharedSecret.KeyAgreementAlgorithm
        @Named("PublicKey")
        public var publicKey: IETF.RFC.`4648`.Base64.Bytes
        @Named("GrantTokens")
        public var grantTokens: [String]?
        @Named("DryRun")
        public var dryRun: Bool?
        @Named("Recipient")
        public var recipient: Amazon.KMS.RecipientInfo?

        public init(keyId: String, publicKey: IETF.RFC.`4648`.Base64.Bytes, grantTokens: [String]? = nil, dryRun: Bool? = nil, recipient: Amazon.KMS.RecipientInfo? = nil) {
            self.keyId = keyId
            self.publicKey = publicKey
            self.grantTokens = grantTokens
            self.dryRun = dryRun
            self.recipient = recipient
            self.keyAgreementAlgorithm = .ecdh
        }

        private init(
            keyId: String,
            keyAgreementAlgorithm: AmazonKMSContracts.API.Request.DeriveSharedSecret.KeyAgreementAlgorithm,
            publicKey: IETF.RFC.`4648`.Base64.Bytes,
            grantTokens: [String]?,
            dryRun: Bool?,
            recipient: Amazon.KMS.RecipientInfo?
        ) {
            self.keyId = keyId
            self.keyAgreementAlgorithm = keyAgreementAlgorithm
            self.publicKey = publicKey
            self.grantTokens = grantTokens
            self.dryRun = dryRun
            self.recipient = recipient
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeCustomKeyStores: Hashable, Sendable, JSON.Coded {
        @Named("CustomKeyStoreId")
        public var customKeyStoreId: String?
        @Named("CustomKeyStoreName")
        public var customKeyStoreName: String?
        @Named("Limit")
        public var limit: Int32?
        @Named("Marker")
        public var marker: String?

        public init(customKeyStoreId: String? = nil, customKeyStoreName: String? = nil, limit: Int32? = nil, marker: String? = nil) {
            self.customKeyStoreId = customKeyStoreId
            self.customKeyStoreName = customKeyStoreName
            self.limit = limit
            self.marker = marker
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeKey: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("GrantTokens")
        public var grantTokens: [String]?

        public init(keyId: String, grantTokens: [String]? = nil) {
            self.keyId = keyId
            self.grantTokens = grantTokens
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisableKey: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String

        public init(keyId: String) {
            self.keyId = keyId
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisableKeyRotation: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String

        public init(keyId: String) {
            self.keyId = keyId
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisconnectCustomKeyStore: Hashable, Sendable, JSON.Coded {
        @Named("CustomKeyStoreId")
        public var customKeyStoreId: String

        public init(customKeyStoreId: String) {
            self.customKeyStoreId = customKeyStoreId
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnableKey: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String

        public init(keyId: String) {
            self.keyId = keyId
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnableKeyRotation: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("RotationPeriodInDays")
        public var rotationPeriodInDays: Int32?

        public init(keyId: String, rotationPeriodInDays: Int32? = nil) {
            self.keyId = keyId
            self.rotationPeriodInDays = rotationPeriodInDays
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Encapsulate: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("EncapsulationAlgorithm")
        public let encapsulationAlgorithm: AmazonKMSContracts.API.Request.Encapsulate.EncapsulationAlgorithm
        @Named("GrantTokens")
        public var grantTokens: [String]?
        @Named("DryRun")
        public var dryRun: Bool?

        public init(keyId: String, grantTokens: [String]? = nil, dryRun: Bool? = nil) {
            self.keyId = keyId
            self.grantTokens = grantTokens
            self.dryRun = dryRun
            self.encapsulationAlgorithm = .mlKem
        }

        private init(keyId: String, encapsulationAlgorithm: AmazonKMSContracts.API.Request.Encapsulate.EncapsulationAlgorithm, grantTokens: [String]?, dryRun: Bool?) {
            self.keyId = keyId
            self.encapsulationAlgorithm = encapsulationAlgorithm
            self.grantTokens = grantTokens
            self.dryRun = dryRun
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Encrypt: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("Plaintext")
        public var plaintext: IETF.RFC.`4648`.Base64.Bytes
        @Named("EncryptionContext")
        public var encryptionContext: [String: String]?
        @Named("GrantTokens")
        public var grantTokens: [String]?
        @Named("EncryptionAlgorithm")
        public var encryptionAlgorithm: AmazonKMSContracts.API.Request.Encrypt.EncryptionAlgorithm?
        @Named("DryRun")
        public var dryRun: Bool?

        public init(
            keyId: String,
            plaintext: IETF.RFC.`4648`.Base64.Bytes,
            encryptionContext: [String: String]? = nil,
            grantTokens: [String]? = nil,
            encryptionAlgorithm: AmazonKMSContracts.API.Request.Encrypt.EncryptionAlgorithm? = nil,
            dryRun: Bool? = nil
        ) {
            self.keyId = keyId
            self.plaintext = plaintext
            self.encryptionContext = encryptionContext
            self.grantTokens = grantTokens
            self.encryptionAlgorithm = encryptionAlgorithm
            self.dryRun = dryRun
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateDataKey: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("EncryptionContext")
        public var encryptionContext: [String: String]?
        @Named("NumberOfBytes")
        public var numberOfBytes: Int32?
        @Named("KeySpec")
        public var keySpec: AmazonKMSContracts.API.Request.GenerateDataKey.KeySpec?
        @Named("GrantTokens")
        public var grantTokens: [String]?
        @Named("Recipient")
        public var recipient: Amazon.KMS.RecipientInfo?
        @Named("DryRun")
        public var dryRun: Bool?

        public init(
            keyId: String,
            encryptionContext: [String: String]? = nil,
            numberOfBytes: Int32? = nil,
            keySpec: AmazonKMSContracts.API.Request.GenerateDataKey.KeySpec? = nil,
            grantTokens: [String]? = nil,
            recipient: Amazon.KMS.RecipientInfo? = nil,
            dryRun: Bool? = nil
        ) {
            self.keyId = keyId
            self.encryptionContext = encryptionContext
            self.numberOfBytes = numberOfBytes
            self.keySpec = keySpec
            self.grantTokens = grantTokens
            self.recipient = recipient
            self.dryRun = dryRun
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateDataKeyPair: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("KeyPairSpec")
        public var keyPairSpec: AmazonKMSContracts.API.Request.GenerateDataKeyPair.KeyPairSpec
        @Named("EncryptionContext")
        public var encryptionContext: [String: String]?
        @Named("GrantTokens")
        public var grantTokens: [String]?
        @Named("Recipient")
        public var recipient: Amazon.KMS.RecipientInfo?
        @Named("DryRun")
        public var dryRun: Bool?

        public init(
            keyId: String,
            keyPairSpec: AmazonKMSContracts.API.Request.GenerateDataKeyPair.KeyPairSpec,
            encryptionContext: [String: String]? = nil,
            grantTokens: [String]? = nil,
            recipient: Amazon.KMS.RecipientInfo? = nil,
            dryRun: Bool? = nil
        ) {
            self.keyId = keyId
            self.keyPairSpec = keyPairSpec
            self.encryptionContext = encryptionContext
            self.grantTokens = grantTokens
            self.recipient = recipient
            self.dryRun = dryRun
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateDataKeyPairWithoutPlaintext: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("KeyPairSpec")
        public var keyPairSpec: AmazonKMSContracts.API.Request.GenerateDataKeyPairWithoutPlaintext.KeyPairSpec
        @Named("EncryptionContext")
        public var encryptionContext: [String: String]?
        @Named("GrantTokens")
        public var grantTokens: [String]?
        @Named("DryRun")
        public var dryRun: Bool?

        public init(
            keyId: String,
            keyPairSpec: AmazonKMSContracts.API.Request.GenerateDataKeyPairWithoutPlaintext.KeyPairSpec,
            encryptionContext: [String: String]? = nil,
            grantTokens: [String]? = nil,
            dryRun: Bool? = nil
        ) {
            self.keyId = keyId
            self.keyPairSpec = keyPairSpec
            self.encryptionContext = encryptionContext
            self.grantTokens = grantTokens
            self.dryRun = dryRun
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateDataKeyWithoutPlaintext: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("EncryptionContext")
        public var encryptionContext: [String: String]?
        @Named("KeySpec")
        public var keySpec: AmazonKMSContracts.API.Request.GenerateDataKeyWithoutPlaintext.KeySpec?
        @Named("NumberOfBytes")
        public var numberOfBytes: Int32?
        @Named("GrantTokens")
        public var grantTokens: [String]?
        @Named("DryRun")
        public var dryRun: Bool?

        public init(
            keyId: String,
            encryptionContext: [String: String]? = nil,
            keySpec: AmazonKMSContracts.API.Request.GenerateDataKeyWithoutPlaintext.KeySpec? = nil,
            numberOfBytes: Int32? = nil,
            grantTokens: [String]? = nil,
            dryRun: Bool? = nil
        ) {
            self.keyId = keyId
            self.encryptionContext = encryptionContext
            self.keySpec = keySpec
            self.numberOfBytes = numberOfBytes
            self.grantTokens = grantTokens
            self.dryRun = dryRun
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateMac: Hashable, Sendable, JSON.Coded {
        @Named("Message")
        public var message: IETF.RFC.`4648`.Base64.Bytes
        @Named("KeyId")
        public var keyId: String
        @Named("MacAlgorithm")
        public var macAlgorithm: AmazonKMSContracts.API.Request.GenerateMac.MacAlgorithm
        @Named("GrantTokens")
        public var grantTokens: [String]?
        @Named("DryRun")
        public var dryRun: Bool?

        public init(message: IETF.RFC.`4648`.Base64.Bytes, keyId: String, macAlgorithm: AmazonKMSContracts.API.Request.GenerateMac.MacAlgorithm, grantTokens: [String]? = nil, dryRun: Bool? = nil) {
            self.message = message
            self.keyId = keyId
            self.macAlgorithm = macAlgorithm
            self.grantTokens = grantTokens
            self.dryRun = dryRun
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateRandom: Hashable, Sendable, JSON.Coded {
        @Named("NumberOfBytes")
        public var numberOfBytes: Int32?
        @Named("CustomKeyStoreId")
        public var customKeyStoreId: String?
        @Named("Recipient")
        public var recipient: Amazon.KMS.RecipientInfo?

        public init(numberOfBytes: Int32? = nil, customKeyStoreId: String? = nil, recipient: Amazon.KMS.RecipientInfo? = nil) {
            self.numberOfBytes = numberOfBytes
            self.customKeyStoreId = customKeyStoreId
            self.recipient = recipient
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetKeyLastUsage: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String

        public init(keyId: String) {
            self.keyId = keyId
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetKeyPolicy: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("PolicyName")
        public var policyName: String?

        public init(keyId: String, policyName: String? = nil) {
            self.keyId = keyId
            self.policyName = policyName
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetKeyRotationStatus: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String

        public init(keyId: String) {
            self.keyId = keyId
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetParametersForImport: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("WrappingAlgorithm")
        public var wrappingAlgorithm: AmazonKMSContracts.API.Request.GetParametersForImport.WrappingAlgorithm
        @Named("WrappingKeySpec")
        public var wrappingKeySpec: AmazonKMSContracts.API.Request.GetParametersForImport.WrappingKeySpec

        public init(
            keyId: String,
            wrappingAlgorithm: AmazonKMSContracts.API.Request.GetParametersForImport.WrappingAlgorithm,
            wrappingKeySpec: AmazonKMSContracts.API.Request.GetParametersForImport.WrappingKeySpec
        ) {
            self.keyId = keyId
            self.wrappingAlgorithm = wrappingAlgorithm
            self.wrappingKeySpec = wrappingKeySpec
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPublicKey: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("GrantTokens")
        public var grantTokens: [String]?

        public init(keyId: String, grantTokens: [String]? = nil) {
            self.keyId = keyId
            self.grantTokens = grantTokens
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportKeyMaterial: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("ImportToken")
        public var importToken: IETF.RFC.`4648`.Base64.Bytes
        @Named("EncryptedKeyMaterial")
        public var encryptedKeyMaterial: IETF.RFC.`4648`.Base64.Bytes
        @Named("ValidTo")
        public var validTo: Double?
        @Named("ExpirationModel")
        public var expirationModel: AmazonKMSContracts.API.Request.ImportKeyMaterial.ExpirationModel?
        @Named("ImportType")
        public var importType: AmazonKMSContracts.API.Request.ImportKeyMaterial.ImportType?
        @Named("KeyMaterialDescription")
        public var keyMaterialDescription: String?
        @Named("KeyMaterialId")
        public var keyMaterialId: String?

        public init(
            keyId: String,
            importToken: IETF.RFC.`4648`.Base64.Bytes,
            encryptedKeyMaterial: IETF.RFC.`4648`.Base64.Bytes,
            validTo: Double? = nil,
            expirationModel: AmazonKMSContracts.API.Request.ImportKeyMaterial.ExpirationModel? = nil,
            importType: AmazonKMSContracts.API.Request.ImportKeyMaterial.ImportType? = nil,
            keyMaterialDescription: String? = nil,
            keyMaterialId: String? = nil
        ) {
            self.keyId = keyId
            self.importToken = importToken
            self.encryptedKeyMaterial = encryptedKeyMaterial
            self.validTo = validTo
            self.expirationModel = expirationModel
            self.importType = importType
            self.keyMaterialDescription = keyMaterialDescription
            self.keyMaterialId = keyMaterialId
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAliases: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String?
        @Named("Limit")
        public var limit: Int32?
        @Named("Marker")
        public var marker: String?

        public init(keyId: String? = nil, limit: Int32? = nil, marker: String? = nil) {
            self.keyId = keyId
            self.limit = limit
            self.marker = marker
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListGrants: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("Limit")
        public var limit: Int32?
        @Named("Marker")
        public var marker: String?
        @Named("GrantId")
        public var grantId: String?
        @Named("GranteePrincipal")
        public var granteePrincipal: String?
        @Named("GranteeServicePrincipal")
        public var granteeServicePrincipal: String?

        public init(keyId: String, limit: Int32? = nil, marker: String? = nil, grantId: String? = nil, granteePrincipal: String? = nil, granteeServicePrincipal: String? = nil) {
            self.keyId = keyId
            self.limit = limit
            self.marker = marker
            self.grantId = grantId
            self.granteePrincipal = granteePrincipal
            self.granteeServicePrincipal = granteeServicePrincipal
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListKeyPolicies: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("Limit")
        public var limit: Int32?
        @Named("Marker")
        public var marker: String?

        public init(keyId: String, limit: Int32? = nil, marker: String? = nil) {
            self.keyId = keyId
            self.limit = limit
            self.marker = marker
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListKeyRotations: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("IncludeKeyMaterial")
        public var includeKeyMaterial: AmazonKMSContracts.API.Request.ListKeyRotations.IncludeKeyMaterial?
        @Named("Limit")
        public var limit: Int32?
        @Named("Marker")
        public var marker: String?

        public init(keyId: String, includeKeyMaterial: AmazonKMSContracts.API.Request.ListKeyRotations.IncludeKeyMaterial? = nil, limit: Int32? = nil, marker: String? = nil) {
            self.keyId = keyId
            self.includeKeyMaterial = includeKeyMaterial
            self.limit = limit
            self.marker = marker
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListKeys: Hashable, Sendable, JSON.Coded {
        @Named("Limit")
        public var limit: Int32?
        @Named("Marker")
        public var marker: String?
        @Named("ResourceOwners")
        public var resourceOwners: [AmazonKMSContracts.API.Request.ListKeys.ResourceOwners]?

        public init(limit: Int32? = nil, marker: String? = nil, resourceOwners: [AmazonKMSContracts.API.Request.ListKeys.ResourceOwners]? = nil) {
            self.limit = limit
            self.marker = marker
            self.resourceOwners = resourceOwners
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListResourceTags: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("Limit")
        public var limit: Int32?
        @Named("Marker")
        public var marker: String?

        public init(keyId: String, limit: Int32? = nil, marker: String? = nil) {
            self.keyId = keyId
            self.limit = limit
            self.marker = marker
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRetirableGrants: Hashable, Sendable, JSON.Coded {
        @Named("Limit")
        public var limit: Int32?
        @Named("Marker")
        public var marker: String?
        @Named("RetiringPrincipal")
        public var retiringPrincipal: String?
        @Named("RetiringServicePrincipal")
        public var retiringServicePrincipal: String?

        public init(limit: Int32? = nil, marker: String? = nil, retiringPrincipal: String? = nil, retiringServicePrincipal: String? = nil) {
            self.limit = limit
            self.marker = marker
            self.retiringPrincipal = retiringPrincipal
            self.retiringServicePrincipal = retiringServicePrincipal
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutKeyPolicy: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("Policy")
        public var policy: String
        @Named("PolicyName")
        public var policyName: String?
        @Named("BypassPolicyLockoutSafetyCheck")
        public var bypassPolicyLockoutSafetyCheck: Bool?

        public init(keyId: String, policy: String, policyName: String? = nil, bypassPolicyLockoutSafetyCheck: Bool? = nil) {
            self.keyId = keyId
            self.policy = policy
            self.policyName = policyName
            self.bypassPolicyLockoutSafetyCheck = bypassPolicyLockoutSafetyCheck
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReEncrypt: Hashable, Sendable, JSON.Coded {
        @Named("DestinationKeyId")
        public var destinationKeyId: String
        @Named("CiphertextBlob")
        public var ciphertextBlob: IETF.RFC.`4648`.Base64.Bytes?
        @Named("SourceEncryptionContext")
        public var sourceEncryptionContext: [String: String]?
        @Named("SourceKeyId")
        public var sourceKeyId: String?
        @Named("DestinationEncryptionContext")
        public var destinationEncryptionContext: [String: String]?
        @Named("SourceEncryptionAlgorithm")
        public var sourceEncryptionAlgorithm: AmazonKMSContracts.API.Request.ReEncrypt.SourceEncryptionAlgorithm?
        @Named("DestinationEncryptionAlgorithm")
        public var destinationEncryptionAlgorithm: AmazonKMSContracts.API.Request.ReEncrypt.DestinationEncryptionAlgorithm?
        @Named("GrantTokens")
        public var grantTokens: [String]?
        @Named("DryRun")
        public var dryRun: Bool?
        @Named("DryRunModifiers")
        public var dryRunModifiers: [String]?

        public init(
            destinationKeyId: String,
            ciphertextBlob: IETF.RFC.`4648`.Base64.Bytes? = nil,
            sourceEncryptionContext: [String: String]? = nil,
            sourceKeyId: String? = nil,
            destinationEncryptionContext: [String: String]? = nil,
            sourceEncryptionAlgorithm: AmazonKMSContracts.API.Request.ReEncrypt.SourceEncryptionAlgorithm? = nil,
            destinationEncryptionAlgorithm: AmazonKMSContracts.API.Request.ReEncrypt.DestinationEncryptionAlgorithm? = nil,
            grantTokens: [String]? = nil,
            dryRun: Bool? = nil,
            dryRunModifiers: [String]? = nil
        ) {
            self.destinationKeyId = destinationKeyId
            self.ciphertextBlob = ciphertextBlob
            self.sourceEncryptionContext = sourceEncryptionContext
            self.sourceKeyId = sourceKeyId
            self.destinationEncryptionContext = destinationEncryptionContext
            self.sourceEncryptionAlgorithm = sourceEncryptionAlgorithm
            self.destinationEncryptionAlgorithm = destinationEncryptionAlgorithm
            self.grantTokens = grantTokens
            self.dryRun = dryRun
            self.dryRunModifiers = dryRunModifiers
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicateKey: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("ReplicaRegion")
        public var replicaRegion: String
        @Named("Policy")
        public var policy: String?
        @Named("BypassPolicyLockoutSafetyCheck")
        public var bypassPolicyLockoutSafetyCheck: Bool?
        @Named("Description")
        public var description: String?
        @Named("Tags")
        public var tags: [Amazon.KMS.Tag]?

        public init(keyId: String, replicaRegion: String, policy: String? = nil, bypassPolicyLockoutSafetyCheck: Bool? = nil, description: String? = nil, tags: [Amazon.KMS.Tag]? = nil) {
            self.keyId = keyId
            self.replicaRegion = replicaRegion
            self.policy = policy
            self.bypassPolicyLockoutSafetyCheck = bypassPolicyLockoutSafetyCheck
            self.description = description
            self.tags = tags
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetireGrant: Hashable, Sendable, JSON.Coded {
        @Named("GrantToken")
        public var grantToken: String?
        @Named("KeyId")
        public var keyId: String?
        @Named("GrantId")
        public var grantId: String?
        @Named("DryRun")
        public var dryRun: Bool?

        public init(grantToken: String? = nil, keyId: String? = nil, grantId: String? = nil, dryRun: Bool? = nil) {
            self.grantToken = grantToken
            self.keyId = keyId
            self.grantId = grantId
            self.dryRun = dryRun
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeGrant: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("GrantId")
        public var grantId: String
        @Named("DryRun")
        public var dryRun: Bool?

        public init(keyId: String, grantId: String, dryRun: Bool? = nil) {
            self.keyId = keyId
            self.grantId = grantId
            self.dryRun = dryRun
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateKeyOnDemand: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String

        public init(keyId: String) {
            self.keyId = keyId
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleKeyDeletion: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("PendingWindowInDays")
        public var pendingWindowInDays: Int32?

        public init(keyId: String, pendingWindowInDays: Int32? = nil) {
            self.keyId = keyId
            self.pendingWindowInDays = pendingWindowInDays
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sign: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("Message")
        public var message: IETF.RFC.`4648`.Base64.Bytes
        @Named("SigningAlgorithm")
        public var signingAlgorithm: AmazonKMSContracts.API.Request.Sign.SigningAlgorithm
        @Named("MessageType")
        public var messageType: AmazonKMSContracts.API.Request.Sign.MessageType?
        @Named("GrantTokens")
        public var grantTokens: [String]?
        @Named("DryRun")
        public var dryRun: Bool?

        public init(
            keyId: String,
            message: IETF.RFC.`4648`.Base64.Bytes,
            signingAlgorithm: AmazonKMSContracts.API.Request.Sign.SigningAlgorithm,
            messageType: AmazonKMSContracts.API.Request.Sign.MessageType? = nil,
            grantTokens: [String]? = nil,
            dryRun: Bool? = nil
        ) {
            self.keyId = keyId
            self.message = message
            self.signingAlgorithm = signingAlgorithm
            self.messageType = messageType
            self.grantTokens = grantTokens
            self.dryRun = dryRun
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagResource: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("Tags")
        public var tags: [Amazon.KMS.Tag]

        public init(keyId: String, tags: [Amazon.KMS.Tag]) {
            self.keyId = keyId
            self.tags = tags
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UntagResource: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("TagKeys")
        public var tagKeys: [String]

        public init(keyId: String, tagKeys: [String]) {
            self.keyId = keyId
            self.tagKeys = tagKeys
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAlias: Hashable, Sendable, JSON.Coded {
        @Named("AliasName")
        public var aliasName: String
        @Named("TargetKeyId")
        public var targetKeyId: String

        public init(aliasName: String, targetKeyId: String) {
            self.aliasName = aliasName
            self.targetKeyId = targetKeyId
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCustomKeyStore: Hashable, Sendable, JSON.Coded {
        @Named("CustomKeyStoreId")
        public var customKeyStoreId: String
        @Named("NewCustomKeyStoreName")
        public var newCustomKeyStoreName: String?
        @Named("KeyStorePassword")
        public var keyStorePassword: String?
        @Named("CloudHsmClusterId")
        public var cloudHsmClusterId: String?
        @Named("XksProxyUriEndpoint")
        public var xksProxyUriEndpoint: String?
        @Named("XksProxyUriPath")
        public var xksProxyUriPath: String?
        @Named("XksProxyVpcEndpointServiceName")
        public var xksProxyVpcEndpointServiceName: String?
        @Named("XksProxyVpcEndpointServiceOwner")
        public var xksProxyVpcEndpointServiceOwner: String?
        @Named("XksProxyAuthenticationCredential")
        public var xksProxyAuthenticationCredential: Amazon.KMS.XksProxyAuthenticationCredential?
        @Named("XksProxyConnectivity")
        public var xksProxyConnectivity: AmazonKMSContracts.API.Request.UpdateCustomKeyStore.XksProxyConnectivity?

        public init(
            customKeyStoreId: String,
            newCustomKeyStoreName: String? = nil,
            keyStorePassword: String? = nil,
            cloudHsmClusterId: String? = nil,
            xksProxyUriEndpoint: String? = nil,
            xksProxyUriPath: String? = nil,
            xksProxyVpcEndpointServiceName: String? = nil,
            xksProxyVpcEndpointServiceOwner: String? = nil,
            xksProxyAuthenticationCredential: Amazon.KMS.XksProxyAuthenticationCredential? = nil,
            xksProxyConnectivity: AmazonKMSContracts.API.Request.UpdateCustomKeyStore.XksProxyConnectivity? = nil
        ) {
            self.customKeyStoreId = customKeyStoreId
            self.newCustomKeyStoreName = newCustomKeyStoreName
            self.keyStorePassword = keyStorePassword
            self.cloudHsmClusterId = cloudHsmClusterId
            self.xksProxyUriEndpoint = xksProxyUriEndpoint
            self.xksProxyUriPath = xksProxyUriPath
            self.xksProxyVpcEndpointServiceName = xksProxyVpcEndpointServiceName
            self.xksProxyVpcEndpointServiceOwner = xksProxyVpcEndpointServiceOwner
            self.xksProxyAuthenticationCredential = xksProxyAuthenticationCredential
            self.xksProxyConnectivity = xksProxyConnectivity
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateKeyDescription: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("Description")
        public var description: String

        public init(keyId: String, description: String) {
            self.keyId = keyId
            self.description = description
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatePrimaryRegion: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("PrimaryRegion")
        public var primaryRegion: String

        public init(keyId: String, primaryRegion: String) {
            self.keyId = keyId
            self.primaryRegion = primaryRegion
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verify: Hashable, Sendable, JSON.Coded {
        @Named("KeyId")
        public var keyId: String
        @Named("Message")
        public var message: IETF.RFC.`4648`.Base64.Bytes
        @Named("Signature")
        public var signature: IETF.RFC.`4648`.Base64.Bytes
        @Named("SigningAlgorithm")
        public var signingAlgorithm: AmazonKMSContracts.API.Request.Verify.SigningAlgorithm
        @Named("MessageType")
        public var messageType: AmazonKMSContracts.API.Request.Verify.MessageType?
        @Named("GrantTokens")
        public var grantTokens: [String]?
        @Named("DryRun")
        public var dryRun: Bool?

        public init(
            keyId: String,
            message: IETF.RFC.`4648`.Base64.Bytes,
            signature: IETF.RFC.`4648`.Base64.Bytes,
            signingAlgorithm: AmazonKMSContracts.API.Request.Verify.SigningAlgorithm,
            messageType: AmazonKMSContracts.API.Request.Verify.MessageType? = nil,
            grantTokens: [String]? = nil,
            dryRun: Bool? = nil
        ) {
            self.keyId = keyId
            self.message = message
            self.signature = signature
            self.signingAlgorithm = signingAlgorithm
            self.messageType = messageType
            self.grantTokens = grantTokens
            self.dryRun = dryRun
        }
    }
}

extension AmazonKMSContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifyMac: Hashable, Sendable, JSON.Coded {
        @Named("Message")
        public var message: IETF.RFC.`4648`.Base64.Bytes
        @Named("KeyId")
        public var keyId: String
        @Named("MacAlgorithm")
        public var macAlgorithm: AmazonKMSContracts.API.Request.VerifyMac.MacAlgorithm
        @Named("Mac")
        public var mac: IETF.RFC.`4648`.Base64.Bytes
        @Named("GrantTokens")
        public var grantTokens: [String]?
        @Named("DryRun")
        public var dryRun: Bool?

        public init(
            message: IETF.RFC.`4648`.Base64.Bytes,
            keyId: String,
            macAlgorithm: AmazonKMSContracts.API.Request.VerifyMac.MacAlgorithm,
            mac: IETF.RFC.`4648`.Base64.Bytes,
            grantTokens: [String]? = nil,
            dryRun: Bool? = nil
        ) {
            self.message = message
            self.keyId = keyId
            self.macAlgorithm = macAlgorithm
            self.mac = mac
            self.grantTokens = grantTokens
            self.dryRun = dryRun
        }
    }
}

extension AmazonKMSContracts.API.Request.CreateCustomKeyStore.CustomKeyStoreType {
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

extension AmazonKMSContracts.API.Request.CreateCustomKeyStore.XksProxyConnectivity {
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

extension AmazonKMSContracts.API.Request.CreateCustomKeyStore {
    public enum CustomKeyStoreType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awsCloudhsm
        case externalKeyStore
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.CreateCustomKeyStore {
    public enum XksProxyConnectivity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case publicEndpoint
        case vpcEndpointService
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.CreateCustomKeyStore: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "customKeyStoreName": customKeyStoreName as Any,
                "cloudHsmClusterId": cloudHsmClusterId as Any,
                "trustAnchorCertificate": trustAnchorCertificate as Any,
                "keyStorePassword": keyStorePassword.map { _ in "hidden" } as Any,
                "customKeyStoreType": customKeyStoreType as Any,
                "xksProxyUriEndpoint": xksProxyUriEndpoint as Any,
                "xksProxyUriPath": xksProxyUriPath as Any,
                "xksProxyVpcEndpointServiceName": xksProxyVpcEndpointServiceName as Any,
                "xksProxyVpcEndpointServiceOwner": xksProxyVpcEndpointServiceOwner as Any,
                "xksProxyAuthenticationCredential": xksProxyAuthenticationCredential as Any,
                "xksProxyConnectivity": xksProxyConnectivity as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonKMSContracts.API.Request.CreateGrant.Operations {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Decrypt": .decrypt
            case "Encrypt": .encrypt
            case "GenerateDataKey": .generateDataKey
            case "GenerateDataKeyWithoutPlaintext": .generateDataKeyWithoutPlaintext
            case "ReEncryptFrom": .reEncryptFrom
            case "ReEncryptTo": .reEncryptTo
            case "Sign": .sign
            case "Verify": .verify
            case "GetPublicKey": .getPublicKey
            case "CreateGrant": .createGrant
            case "RetireGrant": .retireGrant
            case "DescribeKey": .describeKey
            case "GenerateDataKeyPair": .generateDataKeyPair
            case "GenerateDataKeyPairWithoutPlaintext": .generateDataKeyPairWithoutPlaintext
            case "GenerateMac": .generateMac
            case "VerifyMac": .verifyMac
            case "DeriveSharedSecret": .deriveSharedSecret
            case "Encapsulate": .encapsulate
            case "Decapsulate": .decapsulate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .decrypt: "Decrypt"
        case .encrypt: "Encrypt"
        case .generateDataKey: "GenerateDataKey"
        case .generateDataKeyWithoutPlaintext: "GenerateDataKeyWithoutPlaintext"
        case .reEncryptFrom: "ReEncryptFrom"
        case .reEncryptTo: "ReEncryptTo"
        case .sign: "Sign"
        case .verify: "Verify"
        case .getPublicKey: "GetPublicKey"
        case .createGrant: "CreateGrant"
        case .retireGrant: "RetireGrant"
        case .describeKey: "DescribeKey"
        case .generateDataKeyPair: "GenerateDataKeyPair"
        case .generateDataKeyPairWithoutPlaintext: "GenerateDataKeyPairWithoutPlaintext"
        case .generateMac: "GenerateMac"
        case .verifyMac: "VerifyMac"
        case .deriveSharedSecret: "DeriveSharedSecret"
        case .encapsulate: "Encapsulate"
        case .decapsulate: "Decapsulate"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.CreateGrant {
    public enum Operations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case decrypt
        case encrypt
        case generateDataKey
        case generateDataKeyWithoutPlaintext
        case reEncryptFrom
        case reEncryptTo
        case sign
        case verify
        case getPublicKey
        case createGrant
        case retireGrant
        case describeKey
        case generateDataKeyPair
        case generateDataKeyPairWithoutPlaintext
        case generateMac
        case verifyMac
        case deriveSharedSecret
        case encapsulate
        case decapsulate
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.CreateKey.KeyUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SIGN_VERIFY": .signVerify
            case "ENCRYPT_DECRYPT": .encryptDecrypt
            case "GENERATE_VERIFY_MAC": .generateVerifyMac
            case "KEY_AGREEMENT": .keyAgreement
            case "ENCAPSULATE_DECAPSULATE": .encapsulateDecapsulate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signVerify: "SIGN_VERIFY"
        case .encryptDecrypt: "ENCRYPT_DECRYPT"
        case .generateVerifyMac: "GENERATE_VERIFY_MAC"
        case .keyAgreement: "KEY_AGREEMENT"
        case .encapsulateDecapsulate: "ENCAPSULATE_DECAPSULATE"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.CreateKey.CustomerMasterKeySpec {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA_2048": .rsa2048
            case "RSA_3072": .rsa3072
            case "RSA_4096": .rsa4096
            case "ECC_NIST_P256": .eccNistP256
            case "ECC_NIST_P384": .eccNistP384
            case "ECC_NIST_P521": .eccNistP521
            case "ECC_SECG_P256K1": .eccSecgP256k1
            case "SYMMETRIC_DEFAULT": .symmetricDefault
            case "HMAC_224": .hmac224
            case "HMAC_256": .hmac256
            case "HMAC_384": .hmac384
            case "HMAC_512": .hmac512
            case "SM2": .sm2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsa2048: "RSA_2048"
        case .rsa3072: "RSA_3072"
        case .rsa4096: "RSA_4096"
        case .eccNistP256: "ECC_NIST_P256"
        case .eccNistP384: "ECC_NIST_P384"
        case .eccNistP521: "ECC_NIST_P521"
        case .eccSecgP256k1: "ECC_SECG_P256K1"
        case .symmetricDefault: "SYMMETRIC_DEFAULT"
        case .hmac224: "HMAC_224"
        case .hmac256: "HMAC_256"
        case .hmac384: "HMAC_384"
        case .hmac512: "HMAC_512"
        case .sm2: "SM2"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.CreateKey.KeySpec {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA_2048": .rsa2048
            case "RSA_3072": .rsa3072
            case "RSA_4096": .rsa4096
            case "ECC_NIST_P256": .eccNistP256
            case "ECC_NIST_P384": .eccNistP384
            case "ECC_NIST_P521": .eccNistP521
            case "ECC_SECG_P256K1": .eccSecgP256k1
            case "SYMMETRIC_DEFAULT": .symmetricDefault
            case "HMAC_224": .hmac224
            case "HMAC_256": .hmac256
            case "HMAC_384": .hmac384
            case "HMAC_512": .hmac512
            case "SM2": .sm2
            case "ML_DSA_44": .mlDsa44
            case "ML_DSA_65": .mlDsa65
            case "ML_DSA_87": .mlDsa87
            case "ECC_NIST_EDWARDS25519": .eccNistEdwards25519
            case "ML_KEM_512": .mlKem512
            case "ML_KEM_768": .mlKem768
            case "ML_KEM_1024": .mlKem1024
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsa2048: "RSA_2048"
        case .rsa3072: "RSA_3072"
        case .rsa4096: "RSA_4096"
        case .eccNistP256: "ECC_NIST_P256"
        case .eccNistP384: "ECC_NIST_P384"
        case .eccNistP521: "ECC_NIST_P521"
        case .eccSecgP256k1: "ECC_SECG_P256K1"
        case .symmetricDefault: "SYMMETRIC_DEFAULT"
        case .hmac224: "HMAC_224"
        case .hmac256: "HMAC_256"
        case .hmac384: "HMAC_384"
        case .hmac512: "HMAC_512"
        case .sm2: "SM2"
        case .mlDsa44: "ML_DSA_44"
        case .mlDsa65: "ML_DSA_65"
        case .mlDsa87: "ML_DSA_87"
        case .eccNistEdwards25519: "ECC_NIST_EDWARDS25519"
        case .mlKem512: "ML_KEM_512"
        case .mlKem768: "ML_KEM_768"
        case .mlKem1024: "ML_KEM_1024"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.CreateKey.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWS_KMS": .awsKms
            case "EXTERNAL": .external
            case "AWS_CLOUDHSM": .awsCloudhsm
            case "EXTERNAL_KEY_STORE": .externalKeyStore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awsKms: "AWS_KMS"
        case .external: "EXTERNAL"
        case .awsCloudhsm: "AWS_CLOUDHSM"
        case .externalKeyStore: "EXTERNAL_KEY_STORE"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.CreateKey {
    public enum KeyUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signVerify
        case encryptDecrypt
        case generateVerifyMac
        case keyAgreement
        case encapsulateDecapsulate
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.CreateKey {
    public enum CustomerMasterKeySpec: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsa2048
        case rsa3072
        case rsa4096
        case eccNistP256
        case eccNistP384
        case eccNistP521
        case eccSecgP256k1
        case symmetricDefault
        case hmac224
        case hmac256
        case hmac384
        case hmac512
        case sm2
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.CreateKey {
    public enum KeySpec: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsa2048
        case rsa3072
        case rsa4096
        case eccNistP256
        case eccNistP384
        case eccNistP521
        case eccSecgP256k1
        case symmetricDefault
        case hmac224
        case hmac256
        case hmac384
        case hmac512
        case sm2
        case mlDsa44
        case mlDsa65
        case mlDsa87
        case eccNistEdwards25519
        case mlKem512
        case mlKem768
        case mlKem1024
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.CreateKey {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awsKms
        case external
        case awsCloudhsm
        case externalKeyStore
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.Decapsulate.EncapsulationAlgorithm {
    public var description: String { rawValue }
}

extension AmazonKMSContracts.API.Request.Decapsulate {
    public enum EncapsulationAlgorithm: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mlKem = "ML_KEM"
    }
}

extension AmazonKMSContracts.API.Request.Decrypt.EncryptionAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SYMMETRIC_DEFAULT": .symmetricDefault
            case "RSAES_OAEP_SHA_1": .rsaesOaepSha1
            case "RSAES_OAEP_SHA_256": .rsaesOaepSha256
            case "SM2PKE": .sm2pke
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .symmetricDefault: "SYMMETRIC_DEFAULT"
        case .rsaesOaepSha1: "RSAES_OAEP_SHA_1"
        case .rsaesOaepSha256: "RSAES_OAEP_SHA_256"
        case .sm2pke: "SM2PKE"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.Decrypt {
    public enum EncryptionAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case symmetricDefault
        case rsaesOaepSha1
        case rsaesOaepSha256
        case sm2pke
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.DeriveSharedSecret.KeyAgreementAlgorithm {
    public var description: String { rawValue }
}

extension AmazonKMSContracts.API.Request.DeriveSharedSecret {
    public enum KeyAgreementAlgorithm: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ecdh = "ECDH"
    }
}

extension AmazonKMSContracts.API.Request.Encapsulate.EncapsulationAlgorithm {
    public var description: String { rawValue }
}

extension AmazonKMSContracts.API.Request.Encapsulate {
    public enum EncapsulationAlgorithm: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mlKem = "ML_KEM"
    }
}

extension AmazonKMSContracts.API.Request.Encrypt.EncryptionAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SYMMETRIC_DEFAULT": .symmetricDefault
            case "RSAES_OAEP_SHA_1": .rsaesOaepSha1
            case "RSAES_OAEP_SHA_256": .rsaesOaepSha256
            case "SM2PKE": .sm2pke
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .symmetricDefault: "SYMMETRIC_DEFAULT"
        case .rsaesOaepSha1: "RSAES_OAEP_SHA_1"
        case .rsaesOaepSha256: "RSAES_OAEP_SHA_256"
        case .sm2pke: "SM2PKE"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.Encrypt {
    public enum EncryptionAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case symmetricDefault
        case rsaesOaepSha1
        case rsaesOaepSha256
        case sm2pke
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.Encrypt: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "keyId": keyId as Any,
                "plaintext": "hidden",
                "encryptionContext": encryptionContext as Any,
                "grantTokens": grantTokens as Any,
                "encryptionAlgorithm": encryptionAlgorithm as Any,
                "dryRun": dryRun as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonKMSContracts.API.Request.GenerateDataKey.KeySpec {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES_256": .aes256
            case "AES_128": .aes128
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES_256"
        case .aes128: "AES_128"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.GenerateDataKey {
    public enum KeySpec: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case aes128
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.GenerateDataKeyPair.KeyPairSpec {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA_2048": .rsa2048
            case "RSA_3072": .rsa3072
            case "RSA_4096": .rsa4096
            case "ECC_NIST_P256": .eccNistP256
            case "ECC_NIST_P384": .eccNistP384
            case "ECC_NIST_P521": .eccNistP521
            case "ECC_SECG_P256K1": .eccSecgP256k1
            case "SM2": .sm2
            case "ECC_NIST_EDWARDS25519": .eccNistEdwards25519
            case "ML_KEM_512": .mlKem512
            case "ML_KEM_768": .mlKem768
            case "ML_KEM_1024": .mlKem1024
            case "ML_DSA_44": .mlDsa44
            case "ML_DSA_65": .mlDsa65
            case "ML_DSA_87": .mlDsa87
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsa2048: "RSA_2048"
        case .rsa3072: "RSA_3072"
        case .rsa4096: "RSA_4096"
        case .eccNistP256: "ECC_NIST_P256"
        case .eccNistP384: "ECC_NIST_P384"
        case .eccNistP521: "ECC_NIST_P521"
        case .eccSecgP256k1: "ECC_SECG_P256K1"
        case .sm2: "SM2"
        case .eccNistEdwards25519: "ECC_NIST_EDWARDS25519"
        case .mlKem512: "ML_KEM_512"
        case .mlKem768: "ML_KEM_768"
        case .mlKem1024: "ML_KEM_1024"
        case .mlDsa44: "ML_DSA_44"
        case .mlDsa65: "ML_DSA_65"
        case .mlDsa87: "ML_DSA_87"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.GenerateDataKeyPair {
    public enum KeyPairSpec: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsa2048
        case rsa3072
        case rsa4096
        case eccNistP256
        case eccNistP384
        case eccNistP521
        case eccSecgP256k1
        case sm2
        case eccNistEdwards25519
        case mlKem512
        case mlKem768
        case mlKem1024
        case mlDsa44
        case mlDsa65
        case mlDsa87
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.GenerateDataKeyPairWithoutPlaintext.KeyPairSpec {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA_2048": .rsa2048
            case "RSA_3072": .rsa3072
            case "RSA_4096": .rsa4096
            case "ECC_NIST_P256": .eccNistP256
            case "ECC_NIST_P384": .eccNistP384
            case "ECC_NIST_P521": .eccNistP521
            case "ECC_SECG_P256K1": .eccSecgP256k1
            case "SM2": .sm2
            case "ECC_NIST_EDWARDS25519": .eccNistEdwards25519
            case "ML_KEM_512": .mlKem512
            case "ML_KEM_768": .mlKem768
            case "ML_KEM_1024": .mlKem1024
            case "ML_DSA_44": .mlDsa44
            case "ML_DSA_65": .mlDsa65
            case "ML_DSA_87": .mlDsa87
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsa2048: "RSA_2048"
        case .rsa3072: "RSA_3072"
        case .rsa4096: "RSA_4096"
        case .eccNistP256: "ECC_NIST_P256"
        case .eccNistP384: "ECC_NIST_P384"
        case .eccNistP521: "ECC_NIST_P521"
        case .eccSecgP256k1: "ECC_SECG_P256K1"
        case .sm2: "SM2"
        case .eccNistEdwards25519: "ECC_NIST_EDWARDS25519"
        case .mlKem512: "ML_KEM_512"
        case .mlKem768: "ML_KEM_768"
        case .mlKem1024: "ML_KEM_1024"
        case .mlDsa44: "ML_DSA_44"
        case .mlDsa65: "ML_DSA_65"
        case .mlDsa87: "ML_DSA_87"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.GenerateDataKeyPairWithoutPlaintext {
    public enum KeyPairSpec: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsa2048
        case rsa3072
        case rsa4096
        case eccNistP256
        case eccNistP384
        case eccNistP521
        case eccSecgP256k1
        case sm2
        case eccNistEdwards25519
        case mlKem512
        case mlKem768
        case mlKem1024
        case mlDsa44
        case mlDsa65
        case mlDsa87
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.GenerateDataKeyWithoutPlaintext.KeySpec {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES_256": .aes256
            case "AES_128": .aes128
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES_256"
        case .aes128: "AES_128"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.GenerateDataKeyWithoutPlaintext {
    public enum KeySpec: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case aes128
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.GenerateMac.MacAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HMAC_SHA_224": .hmacSha224
            case "HMAC_SHA_256": .hmacSha256
            case "HMAC_SHA_384": .hmacSha384
            case "HMAC_SHA_512": .hmacSha512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hmacSha224: "HMAC_SHA_224"
        case .hmacSha256: "HMAC_SHA_256"
        case .hmacSha384: "HMAC_SHA_384"
        case .hmacSha512: "HMAC_SHA_512"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.GenerateMac {
    public enum MacAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hmacSha224
        case hmacSha256
        case hmacSha384
        case hmacSha512
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.GenerateMac: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "message": "hidden",
                "keyId": keyId as Any,
                "macAlgorithm": macAlgorithm as Any,
                "grantTokens": grantTokens as Any,
                "dryRun": dryRun as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonKMSContracts.API.Request.GetParametersForImport.WrappingAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSAES_PKCS1_V1_5": .rsaesPkcs1V15
            case "RSAES_OAEP_SHA_1": .rsaesOaepSha1
            case "RSAES_OAEP_SHA_256": .rsaesOaepSha256
            case "RSA_AES_KEY_WRAP_SHA_1": .rsaAesKeyWrapSha1
            case "RSA_AES_KEY_WRAP_SHA_256": .rsaAesKeyWrapSha256
            case "SM2PKE": .sm2pke
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsaesPkcs1V15: "RSAES_PKCS1_V1_5"
        case .rsaesOaepSha1: "RSAES_OAEP_SHA_1"
        case .rsaesOaepSha256: "RSAES_OAEP_SHA_256"
        case .rsaAesKeyWrapSha1: "RSA_AES_KEY_WRAP_SHA_1"
        case .rsaAesKeyWrapSha256: "RSA_AES_KEY_WRAP_SHA_256"
        case .sm2pke: "SM2PKE"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.GetParametersForImport.WrappingKeySpec {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA_2048": .rsa2048
            case "RSA_3072": .rsa3072
            case "RSA_4096": .rsa4096
            case "SM2": .sm2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsa2048: "RSA_2048"
        case .rsa3072: "RSA_3072"
        case .rsa4096: "RSA_4096"
        case .sm2: "SM2"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.GetParametersForImport {
    public enum WrappingAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsaesPkcs1V15
        case rsaesOaepSha1
        case rsaesOaepSha256
        case rsaAesKeyWrapSha1
        case rsaAesKeyWrapSha256
        case sm2pke
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.GetParametersForImport {
    public enum WrappingKeySpec: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsa2048
        case rsa3072
        case rsa4096
        case sm2
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.ImportKeyMaterial.ExpirationModel {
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

extension AmazonKMSContracts.API.Request.ImportKeyMaterial.ImportType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NEW_KEY_MATERIAL": .newKeyMaterial
            case "EXISTING_KEY_MATERIAL": .existingKeyMaterial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .newKeyMaterial: "NEW_KEY_MATERIAL"
        case .existingKeyMaterial: "EXISTING_KEY_MATERIAL"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.ImportKeyMaterial {
    public enum ExpirationModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyMaterialExpires
        case keyMaterialDoesNotExpire
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.ImportKeyMaterial {
    public enum ImportType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case newKeyMaterial
        case existingKeyMaterial
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.ListKeyRotations.IncludeKeyMaterial {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_KEY_MATERIAL": .allKeyMaterial
            case "ROTATIONS_ONLY": .rotationsOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allKeyMaterial: "ALL_KEY_MATERIAL"
        case .rotationsOnly: "ROTATIONS_ONLY"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.ListKeyRotations {
    public enum IncludeKeyMaterial: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allKeyMaterial
        case rotationsOnly
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.ListKeys.ResourceOwners {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SELF": .`self`
            case "OTHER_ACCOUNTS_VIA_RAM": .otherAccountsViaRam
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`self`: "SELF"
        case .otherAccountsViaRam: "OTHER_ACCOUNTS_VIA_RAM"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.ListKeys {
    public enum ResourceOwners: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `self`
        case otherAccountsViaRam
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.ReEncrypt.SourceEncryptionAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SYMMETRIC_DEFAULT": .symmetricDefault
            case "RSAES_OAEP_SHA_1": .rsaesOaepSha1
            case "RSAES_OAEP_SHA_256": .rsaesOaepSha256
            case "SM2PKE": .sm2pke
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .symmetricDefault: "SYMMETRIC_DEFAULT"
        case .rsaesOaepSha1: "RSAES_OAEP_SHA_1"
        case .rsaesOaepSha256: "RSAES_OAEP_SHA_256"
        case .sm2pke: "SM2PKE"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.ReEncrypt.DestinationEncryptionAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SYMMETRIC_DEFAULT": .symmetricDefault
            case "RSAES_OAEP_SHA_1": .rsaesOaepSha1
            case "RSAES_OAEP_SHA_256": .rsaesOaepSha256
            case "SM2PKE": .sm2pke
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .symmetricDefault: "SYMMETRIC_DEFAULT"
        case .rsaesOaepSha1: "RSAES_OAEP_SHA_1"
        case .rsaesOaepSha256: "RSAES_OAEP_SHA_256"
        case .sm2pke: "SM2PKE"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.ReEncrypt {
    public enum SourceEncryptionAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case symmetricDefault
        case rsaesOaepSha1
        case rsaesOaepSha256
        case sm2pke
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.ReEncrypt {
    public enum DestinationEncryptionAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case symmetricDefault
        case rsaesOaepSha1
        case rsaesOaepSha256
        case sm2pke
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.Sign.MessageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RAW": .raw
            case "DIGEST": .digest
            case "EXTERNAL_MU": .externalMu
            case "PRE_HASH": .preHash
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raw: "RAW"
        case .digest: "DIGEST"
        case .externalMu: "EXTERNAL_MU"
        case .preHash: "PRE_HASH"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.Sign.SigningAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSASSA_PSS_SHA_256": .rsassaPssSha256
            case "RSASSA_PSS_SHA_384": .rsassaPssSha384
            case "RSASSA_PSS_SHA_512": .rsassaPssSha512
            case "RSASSA_PKCS1_V1_5_SHA_256": .rsassaPkcs1V15Sha256
            case "RSASSA_PKCS1_V1_5_SHA_384": .rsassaPkcs1V15Sha384
            case "RSASSA_PKCS1_V1_5_SHA_512": .rsassaPkcs1V15Sha512
            case "ECDSA_SHA_256": .ecdsaSha256
            case "ECDSA_SHA_384": .ecdsaSha384
            case "ECDSA_SHA_512": .ecdsaSha512
            case "SM2DSA": .sm2dsa
            case "ML_DSA_SHAKE_256": .mlDsaShake256
            case "ED25519_SHA_512": .ed25519Sha512
            case "ED25519_PH_SHA_512": .ed25519PhSha512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsassaPssSha256: "RSASSA_PSS_SHA_256"
        case .rsassaPssSha384: "RSASSA_PSS_SHA_384"
        case .rsassaPssSha512: "RSASSA_PSS_SHA_512"
        case .rsassaPkcs1V15Sha256: "RSASSA_PKCS1_V1_5_SHA_256"
        case .rsassaPkcs1V15Sha384: "RSASSA_PKCS1_V1_5_SHA_384"
        case .rsassaPkcs1V15Sha512: "RSASSA_PKCS1_V1_5_SHA_512"
        case .ecdsaSha256: "ECDSA_SHA_256"
        case .ecdsaSha384: "ECDSA_SHA_384"
        case .ecdsaSha512: "ECDSA_SHA_512"
        case .sm2dsa: "SM2DSA"
        case .mlDsaShake256: "ML_DSA_SHAKE_256"
        case .ed25519Sha512: "ED25519_SHA_512"
        case .ed25519PhSha512: "ED25519_PH_SHA_512"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.Sign {
    public enum MessageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raw
        case digest
        case externalMu
        case preHash
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.Sign {
    public enum SigningAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsassaPssSha256
        case rsassaPssSha384
        case rsassaPssSha512
        case rsassaPkcs1V15Sha256
        case rsassaPkcs1V15Sha384
        case rsassaPkcs1V15Sha512
        case ecdsaSha256
        case ecdsaSha384
        case ecdsaSha512
        case sm2dsa
        case mlDsaShake256
        case ed25519Sha512
        case ed25519PhSha512
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.Sign: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "keyId": keyId as Any,
                "message": "hidden",
                "signingAlgorithm": signingAlgorithm as Any,
                "messageType": messageType as Any,
                "grantTokens": grantTokens as Any,
                "dryRun": dryRun as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonKMSContracts.API.Request.UpdateCustomKeyStore.XksProxyConnectivity {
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

extension AmazonKMSContracts.API.Request.UpdateCustomKeyStore {
    public enum XksProxyConnectivity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case publicEndpoint
        case vpcEndpointService
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.UpdateCustomKeyStore: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "customKeyStoreId": customKeyStoreId as Any,
                "newCustomKeyStoreName": newCustomKeyStoreName as Any,
                "keyStorePassword": keyStorePassword.map { _ in "hidden" } as Any,
                "cloudHsmClusterId": cloudHsmClusterId as Any,
                "xksProxyUriEndpoint": xksProxyUriEndpoint as Any,
                "xksProxyUriPath": xksProxyUriPath as Any,
                "xksProxyVpcEndpointServiceName": xksProxyVpcEndpointServiceName as Any,
                "xksProxyVpcEndpointServiceOwner": xksProxyVpcEndpointServiceOwner as Any,
                "xksProxyAuthenticationCredential": xksProxyAuthenticationCredential as Any,
                "xksProxyConnectivity": xksProxyConnectivity as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonKMSContracts.API.Request.Verify.MessageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RAW": .raw
            case "DIGEST": .digest
            case "EXTERNAL_MU": .externalMu
            case "PRE_HASH": .preHash
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raw: "RAW"
        case .digest: "DIGEST"
        case .externalMu: "EXTERNAL_MU"
        case .preHash: "PRE_HASH"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.Verify.SigningAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSASSA_PSS_SHA_256": .rsassaPssSha256
            case "RSASSA_PSS_SHA_384": .rsassaPssSha384
            case "RSASSA_PSS_SHA_512": .rsassaPssSha512
            case "RSASSA_PKCS1_V1_5_SHA_256": .rsassaPkcs1V15Sha256
            case "RSASSA_PKCS1_V1_5_SHA_384": .rsassaPkcs1V15Sha384
            case "RSASSA_PKCS1_V1_5_SHA_512": .rsassaPkcs1V15Sha512
            case "ECDSA_SHA_256": .ecdsaSha256
            case "ECDSA_SHA_384": .ecdsaSha384
            case "ECDSA_SHA_512": .ecdsaSha512
            case "SM2DSA": .sm2dsa
            case "ML_DSA_SHAKE_256": .mlDsaShake256
            case "ED25519_SHA_512": .ed25519Sha512
            case "ED25519_PH_SHA_512": .ed25519PhSha512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsassaPssSha256: "RSASSA_PSS_SHA_256"
        case .rsassaPssSha384: "RSASSA_PSS_SHA_384"
        case .rsassaPssSha512: "RSASSA_PSS_SHA_512"
        case .rsassaPkcs1V15Sha256: "RSASSA_PKCS1_V1_5_SHA_256"
        case .rsassaPkcs1V15Sha384: "RSASSA_PKCS1_V1_5_SHA_384"
        case .rsassaPkcs1V15Sha512: "RSASSA_PKCS1_V1_5_SHA_512"
        case .ecdsaSha256: "ECDSA_SHA_256"
        case .ecdsaSha384: "ECDSA_SHA_384"
        case .ecdsaSha512: "ECDSA_SHA_512"
        case .sm2dsa: "SM2DSA"
        case .mlDsaShake256: "ML_DSA_SHAKE_256"
        case .ed25519Sha512: "ED25519_SHA_512"
        case .ed25519PhSha512: "ED25519_PH_SHA_512"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.Verify {
    public enum MessageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raw
        case digest
        case externalMu
        case preHash
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.Verify {
    public enum SigningAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsassaPssSha256
        case rsassaPssSha384
        case rsassaPssSha512
        case rsassaPkcs1V15Sha256
        case rsassaPkcs1V15Sha384
        case rsassaPkcs1V15Sha512
        case ecdsaSha256
        case ecdsaSha384
        case ecdsaSha512
        case sm2dsa
        case mlDsaShake256
        case ed25519Sha512
        case ed25519PhSha512
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.Verify: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "keyId": keyId as Any,
                "message": "hidden",
                "signature": signature as Any,
                "signingAlgorithm": signingAlgorithm as Any,
                "messageType": messageType as Any,
                "grantTokens": grantTokens as Any,
                "dryRun": dryRun as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonKMSContracts.API.Request.VerifyMac.MacAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HMAC_SHA_224": .hmacSha224
            case "HMAC_SHA_256": .hmacSha256
            case "HMAC_SHA_384": .hmacSha384
            case "HMAC_SHA_512": .hmacSha512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hmacSha224: "HMAC_SHA_224"
        case .hmacSha256: "HMAC_SHA_256"
        case .hmacSha384: "HMAC_SHA_384"
        case .hmacSha512: "HMAC_SHA_512"
        case .other(let value): value
        }
    }
}

extension AmazonKMSContracts.API.Request.VerifyMac {
    public enum MacAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hmacSha224
        case hmacSha256
        case hmacSha384
        case hmacSha512
        case other(String)
    }
}

extension AmazonKMSContracts.API.Request.VerifyMac: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "message": "hidden",
                "keyId": keyId as Any,
                "macAlgorithm": macAlgorithm as Any,
                "mac": mac as Any,
                "grantTokens": grantTokens as Any,
                "dryRun": dryRun as Any,
            ],
            displayStyle: .struct
        )
    }
}
