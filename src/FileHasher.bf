using System;
using System.IO;
using BeefSum.Cryptography;

namespace BeefSum;

public static class FileHasher
{
    public static Result<String, FileError> Calculate(ICryptographicHash hasher, String filePath)
    {
        FileStream stream = scope .();

        if (stream.Open(filePath, .Read) case .Err)
        {
            return .Err(.OpenError(.NotFound));
        }

        uint8[4096] buffer = ?;

        while (true)
        {
            var bytesRead = stream.TryRead(buffer);

            if (bytesRead case .Err)
            {
                return .Err(.ReadError(.Unknown));
            }

            if (bytesRead <= 0)
            {
                break;
            }
            
            Span<uint8> chunk = .(&buffer[0], bytesRead);
            hasher.Update(chunk);
        }

        String hash = new .();
        hasher.Finish(hash);
        hash.ToLower();

        return hash;
    }

    public static Result<bool, FileError> Verify(ICryptographicHash hasher, String filePath, String hash)
    {
        var calculateddHashResult = Calculate(hasher, filePath);

        if (calculateddHashResult case .Err(let error))
        {
            return .Err(error);
        }

        hash.ToLower();

        var calculateddHash = calculateddHashResult.Get();
        var isMatch = calculateddHash == hash;

        return .Ok(isMatch);
    }
}