# amazon-kms

An unofficial interface for the Amazon API. Not affiliated with Amazon.

Amazon's Key Management Service (KMS) as a typed Swift interface.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-kms", branch: "main")`
- `.product(name: "Amazon KMS", package: "amazon-kms")`
- `.product(name: "Amazon KMS HTTP Client", package: "amazon-kms")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon KMS Test Support", package: "amazon-kms")`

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

`Tests/Fixtures/smithy.json` is Amazon's own model of the service, 56 operations, copied unchanged from [aws/api-models-aws](https://github.com/aws/api-models-aws/blob/2db75858fb106a3570a7f936172e785c7b2f12c1/models/kms/service/2014-11-01/kms-2014-11-01.json). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`, with Amazon's notice in `Tests/Fixtures/NOTICE`; so does `Tests/Fixtures/openapi.json`, which [amazon-smithy](https://github.com/rule-codes/amazon-smithy) makes from it. The licences of this package cover only what we add. This package is independent of Amazon, which neither makes nor endorses it.

`swift run --traits Generator "Amazon KMS Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.KMS.client(credential:region:now:over:)` signs each call.

A type that holds a plaintext, a shared secret, a key store password or a proxy credential prints `hidden` in its place, and a failure holds no part of a reply it could not read. The value itself, once taken out, prints as any value: do not log `plaintext`.
