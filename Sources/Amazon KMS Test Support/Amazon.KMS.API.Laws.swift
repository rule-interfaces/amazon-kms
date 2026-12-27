public import Amazon_KMS

extension Amazon.KMS.API {
    public enum Laws {}
}

extension Amazon.KMS.API.Laws {
    public static func reads(_ call: Amazon.KMS.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.KMS.API.router)
    }
}
