#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_KMS
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonKMSContracts.API.CancelKeyDeletion.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.CancelKeyDeletion.route) }
            Self.record("AmazonKMSContracts.API.ConnectCustomKeyStore.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.ConnectCustomKeyStore.route) }
            Self.record("AmazonKMSContracts.API.CreateAlias.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.CreateAlias.route) }
            Self.record("AmazonKMSContracts.API.CreateCustomKeyStore.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.CreateCustomKeyStore.route) }
            Self.record("AmazonKMSContracts.API.CreateGrant.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.CreateGrant.route) }
            Self.record("AmazonKMSContracts.API.CreateKey.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.CreateKey.route) }
            Self.record("AmazonKMSContracts.API.Decapsulate.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.Decapsulate.route) }
            Self.record("AmazonKMSContracts.API.Decrypt.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.Decrypt.route) }
            Self.record("AmazonKMSContracts.API.DeleteAlias.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.DeleteAlias.route) }
            Self.record("AmazonKMSContracts.API.DeleteCustomKeyStore.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.DeleteCustomKeyStore.route) }
            Self.record("AmazonKMSContracts.API.DeleteImportedKeyMaterial.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.DeleteImportedKeyMaterial.route) }
            Self.record("AmazonKMSContracts.API.DeriveSharedSecret.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.DeriveSharedSecret.route) }
            Self.record("AmazonKMSContracts.API.DescribeCustomKeyStores.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.DescribeCustomKeyStores.route) }
            Self.record("AmazonKMSContracts.API.DescribeKey.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.DescribeKey.route) }
            Self.record("AmazonKMSContracts.API.DisableKey.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.DisableKey.route) }
            Self.record("AmazonKMSContracts.API.DisableKeyRotation.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.DisableKeyRotation.route) }
            Self.record("AmazonKMSContracts.API.DisconnectCustomKeyStore.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.DisconnectCustomKeyStore.route) }
            Self.record("AmazonKMSContracts.API.EnableKey.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.EnableKey.route) }
            Self.record("AmazonKMSContracts.API.EnableKeyRotation.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.EnableKeyRotation.route) }
            Self.record("AmazonKMSContracts.API.Encapsulate.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.Encapsulate.route) }
            Self.record("AmazonKMSContracts.API.Encrypt.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.Encrypt.route) }
            Self.record("AmazonKMSContracts.API.GenerateDataKey.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.GenerateDataKey.route) }
            Self.record("AmazonKMSContracts.API.GenerateDataKeyPair.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.GenerateDataKeyPair.route) }
            Self.record("AmazonKMSContracts.API.GenerateDataKeyPairWithoutPlaintext.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.GenerateDataKeyPairWithoutPlaintext.route) }
            Self.record("AmazonKMSContracts.API.GenerateDataKeyWithoutPlaintext.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.GenerateDataKeyWithoutPlaintext.route) }
            Self.record("AmazonKMSContracts.API.GenerateMac.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.GenerateMac.route) }
            Self.record("AmazonKMSContracts.API.GenerateRandom.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.GenerateRandom.route) }
            Self.record("AmazonKMSContracts.API.GetKeyLastUsage.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.GetKeyLastUsage.route) }
            Self.record("AmazonKMSContracts.API.GetKeyPolicy.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.GetKeyPolicy.route) }
            Self.record("AmazonKMSContracts.API.GetKeyRotationStatus.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.GetKeyRotationStatus.route) }
            Self.record("AmazonKMSContracts.API.GetParametersForImport.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.GetParametersForImport.route) }
            Self.record("AmazonKMSContracts.API.GetPublicKey.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.GetPublicKey.route) }
            Self.record("AmazonKMSContracts.API.ImportKeyMaterial.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.ImportKeyMaterial.route) }
            Self.record("AmazonKMSContracts.API.ListAliases.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.ListAliases.route) }
            Self.record("AmazonKMSContracts.API.ListGrants.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.ListGrants.route) }
            Self.record("AmazonKMSContracts.API.ListKeyPolicies.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.ListKeyPolicies.route) }
            Self.record("AmazonKMSContracts.API.ListKeyRotations.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.ListKeyRotations.route) }
            Self.record("AmazonKMSContracts.API.ListKeys.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.ListKeys.route) }
            Self.record("AmazonKMSContracts.API.ListResourceTags.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.ListResourceTags.route) }
            Self.record("AmazonKMSContracts.API.ListRetirableGrants.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.ListRetirableGrants.route) }
            Self.record("AmazonKMSContracts.API.PutKeyPolicy.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.PutKeyPolicy.route) }
            Self.record("AmazonKMSContracts.API.ReEncrypt.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.ReEncrypt.route) }
            Self.record("AmazonKMSContracts.API.ReplicateKey.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.ReplicateKey.route) }
            Self.record("AmazonKMSContracts.API.RetireGrant.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.RetireGrant.route) }
            Self.record("AmazonKMSContracts.API.RevokeGrant.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.RevokeGrant.route) }
            Self.record("AmazonKMSContracts.API.RotateKeyOnDemand.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.RotateKeyOnDemand.route) }
            Self.record("AmazonKMSContracts.API.ScheduleKeyDeletion.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.ScheduleKeyDeletion.route) }
            Self.record("AmazonKMSContracts.API.Sign.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.Sign.route) }
            Self.record("AmazonKMSContracts.API.TagResource.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.TagResource.route) }
            Self.record("AmazonKMSContracts.API.UntagResource.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.UntagResource.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("AmazonKMSContracts.API.UpdateAlias.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.UpdateAlias.route) }
            Self.record("AmazonKMSContracts.API.UpdateCustomKeyStore.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.UpdateCustomKeyStore.route) }
            Self.record("AmazonKMSContracts.API.UpdateKeyDescription.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.UpdateKeyDescription.route) }
            Self.record("AmazonKMSContracts.API.UpdatePrimaryRegion.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.UpdatePrimaryRegion.route) }
            Self.record("AmazonKMSContracts.API.Verify.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.Verify.route) }
            Self.record("AmazonKMSContracts.API.VerifyMac.route", expected: 1) { Benchmark.consume(AmazonKMSContracts.API.VerifyMac.route) }
        }
    }
#endif
