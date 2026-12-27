#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_KMS
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Mirrors that hide a value`() {
            let create = Amazon.KMS.API.Request.CreateCustomKeyStore(customKeyStoreName: "demo", keyStorePassword: "value")
            let update = Amazon.KMS.API.Request.UpdateCustomKeyStore(customKeyStoreId: "demo", keyStorePassword: "value")
            Self.record("AmazonKMSContracts.API.Request.CreateCustomKeyStore.customMirror", expected: 5) { Benchmark.consume(create.customMirror) }
            Self.record("AmazonKMSContracts.API.Request.UpdateCustomKeyStore.customMirror", expected: 5) { Benchmark.consume(update.customMirror) }
        }
    }
#endif
