public import Amazon_KMS_Types
public import IETF_RFC_4648

extension Amazon.KMS {
    public struct Path: Sendable {
        package let contract: AmazonKMSContracts.API

        public init(_ api: AmazonKMSContracts.API) { contract = api }
    }
}

extension Amazon.KMS.Path {
    public func cancelKeyDeletion(keyId: String) async throws(Amazon.KMS.Failure) -> Amazon.KMS.CancelKeyDeletionResponse {
        try await self.contract.cancelKeyDeletion(AmazonKMSContracts.API.Request.CancelKeyDeletion(keyId: keyId))
    }

    public func connectCustomKeyStore(customKeyStoreId: String) async throws(Amazon.KMS.Failure) {
        try await self.contract.connectCustomKeyStore(AmazonKMSContracts.API.Request.ConnectCustomKeyStore(customKeyStoreId: customKeyStoreId))
    }

    public func createAlias(aliasName: String, targetKeyId: String) async throws(Amazon.KMS.Failure) {
        try await self.contract.createAlias(AmazonKMSContracts.API.Request.CreateAlias(aliasName: aliasName, targetKeyId: targetKeyId))
    }

    public func createCustomKeyStore(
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
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.CreateCustomKeyStoreResponse {
        try await self.contract.createCustomKeyStore(
            AmazonKMSContracts.API.Request.CreateCustomKeyStore(
                customKeyStoreName: customKeyStoreName,
                cloudHsmClusterId: cloudHsmClusterId,
                trustAnchorCertificate: trustAnchorCertificate,
                keyStorePassword: keyStorePassword,
                customKeyStoreType: customKeyStoreType,
                xksProxyUriEndpoint: xksProxyUriEndpoint,
                xksProxyUriPath: xksProxyUriPath,
                xksProxyVpcEndpointServiceName: xksProxyVpcEndpointServiceName,
                xksProxyVpcEndpointServiceOwner: xksProxyVpcEndpointServiceOwner,
                xksProxyAuthenticationCredential: xksProxyAuthenticationCredential,
                xksProxyConnectivity: xksProxyConnectivity
            )
        )
    }

    public func createGrant(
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
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.CreateGrantResponse {
        try await self.contract.createGrant(
            AmazonKMSContracts.API.Request.CreateGrant(
                keyId: keyId,
                operations: operations,
                granteePrincipal: granteePrincipal,
                retiringPrincipal: retiringPrincipal,
                constraints: constraints,
                grantTokens: grantTokens,
                name: name,
                dryRun: dryRun,
                granteeServicePrincipal: granteeServicePrincipal,
                retiringServicePrincipal: retiringServicePrincipal
            )
        )
    }

    public func createKey(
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
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.CreateKeyResponse {
        try await self.contract.createKey(
            AmazonKMSContracts.API.Request.CreateKey(
                policy: policy,
                description: description,
                keyUsage: keyUsage,
                customerMasterKeySpec: customerMasterKeySpec,
                keySpec: keySpec,
                origin: origin,
                customKeyStoreId: customKeyStoreId,
                bypassPolicyLockoutSafetyCheck: bypassPolicyLockoutSafetyCheck,
                tags: tags,
                multiRegion: multiRegion,
                xksKeyId: xksKeyId
            )
        )
    }

    public func decapsulate(
        keyId: String,
        sharedSecretCiphertextBlob: IETF.RFC.`4648`.Base64.Bytes,
        grantTokens: [String]? = nil,
        dryRun: Bool? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.DecapsulateResponse {
        try await self.contract.decapsulate(AmazonKMSContracts.API.Request.Decapsulate(keyId: keyId, sharedSecretCiphertextBlob: sharedSecretCiphertextBlob, grantTokens: grantTokens, dryRun: dryRun))
    }

    public func decrypt(
        ciphertextBlob: IETF.RFC.`4648`.Base64.Bytes? = nil,
        encryptionContext: [String: String]? = nil,
        grantTokens: [String]? = nil,
        keyId: String? = nil,
        encryptionAlgorithm: AmazonKMSContracts.API.Request.Decrypt.EncryptionAlgorithm? = nil,
        recipient: Amazon.KMS.RecipientInfo? = nil,
        dryRun: Bool? = nil,
        dryRunModifiers: [String]? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.DecryptResponse {
        try await self.contract.decrypt(
            AmazonKMSContracts.API.Request.Decrypt(
                ciphertextBlob: ciphertextBlob,
                encryptionContext: encryptionContext,
                grantTokens: grantTokens,
                keyId: keyId,
                encryptionAlgorithm: encryptionAlgorithm,
                recipient: recipient,
                dryRun: dryRun,
                dryRunModifiers: dryRunModifiers
            )
        )
    }

    public func deleteAlias(aliasName: String) async throws(Amazon.KMS.Failure) { try await self.contract.deleteAlias(AmazonKMSContracts.API.Request.DeleteAlias(aliasName: aliasName)) }

    public func deleteCustomKeyStore(customKeyStoreId: String) async throws(Amazon.KMS.Failure) {
        try await self.contract.deleteCustomKeyStore(AmazonKMSContracts.API.Request.DeleteCustomKeyStore(customKeyStoreId: customKeyStoreId))
    }

    public func deleteImportedKeyMaterial(keyId: String, keyMaterialId: String? = nil) async throws(Amazon.KMS.Failure) -> Amazon.KMS.DeleteImportedKeyMaterialResponse {
        try await self.contract.deleteImportedKeyMaterial(AmazonKMSContracts.API.Request.DeleteImportedKeyMaterial(keyId: keyId, keyMaterialId: keyMaterialId))
    }

    public func deriveSharedSecret(
        keyId: String,
        publicKey: IETF.RFC.`4648`.Base64.Bytes,
        grantTokens: [String]? = nil,
        dryRun: Bool? = nil,
        recipient: Amazon.KMS.RecipientInfo? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.DeriveSharedSecretResponse {
        try await self.contract.deriveSharedSecret(
            AmazonKMSContracts.API.Request.DeriveSharedSecret(keyId: keyId, publicKey: publicKey, grantTokens: grantTokens, dryRun: dryRun, recipient: recipient)
        )
    }

    public func describeCustomKeyStores(
        customKeyStoreId: String? = nil,
        customKeyStoreName: String? = nil,
        limit: Int32? = nil,
        marker: String? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.DescribeCustomKeyStoresResponse {
        try await self.contract.describeCustomKeyStores(
            AmazonKMSContracts.API.Request.DescribeCustomKeyStores(customKeyStoreId: customKeyStoreId, customKeyStoreName: customKeyStoreName, limit: limit, marker: marker)
        )
    }

    public func describeKey(keyId: String, grantTokens: [String]? = nil) async throws(Amazon.KMS.Failure) -> Amazon.KMS.DescribeKeyResponse {
        try await self.contract.describeKey(AmazonKMSContracts.API.Request.DescribeKey(keyId: keyId, grantTokens: grantTokens))
    }

    public func disableKey(keyId: String) async throws(Amazon.KMS.Failure) { try await self.contract.disableKey(AmazonKMSContracts.API.Request.DisableKey(keyId: keyId)) }

    public func disableKeyRotation(keyId: String) async throws(Amazon.KMS.Failure) { try await self.contract.disableKeyRotation(AmazonKMSContracts.API.Request.DisableKeyRotation(keyId: keyId)) }

    public func disconnectCustomKeyStore(customKeyStoreId: String) async throws(Amazon.KMS.Failure) {
        try await self.contract.disconnectCustomKeyStore(AmazonKMSContracts.API.Request.DisconnectCustomKeyStore(customKeyStoreId: customKeyStoreId))
    }

    public func enableKey(keyId: String) async throws(Amazon.KMS.Failure) { try await self.contract.enableKey(AmazonKMSContracts.API.Request.EnableKey(keyId: keyId)) }

    public func enableKeyRotation(keyId: String, rotationPeriodInDays: Int32? = nil) async throws(Amazon.KMS.Failure) {
        try await self.contract.enableKeyRotation(AmazonKMSContracts.API.Request.EnableKeyRotation(keyId: keyId, rotationPeriodInDays: rotationPeriodInDays))
    }

    public func encapsulate(keyId: String, grantTokens: [String]? = nil, dryRun: Bool? = nil) async throws(Amazon.KMS.Failure) -> Amazon.KMS.EncapsulateResponse {
        try await self.contract.encapsulate(AmazonKMSContracts.API.Request.Encapsulate(keyId: keyId, grantTokens: grantTokens, dryRun: dryRun))
    }

    public func encrypt(
        keyId: String,
        plaintext: IETF.RFC.`4648`.Base64.Bytes,
        encryptionContext: [String: String]? = nil,
        grantTokens: [String]? = nil,
        encryptionAlgorithm: AmazonKMSContracts.API.Request.Encrypt.EncryptionAlgorithm? = nil,
        dryRun: Bool? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.EncryptResponse {
        try await self.contract.encrypt(
            AmazonKMSContracts.API.Request.Encrypt(
                keyId: keyId,
                plaintext: plaintext,
                encryptionContext: encryptionContext,
                grantTokens: grantTokens,
                encryptionAlgorithm: encryptionAlgorithm,
                dryRun: dryRun
            )
        )
    }

    public func generateDataKey(
        keyId: String,
        encryptionContext: [String: String]? = nil,
        numberOfBytes: Int32? = nil,
        keySpec: AmazonKMSContracts.API.Request.GenerateDataKey.KeySpec? = nil,
        grantTokens: [String]? = nil,
        recipient: Amazon.KMS.RecipientInfo? = nil,
        dryRun: Bool? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GenerateDataKeyResponse {
        try await self.contract.generateDataKey(
            AmazonKMSContracts.API.Request.GenerateDataKey(
                keyId: keyId,
                encryptionContext: encryptionContext,
                numberOfBytes: numberOfBytes,
                keySpec: keySpec,
                grantTokens: grantTokens,
                recipient: recipient,
                dryRun: dryRun
            )
        )
    }

    public func generateDataKeyPair(
        keyId: String,
        keyPairSpec: AmazonKMSContracts.API.Request.GenerateDataKeyPair.KeyPairSpec,
        encryptionContext: [String: String]? = nil,
        grantTokens: [String]? = nil,
        recipient: Amazon.KMS.RecipientInfo? = nil,
        dryRun: Bool? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GenerateDataKeyPairResponse {
        try await self.contract.generateDataKeyPair(
            AmazonKMSContracts.API.Request.GenerateDataKeyPair(
                keyId: keyId,
                keyPairSpec: keyPairSpec,
                encryptionContext: encryptionContext,
                grantTokens: grantTokens,
                recipient: recipient,
                dryRun: dryRun
            )
        )
    }

    public func generateDataKeyPairWithoutPlaintext(
        keyId: String,
        keyPairSpec: AmazonKMSContracts.API.Request.GenerateDataKeyPairWithoutPlaintext.KeyPairSpec,
        encryptionContext: [String: String]? = nil,
        grantTokens: [String]? = nil,
        dryRun: Bool? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GenerateDataKeyPairWithoutPlaintextResponse {
        try await self.contract.generateDataKeyPairWithoutPlaintext(
            AmazonKMSContracts.API.Request.GenerateDataKeyPairWithoutPlaintext(keyId: keyId, keyPairSpec: keyPairSpec, encryptionContext: encryptionContext, grantTokens: grantTokens, dryRun: dryRun)
        )
    }

    public func generateDataKeyWithoutPlaintext(
        keyId: String,
        encryptionContext: [String: String]? = nil,
        keySpec: AmazonKMSContracts.API.Request.GenerateDataKeyWithoutPlaintext.KeySpec? = nil,
        numberOfBytes: Int32? = nil,
        grantTokens: [String]? = nil,
        dryRun: Bool? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GenerateDataKeyWithoutPlaintextResponse {
        try await self.contract.generateDataKeyWithoutPlaintext(
            AmazonKMSContracts.API.Request.GenerateDataKeyWithoutPlaintext(
                keyId: keyId,
                encryptionContext: encryptionContext,
                keySpec: keySpec,
                numberOfBytes: numberOfBytes,
                grantTokens: grantTokens,
                dryRun: dryRun
            )
        )
    }

    public func generateMac(
        message: IETF.RFC.`4648`.Base64.Bytes,
        keyId: String,
        macAlgorithm: AmazonKMSContracts.API.Request.GenerateMac.MacAlgorithm,
        grantTokens: [String]? = nil,
        dryRun: Bool? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GenerateMacResponse {
        try await self.contract.generateMac(AmazonKMSContracts.API.Request.GenerateMac(message: message, keyId: keyId, macAlgorithm: macAlgorithm, grantTokens: grantTokens, dryRun: dryRun))
    }

    public func generateRandom(
        numberOfBytes: Int32? = nil,
        customKeyStoreId: String? = nil,
        recipient: Amazon.KMS.RecipientInfo? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GenerateRandomResponse {
        try await self.contract.generateRandom(AmazonKMSContracts.API.Request.GenerateRandom(numberOfBytes: numberOfBytes, customKeyStoreId: customKeyStoreId, recipient: recipient))
    }

    public func getKeyLastUsage(keyId: String) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GetKeyLastUsageResponse {
        try await self.contract.getKeyLastUsage(AmazonKMSContracts.API.Request.GetKeyLastUsage(keyId: keyId))
    }

    public func getKeyPolicy(keyId: String, policyName: String? = nil) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GetKeyPolicyResponse {
        try await self.contract.getKeyPolicy(AmazonKMSContracts.API.Request.GetKeyPolicy(keyId: keyId, policyName: policyName))
    }

    public func getKeyRotationStatus(keyId: String) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GetKeyRotationStatusResponse {
        try await self.contract.getKeyRotationStatus(AmazonKMSContracts.API.Request.GetKeyRotationStatus(keyId: keyId))
    }

    public func getParametersForImport(
        keyId: String,
        wrappingAlgorithm: AmazonKMSContracts.API.Request.GetParametersForImport.WrappingAlgorithm,
        wrappingKeySpec: AmazonKMSContracts.API.Request.GetParametersForImport.WrappingKeySpec
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GetParametersForImportResponse {
        try await self.contract.getParametersForImport(AmazonKMSContracts.API.Request.GetParametersForImport(keyId: keyId, wrappingAlgorithm: wrappingAlgorithm, wrappingKeySpec: wrappingKeySpec))
    }

    public func getPublicKey(keyId: String, grantTokens: [String]? = nil) async throws(Amazon.KMS.Failure) -> Amazon.KMS.GetPublicKeyResponse {
        try await self.contract.getPublicKey(AmazonKMSContracts.API.Request.GetPublicKey(keyId: keyId, grantTokens: grantTokens))
    }

    public func importKeyMaterial(
        keyId: String,
        importToken: IETF.RFC.`4648`.Base64.Bytes,
        encryptedKeyMaterial: IETF.RFC.`4648`.Base64.Bytes,
        validTo: Double? = nil,
        expirationModel: AmazonKMSContracts.API.Request.ImportKeyMaterial.ExpirationModel? = nil,
        importType: AmazonKMSContracts.API.Request.ImportKeyMaterial.ImportType? = nil,
        keyMaterialDescription: String? = nil,
        keyMaterialId: String? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ImportKeyMaterialResponse {
        try await self.contract.importKeyMaterial(
            AmazonKMSContracts.API.Request.ImportKeyMaterial(
                keyId: keyId,
                importToken: importToken,
                encryptedKeyMaterial: encryptedKeyMaterial,
                validTo: validTo,
                expirationModel: expirationModel,
                importType: importType,
                keyMaterialDescription: keyMaterialDescription,
                keyMaterialId: keyMaterialId
            )
        )
    }

    public func listAliases(keyId: String? = nil, limit: Int32? = nil, marker: String? = nil) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ListAliasesResponse {
        try await self.contract.listAliases(AmazonKMSContracts.API.Request.ListAliases(keyId: keyId, limit: limit, marker: marker))
    }

    public func listGrants(
        keyId: String,
        limit: Int32? = nil,
        marker: String? = nil,
        grantId: String? = nil,
        granteePrincipal: String? = nil,
        granteeServicePrincipal: String? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ListGrantsResponse {
        try await self.contract.listGrants(
            AmazonKMSContracts.API.Request.ListGrants(
                keyId: keyId,
                limit: limit,
                marker: marker,
                grantId: grantId,
                granteePrincipal: granteePrincipal,
                granteeServicePrincipal: granteeServicePrincipal
            )
        )
    }

    public func listKeyPolicies(keyId: String, limit: Int32? = nil, marker: String? = nil) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ListKeyPoliciesResponse {
        try await self.contract.listKeyPolicies(AmazonKMSContracts.API.Request.ListKeyPolicies(keyId: keyId, limit: limit, marker: marker))
    }

    public func listKeyRotations(
        keyId: String,
        includeKeyMaterial: AmazonKMSContracts.API.Request.ListKeyRotations.IncludeKeyMaterial? = nil,
        limit: Int32? = nil,
        marker: String? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ListKeyRotationsResponse {
        try await self.contract.listKeyRotations(AmazonKMSContracts.API.Request.ListKeyRotations(keyId: keyId, includeKeyMaterial: includeKeyMaterial, limit: limit, marker: marker))
    }

    public func listKeys(
        limit: Int32? = nil,
        marker: String? = nil,
        resourceOwners: [AmazonKMSContracts.API.Request.ListKeys.ResourceOwners]? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ListKeysResponse {
        try await self.contract.listKeys(AmazonKMSContracts.API.Request.ListKeys(limit: limit, marker: marker, resourceOwners: resourceOwners))
    }

    public func listResourceTags(keyId: String, limit: Int32? = nil, marker: String? = nil) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ListResourceTagsResponse {
        try await self.contract.listResourceTags(AmazonKMSContracts.API.Request.ListResourceTags(keyId: keyId, limit: limit, marker: marker))
    }

    public func listRetirableGrants(
        limit: Int32? = nil,
        marker: String? = nil,
        retiringPrincipal: String? = nil,
        retiringServicePrincipal: String? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ListGrantsResponse {
        try await self.contract.listRetirableGrants(
            AmazonKMSContracts.API.Request.ListRetirableGrants(limit: limit, marker: marker, retiringPrincipal: retiringPrincipal, retiringServicePrincipal: retiringServicePrincipal)
        )
    }

    public func putKeyPolicy(keyId: String, policy: String, policyName: String? = nil, bypassPolicyLockoutSafetyCheck: Bool? = nil) async throws(Amazon.KMS.Failure) {
        try await self.contract.putKeyPolicy(
            AmazonKMSContracts.API.Request.PutKeyPolicy(keyId: keyId, policy: policy, policyName: policyName, bypassPolicyLockoutSafetyCheck: bypassPolicyLockoutSafetyCheck)
        )
    }

    public func reEncrypt(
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
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ReEncryptResponse {
        try await self.contract.reEncrypt(
            AmazonKMSContracts.API.Request.ReEncrypt(
                destinationKeyId: destinationKeyId,
                ciphertextBlob: ciphertextBlob,
                sourceEncryptionContext: sourceEncryptionContext,
                sourceKeyId: sourceKeyId,
                destinationEncryptionContext: destinationEncryptionContext,
                sourceEncryptionAlgorithm: sourceEncryptionAlgorithm,
                destinationEncryptionAlgorithm: destinationEncryptionAlgorithm,
                grantTokens: grantTokens,
                dryRun: dryRun,
                dryRunModifiers: dryRunModifiers
            )
        )
    }

    public func replicateKey(
        keyId: String,
        replicaRegion: String,
        policy: String? = nil,
        bypassPolicyLockoutSafetyCheck: Bool? = nil,
        description: String? = nil,
        tags: [Amazon.KMS.Tag]? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ReplicateKeyResponse {
        try await self.contract.replicateKey(
            AmazonKMSContracts.API.Request.ReplicateKey(
                keyId: keyId,
                replicaRegion: replicaRegion,
                policy: policy,
                bypassPolicyLockoutSafetyCheck: bypassPolicyLockoutSafetyCheck,
                description: description,
                tags: tags
            )
        )
    }

    public func retireGrant(grantToken: String? = nil, keyId: String? = nil, grantId: String? = nil, dryRun: Bool? = nil) async throws(Amazon.KMS.Failure) {
        try await self.contract.retireGrant(AmazonKMSContracts.API.Request.RetireGrant(grantToken: grantToken, keyId: keyId, grantId: grantId, dryRun: dryRun))
    }

    public func revokeGrant(keyId: String, grantId: String, dryRun: Bool? = nil) async throws(Amazon.KMS.Failure) {
        try await self.contract.revokeGrant(AmazonKMSContracts.API.Request.RevokeGrant(keyId: keyId, grantId: grantId, dryRun: dryRun))
    }

    public func rotateKeyOnDemand(keyId: String) async throws(Amazon.KMS.Failure) -> Amazon.KMS.RotateKeyOnDemandResponse {
        try await self.contract.rotateKeyOnDemand(AmazonKMSContracts.API.Request.RotateKeyOnDemand(keyId: keyId))
    }

    public func scheduleKeyDeletion(keyId: String, pendingWindowInDays: Int32? = nil) async throws(Amazon.KMS.Failure) -> Amazon.KMS.ScheduleKeyDeletionResponse {
        try await self.contract.scheduleKeyDeletion(AmazonKMSContracts.API.Request.ScheduleKeyDeletion(keyId: keyId, pendingWindowInDays: pendingWindowInDays))
    }

    public func sign(
        keyId: String,
        message: IETF.RFC.`4648`.Base64.Bytes,
        signingAlgorithm: AmazonKMSContracts.API.Request.Sign.SigningAlgorithm,
        messageType: AmazonKMSContracts.API.Request.Sign.MessageType? = nil,
        grantTokens: [String]? = nil,
        dryRun: Bool? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.SignResponse {
        try await self.contract.sign(
            AmazonKMSContracts.API.Request.Sign(keyId: keyId, message: message, signingAlgorithm: signingAlgorithm, messageType: messageType, grantTokens: grantTokens, dryRun: dryRun)
        )
    }

    public func tagResource(keyId: String, tags: [Amazon.KMS.Tag]) async throws(Amazon.KMS.Failure) {
        try await self.contract.tagResource(AmazonKMSContracts.API.Request.TagResource(keyId: keyId, tags: tags))
    }

    public func untagResource(keyId: String, tagKeys: [String]) async throws(Amazon.KMS.Failure) {
        try await self.contract.untagResource(AmazonKMSContracts.API.Request.UntagResource(keyId: keyId, tagKeys: tagKeys))
    }

    public func updateAlias(aliasName: String, targetKeyId: String) async throws(Amazon.KMS.Failure) {
        try await self.contract.updateAlias(AmazonKMSContracts.API.Request.UpdateAlias(aliasName: aliasName, targetKeyId: targetKeyId))
    }

    public func updateCustomKeyStore(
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
    ) async throws(Amazon.KMS.Failure) {
        try await self.contract.updateCustomKeyStore(
            AmazonKMSContracts.API.Request.UpdateCustomKeyStore(
                customKeyStoreId: customKeyStoreId,
                newCustomKeyStoreName: newCustomKeyStoreName,
                keyStorePassword: keyStorePassword,
                cloudHsmClusterId: cloudHsmClusterId,
                xksProxyUriEndpoint: xksProxyUriEndpoint,
                xksProxyUriPath: xksProxyUriPath,
                xksProxyVpcEndpointServiceName: xksProxyVpcEndpointServiceName,
                xksProxyVpcEndpointServiceOwner: xksProxyVpcEndpointServiceOwner,
                xksProxyAuthenticationCredential: xksProxyAuthenticationCredential,
                xksProxyConnectivity: xksProxyConnectivity
            )
        )
    }

    public func updateKeyDescription(keyId: String, description: String) async throws(Amazon.KMS.Failure) {
        try await self.contract.updateKeyDescription(AmazonKMSContracts.API.Request.UpdateKeyDescription(keyId: keyId, description: description))
    }

    public func updatePrimaryRegion(keyId: String, primaryRegion: String) async throws(Amazon.KMS.Failure) {
        try await self.contract.updatePrimaryRegion(AmazonKMSContracts.API.Request.UpdatePrimaryRegion(keyId: keyId, primaryRegion: primaryRegion))
    }

    public func verify(
        keyId: String,
        message: IETF.RFC.`4648`.Base64.Bytes,
        signature: IETF.RFC.`4648`.Base64.Bytes,
        signingAlgorithm: AmazonKMSContracts.API.Request.Verify.SigningAlgorithm,
        messageType: AmazonKMSContracts.API.Request.Verify.MessageType? = nil,
        grantTokens: [String]? = nil,
        dryRun: Bool? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.VerifyResponse {
        try await self.contract.verify(
            AmazonKMSContracts.API.Request.Verify(
                keyId: keyId,
                message: message,
                signature: signature,
                signingAlgorithm: signingAlgorithm,
                messageType: messageType,
                grantTokens: grantTokens,
                dryRun: dryRun
            )
        )
    }

    public func verifyMac(
        message: IETF.RFC.`4648`.Base64.Bytes,
        keyId: String,
        macAlgorithm: AmazonKMSContracts.API.Request.VerifyMac.MacAlgorithm,
        mac: IETF.RFC.`4648`.Base64.Bytes,
        grantTokens: [String]? = nil,
        dryRun: Bool? = nil
    ) async throws(Amazon.KMS.Failure) -> Amazon.KMS.VerifyMacResponse {
        try await self.contract.verifyMac(AmazonKMSContracts.API.Request.VerifyMac(message: message, keyId: keyId, macAlgorithm: macAlgorithm, mac: mac, grantTokens: grantTokens, dryRun: dryRun))
    }
}
