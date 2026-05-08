using System;
using System.IO;
using System.Security.Cryptography;
using BeefSum.Cryptography;

namespace BeefSum;

public class Program
{
    public static void Main(String[] args)
    {
        if (args.Count < 1)
        {
            Console.WriteLine("Algorithm is not provided");
            return;
        }

        if (args.Count < 2)
        {
            Console.WriteLine("File path is not provided");
            return;
        }

        var algorithmKey = args[0];
        var algorithmResult = HashFactory.Get(algorithmKey);

        if (algorithmResult case .Err)
        {
            Console.WriteLine($"Only \"{HashFactory.SHA256}\" and \"{HashFactory.MD5}\" are allowed");
            return;
        }

        var algorithm = algorithmResult.Get();
        var filePath = args[1];

        if (args.Count < 3)
        {
            CalculateHash(algorithm, algorithmKey, filePath);
            return;
        }

        VerifyHash(algorithm, filePath, args[2]);

        delete algorithm;
    }

    private static void CalculateHash(ICryptographicHash algorithm, String algorithmKey, String filePath)
    {
        var hashResult = FileHasher.Calculate(algorithm, filePath);

        if (hashResult case .Err(let error))
        {
            switch (error)
            {
                case .OpenError:
                    Console.WriteLine("Failed to open the file");
                    return;
                case .ReadError:
                    Console.WriteLine("Failed to read the file");
                    return;
                default:
                    Console.WriteLine("Unknown error");
                    return;
            }
        }

        var hash = hashResult.Get();
        Console.WriteLine($"{filePath} ({algorithmKey}): {hash}");

        delete hash;
    }

    private static void VerifyHash(ICryptographicHash algorithm, String filePath, String hash)
    {
        var verificationResult = FileHasher.Verify(algorithm, filePath, hash);

        if (verificationResult case .Err(let error))
        {
            switch (error)
            {
                case .OpenError:
                    Console.WriteLine("Failed to open the file");
                    return;
                case .ReadError:
                    Console.WriteLine("Failed to read the file");
                    return;
                default:
                    Console.WriteLine("Unknown error");
                    return;
            }
        }

        var isMatch = verificationResult.Get();
        
        if (isMatch)
        {
            Console.WriteLine("The hashes match");
            return;
        }

        Console.WriteLine("The hashes do NOT match");
    }
}
