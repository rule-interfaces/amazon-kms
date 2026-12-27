#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_KMS
    import Benchmark
    import Testing

    extension Allocations {
        static let answers = Amazon.KMS.API(
            cancelKeyDeletion: { _ in .init() },
            connectCustomKeyStore: { _ in },
            createAlias: { _ in },
            createCustomKeyStore: { _ in .init() },
            createGrant: { _ in .init() },
            createKey: { _ in .init() },
            decapsulate: { _ in .init() },
            decrypt: { _ in .init() },
            deleteAlias: { _ in },
            deleteCustomKeyStore: { _ in },
            deleteImportedKeyMaterial: { _ in .init() },
            deriveSharedSecret: { _ in .init() },
            describeCustomKeyStores: { _ in .init() },
            describeKey: { _ in .init() },
            disableKey: { _ in },
            disableKeyRotation: { _ in },
            disconnectCustomKeyStore: { _ in },
            enableKey: { _ in },
            enableKeyRotation: { _ in },
            encapsulate: { _ in .init() },
            encrypt: { _ in .init() },
            generateDataKey: { _ in .init() },
            generateDataKeyPair: { _ in .init() },
            generateDataKeyPairWithoutPlaintext: { _ in .init() },
            generateDataKeyWithoutPlaintext: { _ in .init() },
            generateMac: { _ in .init() },
            generateRandom: { _ in .init() },
            getKeyLastUsage: { _ in .init() },
            getKeyPolicy: { _ in .init() },
            getKeyRotationStatus: { _ in .init() },
            getParametersForImport: { _ in .init() },
            getPublicKey: { _ in .init() },
            importKeyMaterial: { _ in .init() },
            listAliases: { _ in .init() },
            listGrants: { _ in .init() },
            listKeyPolicies: { _ in .init() },
            listKeyRotations: { _ in .init() },
            listKeys: { _ in .init() },
            listResourceTags: { _ in .init() },
            listRetirableGrants: { _ in .init() },
            putKeyPolicy: { _ in },
            reEncrypt: { _ in .init() },
            replicateKey: { _ in .init() },
            retireGrant: { _ in },
            revokeGrant: { _ in },
            rotateKeyOnDemand: { _ in .init() },
            scheduleKeyDeletion: { _ in .init() },
            sign: { _ in .init() },
            tagResource: { _ in },
            untagResource: { _ in },
            updateAlias: { _ in },
            updateCustomKeyStore: { _ in },
            updateKeyDescription: { _ in },
            updatePrimaryRegion: { _ in },
            verify: { _ in .init() },
            verifyMac: { _ in .init() }
        )

        static let path = Amazon.KMS.Path(answers)

        @Test
        func `Start of the chain of calls`() {
            let answers = Self.answers
            Self.record("Amazon.KMS.Path.init(_:)", expected: 0) { Benchmark.consume(Amazon.KMS.Path(answers)) }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Calls of the chain`() async {
            let path = Self.path
            // CEILING: a request of many members takes its memory from the heap; the others allocate nothing.
            await Self.record("Amazon.KMS.Path.cancelKeyDeletion(keyId:)", expected: 0) {
                do { Benchmark.consume(try await path.cancelKeyDeletion(keyId: "value")) } catch {}
            }
            await Self.record("Amazon.KMS.Path.connectCustomKeyStore(customKeyStoreId:)", expected: 0) {
                do { try await path.connectCustomKeyStore(customKeyStoreId: "value") } catch {}
            }
            await Self.record("Amazon.KMS.Path.createAlias(aliasName:targetKeyId:)", expected: 0) {
                do { try await path.createAlias(aliasName: "value", targetKeyId: "value") } catch {}
            }
            await Self.record(
                "Amazon.KMS.Path.createCustomKeyStore(customKeyStoreName:cloudHsmClusterId:trustAnchorCertificate:keyStorePassword:customKeyStoreType:xksProxyUriEndpoint:xksProxyUriPath:xksProxyVpcEndpointServiceName:xksProxyVpcEndpointServiceOwner:xksProxyAuthenticationCredential:xksProxyConnectivity:)",
                expected: 1
            ) {
                do { Benchmark.consume(try await path.createCustomKeyStore(customKeyStoreName: "value")) } catch {}
            }
            await Self.record(
                "Amazon.KMS.Path.createGrant(keyId:operations:granteePrincipal:retiringPrincipal:constraints:grantTokens:name:dryRun:granteeServicePrincipal:retiringServicePrincipal:)",
                expected: 1
            ) {
                do { Benchmark.consume(try await path.createGrant(keyId: "value", operations: [])) } catch {}
            }
            await Self.record(
                "Amazon.KMS.Path.createKey(policy:description:keyUsage:customerMasterKeySpec:keySpec:origin:customKeyStoreId:bypassPolicyLockoutSafetyCheck:tags:multiRegion:xksKeyId:)",
                expected: 2
            ) {
                do { Benchmark.consume(try await path.createKey()) } catch {}
            }
            await Self.record("Amazon.KMS.Path.decapsulate(keyId:sharedSecretCiphertextBlob:grantTokens:dryRun:)", expected: 0) {
                do { Benchmark.consume(try await path.decapsulate(keyId: "value", sharedSecretCiphertextBlob: .init(bytes: []))) } catch {}
            }
            await Self.record("Amazon.KMS.Path.decrypt(ciphertextBlob:encryptionContext:grantTokens:keyId:encryptionAlgorithm:recipient:dryRun:dryRunModifiers:)", expected: 1) {
                do { Benchmark.consume(try await path.decrypt()) } catch {}
            }
            await Self.record("Amazon.KMS.Path.deleteAlias(aliasName:)", expected: 0) {
                do { try await path.deleteAlias(aliasName: "value") } catch {}
            }
            await Self.record("Amazon.KMS.Path.deleteCustomKeyStore(customKeyStoreId:)", expected: 0) {
                do { try await path.deleteCustomKeyStore(customKeyStoreId: "value") } catch {}
            }
            await Self.record("Amazon.KMS.Path.deleteImportedKeyMaterial(keyId:keyMaterialId:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteImportedKeyMaterial(keyId: "value")) } catch {}
            }
            await Self.record("Amazon.KMS.Path.deriveSharedSecret(keyId:publicKey:grantTokens:dryRun:recipient:)", expected: 1) {
                do { Benchmark.consume(try await path.deriveSharedSecret(keyId: "value", publicKey: .init(bytes: []))) } catch {}
            }
            await Self.record("Amazon.KMS.Path.describeCustomKeyStores(customKeyStoreId:customKeyStoreName:limit:marker:)", expected: 0) {
                do { Benchmark.consume(try await path.describeCustomKeyStores()) } catch {}
            }
            await Self.record("Amazon.KMS.Path.describeKey(keyId:grantTokens:)", expected: 0) {
                do { Benchmark.consume(try await path.describeKey(keyId: "value")) } catch {}
            }
            await Self.record("Amazon.KMS.Path.disableKey(keyId:)", expected: 0) {
                do { try await path.disableKey(keyId: "value") } catch {}
            }
            await Self.record("Amazon.KMS.Path.disableKeyRotation(keyId:)", expected: 0) {
                do { try await path.disableKeyRotation(keyId: "value") } catch {}
            }
            await Self.record("Amazon.KMS.Path.disconnectCustomKeyStore(customKeyStoreId:)", expected: 0) {
                do { try await path.disconnectCustomKeyStore(customKeyStoreId: "value") } catch {}
            }
            await Self.record("Amazon.KMS.Path.enableKey(keyId:)", expected: 0) {
                do { try await path.enableKey(keyId: "value") } catch {}
            }
            await Self.record("Amazon.KMS.Path.enableKeyRotation(keyId:rotationPeriodInDays:)", expected: 0) {
                do { try await path.enableKeyRotation(keyId: "value") } catch {}
            }
            await Self.record("Amazon.KMS.Path.encapsulate(keyId:grantTokens:dryRun:)", expected: 0) {
                do { Benchmark.consume(try await path.encapsulate(keyId: "value")) } catch {}
            }
            await Self.record("Amazon.KMS.Path.encrypt(keyId:plaintext:encryptionContext:grantTokens:encryptionAlgorithm:dryRun:)", expected: 1) {
                do { Benchmark.consume(try await path.encrypt(keyId: "value", plaintext: .init(bytes: []))) } catch {}
            }
            await Self.record("Amazon.KMS.Path.generateDataKey(keyId:encryptionContext:numberOfBytes:keySpec:grantTokens:recipient:dryRun:)", expected: 1) {
                do { Benchmark.consume(try await path.generateDataKey(keyId: "value")) } catch {}
            }
            await Self.record("Amazon.KMS.Path.generateDataKeyPair(keyId:keyPairSpec:encryptionContext:grantTokens:recipient:dryRun:)", expected: 1) {
                do { Benchmark.consume(try await path.generateDataKeyPair(keyId: "value", keyPairSpec: .init(rawValue: "value"))) } catch {}
            }
            await Self.record("Amazon.KMS.Path.generateDataKeyPairWithoutPlaintext(keyId:keyPairSpec:encryptionContext:grantTokens:dryRun:)", expected: 0) {
                do { Benchmark.consume(try await path.generateDataKeyPairWithoutPlaintext(keyId: "value", keyPairSpec: .init(rawValue: "value"))) } catch {}
            }
            await Self.record("Amazon.KMS.Path.generateDataKeyWithoutPlaintext(keyId:encryptionContext:keySpec:numberOfBytes:grantTokens:dryRun:)", expected: 1) {
                do { Benchmark.consume(try await path.generateDataKeyWithoutPlaintext(keyId: "value")) } catch {}
            }
            await Self.record("Amazon.KMS.Path.generateMac(message:keyId:macAlgorithm:grantTokens:dryRun:)", expected: 0) {
                do { Benchmark.consume(try await path.generateMac(message: .init(bytes: []), keyId: "value", macAlgorithm: .init(rawValue: "value"))) } catch {}
            }
            await Self.record("Amazon.KMS.Path.generateRandom(numberOfBytes:customKeyStoreId:recipient:)", expected: 0) {
                do { Benchmark.consume(try await path.generateRandom()) } catch {}
            }
            await Self.record("Amazon.KMS.Path.getKeyLastUsage(keyId:)", expected: 0) {
                do { Benchmark.consume(try await path.getKeyLastUsage(keyId: "value")) } catch {}
            }
            await Self.record("Amazon.KMS.Path.getKeyPolicy(keyId:policyName:)", expected: 0) {
                do { Benchmark.consume(try await path.getKeyPolicy(keyId: "value")) } catch {}
            }
            await Self.record("Amazon.KMS.Path.getKeyRotationStatus(keyId:)", expected: 0) {
                do { Benchmark.consume(try await path.getKeyRotationStatus(keyId: "value")) } catch {}
            }
            await Self.record("Amazon.KMS.Path.getParametersForImport(keyId:wrappingAlgorithm:wrappingKeySpec:)", expected: 0) {
                do { Benchmark.consume(try await path.getParametersForImport(keyId: "value", wrappingAlgorithm: .init(rawValue: "value"), wrappingKeySpec: .init(rawValue: "value"))) } catch {}
            }
            await Self.record("Amazon.KMS.Path.getPublicKey(keyId:grantTokens:)", expected: 0) {
                do { Benchmark.consume(try await path.getPublicKey(keyId: "value")) } catch {}
            }
            await Self.record("Amazon.KMS.Path.importKeyMaterial(keyId:importToken:encryptedKeyMaterial:validTo:expirationModel:importType:keyMaterialDescription:keyMaterialId:)", expected: 1) {
                do { Benchmark.consume(try await path.importKeyMaterial(keyId: "value", importToken: .init(bytes: []), encryptedKeyMaterial: .init(bytes: []))) } catch {}
            }
            await Self.record("Amazon.KMS.Path.listAliases(keyId:limit:marker:)", expected: 0) {
                do { Benchmark.consume(try await path.listAliases()) } catch {}
            }
            await Self.record("Amazon.KMS.Path.listGrants(keyId:limit:marker:grantId:granteePrincipal:granteeServicePrincipal:)", expected: 0) {
                do { Benchmark.consume(try await path.listGrants(keyId: "value")) } catch {}
            }
            await Self.record("Amazon.KMS.Path.listKeyPolicies(keyId:limit:marker:)", expected: 0) {
                do { Benchmark.consume(try await path.listKeyPolicies(keyId: "value")) } catch {}
            }
            await Self.record("Amazon.KMS.Path.listKeyRotations(keyId:includeKeyMaterial:limit:marker:)", expected: 0) {
                do { Benchmark.consume(try await path.listKeyRotations(keyId: "value")) } catch {}
            }
            await Self.record("Amazon.KMS.Path.listKeys(limit:marker:resourceOwners:)", expected: 0) {
                do { Benchmark.consume(try await path.listKeys()) } catch {}
            }
            await Self.record("Amazon.KMS.Path.listResourceTags(keyId:limit:marker:)", expected: 0) {
                do { Benchmark.consume(try await path.listResourceTags(keyId: "value")) } catch {}
            }
            await Self.record("Amazon.KMS.Path.listRetirableGrants(limit:marker:retiringPrincipal:retiringServicePrincipal:)", expected: 0) {
                do { Benchmark.consume(try await path.listRetirableGrants()) } catch {}
            }
            await Self.record("Amazon.KMS.Path.putKeyPolicy(keyId:policy:policyName:bypassPolicyLockoutSafetyCheck:)", expected: 0) {
                do { try await path.putKeyPolicy(keyId: "value", policy: "value") } catch {}
            }
            await Self.record(
                "Amazon.KMS.Path.reEncrypt(destinationKeyId:ciphertextBlob:sourceEncryptionContext:sourceKeyId:destinationEncryptionContext:sourceEncryptionAlgorithm:destinationEncryptionAlgorithm:grantTokens:dryRun:dryRunModifiers:)",
                expected: 1
            ) {
                do { Benchmark.consume(try await path.reEncrypt(destinationKeyId: "value")) } catch {}
            }
            await Self.record("Amazon.KMS.Path.replicateKey(keyId:replicaRegion:policy:bypassPolicyLockoutSafetyCheck:description:tags:)", expected: 1) {
                do { Benchmark.consume(try await path.replicateKey(keyId: "value", replicaRegion: "value")) } catch {}
            }
            await Self.record("Amazon.KMS.Path.retireGrant(grantToken:keyId:grantId:dryRun:)", expected: 0) {
                do { try await path.retireGrant() } catch {}
            }
            await Self.record("Amazon.KMS.Path.revokeGrant(keyId:grantId:dryRun:)", expected: 0) {
                do { try await path.revokeGrant(keyId: "value", grantId: "value") } catch {}
            }
            await Self.record("Amazon.KMS.Path.rotateKeyOnDemand(keyId:)", expected: 0) {
                do { Benchmark.consume(try await path.rotateKeyOnDemand(keyId: "value")) } catch {}
            }
            await Self.record("Amazon.KMS.Path.scheduleKeyDeletion(keyId:pendingWindowInDays:)", expected: 0) {
                do { Benchmark.consume(try await path.scheduleKeyDeletion(keyId: "value")) } catch {}
            }
            await Self.record("Amazon.KMS.Path.sign(keyId:message:signingAlgorithm:messageType:grantTokens:dryRun:)", expected: 1) {
                do { Benchmark.consume(try await path.sign(keyId: "value", message: .init(bytes: []), signingAlgorithm: .init(rawValue: "value"))) } catch {}
            }
            await Self.record("Amazon.KMS.Path.tagResource(keyId:tags:)", expected: 0) {
                do { try await path.tagResource(keyId: "value", tags: []) } catch {}
            }
            await Self.record("Amazon.KMS.Path.untagResource(keyId:tagKeys:)", expected: 0) {
                do { try await path.untagResource(keyId: "value", tagKeys: []) } catch {}
            }
            await Self.record("Amazon.KMS.Path.updateAlias(aliasName:targetKeyId:)", expected: 0) {
                do { try await path.updateAlias(aliasName: "value", targetKeyId: "value") } catch {}
            }
            await Self.record(
                "Amazon.KMS.Path.updateCustomKeyStore(customKeyStoreId:newCustomKeyStoreName:keyStorePassword:cloudHsmClusterId:xksProxyUriEndpoint:xksProxyUriPath:xksProxyVpcEndpointServiceName:xksProxyVpcEndpointServiceOwner:xksProxyAuthenticationCredential:xksProxyConnectivity:)",
                expected: 1
            ) {
                do { try await path.updateCustomKeyStore(customKeyStoreId: "value") } catch {}
            }
            await Self.record("Amazon.KMS.Path.updateKeyDescription(keyId:description:)", expected: 0) {
                do { try await path.updateKeyDescription(keyId: "value", description: "value") } catch {}
            }
            await Self.record("Amazon.KMS.Path.updatePrimaryRegion(keyId:primaryRegion:)", expected: 0) {
                do { try await path.updatePrimaryRegion(keyId: "value", primaryRegion: "value") } catch {}
            }
            await Self.record("Amazon.KMS.Path.verify(keyId:message:signature:signingAlgorithm:messageType:grantTokens:dryRun:)", expected: 1) {
                do { Benchmark.consume(try await path.verify(keyId: "value", message: .init(bytes: []), signature: .init(bytes: []), signingAlgorithm: .init(rawValue: "value"))) } catch {}
            }
            await Self.record("Amazon.KMS.Path.verifyMac(message:keyId:macAlgorithm:mac:grantTokens:dryRun:)", expected: 1) {
                do { Benchmark.consume(try await path.verifyMac(message: .init(bytes: []), keyId: "value", macAlgorithm: .init(rawValue: "value"), mac: .init(bytes: []))) } catch {}
            }
        }
    }
#endif
