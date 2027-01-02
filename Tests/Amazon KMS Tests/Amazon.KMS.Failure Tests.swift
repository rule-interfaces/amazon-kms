import Amazon_KMS
import HTTP
import HTTP_Router
import Testing

@Suite struct `Amazon.KMS.Failure Tests` {}

extension `Amazon.KMS.Failure Tests` {
    @Test
    func `a request with no response is unreachable`() {
        #expect(Amazon.KMS.Failure.unreachable(HTTP.Router.Error.mismatch) == .unreachable)
    }

    @Test
    func `a response that cannot be read is unreadable`() {
        #expect(Amazon.KMS.Failure.unreadable(.mismatch) == .unreadable)
    }
}
