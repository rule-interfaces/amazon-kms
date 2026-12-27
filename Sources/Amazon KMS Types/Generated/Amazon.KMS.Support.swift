extension Amazon.KMS {
    public static func origin(region: String = "us-east-1") -> String {
        "https://kms.\(region).amazonaws.com"
    }

    public static func dualStackOrigin(region: String = "us-east-1") -> String {
        "https://kms.\(region).api.aws"
    }

    public static func fipsOrigin(region: String = "us-east-1") -> String {
        "https://kms-fips.\(region).amazonaws.com"
    }

    public static func fipsDualStackOrigin(region: String = "us-east-1") -> String {
        "https://kms-fips.\(region).api.aws"
    }
}
