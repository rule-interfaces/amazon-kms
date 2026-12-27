#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_KMS_Types
    import Benchmark
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Failure of a call`() {
            Self.record("Amazon.KMS.Failure.unreachable(_:)", expected: 0) {
                Benchmark.consume(Amazon.KMS.Failure.unreachable(HTTP.Router.Error.mismatch))
            }
            Self.record("Amazon.KMS.Failure.unreadable(_:)", expected: 0) {
                Benchmark.consume(Amazon.KMS.Failure.unreadable(.mismatch))
            }
        }

        @Test
        func `Refusal without a document`() {
            let refusal = Amazon.KMS.Failure.refusal
            let refused = Amazon.KMS.Failure.refused(.badRequest, reason: nil)
            Self.record("Amazon.KMS.Failure.Refusal.parse(_:)", expected: 0) {
                var response = HTTP.Router.Response(status: .badRequest)
                do throws(HTTP.Router.Error) { Benchmark.consume(try refusal.parse(&response)) } catch {}
            }
            Self.record("Amazon.KMS.Failure.Refusal.serialize(_:into:)", expected: 0) {
                var response = HTTP.Router.Response(status: .ok)
                do throws(HTTP.Router.Error) { try refusal.serialize(refused, into: &response) } catch {}
                Benchmark.consume(response)
            }
        }

        @Test
        func `Addresses of a region`() {
            Self.record("Amazon.KMS.origin(region:)", expected: 3) { Benchmark.consume(Amazon.KMS.origin()) }
            Self.record("Amazon.KMS.dualStackOrigin(region:)", expected: 2) { Benchmark.consume(Amazon.KMS.dualStackOrigin()) }
            Self.record("Amazon.KMS.fipsOrigin(region:)", expected: 3) { Benchmark.consume(Amazon.KMS.fipsOrigin()) }
            Self.record("Amazon.KMS.fipsDualStackOrigin(region:)", expected: 3) { Benchmark.consume(Amazon.KMS.fipsDualStackOrigin()) }
        }
    }
#endif
