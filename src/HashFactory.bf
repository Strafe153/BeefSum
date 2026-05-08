using System;
using BeefSum.Cryptography;

namespace BeefSum;

public static class HashFactory
{
    public const String MD5 = "md5";
    public const String SHA256 = "sha256";

    public static Result<ICryptographicHash> Get(String key)
    {
        if (key != SHA256 && key != MD5)
        {
            return .Err;
        }

        var algorithm = Init(key);

        return .Ok(algorithm);
    }

    private static ICryptographicHash Init(String key)
    {
        switch (key)
        {
            case MD5:
                return new Md5Hash();
            default:
                return new Sha256Hash();
        }
    }
}