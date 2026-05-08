using System;
using System.Security.Cryptography;

namespace BeefSum.Cryptography;

public class Sha256Hash : ICryptographicHash
{
    private SHA256 hash = new .();

    public void Update(Span<uint8> span) => hash.Update(span);

    public void Finish(String output) => hash.Finish().ToString(output);
}