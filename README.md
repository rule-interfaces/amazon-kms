# amazon-kms

An unofficial interface for the Amazon API. Not affiliated with or endorsed by Amazon.

Amazon's Key Management Service (KMS) as a typed Swift interface.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-kms", branch: "main")`
- `.product(name: "Amazon KMS", package: "amazon-kms")`
- `.product(name: "Amazon KMS HTTP Client", package: "amazon-kms")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon KMS Test Support", package: "amazon-kms")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

`swift run --traits Generator "Amazon KMS Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.KMS.client(credential:region:now:over:)` signs each call.

A type that holds a plaintext, a shared secret, a key store password or a proxy credential prints `hidden` in its place, and a failure holds no part of a reply it could not read. The value itself, once taken out, prints as any value: do not log `plaintext`.

## Products

- `Amazon KMS` (library)
- `Amazon KMS HTTP Client` (library)
- `Amazon KMS Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Amazon_KMS

- `Amazon.KMS.API` (typealias)
- `Amazon.KMS.Path` (struct)
- `AmazonKMSContracts` (enum)
- `AmazonKMSContracts.API` (struct)
- `AmazonKMSContracts.API.Interface` (protocol)
- `AmazonKMSContracts.API.Request` (enum)
- `AmazonKMSContracts.API.Request.CancelKeyDeletion` (struct)
- `AmazonKMSContracts.API.Request.ConnectCustomKeyStore` (struct)
- `AmazonKMSContracts.API.Request.CreateAlias` (struct)
- `AmazonKMSContracts.API.Request.CreateCustomKeyStore` (struct)
- `AmazonKMSContracts.API.Request.CreateCustomKeyStore.CustomKeyStoreType` (enum)
- `AmazonKMSContracts.API.Request.CreateCustomKeyStore.XksProxyConnectivity` (enum)
- `AmazonKMSContracts.API.Request.CreateGrant` (struct)
- `AmazonKMSContracts.API.Request.CreateGrant.Operations` (enum)
- `AmazonKMSContracts.API.Request.CreateKey` (struct)
- `AmazonKMSContracts.API.Request.CreateKey.CustomerMasterKeySpec` (enum)
- `AmazonKMSContracts.API.Request.CreateKey.KeySpec` (enum)
- `AmazonKMSContracts.API.Request.CreateKey.KeyUsage` (enum)
- `AmazonKMSContracts.API.Request.CreateKey.Origin` (enum)
- `AmazonKMSContracts.API.Request.Decapsulate` (struct)
- `AmazonKMSContracts.API.Request.Decapsulate.EncapsulationAlgorithm` (enum)
- `AmazonKMSContracts.API.Request.Decrypt` (struct)
- `AmazonKMSContracts.API.Request.Decrypt.EncryptionAlgorithm` (enum)
- `AmazonKMSContracts.API.Request.DeleteAlias` (struct)
- `AmazonKMSContracts.API.Request.DeleteCustomKeyStore` (struct)
- `AmazonKMSContracts.API.Request.DeleteImportedKeyMaterial` (struct)
- `AmazonKMSContracts.API.Request.DeriveSharedSecret` (struct)
- `AmazonKMSContracts.API.Request.DeriveSharedSecret.KeyAgreementAlgorithm` (enum)
- `AmazonKMSContracts.API.Request.DescribeCustomKeyStores` (struct)
- `AmazonKMSContracts.API.Request.DescribeKey` (struct)
- `AmazonKMSContracts.API.Request.DisableKey` (struct)
- `AmazonKMSContracts.API.Request.DisableKeyRotation` (struct)
- `AmazonKMSContracts.API.Request.DisconnectCustomKeyStore` (struct)
- `AmazonKMSContracts.API.Request.EnableKey` (struct)
- `AmazonKMSContracts.API.Request.EnableKeyRotation` (struct)
- `AmazonKMSContracts.API.Request.Encapsulate` (struct)
- `AmazonKMSContracts.API.Request.Encapsulate.EncapsulationAlgorithm` (enum)
- `AmazonKMSContracts.API.Request.Encrypt` (struct)
- `AmazonKMSContracts.API.Request.Encrypt.EncryptionAlgorithm` (enum)
- `AmazonKMSContracts.API.Request.GenerateDataKey` (struct)
- `AmazonKMSContracts.API.Request.GenerateDataKey.KeySpec` (enum)
- `AmazonKMSContracts.API.Request.GenerateDataKeyPair` (struct)
- `AmazonKMSContracts.API.Request.GenerateDataKeyPair.KeyPairSpec` (enum)
- `AmazonKMSContracts.API.Request.GenerateDataKeyPairWithoutPlaintext` (struct)
- `AmazonKMSContracts.API.Request.GenerateDataKeyPairWithoutPlaintext.KeyPairSpec` (enum)
- `AmazonKMSContracts.API.Request.GenerateDataKeyWithoutPlaintext` (struct)
- `AmazonKMSContracts.API.Request.GenerateDataKeyWithoutPlaintext.KeySpec` (enum)
- `AmazonKMSContracts.API.Request.GenerateMac` (struct)
- `AmazonKMSContracts.API.Request.GenerateMac.MacAlgorithm` (enum)
- `AmazonKMSContracts.API.Request.GenerateRandom` (struct)
- `AmazonKMSContracts.API.Request.GetKeyLastUsage` (struct)
- `AmazonKMSContracts.API.Request.GetKeyPolicy` (struct)
- `AmazonKMSContracts.API.Request.GetKeyRotationStatus` (struct)
- `AmazonKMSContracts.API.Request.GetParametersForImport` (struct)
- `AmazonKMSContracts.API.Request.GetParametersForImport.WrappingAlgorithm` (enum)
- `AmazonKMSContracts.API.Request.GetParametersForImport.WrappingKeySpec` (enum)
- `AmazonKMSContracts.API.Request.GetPublicKey` (struct)
- `AmazonKMSContracts.API.Request.ImportKeyMaterial` (struct)
- `AmazonKMSContracts.API.Request.ImportKeyMaterial.ExpirationModel` (enum)
- `AmazonKMSContracts.API.Request.ImportKeyMaterial.ImportType` (enum)
- `AmazonKMSContracts.API.Request.ListAliases` (struct)
- `AmazonKMSContracts.API.Request.ListGrants` (struct)
- `AmazonKMSContracts.API.Request.ListKeyPolicies` (struct)
- `AmazonKMSContracts.API.Request.ListKeyRotations` (struct)
- `AmazonKMSContracts.API.Request.ListKeyRotations.IncludeKeyMaterial` (enum)
- `AmazonKMSContracts.API.Request.ListKeys` (struct)
- `AmazonKMSContracts.API.Request.ListKeys.ResourceOwners` (enum)
- `AmazonKMSContracts.API.Request.ListResourceTags` (struct)
- `AmazonKMSContracts.API.Request.ListRetirableGrants` (struct)
- `AmazonKMSContracts.API.Request.PutKeyPolicy` (struct)
- `AmazonKMSContracts.API.Request.ReEncrypt` (struct)
- `AmazonKMSContracts.API.Request.ReEncrypt.DestinationEncryptionAlgorithm` (enum)
- `AmazonKMSContracts.API.Request.ReEncrypt.SourceEncryptionAlgorithm` (enum)
- `AmazonKMSContracts.API.Request.ReplicateKey` (struct)
- `AmazonKMSContracts.API.Request.RetireGrant` (struct)
- `AmazonKMSContracts.API.Request.RevokeGrant` (struct)
- `AmazonKMSContracts.API.Request.RotateKeyOnDemand` (struct)
- `AmazonKMSContracts.API.Request.ScheduleKeyDeletion` (struct)
- `AmazonKMSContracts.API.Request.Sign` (struct)
- `AmazonKMSContracts.API.Request.Sign.MessageType` (enum)
- `AmazonKMSContracts.API.Request.Sign.SigningAlgorithm` (enum)
- `AmazonKMSContracts.API.Request.TagResource` (struct)
- `AmazonKMSContracts.API.Request.UntagResource` (struct)
- `AmazonKMSContracts.API.Request.UpdateAlias` (struct)
- `AmazonKMSContracts.API.Request.UpdateCustomKeyStore` (struct)
- `AmazonKMSContracts.API.Request.UpdateCustomKeyStore.XksProxyConnectivity` (enum)
- `AmazonKMSContracts.API.Request.UpdateKeyDescription` (struct)
- `AmazonKMSContracts.API.Request.UpdatePrimaryRegion` (struct)
- `AmazonKMSContracts.API.Request.Verify` (struct)
- `AmazonKMSContracts.API.Request.Verify.MessageType` (enum)
- `AmazonKMSContracts.API.Request.Verify.SigningAlgorithm` (enum)
- `AmazonKMSContracts.API.Request.VerifyMac` (struct)
- `AmazonKMSContracts.API.Request.VerifyMac.MacAlgorithm` (enum)

### Amazon_KMS_Test_Support

- `AmazonKMSContracts.API.Laws` (enum)

### Amazon_KMS_Types

- `Amazon.KMS` (enum)
- `Amazon.KMS.AliasListEntry` (struct)
- `Amazon.KMS.CancelKeyDeletionResponse` (struct)
- `Amazon.KMS.CreateCustomKeyStoreResponse` (struct)
- `Amazon.KMS.CreateGrantResponse` (struct)
- `Amazon.KMS.CreateKeyResponse` (struct)
- `Amazon.KMS.CustomKeyStoresListEntry` (struct)
- `Amazon.KMS.CustomKeyStoresListEntry.ConnectionErrorCode` (enum)
- `Amazon.KMS.CustomKeyStoresListEntry.ConnectionState` (enum)
- `Amazon.KMS.CustomKeyStoresListEntry.CustomKeyStoreType` (enum)
- `Amazon.KMS.DecapsulateResponse` (struct)
- `Amazon.KMS.DecryptResponse` (struct)
- `Amazon.KMS.DecryptResponse.EncryptionAlgorithm` (enum)
- `Amazon.KMS.DeleteImportedKeyMaterialResponse` (struct)
- `Amazon.KMS.DeriveSharedSecretResponse` (struct)
- `Amazon.KMS.DeriveSharedSecretResponse.KeyOrigin` (enum)
- `Amazon.KMS.DescribeCustomKeyStoresResponse` (struct)
- `Amazon.KMS.DescribeKeyResponse` (struct)
- `Amazon.KMS.EncapsulateResponse` (struct)
- `Amazon.KMS.EncryptResponse` (struct)
- `Amazon.KMS.EncryptResponse.EncryptionAlgorithm` (enum)
- `Amazon.KMS.Failure` (enum)
- `Amazon.KMS.Failure.Reason` (struct)
- `Amazon.KMS.Failure.Refusal` (struct)
- `Amazon.KMS.Failure.Refusal.Body` (typealias)
- `Amazon.KMS.Failure.Refusal.Buffer` (typealias)
- `Amazon.KMS.Failure.Refusal.Failure` (typealias)
- `Amazon.KMS.Failure.Refusal.Input` (typealias)
- `Amazon.KMS.Failure.Refusal.Output` (typealias)
- `Amazon.KMS.GenerateDataKeyPairResponse` (struct)
- `Amazon.KMS.GenerateDataKeyPairResponse.KeyPairSpec` (enum)
- `Amazon.KMS.GenerateDataKeyPairWithoutPlaintextResponse` (struct)
- `Amazon.KMS.GenerateDataKeyPairWithoutPlaintextResponse.KeyPairSpec` (enum)
- `Amazon.KMS.GenerateDataKeyResponse` (struct)
- `Amazon.KMS.GenerateDataKeyWithoutPlaintextResponse` (struct)
- `Amazon.KMS.GenerateMacResponse` (struct)
- `Amazon.KMS.GenerateMacResponse.MacAlgorithm` (enum)
- `Amazon.KMS.GenerateRandomResponse` (struct)
- `Amazon.KMS.GetKeyLastUsageResponse` (struct)
- `Amazon.KMS.GetKeyPolicyResponse` (struct)
- `Amazon.KMS.GetKeyRotationStatusResponse` (struct)
- `Amazon.KMS.GetParametersForImportResponse` (struct)
- `Amazon.KMS.GetPublicKeyResponse` (struct)
- `Amazon.KMS.GetPublicKeyResponse.CustomerMasterKeySpec` (enum)
- `Amazon.KMS.GetPublicKeyResponse.EncryptionAlgorithms` (enum)
- `Amazon.KMS.GetPublicKeyResponse.KeySpec` (enum)
- `Amazon.KMS.GetPublicKeyResponse.KeyUsage` (enum)
- `Amazon.KMS.GetPublicKeyResponse.SigningAlgorithms` (enum)
- `Amazon.KMS.GrantConstraints` (struct)
- `Amazon.KMS.GrantListEntry` (struct)
- `Amazon.KMS.GrantListEntry.Operations` (enum)
- `Amazon.KMS.ImportKeyMaterialResponse` (struct)
- `Amazon.KMS.KeyLastUsageData` (struct)
- `Amazon.KMS.KeyLastUsageData.Operation` (enum)
- `Amazon.KMS.KeyListEntry` (struct)
- `Amazon.KMS.KeyMetadata` (struct)
- `Amazon.KMS.KeyMetadata.CustomerMasterKeySpec` (enum)
- `Amazon.KMS.KeyMetadata.EncryptionAlgorithms` (enum)
- `Amazon.KMS.KeyMetadata.ExpirationModel` (enum)
- `Amazon.KMS.KeyMetadata.KeyManager` (enum)
- `Amazon.KMS.KeyMetadata.KeySpec` (enum)
- `Amazon.KMS.KeyMetadata.KeyState` (enum)
- `Amazon.KMS.KeyMetadata.KeyUsage` (enum)
- `Amazon.KMS.KeyMetadata.MacAlgorithms` (enum)
- `Amazon.KMS.KeyMetadata.Origin` (enum)
- `Amazon.KMS.KeyMetadata.SigningAlgorithms` (enum)
- `Amazon.KMS.ListAliasesResponse` (struct)
- `Amazon.KMS.ListGrantsResponse` (struct)
- `Amazon.KMS.ListKeyPoliciesResponse` (struct)
- `Amazon.KMS.ListKeyRotationsResponse` (struct)
- `Amazon.KMS.ListKeysResponse` (struct)
- `Amazon.KMS.ListResourceTagsResponse` (struct)
- `Amazon.KMS.MultiRegionConfiguration` (struct)
- `Amazon.KMS.MultiRegionConfiguration.MultiRegionKeyType` (enum)
- `Amazon.KMS.MultiRegionKey` (struct)
- `Amazon.KMS.ReEncryptResponse` (struct)
- `Amazon.KMS.ReEncryptResponse.DestinationEncryptionAlgorithm` (enum)
- `Amazon.KMS.ReEncryptResponse.SourceEncryptionAlgorithm` (enum)
- `Amazon.KMS.RecipientInfo` (struct)
- `Amazon.KMS.ReplicateKeyResponse` (struct)
- `Amazon.KMS.RotateKeyOnDemandResponse` (struct)
- `Amazon.KMS.RotationsListEntry` (struct)
- `Amazon.KMS.RotationsListEntry.ExpirationModel` (enum)
- `Amazon.KMS.RotationsListEntry.ImportState` (enum)
- `Amazon.KMS.RotationsListEntry.KeyMaterialState` (enum)
- `Amazon.KMS.RotationsListEntry.RotationType` (enum)
- `Amazon.KMS.ScheduleKeyDeletionResponse` (struct)
- `Amazon.KMS.ScheduleKeyDeletionResponse.KeyState` (enum)
- `Amazon.KMS.SignResponse` (struct)
- `Amazon.KMS.SignResponse.SigningAlgorithm` (enum)
- `Amazon.KMS.Tag` (struct)
- `Amazon.KMS.VerifyMacResponse` (struct)
- `Amazon.KMS.VerifyMacResponse.MacAlgorithm` (enum)
- `Amazon.KMS.VerifyResponse` (struct)
- `Amazon.KMS.VerifyResponse.SigningAlgorithm` (enum)
- `Amazon.KMS.XksKeyConfiguration` (struct)
- `Amazon.KMS.XksProxyAuthenticationCredential` (struct)
- `Amazon.KMS.XksProxyConfiguration` (struct)
- `Amazon.KMS.XksProxyConfiguration.Connectivity` (enum)

## Operations

### `AmazonKMSContracts.API`

- `cancelKeyDeletion(_:)`: `POST /`
- `connectCustomKeyStore(_:)`: `POST /`
- `createAlias(_:)`: `POST /`
- `createCustomKeyStore(_:)`: `POST /`
- `createGrant(_:)`: `POST /`
- `createKey(_:)`: `POST /`
- `decapsulate(_:)`: `POST /`
- `decrypt(_:)`: `POST /`
- `deleteAlias(_:)`: `POST /`
- `deleteCustomKeyStore(_:)`: `POST /`
- `deleteImportedKeyMaterial(_:)`: `POST /`
- `deriveSharedSecret(_:)`: `POST /`
- `describeCustomKeyStores(_:)`: `POST /`
- `describeKey(_:)`: `POST /`
- `disableKey(_:)`: `POST /`
- `disableKeyRotation(_:)`: `POST /`
- `disconnectCustomKeyStore(_:)`: `POST /`
- `enableKey(_:)`: `POST /`
- `enableKeyRotation(_:)`: `POST /`
- `encapsulate(_:)`: `POST /`
- `encrypt(_:)`: `POST /`
- `generateDataKey(_:)`: `POST /`
- `generateDataKeyPair(_:)`: `POST /`
- `generateDataKeyPairWithoutPlaintext(_:)`: `POST /`
- `generateDataKeyWithoutPlaintext(_:)`: `POST /`
- `generateMac(_:)`: `POST /`
- `generateRandom(_:)`: `POST /`
- `getKeyLastUsage(_:)`: `POST /`
- `getKeyPolicy(_:)`: `POST /`
- `getKeyRotationStatus(_:)`: `POST /`
- `getParametersForImport(_:)`: `POST /`
- `getPublicKey(_:)`: `POST /`
- `importKeyMaterial(_:)`: `POST /`
- `listAliases(_:)`: `POST /`
- `listGrants(_:)`: `POST /`
- `listKeyPolicies(_:)`: `POST /`
- `listKeyRotations(_:)`: `POST /`
- `listKeys(_:)`: `POST /`
- `listResourceTags(_:)`: `POST /`
- `listRetirableGrants(_:)`: `POST /`
- `putKeyPolicy(_:)`: `POST /`
- `reEncrypt(_:)`: `POST /`
- `replicateKey(_:)`: `POST /`
- `retireGrant(_:)`: `POST /`
- `revokeGrant(_:)`: `POST /`
- `rotateKeyOnDemand(_:)`: `POST /`
- `scheduleKeyDeletion(_:)`: `POST /`
- `sign(_:)`: `POST /`
- `tagResource(_:)`: `POST /`
- `untagResource(_:)`: `POST /`
- `updateAlias(_:)`: `POST /`
- `updateCustomKeyStore(_:)`: `POST /`
- `updateKeyDescription(_:)`: `POST /`
- `updatePrimaryRegion(_:)`: `POST /`
- `verify(_:)`: `POST /`
- `verifyMac(_:)`: `POST /`

## Laws

- `Amazon.KMS.API.Laws.reads(_:)`

## Left out

- The addresses of Amazon's partition in China and of its isolated regions: give `HTTP.Client.origin` an address of your own.
- Going through the pages of a list by itself: a reply holds `nextMarker`, which the next call takes as `marker`.
- Opening `ciphertextForRecipient`, which KMS returns to a Nitro Enclave or a NitroTPM instead of a plaintext: it is given as its bytes.
- Attestation documents, which the enclave makes: pass them in `recipient`.

## Notice

`Tests/Fixtures/smithy.json` is Amazon's own model of the service, copied unchanged from [aws/api-models-aws](https://github.com/aws/api-models-aws/blob/main/models/kms/service/2014-11-01/kms-2014-11-01.json). The [weekly update](.github/workflows/update.yml) copies it again. It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`, with Amazon's notice in `Tests/Fixtures/NOTICE`; so does `Tests/Fixtures/openapi.json`, which [amazon-smithy](https://github.com/rule-codes/amazon-smithy) makes from it. The licences of this package cover only what we add. This package is independent of Amazon, which neither makes nor endorses it.
